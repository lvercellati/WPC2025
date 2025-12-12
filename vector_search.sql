--DECLARE @text NVARCHAR(MAX) = 'what are the best products for organizing a birthday party for a teenager girl?'
DECLARE @text NVARCHAR(MAX) = 'what are the best products for color paint?'
DECLARE @qv VECTOR (1536) = AI_GENERATE_EMBEDDINGS(@text USE MODEL MyEmbeddingModel);
SELECT @qv


SELECT
  t.id, 
  t.product_name,
  s.distance
FROM
  VECTOR_SEARCH(
    TABLE = [dbo].[walmart_ecommerce_product_details] as t,
    COLUMN = [embedding], 
        SIMILAR_TO = @qv, 
        METRIC = 'cosine', 
        TOP_N = 10
    ) AS s
ORDER BY s.distance
    