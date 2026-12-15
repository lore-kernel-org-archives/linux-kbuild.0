Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376595;
	b=J342qJ3kKEKwesXeofJ9Oh3dOvJcRuaQ0TeDncmADN92msA0LRxq9e3kX1k9YrnMLzjo
	 kh2Cz9u3suWFyGWNckEI3n3du8x71rtML9mud46hSRP+/gXZTQ07qoh2eHTOneVCh7vKI
	 dAbN3iUeRQ3FNoMYTnZ8fuRIs9EHj7CFWh6DN6LE6IY2yR73kE9tcVSogdtXG1yr1USAL
	 dWgJ1qZ3rI86mwvU7TmhS9hDmNsp19G/0o+T4dHXu7vg8p2s//rXz3oQvaTAjRvMj1n/Q
	 9+tiS/RgCjDe3UT5FfnensWUcza/sHLVfi4yleqogu0agYKq2hgpl5cwjiaM7mNGcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
	b=ZAGwpfKXx2gQejh1b5xX5y3Gkpo8XT9KpCVl3xoMgJamrHx05E9Esb3TfxxtIuKfGVEj
	 jQVhjCpUvI4VsgcM/09kgSMQMEsasXoBv/WSTUlXRoTdETWl2mh0qf/4qw5HY0npaEHMS
	 ZJ2NpAHWNxEiwl1/C0DSQIbvqOy6x4mtdAQzTMWMq7o5ANC58da63Wu6VgvU0fYsxBV9S
	 tXjTJIFKSSJ9QBWenAQye9PEzfTmbT/B7ZskdTNZojxY1R50EP4SKeCeznnU6nBeMfzw6
	 m+WqsZDVckB+Z5pQEdMu+e3gkfXr36HxnWrXh1aJZQZDogkQWzCBio1CBrKYaXQURyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVY+xeDQ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E2B606A687
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 23:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E2B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVY+xeDQ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a86637fso7754755ad.1
        for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 15:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376594; x=1797981394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
        b=oVY+xeDQKPiuEdwKrh9BaN3Iby91FiWeZK3zlcpjwcmjEfn6NxyJoqwQzhm/WNyVRD
         mY4j7Chz3lGJyH7uiRMYLpno0Sy9Omn+ANoEQMCSzngUkwCrOap640pDr5rakcmKK35+
         6+tJiZq8tyPuzxViuPCHp23BErX+zI5fszBEWf4F7k8+8hU9FpigXEeSUKcCORRr4Lqu
         7ms4v9TuqDpZ7MUysWCnzVSNK6M9iRcVAVSzfyDUwTmX0PjNoRSRaeSCNsjqkvtr9zG1
         y+a3Wg6f8iMdWegimu2OYR+wAYrW7OXtk/45rc+3mO9VWniQ12ica8TiqutNIQuTQBaA
         gWhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376594; x=1797981394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
        b=eS2BMLjhd55/PU+7yMP4IgfsnIvM5bGmJUR7iIDfPTorQyI+VUXoS1Jlrz5CAbNOW1
         pd4FWRlC39Z+v+4j2nBclV7OTyyS9f7dEznnN5w7XzrXFqoJF/g6gYk/wlu0rcswTvvL
         IRcuZqHigPtnf5PStvMa2EItE6Nq83yHxkBCE5V/MLg94pipiASpuRtlBXKVvuA1JuyJ
         Zz+t3UBEnXmfanaTObmk5WNFiCP5L1NTd1AFYwJ5tv2dxFaleYVsEAJa1R74/5ZICWeL
         NDthqBVO1OCnFUgDJAGsUxYHNGxPjIYhY4NHh5pYcrazMkfsZ9O8di3Jo7fx8odClTj0
         tb7w==
X-Forwarded-Encrypted: i=1; AL+hErGcncMNBRw/UpTLqs8ZXCK4xFT4zcj/vGYZK7rS1nPV6jX00fZKQuwovamrg5I2iiumob6XzlhgaQoDrpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOPdgSzpJi3/qQSH+4X3zwLd/O+Y9uP72n5cPLl6GZtrkMR6vj
	+L6Jua0mtJqzv3e4wh0z0CH2RzWhLMU396C4ioKO/RS9Ysd+ozDgHQcg
X-Gm-Gg: AZFdTZdTCfPbv4kTV0zTjqjat9pKqS5ryAF7xIsZPlMEkd8IrnBaOqYJJPn3uqcDFwP
	4mkiorLX0apSOatmSu0n3mNtr+Otz10wElE37CvSQR9u8rW2/ugRfD3o+ZHVvwLaD/wY0RtV83s
	nAU/SrAzltBPuFXJo9HcE4J/+XiPfri7fKSCfBD94a4I4eaJqf6fOf52+lppoHRJRe/5KackVyh
	z84lt/B8Roo5ucfqbfL3lFzxP90Y1YLrtLZFVC2qztGdI1va8BC5EGR5NWWRf0mk3xz9fHYuDrx
	BK7LKTlxFoDN4Kt/ET1log8h60OASwToyHpiIAqUwsyqSNMLMfj0ExB3yXFSGprOJitnx8HyxwP
	tXJPjIr/b08ZjO6ww2TEiGV02S0YLageZ+wqn0F1Ewnn44e8IfZxsSniVGuBZlOjAoROl7qPaCK
	xaVNhGWUDFzv8RWhAUPfbR7IzotTgGimTtkvCYHRx5A3+Oxs1VFRUrNF56Lg80LFtSfNbS5QhTP
	IwgmGspKCDxW+3ycRtrhNiSGFBlXXGwBYebLN77io5+v0RcThJ3jen/AF98VpM1GWjcsfyfG41m
	aa+ieXWf/NzYYCfGabW/eeQsxluOZKskP+vZF7iLBX2PEHGNjMzDQagTG12l8kPsuOHLo7lyd13
	8RDGxXs8p9mueiIIR6eQvA+EF1lutx6s2zrfhfg5wHHUvdrrDhxHbE7fO6sujV9o0GNP4+PaQQw
	s5
X-Received: by 2002:a17:902:e542:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f51f217afbmr6527965ad.0.1797376594138;
        Tue, 15 Dec 2026 15:16:34 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:33 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 2/2] kconfig: randconfig: validate KCONFIG_SEED and add tests
Date: Tue, 15 Dec 2026 23:16:15 +0000
Message-ID: <20261215231615.11165-3-singhpriyanshu9838@gmail.com>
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
 scripts/kconfig/conf.c                        | 33 ++++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++
 3 files changed, 172 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 11cf158c8b4e..f68a12b44d28 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
 
 	env = getenv("KCONFIG_SEED");
 	if (env && *env) {
+		char *p = env;
 		char *endp;
+		unsigned long long val;
+		bool warned = false;
+
+		while (isspace((unsigned char)*p))
+			p++;
+
+		errno = 0;
+		val = strtoull(p, &endp, 0);
+		if (errno == ERANGE)
+			endp = p;
+
+		if (p != env || !isdigit((unsigned char)*p) || *endp != '\0' ||
+		    val > UINT_MAX) {
+			fprintf(stderr,
+				"warning: KCONFIG_SEED has malformed format\n");
+			warned = true;
+		}
 
-		seed = strtoull(env, &endp, 0);
-		if (*endp == '\0')
-			seed_set = true;
+		if (*p != '-' && endp != p) {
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

