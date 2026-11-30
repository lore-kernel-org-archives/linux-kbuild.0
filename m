Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025181;
	b=BeLmnDfSLUsgMgWiA5GH1flc97x4Yz6oghK76fH3uCt6AEp5H9n6i/M9liareQlAnQ6g
	 QcgXWWNz1TZEs3YbuscGQVKvHg6LMsO4n+i8rZKZVk5AA4Vf6eZhKOL0roPQesP8xezdW
	 J8IT9WjXHUrNYbbFZXEFJ8ZSZ+1eXFrHF6HsLSiNxp9JUjIaIPo29AO5CqUYE9UxKXLNo
	 l30tdQHcOMCjU6b6qgXwHSLeYPlMwk5Yj5GT6Ui1hdiQewFohCfyBsmJxeEfiMPHCj53o
	 8MBBuoXY8s5rafxo1Yu68mM5YXWDgCOnDtmwS1Ckx2HyqGQVIgj7LgcjwB7Xwao7ovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kcMzilirh+r6uWMO21oCnUXHhtSu/YTi1er0e3ErLsw=;
	b=FXxLfaecJCKBAQTDXYNb7CSIfIEeHHaPxYoH+NlX9sBQZIQhGJD05C48s8Q6l3xjc3RE
	 xxlu4w026UH4HKxQ+sKBulULKljJkDwXpjGP/obNU5CS9I41tnLem/x5i+J0zEw44/RCZ
	 9HEcjnC+2NHIP9Dz+QvEje2VRSNO1Y8xm8DtIdycQWmtJXmakMtlzp+UOfOzscjTmOOWv
	 lzJHIikdwjd0aRIXnI1CzHUJTIYRWcFRD8FRa6QJgxSXX4dLGCEE6KiVG4mehiHpyeem2
	 YIdvdoXjSXm+3RpIVIRh2zDB1OOnonGSTzgHZXioU+N3e22JdxE954zUqnbVRlKC2RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pr8Pss4H;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139C3606A320
	for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pr8Pss4H
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so7045109a91.2
        for <linux-kbuild@vger.kernel.org>; Sun, 29 Nov 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025180; x=1796629980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcMzilirh+r6uWMO21oCnUXHhtSu/YTi1er0e3ErLsw=;
        b=pr8Pss4Hh/KBl/RA3DVLMLFi9z8Z+l6wQJIbzA5ysyJd5zzpQdhGl3+E9O7fevSsI+
         psOnwuZKKJEatGtqdiG65JXMu++gFJugvAMJ4taVe57vV7aEKOTEQyD534ej0u/MP9Zi
         OLLafDIoqeVt9/6ZQPHgLuxyaShg+3ZYZqI4S/FnegjoDBUGYCheqQAQrS52Kj0RcL1j
         gE7hG3N56O85ebnzdy7emOtOJ9Yuq5g49jbyAopi3LrJ/Z94MPU9jmP1C3XpAapclrRO
         sLN66mS31tnXtxCcyqywqRoQh8IXBO5EVom5HqlqcxTkScBqTYKVSIVIw1htwPt9QANI
         ZUGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025180; x=1796629980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcMzilirh+r6uWMO21oCnUXHhtSu/YTi1er0e3ErLsw=;
        b=GMqQBl7fA91/gSRsLiyn4ezJW1zRGp0y+7B6JoClFoJ1uro5C3ld+sdNP+haIlLkJF
         pqODAjOc9472Gqb67vJp/ehOMgsBQEhZJsUxtzOu20AYBNzDRs321rBKlMvKGZdrYCKo
         JmIJWaVuqayGnsBg6cnTHSJftsDYQ/bcZO1J4Yld+2maNDvBhwDb0cVnIlk3wWsWPO8k
         sQ3Mbpc9Cpu/EayaXb3R4ewy8+7lT2cHhI1GkkILD5sHNgRk50zPkrZGGhG2IEfl6FFl
         7AvWwnI0hafylyTobMC14+7ZqMXELU11iMuRsVAsVY6/coOhh/iR32pEH+bn4r6QXdFT
         qnUg==
X-Gm-Message-State: APuU4Z90P5yCufV4vx9anYdbhYSz8ke2zxjySwV0YyMGDbbo5ya4cT+F
	vdRnpUqfMS4XsOZwAErYLYGSTJZAvEaSnP45yOz2igWwq9nP/HBHImaL
X-Gm-Gg: AZFdTZdP3RJKweMSDxrCZwdZ2fvLvf7w+JKKmxhkWOfd5TmyE4Ebw1OiL7oNH5rN85R
	1qkvUw15G9Qz/scxdPDpAws9k56dnzHNoM4+DTzc0pBgAHrJ3O1gJJ975g0yO1MuBnrKM1qmxy0
	0XZU7Pcc3m8PHYyAH+oUEgsldGFYFUL/ZANJsqJ+FaacamSYKOKTbC+9i/ErBIrp5ct+IuwY/kK
	l4uvdfBYd2mFUhL+O0Q0xIQqcDEYaZ3vnJBig9igPwAVUGyrrZXgJkfy3mF1UvMkd50CU+94fY1
	0bhJ20NMC9Sg2k+/P9ffeK/wTDjOAujBRcpps4Ljp2y16ZSXgNLVZ/MqAFKdFR7WoZN99m2BNRI
	f1mqntbqPZ1fPUYo5N4NaO6RFNxg0dIGzZSjwT6FPpIrkfeG/4OR2Ldi9J0CyvRlc8cbBnJFnwI
	DR98Ctq4mmxLNI6f0a+VKz06my2oKIcbUkzsbBp8CzDBbFPXOIu3qxua/nwi7TSJcHd1LFsPBei
	YCptibt18xzOC60Gp/VmJA3ln2hGs8XKTyxCMlNTd8eS/I1m5fekcTes3C9Q4R+1MfqaBOQB2jd
	vZNxrj9ZdBy/ZTbQitgJB3bQzNhjNHIoJdvpmEdm//WMxiiZPBqBZvD4KcafnJRiU27nfLqcwHY
	6CNJ/dSzKJDyg
X-Received: by 2002:a17:90a:ec88:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b41c8e0c73mr28264023a91.10.1796025180362;
        Sun, 29 Nov 2026 23:53:00 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:2217:b3e3:b06a:f264:36d2:5fea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm54153698a91.11.2026.11.29.23.52.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:53:00 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scripts/config: fix string handling in --set-str and --state
Date: Mon, 30 Nov 2026 15:52:47 +0800
Message-ID: <cover.1796024119.git.syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Two operations in scripts/config can silently change a string. When
--set-str updates an existing assignment, an ampersand in the new value
expands to the old config line. When --state reads a string such as
"-n", echo consumes it as an option and the query writes no output.

The first patch fixes the escaping on the update path. The second fixes
readback and can be reproduced with a hand-written .config.

Both failures were reproduced on v7.4-rc5 in an arm64 Lima guest. With
the series applied, an out-of-tree arm64 defconfig retained the literal
CMDLINE value "a=1&b=2" and LOCALVERSION "-n" across make olddefconfig.
Chained --state queries returned both values, each on its own line.

I used OpenAI Codex to identify both bugs, draft the fixes and commit
messages, and run the tests in Lima.

Daniel Syauqi (2):
  scripts/config: preserve ampersands in string values
  scripts/config: print string values literally with --state

 scripts/config | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
