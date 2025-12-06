package org.example.config;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppConfigListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();

        System.out.println("✅ Biblioteca Management System initialized");
        System.out.println("📝 Application context: " + context.getContextPath());

        DatabaseInitializer initializer = new DatabaseInitializer();
        initializer.initializeDatabase();
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("❌ Biblioteca Management System shutting down");
    }
}

