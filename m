Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800992;
	b=lT4CHgNhOyuUsjEqnJ5IoyF51D4ArUKpTvoPNOqY/5qspeFmLu6F8dexgsEO1B2hCF1z
	 ji5xra/Cu/s9yiJqx8L55f7gRX7t6ssMQKycC+ostd+bZj3U7f844nz1+q67UrMMLKyeG
	 P8VKEA0Nv4IlDZNRY5OLYY6Qxc1TCg1XV+P0oapg330HafgmXZPM9+OpLxSCVfNTTa2p5
	 jXKPVM8j9BZlXoZKzcBydPhI9eqrxC9EZS1sxWD2FRr4k/qZ7Ht3G79Tr8plOFxC0GiZP
	 7efZHmq7Lyv2sUZ0flmtQMlbe2ioptIXJeoBdXixDmBvewm/rkCXm3vuQuAsVz0eaLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGBI9WteqPzU/rIERNvL4RgQoyNuQ2lWMaH4T6EEQWs=;
	b=co0DkwtMvRWqs66l2CpJFJHxkb8UPt90I7NsejfjlDcA3NjUUaffpSX9rSS5mp5bxlZU
	 qWjs/Zd4SGhwlU6YdPr2bfiQTiOoR7lPUPs5KpShY5oiZO4B60DLOmS/flEmiBHJMY0Gb
	 +vSTSvr0fFHSRPn2A4PrXUVhe0flPmIXbT/BMVzGEjQPZz5N4/UEzX0ekiXtnPzTWd//3
	 Feg0h8DfrweriSH5flJtJZgwWqMB0x51uMjqyC0v9oub/ycNPvnixeUYNFor2LbiAShdt
	 ljcU67qrQTIOo7CnM9GtJb8opyD1BYKkVRKL+XETSHW/NsKCBpF9edZzMN0xWGkt3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gKdv5zm;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5369E606A330
	for <linux-kbuild@vger.kernel.org>; Wed,  9 Dec 2026 07:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5369E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gKdv5zm
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso250772a12.2
        for <linux-kbuild@vger.kernel.org>; Tue, 08 Dec 2026 23:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800991; x=1797405791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGBI9WteqPzU/rIERNvL4RgQoyNuQ2lWMaH4T6EEQWs=;
        b=0gKdv5zmQKaX3JOY+j+Ss1udab6qZQh61hyy9hGNe/7U3YjZqI+c7ng2CEeeZI0fXu
         HvemEI0IyiuZD1SoiNGfX7iM3UQruw0ipvUoAidgwPwTzJrS/GVM2m/hND7Ai1w/kgik
         vA+jlqxUWEwQ0d1ThYVhek8PcnpKLTxcL3JZtE7HiV+M/tAbd0Ohj7jD0E5J7GD98AOz
         uqEMhucXt4dq294SWkEXJ2oa7dVO4g4qnE7e3Ugi8dL+ej8/yfknIGuZPZFAAopo/qwT
         MIk1RtiX0F/EIfiRbPpyMLwztA5/Ay79Unjmtnv+pQ34pNaOy97zYmFTmhaMCYmdKLr+
         w6pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800991; x=1797405791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGBI9WteqPzU/rIERNvL4RgQoyNuQ2lWMaH4T6EEQWs=;
        b=BZieP3KBeynDEpDAo6Z8s4cmVG4Tw5oImOaJDLplaNShOmHQcGqjTr/xW0x0Yf/bii
         qGJ9RgUwPV5EPgp2vUciTL4DR1VNFFOCIENLir7zWPiAXJ3dT2KmM9HHHzJ1BmtvCX3a
         Zk3wpvsP12cW2O/yqblgJ1N4wOciqWcBuh0pmjUoQn6YGVb7SVgLLog+KGvGooYmw67L
         0AA07Z74Dg1RaIOHJbHDaE/35la19IVzTBa3lHwj/oBDckaAE52juYwyBHyYwQ5qX9se
         wmLSPVKlpSRMk+Z8E9lW3jwJTQqIRF6m2mEAcm07ry1m9XuM8ztRIkOn+jtYoCw+L7g6
         YPNw==
X-Forwarded-Encrypted: i=1; AL+hErFCJL2V3gxQNaXBEsI1hXDtB8KOdyLrjxetnF+w07Ik9i40PpkkT9smpGe0itoZ1tRd7V2aCzwa4oL56so=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/eagPJaMy1HLCFrFJhNlfgniw2/P8ggu/bccyPjrNNe0/yTbQ
	rUNe5vwSlLd3qXZ96q+IVOPy9q0C4jSdLblHEb4Orcq6tCnHBFyIzLTA6o/1b0NFwXY=
X-Gm-Gg: AZFdTZehhDwEDpHFzDvEgrwRUgbN0AqCkr1ZKI9jrBjENZ9q5jXtYEd/YHOGkB28E4+
	zk3W6Qp/K7fiNkaqCreru0ThsipVo4y2IgyybisW2huRqu9Gnoh/jeDaxYKtAZqIZPWVfHVJFYi
	8kmGqe47Stsc8/V9qGuSOoMoo6ZRvY2/+r0bMsDJMDgCLX7yMWPI4I3wxQ33rnOdnpRqrudCmiL
	0m/+IgvKfgHmiD7lvpsA8uo5uKpg/l+6ExPn9uOex1y5DWrytIUfkMkkLNigBA2IfJe9Cpt/a5b
	FGUk0uFP8p9cOet0pfPGtW2Wv8OHekY7xwrkLCQ5U/VCp2eBhZ+MBA+/xpqK+gntCvB/+DJOPk9
	F8hI1xQlthIPRrlekukfgXLfWmRmoUlhdNyaEjZ/S398oE+db1NaPDFyEwtBOS9s6gnR23qcG3S
	dpanuYA67XWSd8Pvz4tbRHvw9SFBQFxE4f1Q1DNSxVggRJzvbabhJShBwbGjBqwb6EAIMh3RrJF
	hV+4zu55XvVrQSw0XPVorTePX9kGbX8aDGGri6AUgU9ddLXXCG6KjTtEAe8pS0G38fpN+Vh03xq
	wuCCyr6EotUXKi2djNlIjuU9nyJtfk+FrW/tzvn/z52hLI4MA1TUFXRB6VXBr09x1bznUax34ML
	qj5n4iiU3u+QRFP3PVOMA21O/0FpoucDLpA==
X-Received: by 2002:a05:6a20:2cf:b0:3e2:3392:53f0 with SMTP id adf61e73a8af0-41c5a7098b9mr2087592637.14.1796800991362;
        Tue, 08 Dec 2026 23:23:11 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.190])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm877118a12.25.2026.12.08.23.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:23:10 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v3 2/2] kconfig: randconfig: validate KCONFIG_SEED and add tests
Date: Wed,  9 Dec 2026 07:22:51 +0000
Message-ID: <20261209072251.349171-3-singhpriyanshu9838@gmail.com>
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

set_randconfig_seed() uses strtoull() without validating where parsing
stops or checking errno, so non-canonical or invalid inputs such as
trailing whitespace or garbage strings silently fall back to a
time-based seed with exit status 0, bypassing KCONFIG_WERROR, while
leading whitespace, signs, and > UINT_MAX values pass silently.

Emit "warning: KCONFIG_SEED has malformed format" when KCONFIG_SEED
deviates from a canonical unsigned 32-bit integer:
- leading or trailing whitespace
- negative values or an explicit '+' sign
- values exceeding UINT_MAX or overflowing unsigned long long (ERANGE)
- unparseable input or trailing non-whitespace characters

erange captures errno == ERANGE right after strtoull() because
fprintf(stderr, ...) in the warning branch can overwrite errno (for
example with EBADF when stderr is closed) before the second if checks
errno != ERANGE.

When KCONFIG_WERROR is set, exit with status 1 before writing .config.
When KCONFIG_WERROR is unset, consume trailing whitespace and preserve
modulo 2^32 conversion for non-negative parseable 64-bit integers
(including leading/trailing whitespace, explicit '+', and values
exceeding UINT_MAX), while falling back to gettimeofday() on negative
values, unparseable input, or ERANGE overflow.

Add regression tests under scripts/kconfig/tests/randconfig_seed/.

Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
---
 scripts/kconfig/conf.c                        | 33 ++++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++
 3 files changed, 172 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 11cf158c8b4e..d80a24e76f67 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
 
 	env = getenv("KCONFIG_SEED");
 	if (env && *env) {
+		const char *p = env;
 		char *endp;
+		unsigned long long val;
+		bool erange;
+		bool warned = false;
+
+		while (isspace((unsigned char)*p))
+			p++;
+
+		errno = 0;
+		val = strtoull(p, &endp, 0);
+		erange = errno == ERANGE;
+
+		if (p != env || !isdigit((unsigned char)*p) || *endp != '\0' ||
+		    erange || val > UINT_MAX) {
+			fprintf(stderr,
+				"warning: KCONFIG_SEED has malformed format\n");
+			warned = true;
+		}
 
-		seed = strtoull(env, &endp, 0);
-		if (*endp == '\0')
-			seed_set = true;
+		if (*p != '-' && endp != p && !erange) {
+			while (isspace((unsigned char)*endp))
+				endp++;
+
+			if (*endp == '\0') {
+				seed = val;
+				seed_set = true;
+			}
+		}
+
+		if (warned && getenv("KCONFIG_WERROR"))
+			exit(1);
 	}
 
 	if (!seed_set) {
diff --git a/scripts/kconfig/tests/randconfig_seed/Kconfig b/scripts/kconfig/tests/randconfig_seed/Kconfig
new file mode 100644
index 000000000000..28d5cb225b04
--- /dev/null
+++ b/scripts/kconfig/tests/randconfig_seed/Kconfig
@@ -0,0 +1,44 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config MODULES
+	bool
+	default y
+	modules
+
+config BOOL1
+	bool "Bool 1"
+
+config BOOL2
+	bool "Bool 2"
+
+config BOOL3
+	bool "Bool 3"
+
+config BOOL4
+	bool "Bool 4"
+
+config TRI1
+	tristate "Tristate 1"
+
+config TRI2
+	tristate "Tristate 2"
+
+config TRI3
+	tristate "Tristate 3"
+
+config TRI4
+	tristate "Tristate 4"
+
+choice
+	prompt "Choice"
+
+config CHOICE_A
+	bool "Choice A"
+
+config CHOICE_B
+	bool "Choice B"
+
+config CHOICE_C
+	bool "Choice C"
+
+endchoice
diff --git a/scripts/kconfig/tests/randconfig_seed/__init__.py b/scripts/kconfig/tests/randconfig_seed/__init__.py
new file mode 100644
index 000000000000..0ac59ead8bde
--- /dev/null
+++ b/scripts/kconfig/tests/randconfig_seed/__init__.py
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Validate KCONFIG_SEED handling in randconfig."""
+
+import time
+
+
+def test_valid(conf):
+    groups = [
+        ('0x0', ['0', '00', '0x0']),
+        ('0x2A', ['42', '052', '0x2a', '0X2A']),
+        ('0x80000000', ['2147483648', '020000000000', '0x80000000']),
+        ('0xFFFFFFFF', ['4294967295', '037777777777', '0xffffffff']),
+    ]
+    for expected_hex, seeds in groups:
+        expected_cfg = None
+        for seed in seeds:
+            ctx = 'seed={!r}'.format(seed)
+            assert conf._run_conf('--randconfig',
+                                  extra_env={'KCONFIG_SEED': seed}) == 0, ctx
+            assert conf.stderr == '', ctx
+            assert 'KCONFIG_SEED={}\n'.format(expected_hex) in conf.stdout, ctx
+            if expected_cfg is None:
+                expected_cfg = conf.config
+            else:
+                assert conf.config == expected_cfg, ctx
+
+
+def test_malformed_preserves_config(conf):
+    pairs = [
+        (' 42', '42'), ('42 ', '42'), (' \t0x2a ', '0x2a'),
+        ('+0', '0'), ('+42', '42'),
+        ('4294967296', '0x0'), ('0x10000002a', '0x2a'),
+        ('18446744073709551615', '0xffffffff'),
+    ]
+    for bad, good in pairs:
+        ctx = 'bad={!r}, good={!r}'.format(bad, good)
+        assert conf._run_conf('--randconfig',
+                              extra_env={'KCONFIG_SEED': bad}) == 0, ctx
+        assert 'warning: KCONFIG_SEED has malformed format' in conf.stderr, ctx
+        assert conf.stderr.count('warning:') == 1, ctx
+        bad_out, bad_cfg = conf.stdout, conf.config
+
+        assert conf._run_conf('--randconfig',
+                              extra_env={'KCONFIG_SEED': good}) == 0, ctx
+        assert 'warning:' not in conf.stderr, ctx
+        assert conf.stdout == bad_out, ctx
+        assert conf.config == bad_cfg, ctx
+
+
+def test_malformed_falls_back_to_clock(conf):
+    targets = [
+        ('-0', '0x0'), ('-1', '0xFFFFFFFF'), (' -1 ', '0xFFFFFFFF'),
+        ('-4294967296', '0x0'), ('invalid', '0x0'), (' ', '0x0'),
+        ('+', '0x0'), ('0x', '0x0'), ('08', '0x0'), ('42foo', '0x2A'),
+        ('10 20', '0xA'), ('18446744073709551616', '0xFFFFFFFF'),
+    ]
+    for seed, forbidden in targets:
+        forbidden_line = 'KCONFIG_SEED={}\n'.format(forbidden)
+        ctx = 'seed={!r}'.format(seed)
+        for _ in range(3):
+            assert conf._run_conf('--randconfig',
+                                  extra_env={'KCONFIG_SEED': seed}) == 0, ctx
+            assert ('warning: KCONFIG_SEED has malformed format' in
+                    conf.stderr), ctx
+            assert conf.stderr.count('warning:') == 1, ctx
+            assert 'KCONFIG_SEED=0x' in conf.stdout, ctx
+            if forbidden_line not in conf.stdout:
+                break
+            time.sleep(0.002)
+        else:
+            assert False, 'seed={!r} stuck at {!r}'.format(seed, forbidden)
+
+
+def test_werror(conf):
+    seeds = [
+        ('', 0), ('42', 0), ('invalid', 1), ('42 ', 1),
+        ('+42', 1), ('-1', 1), ('4294967296', 1), ('18446744073709551616', 1),
+    ]
+    for seed, status in seeds:
+        for werror in ['', '0', '1']:
+            ctx = 'seed={!r}, werror={!r}'.format(seed, werror)
+            assert conf._run_conf('--randconfig', extra_env={
+                'KCONFIG_SEED': seed,
+                'KCONFIG_WERROR': werror,
+            }) == status, ctx
+            if status:
+                assert ('warning: KCONFIG_SEED has malformed format' in
+                        conf.stderr), ctx
+                assert conf.stderr.count('warning:') == 1, ctx
+            else:
+                assert 'warning:' not in conf.stderr, ctx
+
+
+def test_unset_and_empty(conf):
+    for env in [{}, {'KCONFIG_SEED': ''}]:
+        assert conf._run_conf('--randconfig', extra_env=env) == 0, repr(env)
+        assert 'warning:' not in conf.stderr, repr(env)
+        assert 'KCONFIG_SEED=0x' in conf.stdout, repr(env)
-- 
2.53.0

