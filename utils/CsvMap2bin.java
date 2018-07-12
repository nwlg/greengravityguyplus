
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.StringTokenizer;
import java.util.Collections;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author G7797216
 */
public class CsvMap2bin {


    static String binaryOutputFile;
    static BufferedReader in;


    static Byte width = 0;
    static Byte height = 0;
    static Integer offset = 0;

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws IOException {


        if (args.length<5)  {
            System.out.println("Csv2bin <width> <height> <offset> <file.csv> <file.out>");
            System.out.println("Example: Csv2bin 11 6 2048 deleteme.csv deleteme.bin");
            System.exit(1);
        }

        //out = new BufferedWriter(new FileWriter(Paths.get(args[1]).toString()));
        binaryOutputFile = args[4];
        in = new BufferedReader(new FileReader(Paths.get(args[3]).toString()));
        width = new Byte(args[0]);
        height = new Byte(args[1]);
        offset = new Integer(args[2]);

        new CsvMap2bin();


    }

    public CsvMap2bin() throws IOException {

        String line = null;
        List<Byte> allBytesInFile = new ArrayList<Byte>();
        //width
        allBytesInFile.add(width);
        //height
        allBytesInFile.add(height);
        while ((line = in.readLine()) != null) {
            line = line.trim();
            StringTokenizer strTkn = new StringTokenizer(line, ",");
            while (strTkn.hasMoreTokens()){
                String str = strTkn.nextToken().trim();
                ByteBuffer b = ByteBuffer.allocate(4);
                b.putInt(Integer.parseUnsignedInt(str)+offset);
                byte[] byteArray = b.array();
                allBytesInFile.add(byteArray[3]);
                allBytesInFile.add(byteArray[2]);
            }
        }
        //done

        Path path = Paths.get(binaryOutputFile);

        Files.write(path, toPrimitives(
                (Byte[])allBytesInFile.toArray(new Byte[]{})
                )
        );


    }


    private byte[] toPrimitives(Byte[] oBytes)
    {
        byte[] bytes = new byte[oBytes.length];

        for(int i = 0; i < oBytes.length; i++) {
            bytes[i] = oBytes[i];
        }

        return bytes;
    }

}

