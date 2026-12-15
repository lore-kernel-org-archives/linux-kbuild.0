Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376592;
	b=4pSnAC+DN5cXoBrpbOkcbaFecIeP5q9n/TvBdl/R6o1Ugh98DrflazzxuZVGffckXvpx
	 nNc+R2tnVOLB5C1Mq3MQvpEApTrZSeF4jUkmFIriEWrLhpC4CNTcGaA1rLMsm15VRzsnx
	 bpUOsDdqbRSBruWoNsoQiZM5bt5u55PmnTXfOI68u1CozImsw87vvJGObRP3PYg+DOPED
	 Cko27GAL9jYqhHO1uN4UY+aYjpM9mX5fQmQ34RKbQC3foz0dFzThDHXEadxNz0CQrmbbs
	 +Xc8CtAS3qcWBQpj9FH34svabNJESq/MqxUBbrq45XDk78GWDuNyNr1arD1MrnPhIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
	b=3IUP4b9JB1DVifzm81cWamy+60VQkZc9LMNHJsQunSnrzMmXzk8MmBJQmOglk2CWn2wL
	 1s9MeASdz5w0x4v9lnRgR0ozsPvklkYGxMGhXjg9OPnIqyy21QBvn0dqvsNqgOh+Zktog
	 PhvNLl0jHrwmjAZY0duv7VkRUYSIMuEPuMLQ6FmHmuK0DVUEO9PA83ls/LSkCMRUBltDG
	 lBiq8DMT6W6ZM0RwjLdhLMm3HhZTySGtizWA1I5yh6raG08aIc7GuqpeXjPQI/sOvcoBr
	 DPCL+u9MyQradc7hfqMK4ki5HUw+AJtai4x+kodgw+T7ReJXeYHA30mDkWsoLgGYDMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb2q3v+C;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7CC606A687
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 23:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7CC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb2q3v+C
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f07a960666so10243955ad.1
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 15:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376591; x=1797981391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=jb2q3v+C6ZZF5mnfIhf4Tu6rUWc61akJW/xPuIeR3teFDNBxOTs9+cDkLJD3M6XGU5
         gqcyrPn5HG0EdILy2MiXbPdBN3wToj54an4gY5p/vkwPfDxt0yJ5Ta/noHFGv5hZpX57
         JTWVSOpyljZnu8NSZ3yjdbuVHABLYlwl6neexFZR/2FT5E5CWy6p5XAGRf32PloObOpS
         DIRUPAcBt9aQXQGC1FTGBOrt8XfUs47dESz2R95uX/3LKDdwyTjmZ3ey9uLuGdqzBMyE
         ZajBaKf2xv2jjYb/O+SR18QJwTPPPnoJvvMLNjHrGikpG6SO7t6XNLnoKrtNRyzQzvYw
         BSDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376591; x=1797981391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=HsheE0ZfObztlojvJqn2lQig1kDVsTzOWsrOLRkZTcNIv8Q8bvrYajA1M4YtzpUBOf
         zCTAMeLVbL1myIMsWBnXjY6Fdw9cl46xLZL/7ca7IIjMhvKqyFzQmCFLlF4XuhOOngEb
         h1laSKdYYK59f50KroHr3ZoGDjYafMvSqlkP7ryAWgJyQhmH/EksjX3F8rbod27tMU4b
         /6bh+4Q3WorR4j7XyDsFsycEcBWLAgOnp4826S6+a19iOUMUfZW1p5QvSDIBXsAjfKOi
         smMz/CnpkZE8Id9AOp1D9jT62hHQBzo2NyHbr3H3+jm0gBi0rhMl0joN4/1WUF0AnbuS
         PC6A==
X-Forwarded-Encrypted: i=1; AL+hErFUsOhB/5fH5isFiybwDptLGA/t+iH7h4argTivTATUm9b8ekv0cwokMPhF2bFt0uSjeUtbzLlfcT/JV5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQxenW5q/z+kBa8EfznejTjUtwLm6ZF7h5yrB75YfRWYD/DF/h
	tO7BH8QgTPNCAuV9YRF2UVdUACibfNmqf/Vkfzw5FBRCIFtFrimnNuhUG3+Pi8+yu0Tp1g==
X-Gm-Gg: AZFdTZe+453vmTw9H3/1YFVFZ1Aa7EsknK+cjpYBzhx6VG5p13RLrtd/mm8VW+cDtxN
	LV0lOCK855dHkf4Zb6qG+3BQ7s2Jg5Y5SmScENQZAvppdz0EW4eT4Ah6BBMS4x69HT3sR9sy1+w
	kyRlVn6GJSsE5JDPmO77UEwmI2RJuFmq5wiTq+tEGcQjGU7Au47jtRPgYy+xQoHeb/mT6iqz0Ly
	IurYFcESfyRZ1fg7CAWM4jda0C05AZ2GANDZuqNAk9YBBGPCSmrEd1peU4N+1dUhNC7vk+xW7Pl
	OtnQ4YNOUuqtj7sWy/RdUzMyZ5fT2cAnUhaM5lhc+vKYgnzNUFTz0zAMVGByQgCFZh+hfms0jRR
	qyCAkxf07/H++QwHXGSylklb3x/LPCditSvHAHbdMrMWVUVC6BYTIV1FRW6sz12rzP8rgNL8t8L
	qrIyUmZyxZNrxpP5R5AFJrEmki98l0UpNYia149S+RfkOLUbhzdpMjeGl+5edaB28CQVy4jchf6
	BxpNnZCwfDFvSuqzLdIGGa+CLf3UZVe5nt7MLpWkXgdax0ijKSNnMB+BC7LmtjvBs1v+hbenA3k
	zmqR4L86qT/xninbZuTWLZ9cbL5Rn4q7mjWEJ8X1VSsUwmhTPuLinWAG9lGNddgyR1iBCw3ARza
	Q56/hKg7YBzlW+rvfF6qqO9z1D0e2hjGcn6HHkzaPFGyWRGhEbF1iQXwbuNiKWKHq2y+P45SMhh
	jh
X-Received: by 2002:a17:903:41c5:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f521264f9dmr5062915ad.39.1797376590956;
        Tue, 15 Dec 2026 15:16:30 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:30 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Tue, 15 Dec 2026 23:16:14 +0000
Message-ID: <20261215231615.11165-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
References: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

set_randconfig_seed() parses KCONFIG_SEED with signed strtol(). On 32-bit
hosts where long is 32 bits, valid unsigned 32-bit seeds in
[0x80000000, 0xFFFFFFFF] exceed LONG_MAX (0x7FFFFFFF), so strtol() clamps
them to 0x7FFFFFFF. Since randconfig itself prints seeds via
"KCONFIG_SEED=0x%X\n", roughly half of all generated seeds fail to replay
accurately on 32-bit hosts.

Switch to strtoull() so the full 32-bit unsigned seed range parses
identically across 32-bit and 64-bit hosts.

Fixes: 0d8024c6ebad ("kconfig: allow specifying the seed for randconfig")
Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
Tested-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Julian Braha <julianbraha@gmail.com>
---
 scripts/kconfig/conf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 31c6fd25e6ec..11cf158c8b4e 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -94,7 +94,7 @@ static void set_randconfig_seed(void)
 	if (env && *env) {
 		char *endp;
 
-		seed = strtol(env, &endp, 0);
+		seed = strtoull(env, &endp, 0);
 		if (*endp == '\0')
 			seed_set = true;
 	}
-- 
2.53.0

