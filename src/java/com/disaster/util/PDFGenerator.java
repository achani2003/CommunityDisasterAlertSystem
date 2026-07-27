package com.disaster.util;

import java.io.FileWriter;
import java.io.IOException;

public class PDFGenerator {

    public static boolean generateTextReport(
            String filePath,
            String title,
            String content) {

        boolean status = false;

        try {

            FileWriter writer = new FileWriter(filePath);

            writer.write(title);
            writer.write("\n\n");
            writer.write(content);

            writer.close();

            status = true;

        } catch (IOException e) {
            e.printStackTrace();
        }

        return status;
    }
}