package com.beebox.license;

import java.io.*;

import org.apache.http.client.utils.URIBuilder;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.*;

public class ConnectionUtil {
    public static  void main(String arg[]) {
        try {
            // Initialize URIBuilder with the base URL
            URIBuilder uriBuilder = new URIBuilder("http://localhost:8080/api/database/connect");

            // Add parameters dynamically
            uriBuilder.addParameter("url", "jdbc:mysql://localhost:3306/demojewelleryshop");
            uriBuilder.addParameter("username", "root");
            uriBuilder.addParameter("password", "Preethi@123");

            // Build the URI
            URL url = uriBuilder.build().toURL();

            // Set up and send the GET request
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            // Handle the response
            int responseCode = conn.getResponseCode();
            if (responseCode == HttpURLConnection.HTTP_OK) {
                BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                String inputLine;
                StringBuilder response = new StringBuilder();
                while ((inputLine = in.readLine()) != null) {
                    response.append(inputLine);
                }
                in.close();
                System.out.println("Response: " + response.toString());
            } else {
                System.out.println("Failed to connect: HTTP error code " + responseCode);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
