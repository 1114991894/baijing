-- 资讯双频道：给 articles 表增加 category 字段
-- 使用方式：在 Supabase SQL Editor 粘贴执行（幂等，可重复执行）
-- 数据安全：只新增字段 + 给空值补默认值，不删除、不改动任何已有文章的标题/正文/排序/精选状态

-- 1) 新增 category 字段（已有则不重复添加）
ALTER TABLE public.articles
ADD COLUMN IF NOT EXISTS category text;

-- 2) 现有文章默认归入「精彩观点」（只填 NULL，不动已有值）
UPDATE public.articles
SET category = '精彩观点'
WHERE category IS NULL OR btrim(category) = '';

-- 3) 设为必填 + 默认精彩观点，方便后台新增文章
ALTER TABLE public.articles
ALTER COLUMN category SET DEFAULT '精彩观点';

ALTER TABLE public.articles
ALTER COLUMN category SET NOT NULL;

-- 4) 校验结果
SELECT category, count(*) AS 文章数
FROM public.articles
GROUP BY category
ORDER BY category;
