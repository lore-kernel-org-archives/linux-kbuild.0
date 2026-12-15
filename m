Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302241;
	b=cq9yFQXpj3bTQMIKYDsviY25RPbWXEtjJJT2ZFjXIoHozKiubGExrpv1De+W9nQdam+m
	 OB9lfLXsHPlTQ0E2R+i8QCzgnHVpBXWgwleMsMD4PGvwdkk8jeN5IF8bvi5q8SDi+tzwT
	 dvt3fTlzYl292X/uCz+xbjsC3HRyE15+6Em8c57pyDvMNwHZHHiklafv/xPnb3hRsxiTN
	 MUGm8+WqkpSV9cfu7SMHJgDQufMC7TCZvpbDoFRVTLMaUu5QyrfUM48RCeDfay1H9PTdg
	 /YzVncRQjfZZS4QjkwwL1HRo9EYdkHLwlc9I9i1ULc1tgIItcHzYZWeUJ9Bl/9NyOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
	b=y3vw0Is2cANLrQV45un41p0eJaO3CtcLbTLttV3vPbtUJQsdx3hpo63y64qy5rA7H5UM
	 lCzG8ULMsPbXuZ+kc2AVd13oiZX4ULgJBzUxOvCaR9cPN2l5TO1V0rDJqmSQgP1H36oFS
	 EawZu2/xk2HQHm+ZmK9xPnt7wNmeY7SttCFlAUd+4Re9e3INPYSgtS6KLoH0ADz697t6L
	 7WI4VCSwaL6AGZ+TUxEQ2WXurtssTzqWnvO2ILb0bWAsvO8lyykzZPlKbAiwNHYPtUAbd
	 MsvhHwuD9MSNl+g1cHgqjJj6aqHjg3eA0N8NGhlg8IFDl9anKb7hpHVshQJG2NDGZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olN+SRdi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677E8606A31F
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olN+SRdi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2537065e9.1
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302239; x=1797907039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
        b=olN+SRdinG+7m/T+T7oqJDvPUF+XUpLMy+L//9bbBEjSrtULKfh5QlixdrjEAao5zA
         xJ38yblDqAqoHKd4lygIYUF1rDNIqfJ/Bpn+Xv/++Gkyl7nlmJWgaTGRII6+JoFMoiRZ
         M0K+kGkuopjX53iYeqZEKWhudKlQdC1y8vpO7b9rzEp5fkB5R7UhHf5Xk8TG2ZnBSn7c
         43dKRw/IOqtsk2BJEH4g0pGhWTBV+e1Fuy3TmfPx7kGQz5JMmiMwK7FnZJW8DZNcfrW5
         KVv/eJcwjEowXypsBu31vFcB76rHPaWIK1vhjtJv8LLZDqWFFZJmX0sWYRl73wiZVtxb
         54UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302239; x=1797907039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8C86+Ms9zXJq8hkmem4hC1Y5ALjGfm/d+6GfUt6Jz8=;
        b=MoIHd+oFIL+RYf4ekYoBe9c+WCGXy3AcEEpH4E+UxNWPWKnPsXLOOiv5TG8y0BpQFp
         JncGaWuI+RxwaNop9KR85Kq1q1QjWTox9dIqNi/2lotTAqfxkmEVFOzOWkxOTmwBmkdG
         Jhao/+prjTIQjevGKeJGf+H6luvnWvlP0ghZ11b/GvHDd2JIPF4tO/d6GFTAUjagsVvJ
         Klgul334NGHNF8ZoUWx/Slrs4A9q8rVRzxnlaZuo1TdIkE4R6MuGXpcvM2efm5BBIxEo
         w5qlPD2bCkAg4XE2gNRKKHghuXbXT2iz7OrdFaQmFQ1uW39dQRt4tpNvjRKDHM1jwRG/
         /Gfw==
X-Forwarded-Encrypted: i=1; AL+hErEcJqe9nc0D0qaXhK/nLrM/m28sz9WOpdlKiveDkDvOpohpCL/O15gUL7ko0wPtP9OWYqRhJuoYEYCt9fU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2tIA5KIeOLmrBU2ett9MWOfduimJKrNa5qhmS/5w/8Yguuek0
	Gr/lmLVVC2Tb4dRIaIUTGLBpBRRN0uq14kU5XdTYriw+53B5y/GfJIqo
X-Gm-Gg: AZFdTZdajtL1QofZH+luaNT/CKRjb1SzqAyfLkMTh+hsyPofboSvMY40WfnTs4a5ulP
	hKUXZx9Wz3c33kL2YNVKU8Snxh1JOh5ZLsnbbbBkDGlLedjCLIOUjU4h1PEjPTkLIIuLHrRsStP
	G5HJerQylgUEjUlc1KYLcF+qx/VL8VGDZF9HEwtrAqJfQHzFgMmkRt2YqjSN9UQE7+i/46NoyH5
	MFka/8EX1gtR47CsGZTk2mbaSjTS6s544fkf3kGzOy/mFJaZNhes0iYmIEDpM4OmxRDhgWSVcxt
	+ilDXLcSqdnLyW6yCoLB/t98clPeOjbG8LKrXdWYl7BuLqnnaUpVo3XEuFKOWRU3l5CClxT0eSA
	K4YEmJboosrd5los3VxL0QfNGHk87PvN22m23JeHVUrnMb3Iq1GQxvSzbTe6Jwh11ViIWuIFMK9
	twwj5dRzhNhVyeLkDtR00IUQ5o4kHVVVGKkuHAwZTiGH6nh2oTu1K+zTlmXzVaCpQy2vJ1IOglK
	X59535vOktePKsaVybxredNH7h3aAY0tB8EIsn0klysXH1hP4fERlB8CiUw1c7WMRBbNehWyudN
	UNQT17Yw/2Rkrd134tYB5DSSUVdeucvPFgfU8iztnegr/megt1eL69TUL8CxjyZn6uN+c0gHsiA
	HA7PlCwEehXEp85VIeqBuO3Z4j8887PHJg5QhFGc=
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr15489505e9.9.1797302238623;
        Mon, 14 Dec 2026 18:37:18 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:18 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:12 +0000
Subject: [PATCH v2 1/3] scripts: add bit count parameter back to the host
 hash table functions
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-hashtable-fix-v2-1-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8144; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=3LmLdtVrZUwf8jvFSf9O41jyVF9JBAkZqQheCx7fZxw=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy+/Mvp5TvfXI0++FH96dftez5deqNQFJJey3Qzl/n
 WdYaXx1f0cpC4MYF4OsmCLLr1WWqb9fe4gL1vg6w8xhZQIZwsDFKQATmZ3CyHBKx4MzULfozIop
 bp0qB6K1N9Qsdn4Q58nwnGN16ZYfcTsY/hec4GBYxukZ5n/1+6Ic1ddRqe/FiplOHdX+OfXb69z
 wIE4A
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

This partially reverts commit 0a3128e75108 ("kconfig: add macros useful
for hashtable").

As Linus noted when reporting the 'make oldconfig' performance issue,
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also improperly simplified the parameters of
DECLARE_HASHTABLE() and DEFINE_HASHTABLE() to take "sizes" instead of the
actual number of bits.

Revert this simplification and update the callers of HASHTABLE_DECLARE()
and HASHTABLE_DEFINE() accordingly.

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/gen_lineinfo.c                | 2 +-
 scripts/gendwarfksyms/die.c           | 2 +-
 scripts/gendwarfksyms/gendwarfksyms.h | 2 +-
 scripts/gendwarfksyms/kabi.c          | 2 +-
 scripts/gendwarfksyms/symbols.c       | 4 ++--
 scripts/gendwarfksyms/types.c         | 2 +-
 scripts/genksyms/genksyms.c           | 2 +-
 scripts/include/hashtable.h           | 8 ++++----
 scripts/kconfig/expr.c                | 2 +-
 scripts/kconfig/internal.h            | 8 ++++----
 scripts/kconfig/symbol.c              | 2 +-
 scripts/kconfig/util.c                | 2 +-
 scripts/mod/modpost.c                 | 2 +-
 13 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/scripts/gen_lineinfo.c b/scripts/gen_lineinfo.c
index 38bacbd11538..653c6772fb52 100644
--- a/scripts/gen_lineinfo.c
+++ b/scripts/gen_lineinfo.c
@@ -146,7 +146,7 @@ static struct file_entry **files;
 static unsigned int num_files;
 static unsigned int files_capacity;
 
-static HASHTABLE_DEFINE(file_hashtable, 1U << 13);
+static HASHTABLE_DEFINE(file_hashtable, 13);
 
 /* Monotonic row counter; see the seq tie-break in compare_entries(). */
 static unsigned int next_seq;
diff --git a/scripts/gendwarfksyms/die.c b/scripts/gendwarfksyms/die.c
index 052f7a3f975a..d475f4a71207 100644
--- a/scripts/gendwarfksyms/die.c
+++ b/scripts/gendwarfksyms/die.c
@@ -9,7 +9,7 @@
 #define DIE_HASH_BITS 16
 
 /* {die->addr, state} -> struct die * */
-static HASHTABLE_DEFINE(die_map, 1 << DIE_HASH_BITS);
+static HASHTABLE_DEFINE(die_map, DIE_HASH_BITS);
 
 static unsigned int map_hits;
 static unsigned int map_misses;
diff --git a/scripts/gendwarfksyms/gendwarfksyms.h b/scripts/gendwarfksyms/gendwarfksyms.h
index 32cec8f7695a..ad6ff6b8a5c3 100644
--- a/scripts/gendwarfksyms/gendwarfksyms.h
+++ b/scripts/gendwarfksyms/gendwarfksyms.h
@@ -208,7 +208,7 @@ void die_map_free(void);
 
 /* A cache for addresses we've already seen. */
 struct cache {
-	HASHTABLE_DECLARE(cache, 1 << CACHE_HASH_BITS);
+	HASHTABLE_DECLARE(cache, CACHE_HASH_BITS);
 };
 
 void cache_set(struct cache *cache, unsigned long key, int value);
diff --git a/scripts/gendwarfksyms/kabi.c b/scripts/gendwarfksyms/kabi.c
index e3c2a3ccf51a..61b68a6d13a5 100644
--- a/scripts/gendwarfksyms/kabi.c
+++ b/scripts/gendwarfksyms/kabi.c
@@ -87,7 +87,7 @@ struct rule {
 };
 
 /* { type, target } -> struct rule */
-static HASHTABLE_DEFINE(rules, 1 << RULE_HASH_BITS);
+static HASHTABLE_DEFINE(rules, RULE_HASH_BITS);
 
 static inline unsigned int rule_values_hash(enum kabi_rule_type type,
 					    const char *target)
diff --git a/scripts/gendwarfksyms/symbols.c b/scripts/gendwarfksyms/symbols.c
index 42cd27c9cec4..1f302c993a84 100644
--- a/scripts/gendwarfksyms/symbols.c
+++ b/scripts/gendwarfksyms/symbols.c
@@ -9,9 +9,9 @@
 #define SYMBOL_HASH_BITS 12
 
 /* struct symbol_addr -> struct symbol */
-static HASHTABLE_DEFINE(symbol_addrs, 1 << SYMBOL_HASH_BITS);
+static HASHTABLE_DEFINE(symbol_addrs, SYMBOL_HASH_BITS);
 /* name -> struct symbol */
-static HASHTABLE_DEFINE(symbol_names, 1 << SYMBOL_HASH_BITS);
+static HASHTABLE_DEFINE(symbol_names, SYMBOL_HASH_BITS);
 
 static inline unsigned int symbol_addr_hash(const struct symbol_addr *addr)
 {
diff --git a/scripts/gendwarfksyms/types.c b/scripts/gendwarfksyms/types.c
index 9c3b053bf061..adf2e82410bb 100644
--- a/scripts/gendwarfksyms/types.c
+++ b/scripts/gendwarfksyms/types.c
@@ -100,7 +100,7 @@ static void type_expansion_append(struct type_expansion *type, const char *s,
  * const char *name -> struct type_expansion *
  */
 #define TYPE_HASH_BITS 12
-static HASHTABLE_DEFINE(type_map, 1 << TYPE_HASH_BITS);
+static HASHTABLE_DEFINE(type_map, TYPE_HASH_BITS);
 
 static int __type_map_get(const char *name, struct type_expansion **res)
 {
diff --git a/scripts/genksyms/genksyms.c b/scripts/genksyms/genksyms.c
index 83e48670c2fc..d1b8f36d63c7 100644
--- a/scripts/genksyms/genksyms.c
+++ b/scripts/genksyms/genksyms.c
@@ -24,7 +24,7 @@
 #include "genksyms.h"
 /*----------------------------------------------------------------------*/
 
-static HASHTABLE_DEFINE(symbol_hashtable, 1U << 12);
+static HASHTABLE_DEFINE(symbol_hashtable, 12);
 static FILE *debugfile;
 
 int cur_line = 1;
diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
index 45abcb12bfce..c529caa83775 100644
--- a/scripts/include/hashtable.h
+++ b/scripts/include/hashtable.h
@@ -7,11 +7,11 @@
 
 #define HASH_SIZE(name) (ARRAY_SIZE(name))
 
-#define HASHTABLE_DECLARE(name, size)		struct hlist_head name[size]
+#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
 
-#define HASHTABLE_DEFINE(name, size)						\
-	HASHTABLE_DECLARE(name, size) =						\
-			{ [0 ... ((size) - 1)] = HLIST_HEAD_INIT }
+#define HASHTABLE_DEFINE(name, bits)						\
+	HASHTABLE_DECLARE(name, bits) =						\
+			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
 
 #define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
 
diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 2b91d16bf14f..27278830de98 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -16,7 +16,7 @@
 
 #define DEBUG_EXPR	0
 
-HASHTABLE_DEFINE(expr_hashtable, EXPR_HASHSIZE);
+HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
 
 static struct expr *expr_eliminate_yn(struct expr *e);
 
diff --git a/scripts/kconfig/internal.h b/scripts/kconfig/internal.h
index d0ffce2dfbba..dc571d54c18e 100644
--- a/scripts/kconfig/internal.h
+++ b/scripts/kconfig/internal.h
@@ -4,16 +4,16 @@
 
 #include <hashtable.h>
 
-#define SYMBOL_HASHSIZE		(1U << 14)
+#define SYMBOL_HASH_BITS	(14)
 
-extern HASHTABLE_DECLARE(sym_hashtable, SYMBOL_HASHSIZE);
+extern HASHTABLE_DECLARE(sym_hashtable, SYMBOL_HASH_BITS);
 
 #define for_all_symbols(sym) \
 	hash_for_each(sym_hashtable, sym, node)
 
-#define EXPR_HASHSIZE		(1U << 14)
+#define EXPR_HASH_BITS		(14)
 
-extern HASHTABLE_DECLARE(expr_hashtable, EXPR_HASHSIZE);
+extern HASHTABLE_DECLARE(expr_hashtable, EXPR_HASH_BITS);
 
 void expr_invalidate_all(void);
 
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 27138252c667..87b88b6feeaa 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
 	return !list_empty(&sym->choice_link);
 }
 
-HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASHSIZE);
+HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
 
 struct symbol *sym_lookup(const char *name, int flags)
 {
diff --git a/scripts/kconfig/util.c b/scripts/kconfig/util.c
index 0809aa061b6a..80969620d24b 100644
--- a/scripts/kconfig/util.c
+++ b/scripts/kconfig/util.c
@@ -14,7 +14,7 @@
 #include "lkc.h"
 
 /* hash table of all parsed Kconfig files */
-static HASHTABLE_DEFINE(file_hashtable, 1U << 11);
+static HASHTABLE_DEFINE(file_hashtable, 11);
 
 struct file {
 	struct hlist_node node;
diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
index 811a45b6e627..350df4c00ef8 100644
--- a/scripts/mod/modpost.c
+++ b/scripts/mod/modpost.c
@@ -235,7 +235,7 @@ struct symbol {
 	char name[];
 };
 
-static HASHTABLE_DEFINE(symbol_hashtable, 1U << 10);
+static HASHTABLE_DEFINE(symbol_hashtable, 10);
 
 /**
  * Allocate a new symbols for use in the hash of exported symbols or

-- 
2.56.1

