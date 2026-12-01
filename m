Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106431;
	b=R2vakT/tLiL3m99DrubS5/TnRM/J7XXWZxOItotgPKlvFk698wLrXJh4fNSyBgZHbdBR
	 ZjW1T9F65eufVye6cNKha5eu98j2Q0AlO6zhD6/VInPs1Ot5dn/rfnIQUvvmAv0PaXoQZ
	 b4Afpzas2+DI+eJCL6Kk0jenmog6iqEyQjzfngPOCRc0x4BF7PMG9msE3eJgWP8KLpgpT
	 omhHsvUeVgR165BkjXKn6ZM7lZbU7jOuYSH/AKxTdN17WDjXzdH1Hr2aEHbhtqgEUCru2
	 dATpOGCQerPq5AT8NNftOnryyZjtIhNpbWDxFaks35h/FzuFPstHbEcsumXRUp2yo+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
	b=1vfZ6NpGd8QErO/w9HFXes56ra3kPao7XqO3eOxJtNTexzNT8QrjpCOf21tjxxKFvSGs
	 gVtAniee0MzcZTyGljpEcfobOfcBM6sY5JtchdeKU/YxSA+BXTvZLZ1e/Ibj876dJAU5p
	 EXYmVtbzg9I1ik2gYQdUe2HIHBO/6uo77Khuqk8tjfUmMbBVj/NQbzks5ZNfgoh2tWUt7
	 Ir7UxiQgsgKsZDlux9yEIHuxNi4m5y9klaeGY36YK0A1HKPnJcNi0Pxxiss9CiWy0Ofva
	 gFYV32lUOk/zHb3yJPyBXmdOjh8a5XG7qBM5MXOACJJZv1CmHKtRrmHqaXyqSm9bQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVK2dGd1;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FED6606A31A
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 06:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FED6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVK2dGd1
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b904d10882so4697583b3a.0
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 22:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106431; x=1796711231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
        b=nVK2dGd1ci9dSFd62NdLn0ZCbepyJnA07TXqnjsAKrT9Wx4WygBSYpkX+Oo2AWeX6x
         No70N9zzwUeZEh/1xuUANS4GvEbv4LSyxK1jwwZJm4UrPyCXOyOIjGOKsZxQ19fulCPY
         BZVS4nGbZDYAu+prFjeMLy+3vldsOkokf1ff6Mdq90Uw7MyUWALlJytfbMdf9J7FVIHP
         R89/2BjJoROJWzgCF+1Ph/j+ynlD842odVcIKsaePqsbWBExVHn+QriUnrLmN5Rqx8A5
         2ISQuM5zRPVfovjxgguxTu8k+X0cM09qu+imYkMF+0dXatiZjmN1VYnpGKbJ5f+blOsY
         248Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106431; x=1796711231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQjMvLb8nofHWHDEUXYbiwHDDbsMxUPpMnYdY9j/348=;
        b=CyssxESQuDszZGlDwTadLcXmLmKqSS3C2B4UDJBMLc7guInsBUWY+yXUQHZW6sNptm
         i7baCRZg1jFZB9XWeopKW/1Mt2SHmY1ywj93gsMrb2fKPFDf9ECvSC/O8du1Bmln+2uT
         aeJ62Z9+azv9fNyc2mlS650aHme7Q9y5N3N1VdYyeG9uXXWwYreRLpBNCQInUo76SKCM
         x+lDWyXkkIE/+oEVP/WbHY8bs7XOYKc9FFN0BA5ANa5uUqwP9j+WGy9yeKRfbQD6pyGI
         IRk+o9MPff6GjfzoOPfd1WHbI10tsVe83IPZRSORbSctCDbuac70Nx4ugw/6VRjanLdx
         NLAg==
X-Forwarded-Encrypted: i=1; AL+hErEjOoLsZ/+4Warq/tgCeqaV9WajgJe1oZaxGQAHP5qTwgFJ99j+un+RopQEuqNrfkNBBanBpa3E6OFq8WU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NDTk1KrMcDrnGjHZlmLfylQEGvo20qspe+klHBlflXh4Ifwsn
	QnECzAYD0hWQOWIuTiFD2LO4pDendcauu1CRnuCaErhOrOspSVeetCTI/YNxY+tIWhYs6g==
X-Gm-Gg: AZFdTZcDcxfg4LKzmJDaJ6DfgUCinefOTirjnC56UVltlzlePNaTRMymQapzrGG3D6K
	u9XAxcYFd0kh0zsk8YzQkDI/6+rR/PpDdSMT1s5byo/6A/1sTqK9o1Pdxgfq+bnR2U/XCaMHHYe
	suoPgQAhfMLGE7nlBKOR77k9jxoZcsljZ7dIEPcGKS+jRjkkTL3E0VeQXHZuoSQMXZOHvqdkRzG
	RdOEhaFaNE982fnQdcq9PsSr2beqDSwC3l/UPiv6mubeahF/d0EqeLDUoa1DAWuIy8Rr1JlEkxS
	ojjl+51fr9xVbtq28gHobbfqAqPlNElsj720Om3Sa9hsamMY1PnTOuV1DYbqWW3ABi1Y9lUQDTh
	GzA2nF/jE3p8vHHV6heaEKkpPEKrZ+KN3ASpDYmU/22e/2MwER0aUIRrnVs+ttswBKDx//4o9XW
	TuGqmtxHOHBye3DqWG79BljwWnFhBqZrQTS7Eiu40eTBmtqp0phwGwSGD7u2YRdp1Ntwqf3v9+O
	mvvaVsqi6NuTX0QtJrn7DUI1kurdGlYm+fzW5OhACDxzhtyXXsRvo2o98P0TaCPJtRsoPBNaiaJ
	VfcXUL5fr+gdBnMV5Oj8nNAZ9hpZFarkBp2CrWFM5qSyOmZSA5wQDF+FTVu9zwoxWwJQPxThIxy
	z05PLNDmj7Jj5Y/6n+vxFA4syV4lhTuweA1/MIDDwb3ef8UtRccJqgIs=
X-Received: by 2002:a05:6a20:6a06:b0:3f8:443c:4ce1 with SMTP id adf61e73a8af0-4014db57950mr42827434637.29.1796106430694;
        Mon, 30 Nov 2026 22:27:10 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm18719736b3a.54.2026.11.30.22.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:27:10 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v2 1/2] kconfig: randconfig: parse KCONFIG_SEED with strtoull()
Date: Tue,  1 Dec 2026 06:22:09 +0000
Message-ID: <20261201062210.88995-2-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
References: <20261201062210.88995-1-singhpriyanshu9838@gmail.com>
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

