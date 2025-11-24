package com.food.JWT;


import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import java.security.Key;
import java.util.Date;

public class JwtUtil {
    private static final String SECRET = "VeryLongSecretKeyThatIsAtLeast32BytesLongForHS256!"; 
    private static final Key KEY = Keys.hmacShaKeyFor(SECRET.getBytes());
    private static final long ACCESS_EXP_MS = 15 * 60 * 1000; // 15 minutes

    public static String generateToken(String username) {
        long now = System.currentTimeMillis();
        Date exp = new Date(now + ACCESS_EXP_MS);

        return Jwts.builder()
            .setSubject(username)
            .setIssuedAt(new Date(now))
            .setExpiration(exp)
            .signWith(KEY, SignatureAlgorithm.HS256)
            .compact();
    }

    public static boolean validateToken(String token) {
        try {
            Jwts.parser().setSigningKey(KEY).build().parseClaimsJws(token);
            return true;
        } catch (JwtException ex) {
            return false;
        }
    }

    public static String getUsername(String token) {
        return Jwts.parser().setSigningKey(KEY).build()
                   .parseClaimsJws(token).getBody().getSubject();
    }

    public static long getExpiryMillis(String token) {
        Date exp = Jwts.parser().setSigningKey(KEY).build()
                     .parseClaimsJws(token).getBody().getExpiration();
        return exp.getTime();
    }
}
