Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302241;
	b=uJJt5PGi1aCookXAP6NR0n3FVmRhuiGQsjxpHn7l9WCLI9QHpkCpcBhcc+/+yF8uo8qa
	 xAi4xuqhWB8RhgBWuhTkVhpzTdC3rxPvZrHCAkq5hfzup5yWq3ORxH2sRxc7XOcwKOtaF
	 ufBngMkwSzKRHuF87cJ/2R6ClJXJy0iMQkadSlulfBg33441HVgglSvjX/TdLZ16O1h/a
	 hwzIMw1Dtpsj8l1IYVqKKBg/lxMjeMyGFFKbc8/CDwDMjYMJYXWLV6Mg5kQmD9g9Z2a4K
	 fWqOpnLxjF/HPoCaoZ1+ZpqmmZ30+egbge56DDsUSByeAvkidLNTrMykwU64bufQ+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
	b=cQBNeVJr+tAAR6L/yjUcysQOe017YwOXGWSesx85jpzywhL8gYY5wFNYgbRvpoPSsoT/
	 U5CUwMymQSRncn82cYdB/fhYEoXepRbyQv7b7QfSMJMViNnLWq8s7uMa3okjRF96ccNR4
	 I7Kuh8pjtcB9gxEakmqcebmh4eelHn++CZcHsDAjM9ByG/kQpfLD0/Zz/YI2DEOP9QoUN
	 a0YLAtDvElK9K4te9lGV8zUVblOrCQr0PgET9wr74EShpg4O5LxHviS99JbHX4X6wIgoO
	 Bys6FsPTiMeoNWlwb39NFrUigAdDvy1dx3h08zvm5BP5p4ALWDoj0+oI8RnpXEtLzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7C9606A329
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B7C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhieP4Iz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a32576da88so148658f8f.3
        for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302239; x=1797907039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=uhieP4Izpx6kEwupxB3/p5fXbnMi5zNOrZPNqP4z3B7q6CbRog4VaXaa0vdBVqCWoH
         ZpXSaUZOeXpe/jbiTg4l5utYEVkSIIB5rwFlg+3Yokyp44jx06PdUmbfla4p4Oe5xl3p
         vUKYMP+CQJNUKFc7ctBD76BxIqcwnMxKsEqIk6BLiHQBKaRTen54+U8A8Cz6bWz+ByOR
         z7nGqwToMg45iPLf5E4CSXROzBI0hm6VifmvuPzKiRr3sGfukT+DCqFYw1cGfBQDsvcV
         oS5zmc2fNUFwVhEeTbiTp4AlJT9u6GfzryKcfiGS57ZJ2jg+qmJK0HnNHZVLt5VEP+sv
         opvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302239; x=1797907039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDZ3R7QRSsAvNJL1JUsc9k7fkBayARCy91RCfAErjY4=;
        b=jdzp0U/yRXes0KxlaOBl4gyPssbidmuKcabszQyhnOAtlV2DHeKsbVY3aGy7JoPI/D
         W+wA71GPv88TWVV+gvhoKFAbqHLgAQFuwrahz5VCpUnJ8T2thSJb1txBC2Rp6PxrpKY+
         KSOiPHPFH1l1QlZFA2sZa57S8EftGtDO75umgg6crXA5wzwW69ajpvaR+nCmzO66L0ia
         /auQmYjusL8goEPMliDoWkCJuafwgXHwAOjZFz8B4gm5VMmnOGO/ciSmtienUtl5XtDB
         jWuQTMmQ4NCFeEIgB08kiST0jnGKoz1t/+kG/cVw+gGAtg353dv6uvb/85ryfF3dURSH
         4w2Q==
X-Forwarded-Encrypted: i=1; AL+hErFBFWf1SnpCNPb5e4MW6KbwKmXmnmkb1wUgqvObnjs7PDhUkkcKOFP4ZwWwDT9fDZU5j95KwwtQ3n/alAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tSXh2k9oZtUZIr/yY8jreZibpFRLcYDcPC3T4VBAUH2fco5om
	GUvpUbDyZjlh8ZA4V7BP0Kg5V+D6FLZTiwgpRXNLdmbioMI29zx2wiDn
X-Gm-Gg: AZFdTZf8GUhgKp0tk/4cSCiXj8fMMi2kd4Ce+qZjEplNgfFzlG/5GIfuI22NkkJJGty
	q9UNfRgmINYR4Dx0W9oViN82JQTqbuP35H+7Q5DJca/RZed6NhQ8O1j9OzMEeo39nH8/73i9y5U
	CC2wwv0bmeJLm4X+6XKE0Ah/Fr7/pKAVnTBzJh1j1lUks/zgxvULfjJjS+nLjqOVg5Rkk1yJkOS
	ir7i9gA6rHWP5uBZFGmSx4JC41RJG1z6rkegpXzsrA6y+wBBLS5Ern+8cDUm4wGuOQecWenxfxM
	cVhQ7Ant9dC2TXfo671gVgAGIte2BeuoaGrg6DQjC8oh5hmbPZtBfIIvahosLAdYon9BvRJAoJ+
	p9wjUgDaztfEcNS4Y0kcPSFx4kc23KYPIXES7V3HGHLhTEA7rtR5HKz1hDGlq7crsmSwEi05Xv0
	EZTyPBJbWKi5znQRu9MNwhSC4amFVjjZ1atTfrSZSTaOdUjoF/goax4/oSiD2YLKgSP6po/SJNM
	DvC8Nh/u94cD6YuT+Su8Po3Dkbp1PIbT3wFJ38odmHdaAt9P3ESevx9jZF434yFyvUcjjHA+Nkp
	MPtLxKzQ6B3rLaflHdOH3L7MK5ABHgGUU0Bc4JFjrm+dM68P35AQeSNLFVszAUIlW+DjQGmf1AB
	1xj41z2BRoI6A7A8K
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr139273285e9.29.1797302239474;
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm17394385e9.1.2026.12.14.18.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:37:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Tue, 15 Dec 2026 02:37:13 +0000
Subject: [PATCH v2 2/3] scripts: use the high hash bits to select host hash
 table buckets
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
Message-Id: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
In-Reply-To: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, 
 Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-modules@vger.kernel.org, linux-kbuild@vger.kernel.org, 
 torvalds@linux-foundation.org, ljs@kernel.org, david.laight.linux@gmail.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4976; i=julianbraha@gmail.com;
 h=from:subject:message-id; bh=3ZoBptsI8sYcqyfmhKFp+QoTt4JorV+5x3pAqdRvn6Q=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNkKy++cfiHAbn9JtDFsskZuCJ/t+pm1n7/HrBFTW/FjR
 0r2B4UfHaUsDGJcDLJiiiy/Vlmm/n7tIS5Y4+sMM4eVCWQIAxenAEzkXCHD/+qEgy4GcilbE5J/
 9Re/2inhOWln8qo5z7k50n81ZnOZsTEyXD+QuMwihMmx4TMfgybPnFf3H95UfT21/taWlWV+AjG
 1HAA=
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

As Linus noted when reporting the 'make oldconfig' performance issue,
when the kernel's internal hash table implementation was copied over for
Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
causing it to use the low hash bits to select the bucket.

To keep the hash table interface simplified (since all of the host hash
tables have constant sizes), let's keep track of the size within the
implementation. To do this efficiently, we make the hash table a union and
track the hash table size in the array length of its 'hash_bits' field.

Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
with the same types as their extern declarations.

With this change, the longest bucket chain is shortened from an average of
631 entries to 35, and the number of occupied buckets also increases from
an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
runs of 'make oldconfig' on x86-64.

Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/include/hashtable.h | 29 +++++++++++++++++------------
 scripts/kconfig/expr.c      |  2 +-
 scripts/kconfig/symbol.c    |  2 +-
 3 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
index c529caa83775..78d63eb96fc4 100644
--- a/scripts/include/hashtable.h
+++ b/scripts/include/hashtable.h
@@ -5,15 +5,23 @@
 #include "array_size.h"
 #include "list.h"
 
-#define HASH_SIZE(name) (ARRAY_SIZE(name))
+#define HASHTABLE_DECLARE(name, bits)			\
+	union {						\
+		struct hlist_head hlist[1 << (bits)];	\
+		char hash_bits[bits];			\
+	} name
 
-#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
+#define HASHTABLE_DEFINE(name, bits) \
+	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }
 
-#define HASHTABLE_DEFINE(name, bits)						\
-	HASHTABLE_DECLARE(name, bits) =						\
-			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
+/* Define a table already declared extern with HASHTABLE_DECLARE() */
+#define HASHTABLE_DEFINE_EXTERN(name) \
+	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }
 
-#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
+#define HASH_BITS(name) (sizeof((name).hash_bits))
+#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
+
+#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
 
 static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 {
@@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
 /**
  * hash_init - initialize a hash table
  * @table: hashtable to be initialized
- *
- * This has to be a macro since HASH_SIZE() will not work on pointers since
- * it calculates the size during preprocessing.
  */
-#define hash_init(table) __hash_init(table, HASH_SIZE(table))
+#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
 
 /**
  * hash_add - add an object to a hashtable
@@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each(table, obj, member)				\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry(obj, &table[_bkt], member)
+		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_safe - iterate over a hashtable safe against removal of
@@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
  */
 #define hash_for_each_safe(table, obj, tmp, member)			\
 	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
-		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
+		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
 
 /**
  * hash_for_each_possible - iterate over all possible objects hashing to the
diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
index 27278830de98..26b0a64b5cb5 100644
--- a/scripts/kconfig/expr.c
+++ b/scripts/kconfig/expr.c
@@ -16,7 +16,7 @@
 
 #define DEBUG_EXPR	0
 
-HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(expr_hashtable);
 
 static struct expr *expr_eliminate_yn(struct expr *e);
 
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 87b88b6feeaa..c20cd000c273 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
 	return !list_empty(&sym->choice_link);
 }
 
-HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
+HASHTABLE_DEFINE_EXTERN(sym_hashtable);
 
 struct symbol *sym_lookup(const char *name, int flags)
 {

-- 
2.56.1

