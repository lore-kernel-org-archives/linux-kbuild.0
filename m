Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634074;
	b=1FoU+FLoAzSBmRswRpP8o95a66SGXTmv0e4GZGthG6UHTXsp8FnoYQ2hnBKVCkAYk5GT
	 qgSe40c3G2htgfQohcNsIC6S368lVNLxcSVVjQ4UMB7GYhvpWZB4/RLPmE41KcPV226eW
	 UWfeWhTzOf8CTGpw1MB/d0Qlg17wV+TZD+fXUQYc3ids8B0g9x+45h9oJsmSnl5xSVnSt
	 iOg0uEWLA6DURthLRVEWlqRbOBJQanaBubjODYNsNIA2OJPWWdeENmQCOegNdoCVLPUXN
	 Iy0IXDrCvTGWXXes9ALRzlrGRLZKQFU1AqQL//Vw+mV59/HCNYY5BEO8MRobfMQauoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JQ28T1ocg15Vf2OUnbSBNvVCZ39vGAdwg1jPriseJfo=;
	b=DPzk9BeQXCbrBzB9u9OlP2zMXnOkL7EeetAVaTuTm6OQ1dcvWFZyxU1TtWbUFBFbNodB
	 Ni49Jddlo2hrFOzrE1R8G8YLaPKLRHcGnYw3w4UwAKyCG6uu3yDw+G/7jZORpOugt1Ive
	 EwWuBhIDcMsgyKG9NioXJ05NhelyXbYwyg1LHzL0vIWdFRjAl1B49meX3RW0WzDu1pPa/
	 NRVof3Ua7nupUx/FsIfIs9fg0udZSzRmHPzRu5LKDTCD3AaFPWltw649M1fbQAAqBmgvw
	 Zk7kUJBJovanM7xr2BgW+KJ7ARcqiCqycDbv9c6P9DEsRZTzpKl4QjR8qTkSx9+DBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPTTZRXD;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6ADE606A32E
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 22:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6ADE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPTTZRXD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so636615f8f.2
        for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 14:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634072; x=1798238872; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQ28T1ocg15Vf2OUnbSBNvVCZ39vGAdwg1jPriseJfo=;
        b=pPTTZRXDtWGXq+QJ6jJmmh5N+cgxqICo4vwCJj1JYzQkUwc43g8CrBQEpEvv589l9D
         7oJKDkEn6wXyUFk3ME/K6b6xc3qWtYrimCCr5PJzZDX+OxvrvnIq7twlBU6pR2svAvAN
         +eJlKM4N0cOVOg3uJCipVhCX78/rozcctiAZ799tFmI6OnTM3FtiUNkljWz7A/dmnz6r
         6Y+vJfFCKIjZIBoxXrZYjb9cvscSVdix1m7YgnFpwo5nHUdrvxB3zAha2htM1gFW8rQA
         ChCXZF36DFq2QQyEBXaiwFTxrjRaq2/b7fUZNik5GjRdg4kUeoWexqsHTS2aeLKvRVLP
         KpOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634072; x=1798238872;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQ28T1ocg15Vf2OUnbSBNvVCZ39vGAdwg1jPriseJfo=;
        b=Jm4anplRdi/nf7IugrizAHJSngtlHV3YCwN9DZplo8En+pVb8bBz8myyIJyv3MlwP5
         zJrWZW52w277Qts6RdB5qQnZtL5xzC0u3wFtJ5y6KV4koTTSRUvk2RUCcpZgODnGAbFB
         Wd8PBizsma3+iE2Ek7ezS/oiPdA06kp76xa6FuK1YB/G8ANCdcNibWxOtHCmDQsteBWk
         4Rby9WRPJtDesjRSa35U0vfEV/fX+viPVsUSYh3zKBLwn0iUQ7DWMZCQlWFK7PemKREj
         YL6MPSHlvl6Hsm4SGOHqpIFVPt91bAnREU60SHFgXel2moB+63eslrcIUsm85UqJVxMz
         I/Ng==
X-Forwarded-Encrypted: i=1; AL+hErH+y0uLzI0YPrXmzsruNj3D9uwimupl9DFrnbi4TViiM8ukZtoKO3XVflfE0kClQePLaxSiQ5gOjRkin0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyDe+KxM//oDBrt/vWa0905nBT8J2paZT0a7IZ8cdn6ttQEgle
	jFntEaXIzie9ex0N1IJ6fF7pUMyNuuVSvNH3fz/lZWX9GHxgEUak4m5P
X-Gm-Gg: AZFdTZfkXma82pZmiUNUuz9uFgHxtDzHNzjG2b2hRvfAUrc0OotcqBa0wKzKBACcdiO
	8hsH9bDQicTTwQMIjGwSWyZmoLEt9N61//Yc29fvEhUN1J4aTwEm73+OkQnFoD+7ak7DL5u4IpP
	eXWOMNsEM3m6KaIMjvQck/SGOAxjisfmIaGKaYTC9RKZB1mYGDN+/+vJlzLJNdoy5YGxdeQodpi
	2oaWC9lUGVcANvrhh4xiKQwNNIahwLQHsZODiuqHlrzGqGrhq0B0+0bkZEBPZ+bfm84rV9FHzlq
	62utpjv1fxcImx0Ed3LKYpAO6mu8HOsvUXvKaaYSygo7L3s4z2hxgLk6MbAPQ0hvNye83/JYFtz
	z3ExSE1U/9CyWMiP6uFq2c6dgwYkNDWj64RsHDvunSmRvNLj9slCHBYFOP98LoXvoD+Je9PVSIm
	cM/KKaDd2yMc9f8mHLFfeqlwq71n3hUx3X0BsrJ4vOCCt9OrsAaiCX9Mni2RZNxc5Uf9aTMMgWy
	6KmWaoYjb7eUhOYy/wTvA49WA1dQhYbSaQVYAfS+8ixT675aM/u3lr4HVd9+8zWiBEQpVna58bw
	XntpSUw5iTdlrth9/S4YtENHzyYX76FnPHa5FYTmdn4oGRUrS4BWoSDbYQ2dfQxODNo6Wh92Srh
	4FieXJj11dpGSuv6w6jnURC8v0yPK+pXvUC3UmQ==
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4ec1a8836c8mr11888648f8f.2.1797634071701;
        Fri, 18 Dec 2026 14:47:51 -0800 (PST)
Received: from [127.0.0.2] (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm12879158f8f.56.2026.12.18.14.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:47:51 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
Date: Fri, 18 Dec 2026 22:46:34 +0000
Subject: [PATCH] kconfig: allow but ignore dependencies for transitional
 options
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-transitional_ignore_deps-v1-1-ff0056697757@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQqDMBBEryL73VATWtFepRRJdNRtJUo2FkG8e
 2P9Gt4w8zYSBIbQI9so4MvCk0+gLxk1g/U9FLeJyeSm0EaXKgbrhWOa2bHm3k8BdYtZlLmjqNC
 VVX7TlO5zQMfrX/18nSyLe6OJh+9YOCtQLvma4ag+buGxvZ6hPNaoFi/RuhG07z/2cRw8qgAAA
 A==
X-Change-ID: 20261218-transitional_ignore_deps-25e69ef89041
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, jani.nikula@intel.com, 
 kees@kernel.org, vegard.nossum@oracle.com, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kbuild@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10364;
 i=julianbraha@gmail.com; h=from:subject:message-id;
 bh=hPFwyFk5s9fXuMmEoQ4BG/J6pYI6DKG8xWZWnY2cJkg=;
 b=owGbwMvMwCV2ZGrzIdbiQgXG02pJDNmqO0SZHuk0z2/quvBI9eGk29rHPnQrbGAVnPIvf8Kcx
 dohlcKnOkpZGMS4GGTFFFl+rbJM/f3aQ1ywxtcZZg4rE8gQBi5OAZhI9HaGf5p6744Y/57Zp861
 a3GX50mHeTvnfu299O7S7OuPbpWcuX+N4a/QSidRR0PBWjPm+5XXjjpzLPgQlMPlf0lC+M9dYd9
 CHUYA
X-Developer-Key: i=julianbraha@gmail.com; a=openpgp;
 fpr=DEF5E89D3A6C6B7C39450AA90664101D2FC252D1

'transitional' options are intended not to be used with other properties,
but rather to act as simple passthrough options. However, as reported by
Jani, this has led 'transitional' to be unusable within if..endif block
dependencies, thus making it entirely unusable in some subsystems, like
DRM.

Allow 'transitional' options to have dependencies, but ignore them for
everything other than submenu rendering, ensuring that subsequent options
with the same dependency continue to render properly.

Warn for 'transitional' options with an explicit 'depends on', as this is
most likely a mistake on the user's part.

Update tests and docs, accordingly.

Reported-by: Jani Nikula <jani.nikula@intel.com>
Closes: https://lore.kernel.org/linux-kbuild/782a2b14339bf1c3406375d8750d27af38175f5d@intel.com/
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Kconfig is complicated, so here's how this works:

To allow transitional options to have dependencies, we remove the existing
dependency check in transitional_check_sanity(). Then, to ensure they are
ignored i.e. to prevent recursive dependency false alarms, we clear the
dependencies in conf_parse(), after submenu rendering used them in
menu_finalize().

To warn on an explicit 'depends on' used with 'transitional', we move the
call to transitional_check_sanity() earlier (right before menu_finalize()),
where dependencies get inherited from elsewhere (like 'menu' and
'if..endif').
---
 Documentation/kbuild/kconfig-language.rst          |  1 +
 scripts/kconfig/parser.y                           | 32 ++++++++++++++--------
 scripts/kconfig/tests/auto_submenu/Kconfig         | 12 +++++++-
 scripts/kconfig/tests/err_transitional/Kconfig     |  2 +-
 scripts/kconfig/tests/err_transitional/__init__.py |  5 ++--
 .../kconfig/tests/err_transitional/expected_stderr |  4 +--
 scripts/kconfig/tests/transitional/Kconfig         | 30 +++++++++++++++++---
 scripts/kconfig/tests/transitional/__init__.py     |  2 ++
 scripts/kconfig/tests/transitional/expected_config |  1 +
 scripts/kconfig/tests/transitional/initial_config  |  1 +
 10 files changed, 69 insertions(+), 21 deletions(-)

diff --git a/Documentation/kbuild/kconfig-language.rst b/Documentation/kbuild/kconfig-language.rst
index 00402d43e0dc..dc84a613c183 100644
--- a/Documentation/kbuild/kconfig-language.rst
+++ b/Documentation/kbuild/kconfig-language.rst
@@ -265,6 +265,7 @@ applicable everywhere (see syntax).
   - Is processed normally during configuration (values are read and used)
   - Can be referenced in default expressions of other symbols
   - Is not written to new .config files
+  - Dependencies are possible for submenu rendering, but otherwise ignored
   - Cannot have any other properties (it is a pass-through option)
 
   Example migration from OLD_NAME to NEW_NAME::
diff --git a/scripts/kconfig/parser.y b/scripts/kconfig/parser.y
index ecb18c213d83..074c7656a99d 100644
--- a/scripts/kconfig/parser.y
+++ b/scripts/kconfig/parser.y
@@ -504,14 +504,9 @@ static int transitional_check_sanity(const struct menu *menu)
 	if (!menu->sym || !(menu->sym->flags & SYMBOL_TRANS))
 		return 0;
 
-	/* Check for depends and visible conditions. */
-	if ((menu->dep && !expr_is_yes(menu->dep)) ||
-	    (menu->visibility && !expr_is_yes(menu->visibility))) {
-		fprintf(stderr, "%s:%d: error: %s",
-			menu->filename, menu->lineno,
-			"transitional symbols can only have help sections\n");
-		return -1;
-	}
+	if (menu->dep)
+		menu_warn(menu, "dependencies will not affect transitional '%s'",
+			  menu->sym->name);
 
 	/* Check for any property other than "help". */
 	for (prop = menu->sym->prop; prop; prop = prop->next) {
@@ -593,17 +588,32 @@ void conf_parse(const char *name)
 		menu_add_prompt(P_MENU, "Main menu", NULL);
 	}
 
+	menu_for_each_entry(menu) {
+		if (transitional_check_sanity(menu))
+			yynerrs++;
+	}
+
 	yynerrs += menu_finalize();
 
+	/*
+	 * The dependencies of transitional options have been necessary for
+	 * proper submenu rendering of subsequent entries. Now clear them,
+	 * because dependencies have no effect on transitional options.
+	 */
+	menu_for_each_entry(menu) {
+		if (!menu->sym || !(menu->sym->flags & SYMBOL_TRANS))
+			continue;
+
+		menu->dep = NULL;
+		menu->sym->dir_dep.expr = NULL;
+	}
+
 	menu_for_each_entry(menu) {
 		struct menu *child;
 
 		if (menu->sym && sym_check_deps(menu->sym))
 			yynerrs++;
 
-		if (transitional_check_sanity(menu))
-			yynerrs++;
-
 		if (menu->sym && sym_is_choice(menu->sym)) {
 			menu_for_each_sub_entry(child, menu)
 				if (child->sym && choice_check_sanity(child))
diff --git a/scripts/kconfig/tests/auto_submenu/Kconfig b/scripts/kconfig/tests/auto_submenu/Kconfig
index b20761edc2f4..f60af1ae18dd 100644
--- a/scripts/kconfig/tests/auto_submenu/Kconfig
+++ b/scripts/kconfig/tests/auto_submenu/Kconfig
@@ -18,9 +18,17 @@ config A0_0
 	  Submenus are created recursively.
 	  This should be a submenu of A0.
 
+if A
+
+config OLD_A
+	bool
+	transitional
+	help
+	  OLD_A should not be rendered in the submenu of A, but later entry A1
+	  should be.
+
 config A1
 	bool "A1"
-	depends on A
 	default y
 	help
 	  This should line up with A0.
@@ -39,6 +47,8 @@ config A1_1
 
 endchoice
 
+endif # A
+
 config B
 	bool "B"
 	help
diff --git a/scripts/kconfig/tests/err_transitional/Kconfig b/scripts/kconfig/tests/err_transitional/Kconfig
index a75ed3b2fe5e..682828e37e0e 100644
--- a/scripts/kconfig/tests/err_transitional/Kconfig
+++ b/scripts/kconfig/tests/err_transitional/Kconfig
@@ -34,7 +34,7 @@ config BAD_DEPENDS
 	transitional
 	depends on OTHER_SYMBOL
 	help
-	  This transitional symbol illegally has a depends.
+	  Dependencies do nothing on transitional symbols.
 
 config BAD_RANGE
 	int
diff --git a/scripts/kconfig/tests/err_transitional/__init__.py b/scripts/kconfig/tests/err_transitional/__init__.py
index 7dffb5b0833f..3d7aae019870 100644
--- a/scripts/kconfig/tests/err_transitional/__init__.py
+++ b/scripts/kconfig/tests/err_transitional/__init__.py
@@ -2,8 +2,9 @@
 """
 Test that transitional symbols with invalid properties are rejected.
 
-Transitional symbols can only have help sections. Any other properties
-(default, select, depends, etc.) should cause a parser error.
+Transitional symbols should only have help sections. 'depends on' should
+cause a warning. Any other properties (default, select, etc.) should cause
+a parser error.
 """
 
 def test(conf):
diff --git a/scripts/kconfig/tests/err_transitional/expected_stderr b/scripts/kconfig/tests/err_transitional/expected_stderr
index ba317850c043..dac29a1b3527 100644
--- a/scripts/kconfig/tests/err_transitional/expected_stderr
+++ b/scripts/kconfig/tests/err_transitional/expected_stderr
@@ -1,7 +1,7 @@
-Kconfig:46: warning: config symbol defined without type
 Kconfig:7: error: transitional symbols can only have help sections
 Kconfig:14: error: transitional symbols can only have help sections
 Kconfig:21: error: transitional symbols can only have help sections
 Kconfig:28: error: transitional symbols can only have help sections
-Kconfig:32: error: transitional symbols can only have help sections
+Kconfig:32: warning: dependencies will not affect transitional 'BAD_DEPENDS'
 Kconfig:42: error: transitional symbols can only have help sections
+Kconfig:46: warning: config symbol defined without type
diff --git a/scripts/kconfig/tests/transitional/Kconfig b/scripts/kconfig/tests/transitional/Kconfig
index faa4d396f828..ffd00d19bf6c 100644
--- a/scripts/kconfig/tests/transitional/Kconfig
+++ b/scripts/kconfig/tests/transitional/Kconfig
@@ -12,10 +12,6 @@ config NEW_BOOL
 	bool "New bool option"
 	default OLD_BOOL
 
-config OLD_BOOL
-	bool
-	transitional
-
 config NEW_TRISTATE
 	tristate "New tristate option"
 	default OLD_TRISTATE
@@ -130,3 +126,29 @@ config OLD_CONDITIONAL_DEFAULT
 
 config REGULAR_OPTION
 	bool "Regular option"
+
+# Test that transitional ignores dependencies
+
+config DISABLED
+	bool
+	default n
+
+if DISABLED
+
+config OLD_BOOL
+	bool
+	transitional
+
+endif
+
+config NEW_NOT_RECURSIVE
+	bool "New option"
+	default OLD_NOT_RECURSIVE
+
+if NEW_NOT_RECURSIVE
+
+config OLD_NOT_RECURSIVE
+	bool
+	transitional
+
+endif
diff --git a/scripts/kconfig/tests/transitional/__init__.py b/scripts/kconfig/tests/transitional/__init__.py
index b50ba2397548..26c0ccdb24f3 100644
--- a/scripts/kconfig/tests/transitional/__init__.py
+++ b/scripts/kconfig/tests/transitional/__init__.py
@@ -9,11 +9,13 @@ This tests that:
 - NEW_* options with defaults from transitional symbols are not prompted
 - All Kconfig types work correctly: bool, tristate, string, hex, int
 - User-set NEW values take precedence over conflicting OLD transitional values
+- Dependencies are ignored
 """
 
 def test(conf):
     # Run olddefconfig to process the migration with the initial config
     assert conf.olddefconfig(dot_config='initial_config') == 0
+    assert not conf.stderr
 
     # Check that the configuration matches expected output
     assert conf.config_contains('expected_config')
diff --git a/scripts/kconfig/tests/transitional/expected_config b/scripts/kconfig/tests/transitional/expected_config
index e01f5f070a26..a8676fbcb02b 100644
--- a/scripts/kconfig/tests/transitional/expected_config
+++ b/scripts/kconfig/tests/transitional/expected_config
@@ -13,3 +13,4 @@ CONFIG_NEW_INT_PRECEDENCE=100
 # CONFIG_DEPENDENCY_TEST is not set
 # CONFIG_NEW_CONDITIONAL_DEFAULT is not set
 # CONFIG_REGULAR_OPTION is not set
+CONFIG_NEW_NOT_RECURSIVE=y
diff --git a/scripts/kconfig/tests/transitional/initial_config b/scripts/kconfig/tests/transitional/initial_config
index 68b7da672426..f9ffb6b7d543 100644
--- a/scripts/kconfig/tests/transitional/initial_config
+++ b/scripts/kconfig/tests/transitional/initial_config
@@ -18,3 +18,4 @@ CONFIG_OLD_INT_PRECEDENCE=200
 # CONFIG_OLD_DISABLED_UNSAVED is not set
 # CONFIG_DEPENDENCY_TEST is not set
 CONFIG_OLD_CONDITIONAL_DEFAULT=y
+CONFIG_OLD_NOT_RECURSIVE=y

---
base-commit: fc3c7379797c51771f3a6f02cd4d275ea7c78bfc
change-id: 20261218-transitional_ignore_deps-25e69ef89041

Best regards,
--  
Julian Braha

