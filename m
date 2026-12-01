Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106439;
	b=xHfNGUKegk5UettO/k9RUcKRfKdhrqF10w47c71T46Zz4+nCIZ/avsWXuQ8LNwhvb/QO
	 EHMRvaBMq+XsHDTUVfB7sIV+SGa6WSTo8VIiTVO9n+3oIrJ4RjqMQmC9YAZLKs0WNH16U
	 /LEexHhkT+3ulej3PK5pWf8CQZRZvrnwZjNJGSlDjG9ysK0Am2Mc6xzvTlrXQIobbBBrE
	 /yGWdTS/3N2XCVbcWYguTR6CByttc/Anq+nMBuhVgdtXYOdwzdGruhYGNv9J3M3wFpIoo
	 vGRkgIdntUXIrBjbVDWAbfEPOb3KOouu6+NCNgG0kGPChqHivM2cRxTlf1XcUVlSqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVv3qHZxukDLwd7jKTBWOKcKBgGhQsSrZoVDKD8Ek9w=;
	b=pY58mT7JcGxHhCmnfbOLkodlz9VbgCJVeM0C07OtucIbd4urD1NtNI1seI63s/2MkBsx
	 +WaxxCEsCgy2llmxQw0WLHFlRMRL8q5qCcqdoxrFWf7nmkSvC/x0gMWlYThNis0YsaEb1
	 CYdrj8dMaNEk0vm8msg+xWqIMV2kGYCjFuxQKjIb2yiEzy6wFxe1SpKV3ikfspx5Psllh
	 RPrG4Kqx7mGwtCYThG8iYoqNdvmlxwqU6N7/xAQP6gDRcawoo7pDYo672BbVdnkiN3KQW
	 BjdTNGVEqwesnEppvoQzt5KDFmrhTI1SC/ohLFVC7fRJ2pCPSQ6jOB/r3GG6TDHAMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWvDGGGm;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC890606A325
	for <linux-kbuild@vger.kernel.org>; Tue,  1 Dec 2026 06:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC890606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWvDGGGm
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a05b210703so5326160b3a.0
        for <linux-kbuild@vger.kernel.org>; Mon, 30 Nov 2026 22:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106438; x=1796711238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVv3qHZxukDLwd7jKTBWOKcKBgGhQsSrZoVDKD8Ek9w=;
        b=nWvDGGGmefH7DCAnCdnoK0K3G5/DlbjWhBu3avtIhsVDSiOapjp8jRQK+cx6LO99f4
         f/9O2TYTFg34o6ReeovIYKtYIlYDArAjyqo/APf6czDul40ABpEosYn3F7zBonHeDCs6
         EZHEXq+vljFyo/1gWI5CjdTCaSqGXOde/v3G7KyHjSWDX9XVpuzRgaGRiYhoQkHvfCoa
         Ix8Xojcl/jxD4/uRTuGy/meqy0GPEBYjwlpHhpHXN+M7smVUMJac75R247NCbelY8PLc
         Uj6dFEesIzb/N7KY49WIhjDghoruwXFnPHVe1rNFqSwv3GmIV8yC+WTECllCHCInhDY1
         QUkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106438; x=1796711238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVv3qHZxukDLwd7jKTBWOKcKBgGhQsSrZoVDKD8Ek9w=;
        b=nMa0lWsguCD2DumsnOlhEGBmdwdOe7nDT0PPKqdEK8N2ZPyTWwXTU3jLtjtku2qtJv
         nno+awVyIASpNRJfisaqTFfoM+Pl67qGmKB2HFLpm3L+wse371gNdalRy3rkZiGl7J8c
         2Mp3gU/NO4NovGouyj8HHA/5q1x5oN3dAnmLR+VBZBOxXg9uNkudq9GPvEXk9MKKNUGw
         VlnerlOEsfE8uwwQigP3rBiqAqpzsRphhdifxOffWU54sI0xF5K1Q1VCvmK6G9JYCAOa
         QEFY19oXIncClfwBpAdpp38UaSqq9TcuO3TOxBO4vfnh5bVsoJAndSKyw2ZTC1XKAGMY
         VWFQ==
X-Forwarded-Encrypted: i=1; AL+hErEyLt0yLjQ072LH/esjhHQkWz32Aqa+e2szoDjE8cTp79ANzZkiWjWCUItffUhTRdJjYG7beZvcL2NkRqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9k6Uokb1aYGaIyW+CBeNG4DdmifmslUGxddLYYoMA5FH4UEWK5
	hnA7dJxk5ysLtARNSEStCf2o7DAGvB8NkFpzY15z2/WVPtNC+mvhalzBhxckO2YE8O6beg==
X-Gm-Gg: AZFdTZe17BWaIcXn65dypdaT1C1ktOT3psrgWNrUM0BqW6o91QdGS/a1HLmHeeRMPHt
	zF6fSbfjhHiDM4RyVXKgcDg8tXE5fcWODsk6eJTG78HCsh/yFVbvWk/QFPsK18ECHuhgxi+hdoE
	dMnfKfmmy4kL4SaLf3yqd33MLWngwdSOoJBCgYiVOYHWUhYY18LdGxKhzvwGXWAE8S8dKaylI3x
	62bc7TMy5RsmbsRvlG9wEL9fBengMdzUWEpV2O1ZvYRFPoLhOhAKHuQT9yQhJQtAWtCwNUMeE5P
	aLFHjdIL06Ws/d5cLQibrmPGp+gNsgiO/ZKIU9fEh3mVD1aZH26R/wye/2vGg6kVkkroNWpaJyk
	snf6Ghb6blrwln1Uy8Tw7mSjJAlzp8xj96s7bJPYNdrpy6AdXw/JOjfuEzqIL97rlM4UWBJI2H8
	USjNseMIIO5iwxcDNhgei4MCOb3Hg5unwxJQ1C8F5x6Opg2qISwE0gkzMt2SwGy1MdC2DxucPqc
	xf953sm29KIHvZ9Oih+yocVdulu/Fn5azOdOXd/fhgR52fZqpd/xCQ62lNyZCDWXx6DvTmjzlUH
	rweyhW8/zCFGFydt2L0pcKy2W6sF7ZbGREwFsJDRnLcNJ/7zbc+pXg8QfmJw7nlalUrwmm5Fo1V
	KfYOX+fIHtzZIpJD/WtskLUVRr8KsigmyZbo=
X-Received: by 2002:a05:6a00:35cf:b0:891:6aeb:84fc with SMTP id d2e1a72fcca58-8c87bfa810amr32495985b3a.22.1796106438199;
        Mon, 30 Nov 2026 22:27:18 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm18719736b3a.54.2026.11.30.22.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:27:17 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v2 2/2] kconfig: randconfig: validate KCONFIG_SEED and add tests
Date: Tue,  1 Dec 2026 06:22:10 +0000
Message-ID: <20261201062210.88995-3-singhpriyanshu9838@gmail.com>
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

When KCONFIG_WERROR is set, exit with status 1 before writing .config.
When KCONFIG_WERROR is unset, consume trailing whitespace and preserve
modulo 2^32 conversion for non-negative parseable 64-bit integers
(including leading/trailing whitespace, explicit '+', and values
exceeding UINT_MAX), while falling back to gettimeofday() on negative
values, unparseable input, or ERANGE overflow.

Add regression tests under scripts/kconfig/tests/randconfig_seed/.

Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
---
 scripts/kconfig/conf.c                        |  33 +++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig |  44 +++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 112 ++++++++++++++++++
 3 files changed, 186 insertions(+), 3 deletions(-)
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
index 000000000000..0008e4fef7b1
--- /dev/null
+++ b/scripts/kconfig/tests/randconfig_seed/__init__.py
@@ -0,0 +1,112 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Validate KCONFIG_SEED handling in randconfig."""
+
+import time
+
+
+def test_valid(conf):
+    groups = [
+        ('0x0', ['0', '00', '0x0', '0X0']),
+        ('0x2A', ['42', '052', '0x2a', '0X2A']),
+        ('0x80000000', ['2147483648', '020000000000', '0x80000000']),
+        ('0xFFFFFFFF',
+         ['4294967295', '037777777777', '0xffffffff', '0XFFFFFFFF']),
+    ]
+    for expected_hex, representations in groups:
+        expected_cfg = None
+        for seed in representations:
+            ctx = 'seed={!r}, expected={!r}'.format(seed, expected_hex)
+            env = {'KCONFIG_SEED': seed}
+            assert conf._run_conf('--randconfig', extra_env=env) == 0, ctx
+            assert conf.stderr == '', ctx
+            assert 'KCONFIG_SEED={}\n'.format(expected_hex) in conf.stdout, ctx
+            assert conf.config is not None, ctx
+            if expected_cfg is None:
+                expected_cfg = conf.config
+            else:
+                assert conf.config == expected_cfg, ctx
+
+
+def test_malformed_preserves_config(conf):
+    pairs = [
+        (' 42', '42'), ('42 ', '42'), (' \t0x2a ', '0x2a'),
+        ('+0', '0'), ('+42', '42'), (' +42 ', '42'),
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
+        ('-42', '0xFFFFFFD6'), ('-0x1', '0xFFFFFFFF'),
+        ('-4294967296', '0x0'), ('-18446744073709551615', '0x1'),
+        ('invalid', '0x0'), (' ', '0x0'), ('+', '0x0'), ('-', '0x0'),
+        ('0x', '0x0'), ('08', '0x0'), ('42foo', '0x2A'), ('10 20', '0xA'),
+        ('18446744073709551616', '0xFFFFFFFF'),
+        ('-18446744073709551616', '0xFFFFFFFF'),
+    ]
+    for seed, forbidden in targets:
+        forbidden_line = 'KCONFIG_SEED={}\n'.format(forbidden)
+        matched = True
+        ctx = 'seed={!r}'.format(seed)
+        for _ in range(3):
+            env = {'KCONFIG_SEED': seed}
+            assert conf._run_conf('--randconfig', extra_env=env) == 0, ctx
+            assert ('warning: KCONFIG_SEED has malformed format' in
+                    conf.stderr), ctx
+            assert conf.stderr.count('warning:') == 1, ctx
+            assert 'KCONFIG_SEED=0x' in conf.stdout, ctx
+            assert conf.config is not None, ctx
+            if forbidden_line not in conf.stdout:
+                matched = False
+                break
+            time.sleep(0.002)
+        assert not matched, 'seed={!r} stuck at {!r}'.format(seed, forbidden)
+
+
+def test_werror(conf):
+    seeds = [
+        ('42', 0), ('0xffffffff', 0),
+        ('invalid', 1), ('42 ', 1), ('+42', 1), ('-1', 1),
+        ('4294967296', 1), ('18446744073709551616', 1),
+    ]
+    for seed, status in seeds:
+        for werror in ['', '0', '1']:
+            ctx = 'seed={!r}, werror={!r}'.format(seed, werror)
+            env = {'KCONFIG_SEED': seed, 'KCONFIG_WERROR': werror}
+            assert conf._run_conf('--randconfig', extra_env=env) == status, ctx
+            if status:
+                assert ('warning: KCONFIG_SEED has malformed format' in
+                        conf.stderr), ctx
+                assert conf.stderr.count('warning:') == 1, ctx
+                assert conf.config is None, ctx
+            else:
+                assert 'warning:' not in conf.stderr, ctx
+                assert conf.config is not None, ctx
+
+
+def test_unset_and_empty(conf):
+    for base in [{}, {'KCONFIG_SEED': ''}]:
+        for werror in [None, '', '0', '1']:
+            env = dict(base)
+            if werror is not None:
+                env['KCONFIG_WERROR'] = werror
+            ctx = 'env={!r}'.format(env)
+            assert conf._run_conf('--randconfig', extra_env=env) == 0, ctx
+            assert 'warning:' not in conf.stderr, ctx
+            assert 'KCONFIG_SEED=0x' in conf.stdout, ctx
+            assert conf.config is not None, ctx
-- 
2.53.0

