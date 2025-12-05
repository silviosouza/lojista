SELECT * FROM carrinho_itens ci 
INNER JOIN produtos p ON p.id = ci.pro_id 
LEFT JOIN pro_apresentacao pa ON pa.id = ci.apr_id 
WHERE ci.cart_id = 179