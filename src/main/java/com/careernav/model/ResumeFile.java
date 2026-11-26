package com.careernav.model;

import java.util.*;

/** Plain Java Bean for the ResumeFile entity. */
public class ResumeFile implements java.io.Serializable {
    private int userId;
    private String fileName;
    private String contentType;
    private int fileSize;
    private byte[] data;
    private java.sql.Timestamp uploadedOn;

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getFileName() { return fileName; }
    public void setFileName(String fileName) { this.fileName = fileName; }
    public String getContentType() { return contentType; }
    public void setContentType(String contentType) { this.contentType = contentType; }
    public int getFileSize() { return fileSize; }
    public void setFileSize(int fileSize) { this.fileSize = fileSize; }
    public byte[] getData() { return data; }
    public void setData(byte[] data) { this.data = data; }
    public java.sql.Timestamp getUploadedOn() { return uploadedOn; }
    public void setUploadedOn(java.sql.Timestamp uploadedOn) { this.uploadedOn = uploadedOn; }
}
