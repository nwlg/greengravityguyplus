/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package simpletcpserver;

import java.io.*;
import java.net.*;


/**
 *
 * @author bitvision
 */
public class SimpleTCPServer {


   public static void main(String argv[]) throws Exception
      {
         String clientSentence;
         String capitalizedSentence;
         ServerSocket welcomeSocket = new ServerSocket(6789);

         while(true)
         {
            Socket connectionSocket = welcomeSocket.accept();
            BufferedReader inFromClient =
               new BufferedReader(new InputStreamReader(connectionSocket.getInputStream()));
            DataOutputStream outToClient = new DataOutputStream(connectionSocket.getOutputStream());
            clientSentence = inFromClient.readLine();
            System.out.println("Received: " + clientSentence);
            capitalizedSentence = "";
            capitalizedSentence = clientSentence.toUpperCase();
            outToClient.writeBytes("1:"+capitalizedSentence+'\r'+'\n');            
            clientSentence = inFromClient.readLine();
            capitalizedSentence = clientSentence.toUpperCase();
            outToClient.writeBytes("2:"+capitalizedSentence);
            outToClient.write(new byte[]{13,10}, 0, 2);
            //Thread.sleep(10);
           // outToClient.flush();

            System.out.println("done! ... next!");
            
         }
      }
}

