package filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(filterName = "AuthenticationFilter")
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("AuthenticationFilter initialized");
    }

    //Rubal
    //Kaul
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String loginURI = httpRequest.getContextPath() + "/login.jsp";
        String loginServletURI = httpRequest.getContextPath() + "/login";
        String requestURI = httpRequest.getRequestURI();

        boolean loggedIn = (session != null && session.getAttribute("username") != null);
        boolean loginRequest = requestURI.equals(loginURI) || requestURI.equals(loginServletURI);
        boolean resourceRequest = requestURI.contains("/css/") || requestURI.contains("/js/") ||
                                  requestURI.contains("/images/");

        System.out.println("Filter - URI: " + requestURI + ", LoggedIn: " + loggedIn);

        if (loggedIn || loginRequest || resourceRequest) {
            chain.doFilter(request, response);
        } else {
            System.out.println("User not authenticated, redirecting to login");
            httpResponse.sendRedirect(loginURI);
        }
    }

    //Rubal
    //Kaul
    
    @Override
    public void destroy() {
        System.out.println("AuthenticationFilter destroyed");
    }
}