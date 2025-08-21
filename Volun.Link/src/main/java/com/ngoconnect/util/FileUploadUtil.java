package com.ngoconnect.util;

import java.io.IOException;
import java.nio.file.*;
import java.util.UUID;
import javax.servlet.http.Part;

public class FileUploadUtil {

    private static final String UPLOAD_BASE_DIR = "uploads"; // can be moved to a config
    private static final long MAX_FILE_SIZE = 10 * 1024 * 1024; // 10MB

    private static final String[] ALLOWED_IMAGE_EXTENSIONS = {".jpg", ".jpeg", ".png", ".gif"};
    private static final String[] ALLOWED_DOCUMENT_EXTENSIONS = {".pdf", ".doc", ".docx", ".txt"};

    public static String saveFile(Part filePart, String subDirectory) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }

        if (filePart.getSize() > MAX_FILE_SIZE) {
            throw new IOException("File size exceeds maximum allowed size of " + (MAX_FILE_SIZE / 1024 / 1024) + "MB");
        }

        String originalFileName = getFileName(filePart);
        if (originalFileName == null || originalFileName.trim().isEmpty()) {
            throw new IOException("Invalid file name");
        }

        if (!isValidFileExtension(originalFileName)) {
            throw new IOException("Invalid file type. Allowed: jpg, jpeg, png, gif, pdf, doc, docx, txt");
        }

        String fileExtension = getFileExtension(originalFileName);
        String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

        Path uploadPath = Paths.get(UPLOAD_BASE_DIR, subDirectory);
        if (!Files.exists(uploadPath)) {
            Files.createDirectories(uploadPath);
        }

        Path filePath = uploadPath.resolve(uniqueFileName);
        Files.copy(filePart.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

        return filePath.toString(); // or return just uniqueFileName if saving to DB
    }

    private static String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition == null) return null;

        for (String cd : contentDisposition.split(";")) {
            if (cd.trim().startsWith("filename")) {
                return cd.substring(cd.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return null;
    }

    private static String getFileExtension(String fileName) {
        int lastDot = fileName.lastIndexOf(".");
        return (lastDot != -1) ? fileName.substring(lastDot).toLowerCase() : "";
    }

    private static boolean isValidFileExtension(String fileName) {
        String ext = getFileExtension(fileName);
        for (String allowed : ALLOWED_IMAGE_EXTENSIONS) {
            if (ext.equals(allowed)) return true;
        }
        for (String allowed : ALLOWED_DOCUMENT_EXTENSIONS) {
            if (ext.equals(allowed)) return true;
        }
        return false;
    }
}
