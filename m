Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328622;
	b=KpI+tJEBpd9XfPOrL9p7+8sGVntFxfhQg+oV+WIO+/rFA6G336OQLmorFbJDBLlDQkgs
	 gZZAWQnpfqAgi52hBQSYo/uYs5HIJmyx7FBd0RGxls6TGpsli1LefkTOe2uRmlBE2zDwu
	 So3HfdgGaqSRtryCLR1GpJWeMrTJAkjrL7aecORJEVnFYigoRnUtttGYQEaZAzX1xvFhZ
	 UZNNx2CWgIXuoi6zEudnUBiqwtxv1jXlrOx5roIMEo94Usw5lPJ1YBABpzSg8ODxsl21u
	 wQQxUnDNNJeQFT5OEoPYMTUWiuVwUUzoRTApdK67DIkx0u6Q02DAi6iX/dmZYxiLMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
	b=Nb2xItnTrkJXRJR34bbeg+l6aORHzyKCLFNeYr9Q4i2QlJlrZMLzXmZV+VfgFJAB20ZC
	 5fBxzDspSY/E5TCe55s8mJRX72nnFdWN3zjsNv8/IycBDC4INCnalJdjC8k0e28o4rQpF
	 ZKc+8O2BmY4BajmVx4Ix7040UETAid+f0iLGj5oFgRx5dO43//z/qQjbOiYyuDZg68Z3A
	 YooeuLGAyEm4jGrWUDRQyGVQcJH9g66c9WOSeNFlAXR09JMbQKVehbhk/xNrKcaJDyBc+
	 gaqTwXQZAXZqDf0beAsv3791n31x1Tjjgo3M/wKvKfkrI2vFBmFB47sptUThs8qg4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD8F606A684
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD8F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0u7y5zr
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso3781681fa.1
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328619; x=1797933419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=d0u7y5zrMwXFWsUJiH4Mwbmwgi43gfvaVIwCiufk728xsle9/95WUEMb/+3ai/PNo+
         Zi6XyqaIyM37rRcTaTOUI6O6HOufYm3SCJMibP9gPEJVbIJsK8kFZeKaZsZDobn5UqyZ
         mU73Dy31WGPZBAdFWmfHH9PnOmlqVsXbZ7WB0JgYkIZCMzh5YnDgZp4iN0YiV2PhWXp+
         0Deg70YLOEYLv9SMWaJ91EznnkyZO9lHTEFzc+fhOyYOnMoA649HIuCV7kUQgB+xIy9M
         MnTCfdcUF6HuFvbTkfQYSzoMWKLxNip1zAncwj0R1EShdSjwM6TUsIsbgq5cuanUEXa7
         c3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328619; x=1797933419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpyKHk3zy7fkvImwcTop2S7F5STHJX0Sw9+kIGh6JvQ=;
        b=mgoVXdUebiYg2AqUtGErAHbkai4qyBplXvyZ06WTUpAn0rwYvSWYilNLjZYGuCa2kc
         9tAiJADx6AqtS0eNxSogAXrHAXr+XX/azeUKNoFHuuZD/BEzJFtR8kBd5gmD1LfqjSvU
         A1dxynOHLV/YJO1/Q1VEwevujkWxGWjyqZSHXs9FS8f0L6COc0R8HLWXO0RpSbbVanNF
         xaBzFiZxHZ/GAS1vskV/xaydJSZv5Jxht7KLJzfHhiQ/A/fJp3865r2Fbh2OUHCY+Hej
         cu+l0vZ3KQz5Ru7FJ7xoh9nOCo2wHEw6tA1bCy4no/J2pEL6X78p26V+ZAtJWx5FrlyZ
         K6Tg==
X-Forwarded-Encrypted: i=1; AL+hErET9k8W9m4fUbF+i85QSfe9yIKkPHMAFjJ6jykRinW1JFEGrWqL5/KhoHP8v+iUBcCcc1lwmG11zbUppGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZy/CbfArvegrru5LbqouEaBgUNJREJ79JJ2FqUW9nrkIR5LFF
	xToesENbV031c5pqsunrAA9GscDOenTowd6xFeKj/kHBt/8XZNNFDPeH4iJHhRGK
X-Gm-Gg: AZFdTZfeG1qdUtV1NBKMBOdVjlU7twpAJIw8a1GP97Z39CU/11rKFzgF31TX8Iz9tKC
	Rv1CAYOC3ZEYD2TRAp2kLOJLaOeahNUxp8DAman4bsLEJTzrlILzGYPUgMrgbBgCQYUH/XNbZrR
	AFBSwsV88hPMY5YX+D0r4nZaTkSclBhYgitV4tU7LhdeqZsHgpDVAe1niJmc4r0tZLUPYiTcglL
	w5B9QFO/qBt/PgDrATHJtzI1gUABjrqJ5HT+Kiy6pfgv5r0K1mN6ATxCrqXU+FKasLk/f4pzy53
	2ej9adY6Wav8j+YXZWeRaGFdLUt67W/mLsfGIalcM2yWd2hv2NxeLC/Eg7QmdgyI6aTDK+PEC+5
	VTVSPnGcnM6shmJ05pAhewUFvPS/uSLwJMyhNa8IrHgM+GvY9RHEJrmTZWb/t7biXPJd+d6AuY1
	PTyKu1xKyr29BatyS68Q+6lbFDXhcZ+2wgrDYZwYvaSNb0p12CjM0+tBKd932WgsMGsV/pMdjps
	t5Z7OQFl6YBw+eTrZhFI2AqXnFklbi9e0jF102W0bVmzOu14BzWBubiAMSZCQCN+ESBhPh4EkuT
	67BKWZrewXKuenLhLSmw8CqTb9AsxO4S7DFI+DrsZKSP5MgvfoUuoUo3ANdWFte/PA==
X-Received: by 2002:a05:600c:628e:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd8b92dce2mr40367465e9.16.1797328608021;
        Tue, 15 Dec 2026 01:56:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm69113615e9.7.2026.12.15.01.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:47 -0800 (PST)
Date: Tue, 15 Dec 2026 09:56:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Sasha Levin <sashal@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 linux-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kbuild@vger.kernel.org, torvalds@linux-foundation.org, ljs@kernel.org
Subject: Re: [PATCH v2 2/3] scripts: use the high hash bits to select host
 hash table buckets
Message-ID: <20261215095646.171df36d@pumpkin>
In-Reply-To: <20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
References: <20261215-b4-hashtable-fix-v2-0-36e49820a90e@gmail.com>
	<20261215-b4-hashtable-fix-v2-2-36e49820a90e@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 02:37:13 +0000
Julian Braha <julianbraha@gmail.com> wrote:

> As Linus noted when reporting the 'make oldconfig' performance issue,
> when the kernel's internal hash table implementation was copied over for
> Kconfig to use, it also passed '(key) % HASH_SIZE(table)' to hash_head()
> causing it to use the low hash bits to select the bucket.
> 
> To keep the hash table interface simplified (since all of the host hash
> tables have constant sizes), let's keep track of the size within the
> implementation. To do this efficiently, we make the hash table a union and
> track the hash table size in the array length of its 'hash_bits' field.
> 
> Add HASHTABLE_DEFINE_EXTERN() so Kconfig can define its two tables
> with the same types as their extern declarations.
> 
> With this change, the longest bucket chain is shortened from an average of
> 631 entries to 35, and the number of occupied buckets also increases from
> an average of 6,316 to 16,382 out of 16,384. Benchmarks used across 100
> runs of 'make oldconfig' on x86-64.
> 
> Reported-by: Linus Torvalds <torvalds@linux-foundation.org>
> Closes: https://lore.kernel.org/all/CAHk-=wi_GuySe0L-uCAM2+nScCLYGBp5BLi6UUPR1gALmNM_3w@mail.gmail.com/
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Acked-by: Linus Torvalds <torvalds@linux-foundation.org>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  scripts/include/hashtable.h | 29 +++++++++++++++++------------
>  scripts/kconfig/expr.c      |  2 +-
>  scripts/kconfig/symbol.c    |  2 +-
>  3 files changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/scripts/include/hashtable.h b/scripts/include/hashtable.h
> index c529caa83775..78d63eb96fc4 100644
> --- a/scripts/include/hashtable.h
> +++ b/scripts/include/hashtable.h
> @@ -5,15 +5,23 @@
>  #include "array_size.h"
>  #include "list.h"
>  
> -#define HASH_SIZE(name) (ARRAY_SIZE(name))
> +#define HASHTABLE_DECLARE(name, bits)			\
> +	union {						\
> +		struct hlist_head hlist[1 << (bits)];	\
> +		char hash_bits[bits];			\
> +	} name
>  
> -#define HASHTABLE_DECLARE(name, bits)		struct hlist_head name[1 << (bits)]
> +#define HASHTABLE_DEFINE(name, bits) \
> +	HASHTABLE_DECLARE(name, bits) = { { [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT } }

I'd use the designated initialiser { .hlist = {
You can also use HASH_SIZE() here (as in HASHTABLE_DEFINE_EXTERN below).
That also means you can have a common:
#define HLIST_INIT(name) { .hlist = { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

>  
> -#define HASHTABLE_DEFINE(name, bits)						\
> -	HASHTABLE_DECLARE(name, bits) =						\
> -			{ [0 ... ((1 << (bits)) - 1)] = HLIST_HEAD_INIT }
> +/* Define a table already declared extern with HASHTABLE_DECLARE() */
> +#define HASHTABLE_DEFINE_EXTERN(name) \
> +	typeof(name) name = { { [0 ... HASH_SIZE(name) - 1] = HLIST_HEAD_INIT } }

That is badly named, it doesn't define an 'extern' of anything.

David

>  
> -#define hash_head(table, key)		(&(table)[(key) % HASH_SIZE(table)])
> +#define HASH_BITS(name) (sizeof((name).hash_bits))
> +#define HASH_SIZE(name) ARRAY_SIZE((name).hlist)
> +
> +#define hash_head(table, key)	(&(table).hlist[(unsigned)(key) >> (32-HASH_BITS(table))])
>  
>  static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  {
> @@ -26,11 +34,8 @@ static inline void __hash_init(struct hlist_head *ht, unsigned int sz)
>  /**
>   * hash_init - initialize a hash table
>   * @table: hashtable to be initialized
> - *
> - * This has to be a macro since HASH_SIZE() will not work on pointers since
> - * it calculates the size during preprocessing.
>   */
> -#define hash_init(table) __hash_init(table, HASH_SIZE(table))
> +#define hash_init(table) __hash_init((table).hlist, HASH_SIZE(table))
>  
>  /**
>   * hash_add - add an object to a hashtable
> @@ -58,7 +63,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each(table, obj, member)				\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry(obj, &table[_bkt], member)
> +		hlist_for_each_entry(obj, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_safe - iterate over a hashtable safe against removal of
> @@ -70,7 +75,7 @@ static inline void hash_del(struct hlist_node *node)
>   */
>  #define hash_for_each_safe(table, obj, tmp, member)			\
>  	for (int _bkt = 0; _bkt < HASH_SIZE(table); _bkt++)		\
> -		hlist_for_each_entry_safe(obj, tmp, &table[_bkt], member)
> +		hlist_for_each_entry_safe(obj, tmp, &(table).hlist[_bkt], member)
>  
>  /**
>   * hash_for_each_possible - iterate over all possible objects hashing to the
> diff --git a/scripts/kconfig/expr.c b/scripts/kconfig/expr.c
> index 27278830de98..26b0a64b5cb5 100644
> --- a/scripts/kconfig/expr.c
> +++ b/scripts/kconfig/expr.c
> @@ -16,7 +16,7 @@
>  
>  #define DEBUG_EXPR	0
>  
> -HASHTABLE_DEFINE(expr_hashtable, EXPR_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(expr_hashtable);
>  
>  static struct expr *expr_eliminate_yn(struct expr *e);
>  
> diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
> index 87b88b6feeaa..c20cd000c273 100644
> --- a/scripts/kconfig/symbol.c
> +++ b/scripts/kconfig/symbol.c
> @@ -971,7 +971,7 @@ bool sym_is_choice_value(const struct symbol *sym)
>  	return !list_empty(&sym->choice_link);
>  }
>  
> -HASHTABLE_DEFINE(sym_hashtable, SYMBOL_HASH_BITS);
> +HASHTABLE_DEFINE_EXTERN(sym_hashtable);
>  
>  struct symbol *sym_lookup(const char *name, int flags)
>  {
> 

