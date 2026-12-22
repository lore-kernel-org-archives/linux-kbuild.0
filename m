Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797936617;
	b=0GmohzoNICFIzKjH/aWMqjiOt+QkvQ5PDFZrrLwZETvv0lDbtwdAB6b7+qe2kEntN3gX
	 SvTFObA3jhVAyu9Uv1/oiu6h/284ClF5mgYd4W5gofpHbWBsXss73RlCViMtxkBgGfjEc
	 qiXpJP6Sa63zFCmrZM2zHeWbAnl2x1IsuP7gHkhhXmg45jiUt375HGXMISwbu//coCyey
	 EA/oQKedHmat0cf2tR0A0IohAZHIFLxggjgDx3SBmVnkFp6z2IcS3J+nsATdhWMv7AsEe
	 gpB86SDFv4XWYFBnJnn1iBDcN4AyOUxh+g6YP0+GvBEDSfwMESupkoBD9mlv1x0nfgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936617;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xzxc7coTlau7yxzTyZMMABC+gh3g4ShLu3LMqWnaVcE=;
	b=R0AiuyGwDYu0SzIdv6cAiwkYr8YSx2nX/Ne31Qs/dBY/KHaQEIeh4FVbUzXpl4egs7Q8
	 +9CqCtlhGLjLJ0d2XE/8yc/Be39NFjUybmt9Vskt37UJWK8V3LRMXXBR9SiDOt5lAzzae
	 +lqAzUDgqWmUcActrQ3iNWsl8n3Ky1mGKkBDiCH2ZvFEa8b3o+7IByHLlkFKsGQOEBchJ
	 ZXTSutPWMcga7gPEjwV6ONz83DqCehHCYbkAKbtiiQLUtqBj97+24GG21v28GHLgWKQRK
	 AEF1oB0SlelD6g/komjneZSquSJtfUxbBr/8oA7g1ewU85mjQQ8bqgtM+vxscbZ02iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3F9oc73;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D90606A333;
	Tue, 22 Dec 2026 10:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3F9oc73
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797936617;
	b=D8n9qB5EatB9SISAdwVXqOk5DN5GUOhWxRO2jpJKgX5JpqmQDHVULcFnsHlxrLaD90QW
	 rezIysdCWYF2dhjyYA4dPyrnw7uCqofaXvezLI/Nf+cHeTiu4CkBWO+awOfi+QG+8W5xT
	 E+Mo7upl4lwHdYMdHYYXqN643AU0nWLpmf0Cl+sADU65/0zhNavQDme/ji0jQb03uYBqx
	 W4j9+YLpo6nLCAj9H2ESG57rClY5vVXL11u8Q9r4wc8f8jQnr7oDYrwIXEqbRHD1IpmSh
	 wMwlaxvUKRP3SqbXWBOJLSGpl6HYD5CpI6dwzmEXIYUcYwjh2bnN3M0PrbKHrrkF6sA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797936617;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xzxc7coTlau7yxzTyZMMABC+gh3g4ShLu3LMqWnaVcE=;
	b=Q7dKjzxPEL+Ku75cLIvjPK5tKmboQqq9e1J+6R/7oGcKZGVdT9V+jIBzTYCTcQ5hQwam
	 m884ag8LdIP64ovlWMRNKeupQWoZqzFPgmgoDgVQQRwWOFLX3XvVpzSnQ7jDNGbOt+cgY
	 djffPsTPBQBRwWrsK5pW94eK49lL2BWWWJK20HoWEPINk7c3aa+IWffIaftCu5mskd3Mb
	 ypGIZR6qR2ElzLtA8xCOW2yd8BR+EjF3ety36w65sYKhC5Wd+qiokk2jdogHcM9WREHlR
	 sD2WX/GBFjRyFzM+S2idTPC4oyy0+qubwRx625TUqLkDKNK99Uz6YlVyD+YwupGboHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A584B1F000DD;
	Tue, 22 Dec 2026 10:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936617;
	bh=Xzxc7coTlau7yxzTyZMMABC+gh3g4ShLu3LMqWnaVcE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k3F9oc73B35OfRKo0Ra60YnW8SbxgesabfC1KQ0v83P5rLwILIQs9Jwf2Qs/ylLTL
	 zoAcWeqSuOFRiHA3lRXGZQyc3lAnMd5dVa6zvzXRobnUng7v0lkZFvy1qwO1o61woN
	 SqQN6B48KQHaahx33BHsrvLWyE3xFfCXTGEO7UwxC1QtSplIRfV1e2EYxC8mcEXW0v
	 F1uxerPwf/D3jo2osceYx5dXgJqkArM9D6Z1YY/Z/3PrJAhwJyr6ELURcPKn2BOqZ0
	 q+DUQNXbvt0AIMWWvRAp3UARNWTzSby7qwrkCHgcvNuEbYvD6BRasjBmJbXMH4DqZ9
	 7SNmt5lOy6XLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3605756747;
	Tue, 22 Dec 2026 10:50:16 +0000 (UTC)
From: Aliaksandr Samatyia via B4 Relay <devnull+grubian2.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 12:50:11 +0200
Subject: [PATCH RFC 3/3] kconfig: allow module defaults when applying a
 fragment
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
Message-Id: <20261222-kconfig-fragments-rfc-v5-v1-3-80e5089793c3@gmail.com>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Aliaksandr Samatyia <grubian2@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5856; i=grubian2@gmail.com;
 h=from:subject:message-id;
 bh=UMelrET3R4EH4/Kv6K8Q5QhWih8VyVz2lZ5KuADZteQ=;
 b=owJ4nJvAy8zAJXbqtMauyecKFzGeVktiyNYKfaZp9S13qrFaTWnE3qaW280xUxRC+I4tTVzf8
 OFSfOFj34MdpSwMYlwMsmKKLL42kpNNeLnOfVsvyQwzh5UJZAgDF6cATKSzmpHhaNaeq++1Zme1
 6oZkiJhemSMSbdIXw/DKirmlYIW+ltwBRoYrBzYqr1x7QuSIl4s596yDMhZSkk1uLs8DTVXuGsy
 +coINACOeRr8=
X-Developer-Key: i=grubian2@gmail.com; a=openpgp;
 fpr=4D3C1993340D0ACEF6AF1903CACB28BA93CE71A2
X-Endpoint-Received: by B4 Relay for grubian2@gmail.com/default with
 auth_id=1963
X-Original-From: Aliaksandr Samatyia <grubian2@gmail.com>
Reply-To: grubian2@gmail.com
Content-Transfer-Encoding: 7bit

From: Aliaksandr Samatyia <grubian2@gmail.com>

A distribution may want modular drivers while keeping boolean options
at their normal defaults. allmodconfig also enables booleans. Setting
every tristate to m in a fragment would override explicit selections
and report unmet requests for unavailable drivers.

Let KCONFIG_DEFAULT_MODULES select a module for eligible tristates
during value calculation, after processing transitional symbols. The
keep-builtin mode retains built-in seed values and built-in defaults.
Leave explicit fragment values, choices and kernels without module
support alone.

OpenAI Codex helped design, implement and test this change.

Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-doc@vger.kernel.org
Signed-off-by: Aliaksandr Samatyia <grubian2@gmail.com>
---
 Documentation/kbuild/kconfig.rst           |  7 +++++++
 scripts/kconfig/confdata.c                 | 30 ++++++++++++++++++++++++++++++
 scripts/kconfig/expr.h                     |  2 ++
 scripts/kconfig/symbol.c                   |  7 +++++++
 scripts/kconfig/tests/fragment/__init__.py | 16 ++++++++++++++++
 5 files changed, 62 insertions(+)

diff --git a/Documentation/kbuild/kconfig.rst b/Documentation/kbuild/kconfig.rst
index 55f46e598..d0374fb09 100644
--- a/Documentation/kbuild/kconfig.rst
+++ b/Documentation/kbuild/kconfig.rst
@@ -99,6 +99,13 @@ Environment variables for ``*config``:
 
         make KCONFIG_FRAGMENT="$PWD/local.config" defconfig
 
+``KCONFIG_DEFAULT_MODULES``
+    When applying a fragment, set this to ``1`` to prefer modules for
+    selectable tristates, overriding seed values. Use ``keep-builtin``
+    to retain built-in seed values and built-in defaults. Explicit
+    fragment settings, migrated settings and choices take precedence.
+    This has no effect when modules are disabled.
+
 Environment variables for ``{allyes/allmod/allno/alldef/rand}config``:
 
 ``KCONFIG_ALLCONFIG``
diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
index c9974eceb..bd5c080ba 100644
--- a/scripts/kconfig/confdata.c
+++ b/scripts/kconfig/confdata.c
@@ -617,6 +617,34 @@ static bool fragment_check(struct fragment_entry *e)
 	return e->optional;
 }
 
+static int conf_default_modules(void)
+{
+	const char *mode = getenv("KCONFIG_DEFAULT_MODULES");
+	struct symbol *sym;
+	bool keep;
+
+	if (!mode || !*mode)
+		return 0;
+	keep = !strcmp(mode, "keep-builtin");
+	if (!keep && strcmp(mode, "1")) {
+		fprintf(stderr, "invalid KCONFIG_DEFAULT_MODULES: %s\n", mode);
+		return 1;
+	}
+	if (sym_get_tristate_value(modules_sym) != yes)
+		return 0;
+
+	for_all_symbols(sym) {
+		if (sym->type != S_TRISTATE || sym->flags & (SYMBOL_FRAGMENT | SYMBOL_TRANS) ||
+		    sym_is_choice_value(sym) || sym_is_choice(sym) ||
+		    (keep && sym->def[S_DEF_USER].tri == yes))
+			continue;
+		sym->flags &= ~SYMBOL_DEF_USER;
+		sym->def[S_DEF_USER].tri = no;
+		sym->flags |= keep ? SYMBOL_KEEP_BUILTIN : SYMBOL_DEFAULT_MOD;
+	}
+	return 0;
+}
+
 int conf_read_fragment(const char *path)
 {
 	size_t size = 0;
@@ -695,6 +723,8 @@ int conf_read_fragment(const char *path)
 	}
 
 	sym_calc_value(modules_sym);
+	if (conf_default_modules())
+		goto fail;
 	sym_clear_all_valid();
 	list_for_each_entry(e, &entries, link) {
 		sym_calc_value(e->sym);
diff --git a/scripts/kconfig/expr.h b/scripts/kconfig/expr.h
index cdf6b353e..75515675d 100644
--- a/scripts/kconfig/expr.h
+++ b/scripts/kconfig/expr.h
@@ -153,6 +153,8 @@ struct symbol {
 
 /* Only set for the final configuration with a fragment. */
 #define SYMBOL_FRAGMENT     0x0002  /* explicitly requested */
+#define SYMBOL_DEFAULT_MOD  0x0004  /* prefer a module when available */
+#define SYMBOL_KEEP_BUILTIN 0x0010  /* prefer a module unless default y */
 
 /* Set when symbol.def[] is used */
 #define SYMBOL_DEF        0x10000  /* First bit of SYMBOL_DEF */
diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
index 27138252c..b6706309d 100644
--- a/scripts/kconfig/symbol.c
+++ b/scripts/kconfig/symbol.c
@@ -570,6 +570,13 @@ void sym_calc_value(struct symbol *sym)
 		}
 	}
 
+	/* Apply module defaults only after honoring migrated user values. */
+	if (!sym_has_value(sym) &&
+	    ((sym->flags & SYMBOL_DEFAULT_MOD) ||
+	     ((sym->flags & SYMBOL_KEEP_BUILTIN) && newval.tri != yes)) &&
+	    sym_tristate_within_range(sym, mod))
+		newval.tri = mod;
+
 	sym->curr = newval;
 	sym_validate_range(sym);
 
diff --git a/scripts/kconfig/tests/fragment/__init__.py b/scripts/kconfig/tests/fragment/__init__.py
index 157f00c46..99955e275 100644
--- a/scripts/kconfig/tests/fragment/__init__.py
+++ b/scripts/kconfig/tests/fragment/__init__.py
@@ -105,3 +105,19 @@ def test_fragment_errors(conf, tmp_path):
     assert 'CONFIG_HIDDEN=y\n' in conf.config
     assert apply(conf, tmp_path, 'CONFIG_HIDDEN=y\nCONFIG_ENABLE=y\n') == 0
     assert 'CONFIG_HIDDEN=y\n' in conf.config
+
+
+def test_modules(conf, tmp_path):
+    assert apply(conf, tmp_path, '', KCONFIG_DEFAULT_MODULES='1') == 0
+    assert 'CONFIG_DRIVER=m\n' in conf.config
+    assert 'CONFIG_BUILTIN=m\n' in conf.config
+    assert apply(conf, tmp_path, '', KCONFIG_DEFAULT_MODULES='keep-builtin') == 0
+    assert 'CONFIG_DRIVER=m\n' in conf.config
+    assert 'CONFIG_BUILTIN=y\n' in conf.config
+    assert apply(conf, tmp_path, 'CONFIG_MODULES=n\n',
+                 KCONFIG_DEFAULT_MODULES='1') == 0
+    assert '# CONFIG_DRIVER is not set\n' in conf.config
+    assert apply(conf, tmp_path, 'CONFIG_DRIVER=n\n',
+                 KCONFIG_DEFAULT_MODULES='1') == 0
+    assert '# CONFIG_DRIVER is not set\n' in conf.config
+    assert apply(conf, tmp_path, '', KCONFIG_DEFAULT_MODULES='invalid') != 0

-- 
2.56.1


