package org.example.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.NoResultException;
import org.example.model.Users;
import org.example.util.JPAUtil;

public class UsersDAO {
    /**
     * Đăng ký người dùng mới
     */
    public boolean register(Users user) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();
            // Gán role mặc định nếu chưa có
            if (user.getRole() == null || user.getRole().isEmpty()) {
                user.setRole("user");
            }
            em.persist(user);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            e.printStackTrace();
            return false;
        } finally {
            em.close();
        }
    }

    /**
     * Đăng nhập người dùng (kiểm tra username + password)
     */
    public Users login(String username, String password) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        Users user = null;

        try {
            user = em.createQuery(
                            "SELECT u FROM Users u WHERE u.username = :username AND u.password = :password",
                            Users.class
                    )
                    .setParameter("username", username)
                    .setParameter("password", password)
                    .getSingleResult();
        } catch (NoResultException e) {
            // Không tìm thấy user -> return null
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            em.close();
        }

        return user;
    }
}
