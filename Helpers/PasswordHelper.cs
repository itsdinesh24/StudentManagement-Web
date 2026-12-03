using System;
using System.Security.Cryptography;

namespace StudentManagementWeb.Helpers
{
    public class PasswordHelper
    {
        private const int SaltSize = 16;
        private const int HashSize = 32;
        private const int Iterations = 100000;

        // GENERATE PASSWORD HASH
        public static string HashPassword(string password)
        {
            byte[] salt = new byte[SaltSize];

            using (var rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(
                password,
                salt,
                Iterations,
                HashAlgorithmName.SHA256))
            {
                byte[] hash = pbkdf2.GetBytes(HashSize);

                return Iterations + "." +
                    Convert.ToBase64String(salt) + "." +
                    Convert.ToBase64String(hash);
            }
        }

        // VERIFY PASSWORD
        public static bool VerifyPassword(
            string password,
            string storedHash)
        {
            try
            {
                string[] parts = storedHash.Split('.');

                if (parts.Length != 3)
                    return false;

                int iterations = Convert.ToInt32(parts[0]);

                if (iterations < 100000 || iterations > 1000000)
                    return false;

                byte[] salt =
                    Convert.FromBase64String(parts[1]);

                byte[] originalHash =
                    Convert.FromBase64String(parts[2]);

                if (salt.Length != SaltSize ||
                    originalHash.Length != HashSize)
                    return false;

                using (var pbkdf2 = new Rfc2898DeriveBytes(
                    password,
                    salt,
                    iterations,
                    HashAlgorithmName.SHA256))
                {
                    byte[] newHash = pbkdf2.GetBytes(HashSize);

                    int difference = 0;

                    for (int i = 0; i < newHash.Length; i++)
                    {
                        difference |= newHash[i] ^ originalHash[i];
                    }

                    return difference == 0; 
                }
            }
            catch
            {
                return false;
            }
        }
    }
}