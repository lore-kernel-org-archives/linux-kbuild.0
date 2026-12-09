Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800989;
	b=5sK/pal0usziIBNQQfEAjSUDzohtvmGccH0eD6Blz8i1+Q9+iSNEXMcZJLOvkUpACYgc
	 Iw/dMo/xfKn+g8vbpNnYAUGdDCmZRBmksbrUer4JA9sCdjACN3VeNYNdDuhYwsgsAGYwf
	 yhhotRe7I6FJNZFXJfHeW6efq8YcIUqM/L122/sNjeSigXf+lkjGk275CsSQsse/+NGCn
	 1R6ZAGe8FaLw+oumixYuwQ8jVFwNJDK0T3/2oJoyQGW8G7+iV1N50MLgjXlwWDEio8FwF
	 E00yCQmxgU8NNdbDNf/I9gDFHRjfEIJbdJcLIOsJl0Kwgje1Xr7XdpZZoFmjv2YColA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
	b=m7kn2he4zHdf2XJr1R81sH39naFCNbsWr7NLJt4uL3fPVpPLowxMuJREn9nqnI/A5HC+
	 8qKCUUp/SJvbP22hpY+/fwyRYM3fre0GUbmBdW7FPjfsWKNCr5wGECZEfJEkwSk6G8QXC
	 6OBr4Llbj7up6N5Ck9nS/BThC8IeK8H3lYQD7VkS/VOexcgAeiw5vYoCGFowpolwzoOqK
	 il4DNCaQOwywWBVNCFaD9e3oPlx7eTL8zbLVHVdT43vDp0nfg3i3AHc9WHoNFEGhNQCOg
	 S2T92Yu1BEW+SY2IWZotEw5YadoZ9JgcchzDS7gWijkX/J1PpcTgyun3gvU5JK596UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX0le8K;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76E7606A33B
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 07:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76E7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjX0le8K
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce16016c6faso333548a12.0
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 23:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800988; x=1797405788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=BjX0le8KAdhT97VwisQk73RarH8Wh6zaQPIaGmA9zI+Q0l2PnHkSmPEKqxES986vu+
         s+t+lUzKenqF8FUvgRPo4hevM4Xq01/rfBALKzlCR+b+4kB7EwDtolZNx+tLuxN7lWBN
         GzEqZTR2mKTGG+3dsxzK3LZOlBU8R2HhZeZsR3y9Dyw8B/L+65/Co0tKnK63jO4HqPWa
         Dci7xsWcdm/X26LTMHjvf4XqLm1MM/Y9q72gQFFUitgcOcpgqo279Da9V22q63suPUS8
         vHefPCHNAEk0F3mcaQNZ0nRY8//3OB2WRIISKE4uiDNiJ3hnp3qhIZAUlfz8Zc2rQ5B+
         q2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800988; x=1797405788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LnVLy1ty7qkwz451uZBik/uMPg+GD2TwcDndStk9no=;
        b=2XWk7N7oKxUl/b7d97v3xKoTrzkwTgwXl1TJ9oAuf80blatHDaLrzCb/R+gq+NRlEg
         oK0rwCPG8G7YUa7bYtJsa0ti6S++pwbCLMv1lZPmZXKUWRenBEb7F7MKjKgKUS/NdMSG
         omvCfAoni9RcBXDjgWTe4VqcgH+DElJwpK9RPWVkzhs3T2wFczHg72eQ/TbdohCIEAVd
         voIEYLiQNOGetPkOcScOdyRDSIg+Mme4aj2KKLcfGnONb1+3VToVytwiSyqAGgBJPFTz
         YZ/9rnTME4rBb71q8S9Kv1TPU5p2lHC73Yfr2q52X6gRx7gW/tPoW03V5+mSRMKupOZ9
         Hf9g==
X-Forwarded-Encrypted: i=1; AL+hErH1jrs0il75C83sHL2ppYpL+wk7uls9HEH92sr/KhWGiF1WvUQme7gFlwOntTRovONNfAIL9s80APzICXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JW4x79XbOgE1Y1cIPaODp6F/CaRNRjVMlb57djHyjWj/VB9Z3
	k83L6lWemXBZgsCVS7Soym+VJaHxjfZdQKcDTYMMRC7YkLZmneUshZKY
X-Gm-Gg: AZFdTZdEykLzm58LtiT8oIHFCDG866+ef23fo0FED3XJjIJRn/QS6yhUxxHRNsSGWKM
	dkMpHbinVqfgFNLh9zXd+LgQns7FgdwOam04dqM5CNP/6fGf4W5vTtAbRgWGhhi1OCJAXRrpWMK
	Iyg4foZiRgvWaxiCuYsMc+UCgGhXXGXDY0nHbx1cNlefUAnYy736Wt3wt3ZEkVqyY4p6I8/eb/p
	aaKZ4RTWLq9jR+cpDCo5cOZ6HTxrVaityNL9CprQq7X2Popbib1tBkS0+elCM0U/qfe01gYn9Gx
	gA1AMGcyffX+t25ECtPLiZy8LynZpZbZeiSfCrs5DHksc5a++16ga4SFSgVOu52HLt/caetDvR4
	OBXb2ZiWeoq8Ic3PaHxaNhE8D7s8oViC/vtfzQkzauyw77fH8BwZ1aUS8NYEo3uvELcBWtYWaH0
	w/P+Aq64m2ZANw6X4qoYH23mkxJ5PTo50//crJfPl2KNiIBD7gWjGr2QD5PtzeVA+UPXx5RsOvM
	7izz/qQddr2u5JW+hgU3ErVpmqr6Dr2gqUIHzChv34cUN9IYJ3E6d3bIobTHUmJ+OhxhcL29JVB
	5b2rs5aFZ7UTUGkLpjIhdtaB2phnoTdFlpkxgUbpnpphtXsSMPzCPCeMpqQiDQxQnLiEKAblCuz
	pOeRUR/omt8b31pqx7VHmvhbPqnIMsC1wx+4=
X-Received: by 2002:a05:6a20:2585:b0:414:98ed:1100 with SMTP id adf61e73a8af0-41c5c0c806fmr2242263637.57.1796800987995;
        Tue, 08 Dec 2026 23:23:07 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.190])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm877118a12.25.2026.12.08.23.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:23:07 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v3 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Wed,  9 Dec 2026 07:22:50 +0000
Message-ID: <20261209072251.349171-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
References: <20261209072251.349171-1-singhpriyanshu9838@gmail.com>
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

