import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;


/**
 *
 * @author G7797216
 */
public class MwkExtractWavesAndTones {


    static byte[] inputData;



    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws IOException {


        if (args.length<2)  {
            System.out.println("MwkExtractWavesAndTones <file.mwk> <file.out>");
            System.out.println("Example: MwkExtractWavesAndTones xcom.mwk xcom_wavekit_header.dat");
            System.exit(1);
        }

        //out = new BufferedWriter(new FileWriter(Paths.get(args[1]).toString()));
        Path path = Paths.get(args[0]);
        inputData = Files.readAllBytes(path);

        new MwkExtractWavesAndTones(args);



    }

    public MwkExtractWavesAndTones(String[] args) throws IOException {
        
        //List<Byte> outputBuffer;
        //outputBuffer = new ArrayList<Byte>();
	
        int numberOfWaves = (int)inputData[9];
        //final size will be 10 bytes header + 64bytes (tones) + numberOfWaves*25
        int totalOutputSize = 10 + 64 + (numberOfWaves*25);
        
        byte[] newArray = Arrays.copyOfRange(inputData, 0, totalOutputSize-1);


        //done
        Path path = Paths.get(args[1]);
        Files.write(path, newArray);

    }

}


