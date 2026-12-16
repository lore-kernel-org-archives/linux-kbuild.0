Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418945;
	b=egpOHitXcc6hCbb0//C2XSadCTG8JS95wNMF9/cIzGHb7vMkBX5wlxn4CD+3YXkKSc/B
	 +Ea5eV9z+gE2OqOugBJN8PomsQuIqlOHMbOyj+riAFQ7g+55Re8o6ognF9ajywQw8yfo/
	 zkCFf6GMKKCDoi5WtHic7HlrNHScAfTEc1sf2aIvtkW63QX6vCUhgl/OkLQJVPBvQdVMK
	 DU54M6khZQNybN2IajJMJJHpJUy6wwi6sw8TofTUmF34JDBk3i8O6IlpG8xyM4mqw4AAB
	 j20W54bLc02krVm6YL7Yurol9jn9Drk1h7rcKgMSIXI/dSa5c/l4gQBznSZkYnHHu0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
	b=vUJ671gkrBXLm0/vSMlqcab2qjytAZm8VotyD2AHk064isrZHsxufI2AE+CgQcQhHcvX
	 o1+DX/H2EG2ES+jU1GURWMR1+HEL3SQmE6JtYV2DRHwx0eaezDxjDfDqbhZJOpNUOeJzn
	 aDMdoHrp2kgaTA6UbqSYQJryv2AfOEPclBH+SAoxHTgFRQgQvlMM/36eliCp1ogz6Ymgp
	 TCwixHX/bKsQRRjFpeg+RqlfghvhxN8YrwlJVMpSN9bfdGyAf3BIVktpNKWH8GFOX3mMl
	 c1q5LCcnhjT7Rap+Gz+MUSpys21+uHVjxyjWIJffOuWGzdziQtnRJdc/2OEFllB35sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqfLfOw;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE1E606A320
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 11:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE1E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqfLfOw
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1066275a12.1
        for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 03:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418945; x=1798023745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
        b=QIqfLfOw180our3zdMIWJg/Fb18xtwViyKqh5cmX3YWmRAure/BZVPkJdkvK7eCAbj
         FDqaxcadWSmeMikmNoUemHhc/MxqWqiRUN+vL46ltLUeqp0apdxkgpCRhlpgf7P1R+pZ
         aXpkTmEtGlR+oG3owvqWhsRHjEvyfaFIBiWax29rZK1Zyu2QqZjzwHA85ReMKiX29W1z
         2XwJLQVMD3Dh20wk+tfzeuSD/YoQlbD/sV33bJw+82IgS44B8aAHQ1Qiych8o659ywn1
         8QOhRd+ZOSyA6q/Ejc0Lreq2SQewY6M6/mw4GoxjGuSqUCIRku8HXc1UffgX7LTRhLIN
         +vgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418945; x=1798023745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mk1luMOTzHO9IB0s0nHEWFmfEkLDW5Q9VfjjKhZyK2c=;
        b=earYgHMX6axOEXc1eTqz6facUkLvsPRlTtumnGzLn5AA8ZXsd/7zyjM6buBch5dg9/
         Mcm1j3M9j7HXF17ZSf/MfLVBhgAETHfwy+mG6NWVrMSb01L6iGZBVffg7QeVYEaJm5qd
         zHEeAYfrL3bb10Qb/fykxWFOHGMmWPvHYuqTl6dA1mEHb8fQRZTk8c7rinQfKqiUh3Aa
         KZ2AAczxefzPdXSARiM31xTrvlG9OEylx/1WgVb6LV3DhQLs5qMINjzdPx5mq3fGeVRP
         Y041othFNIplHMzwkifQ452TyLjoVYUEMau+P/sG86aDbKMAt3YVsM8jlefm7tamcuxI
         MsBQ==
X-Forwarded-Encrypted: i=1; AL+hErH0+HYILKzZ87D4+XKR8SDtBFj+BP6cO21XHjmbAEBMOTdiUKx2456+jv+6EcuUBz9YeFm0PiZ4KXz+hnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0RM3CikKpgi3cwhoRbwlMsZzA6elBFrhAtkb2DYkl/pNuyZE4
	gBKrGwClyGBW5OioTHRWAwaSKhW0eCOBUO7xw2TRu3eiHZ42cGFdvNoq
X-Gm-Gg: AZFdTZe6YunzuXyUKJsTREJRl4oENuvR8f8FBNm+9FYeALaT2fx5c948PXkzzVGHBE8
	TpJzGtrei+qm04wldZVeUB1sAhzF+WioqmLZ/v/+D1g9yWPXhHoZuu/sEP7t01EboUyOcLm9PNz
	Wj5x8k7YFixxouWi55d1nulUKmFoFOsBzakW9TnsWriqN2uvKk2+K5JHV3VqzO4ES5ivqLz3guy
	r84tFBU1wr4c9gXkf3rUDlmBd8s5ajjHdldYCSdLsFluPebRXH/+/oy8x5jP0xOh6Hk71RmfaBc
	ZIW+AtduyTeMJhFUgjMDASIHnt+h4UKKqfwsUnni2CVNWIUH/eOYe655XmzmMNVKDC0iQrkWlqy
	QBVYiIBOoQTGdaekIfBJ5F+aEMpQLkYZY+10v0xIgllg3Znhzn8vkWB87fwiSzbJvhnLM4+xYi7
	B8pqiKMZ8mZ5pwVISCzpo1+phgRS6ooKCD5Q+miU+a4j8FnS8Dcmab2s4MKx4Z/i+/WVA/yBfvM
	N47JB6rMM6QC6oJPLM7ve+ZtzdblwxRIuxz6SWb7BIFMtCaDGOJykVvm2+SN5hy81F6NnEO+LfX
	arrSZfFWy1OoR9xiLChrLEp/ivWMq9a+GqNbGbpju4hH6aCwspaaDeqgSgY953W3MO46UUEuZ1J
	mrg/DmNxTY5U1qq6b9BxwM5CbLpmIASKiGKW18BHiOi/sHWXUnSwBBlpjF6zF08/krWlzFlVdmA
	pclS4T8q/JKDrp8tylLws=
X-Received: by 2002:a05:6a20:7f93:b0:41d:3694:c45e with SMTP id adf61e73a8af0-42863fd2870mr1339600637.22.1797418944419;
        Wed, 16 Dec 2026 03:02:24 -0800 (PST)
Received: from localhost ([2401:4900:c42f:4226:7024:185d:b2ef:c148])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm2517458a12.2.2026.12.16.03.02.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 03:02:23 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scripts/jobserver-exec: don't write bytecode into the source tree
Date: Wed, 16 Dec 2026 16:32:16 +0530
Message-ID: <20261216110216.30177-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

jobserver-exec imports its JobserverExec class from tools/lib/python,
so each run makes Python write tools/lib/python/__pycache__/ into the
source tree, also for out-of-tree (O=) builds.

Since commit 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if
available"), that happens in every build that compresses the kernel
image with gzip on a machine with pigz installed. The Clang LTO
initcall rule and the devicetree binding style check run the script
as well.

Kbuild already runs kernel-doc with PYTHONDONTWRITEBYTECODE=1. Set
sys.dont_write_bytecode in the script before the import instead, so
that one line covers all of its callers.

Fixes: fce6df7e7384 ("scripts/jobserver-exec: move its class to the lib directory")
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
Found while running a clean-tree check in a kbuild benchmark on GitHub's
runners, which have pigz installed. The benchmark is an experiment with
precompiled headers (https://github.com/adios-404/linux-prelude); I plan
to send it as an RFC after the merge window.

Tested on v7.4-rc7 with GCC 15.2: an x86_64 allnoconfig O= build with a
pigz stand-in (a wrapper around gzip) in PATH leaves
tools/lib/python/__pycache__/ in the source tree without this patch, and
a clean tree with it. jobserver-exec still sets PARALLELISM under
make -j4 and still passes on the child's exit status.

 scripts/jobserver-exec | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/jobserver-exec b/scripts/jobserver-exec
index 89119acb1..96e02b258 100755
--- a/scripts/jobserver-exec
+++ b/scripts/jobserver-exec
@@ -18,6 +18,8 @@ LIB_DIR = "../tools/lib/python"
 SRC_DIR = os.path.dirname(os.path.realpath(__file__))
 
 sys.path.insert(0, os.path.join(SRC_DIR, LIB_DIR))
+# Keep the import below from writing __pycache__ into the source tree
+sys.dont_write_bytecode = True
 
 from jobserver import JobserverExec                  # pylint: disable=C0415
 
-- 
2.53.0

