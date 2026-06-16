package test;

import manager.UserManager;

public class UserTest {
    public static void main(String[] args) {
        UserManager um = new UserManager();

        System.out.println("========== CRUD ==========");
        um.findAll();
        um.create();
        um.findById("U10");
        um.update();
        um.findById("U10");

        System.out.println("========== SEARCH ==========");
        um.findByEmailSuffix();

        System.out.println("========== VALIDATION ==========");
        String[] emails = {
                "test@fpt.edu.vn",
                "nguyenvana@gmail.com",
                "invalid-email",
                "no-at-sign.com",
                ""
        };
        for (String email : emails) {
            System.out.println("[" + email + "] => " + (um.isValidEmail(email) ? "Hợp lệ" : "Không hợp lệ"));
        }

        String[] phones = {
                "0912345678",
                "0336789012",
                "0766789012",
                "1234567890",
                "09123456789",
                ""
        };
        for (String phone : phones) {
            System.out.println("[" + phone + "] => " + (um.isValidVietnamesePhone(phone) ? "Hợp lệ" : "Không hợp lệ"));
        }

        um.close();
    }
}
