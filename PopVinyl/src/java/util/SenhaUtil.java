
package util;

import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class SenhaUtil {

    private static final int ITERACOES = 210000;
    private static final int TAMANHO_CHAVE = 256;
    private static final int TAMANHO_SALT = 16;

    public static String gerarHash(String senha) {

        try {
            byte[] salt = new byte[TAMANHO_SALT];
            new SecureRandom().nextBytes(salt);

            PBEKeySpec spec = new PBEKeySpec(
                    senha.toCharArray(),
                    salt,
                    ITERACOES,
                    TAMANHO_CHAVE
            );

            SecretKeyFactory factory =
                    SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

            byte[] hash = factory.generateSecret(spec).getEncoded();
            spec.clearPassword();

            return ITERACOES + ":"
                    + Base64.getEncoder().encodeToString(salt) + ":"
                    + Base64.getEncoder().encodeToString(hash);

        } catch (NoSuchAlgorithmException | InvalidKeySpecException e) {
            throw new IllegalStateException(
                    "Erro ao gerar hash da senha.", e
            );
        }
    }

    public static boolean verificarSenha(String senha, String hashArmazenado) {

        try {
            String[] partes = hashArmazenado.split(":");

            if (partes.length != 3) {
                return false;
            }

            int iteracoes = Integer.parseInt(partes[0]);
            byte[] salt = Base64.getDecoder().decode(partes[1]);
            byte[] hashOriginal = Base64.getDecoder().decode(partes[2]);

            PBEKeySpec spec = new PBEKeySpec(
                    senha.toCharArray(),
                    salt,
                    iteracoes,
                    hashOriginal.length * 8
            );

            SecretKeyFactory factory =
                    SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

            byte[] hashCalculado = factory.generateSecret(spec).getEncoded();
            spec.clearPassword();

            if (hashCalculado.length != hashOriginal.length) {
                return false;
            }

            int diferenca = 0;

            for (int i = 0; i < hashCalculado.length; i++) {
                diferenca |= hashCalculado[i] ^ hashOriginal[i];
            }

            return diferenca == 0;

        } catch (Exception e) {
            return false;
        }
    }
}
