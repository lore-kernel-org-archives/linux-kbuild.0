Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338184;
	b=vOLapTHWHTiX55nEErzG6NMRWgJS9MPFP+CJHqtdHbPvx1vU96NXmzfyiyCdJ6iLdumJ
	 r9by9k95o6TrZxbdEYq+2Xqza4mWpNJxbEViII4LIATgHr0uOSXLBB2ksrlitpniw9uZ3
	 k/BXZtWGHUiLPWqwWbUPbwjxR+53C55mdpAe8JdUsQrWuzbauI2RoMt8HJE1nLZI5s2kg
	 EBfNGbbaALY+tEDFQ7Mq1lJQV739gi//4V53YCEgwsIFhY+VQkbXIlHtlXEvyCp2H7YAU
	 N6bOZQ7enl/CUS+IPj+0Bd3usxMdx0RB5cszTCmqLel+LgBbhMFRT94OzquwyUXB4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338184;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LrIFU8VKn3vxXjKbgULH4m+e2BPqNOdRZp4nnE62V4=;
	b=ow0oAdK+hIY80Iln1tuAkprKbmxxnks/2s1KbmYnv2l32kOQthAb/PNz298oUnYzFc65
	 l30WOniOanlAt1Xa55QiO+kKcvv1hRQY9FVAwl+sdCmgkXAKnE0Ol1PBLA9y3Fhkvsi95
	 RAXzLXj23Gju63iuOCioZ9q53DGNN0pKJcsBrV5gFDgZxders6L4v5CGSigoUNobaYUSU
	 gNOcd1l61CsSdNnKaGF0JU18/15oLIJh6PAPdHtJCltZlHjuVXErerW4uaLuFLT3oRYtN
	 pUrazhRQ7w9HgE5bYRkTsK7Lnnhf0req//MfarlvELYY6D2Skm1K9xSxBM4nPl78l1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QXTBci3h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tyBKg6aN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41890606A32C;
	Thu,  3 Dec 2026 22:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41890606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QXTBci3h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tyBKg6aN
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338180;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8LrIFU8VKn3vxXjKbgULH4m+e2BPqNOdRZp4nnE62V4=;
	b=QXTBci3hBP0XvDzgmlzbT/2WqpkHEjTpjiSHyR5v7eu9d57K2RJKMABhSqe7D/eXAmTHRB
	MwAvJrIbiaTmlPZ0ALhVCabD7neF2deSs04srbPFYm2P8p+Y9xNpbG97V8+YQ58KyhAnH/
	uMgoNhNKLd1Tov2wG0t12DqLn90SLlMQAo14d1dNU8xcBQ91cYNLiaf/4SpJjwAwmF0k9y
	JolSCxJ4CFvn3L4UtIGXl0xjTeCKNUuP17yhzPL0uwy4126MJ6e45OdMUOFf+MDfoEanJf
	US0NlzKQ9UByDvcFfobESIzIuTPU81pBEBjLWxRpszTX81aWVMomzmceuYPfJQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338180;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8LrIFU8VKn3vxXjKbgULH4m+e2BPqNOdRZp4nnE62V4=;
	b=tyBKg6aNx/OebPy0TMVwh+5HqC3l+T6Q2ABXcxoyYTSnroVne93wFb+z/G/Rjh5nCVFZQv
	DEbDs+kqW6u+LgAQ==
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	=?UTF-8?q?Zbigniew=20J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev,
	debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v2 05/11] kconfig-audit: Split policy schema for component reuse
Date: Thu,  3 Dec 2026 23:49:06 +0100
Message-ID: <20261203224916.118064-6-darwi@linutronix.de>
In-Reply-To: <20261203224916.118064-1-darwi@linutronix.de>
References: <20261203224916.118064-1-darwi@linutronix.de>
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

Normal kconfig-audit policy files require every rule to define both
'expected' and 'severity'.  Overlay files are different: an overlay rule
may override only selected fields of an existing base rule.  Thus, a schema
for overlay files will permit these fields to be omitted.

Move common rule definitions into schema/rule.yml, where it can be used by
multiple schemas.  Add a strict schema/policy-v1.yml wrapper for complete
policy files.

Teach the checker to build a Draft7Validator with local file:// URIs so
that policy-v1.yml can resolve the new rule.yml file.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 tools/kconfig-audit/audit.py             |  56 ++++++++---
 tools/kconfig-audit/schema/policy-v1.yml | 117 ++---------------------
 tools/kconfig-audit/schema/rule.yml      | 117 +++++++++++++++++++++++
 3 files changed, 170 insertions(+), 120 deletions(-)
 create mode 100644 tools/kconfig-audit/schema/rule.yml

diff --git a/tools/kconfig-audit/audit.py b/tools/kconfig-audit/audit.py
index eac25740beca..94ff427715d1 100755
--- a/tools/kconfig-audit/audit.py
+++ b/tools/kconfig-audit/audit.py
@@ -78,7 +78,7 @@ import textwrap
 from dataclasses import dataclass, field
 from enum import Enum, auto
 from pathlib import Path
-from typing import Any, ClassVar, Final, Mapping, NoReturn, Optional
+from typing import Any, ClassVar, Final, Mapping, NoReturn, Optional, Protocol
 
 #
 # Initial sanity checks:
@@ -249,12 +249,7 @@ class Helpers:
     def validate_yaml(yaml: YamlDict, schema: Schema, f_name: str) -> None:
         """Validate a parsed YAML mapping against passed JSON Schema"""
         try:
-            # For regex validation, manually enforce a format checker
-            jsonschema.validate(
-                yaml,
-                schema,
-                format_checker=jsonschema.FormatChecker(),
-            )
+            schema.validator.validate(yaml)
         except jsonschema.exceptions.ValidationError as e:
             error(
                 f'{f_name} does not match its schema\n'
@@ -322,31 +317,68 @@ class VersionedYamlFile:
 # Schema model:
 #
 
+class YamlValidator(Protocol):
+    """Protocol for JSON Schema validators accepted by the Schema model"""
+    def validate(self, instance: YamlDict) -> None:
+        ...
+
 class Schema(YamlDict):
     """Modeled policy schema, as a YAML dictionary mapping"""
 
+    validator: YamlValidator
+
+    def __init__(self, mapping: YamlDict, validator: YamlValidator):
+        super().__init__(mapping)
+        self.validator = validator
+
 class SchemaFile:
     """json-schema.org policy schema parser (to Schema model)"""
 
     def __init__(self, schema_f: Path):
         self.schema_f = schema_f
-        self.yaml = Helpers.load_yaml(schema_f)
+        self.schema_y = Helpers.load_yaml(schema_f)
 
     def parse(self) -> Schema:
         """Parse and validate a policy schema file"""
 
-        schema = Schema(self.yaml)
+        rule_schema_f = self.schema_f.parent / 'rule.yml'
+        rule_schema_y = Helpers.load_yaml(rule_schema_f)
+
+        self._check_schema(rule_schema_f, rule_schema_y)
+        self._check_schema(self.schema_f, self.schema_y)
+
+        validator = self._create_validator({
+            rule_schema_f.resolve().as_uri(): rule_schema_y,
+        })
 
-        # Validate the schema against its own draft-07 grammar
+        return Schema(self.schema_y, validator)
+
+    @staticmethod
+    def _check_schema(schema_f: Path, schema: YamlDict) -> None:
+        """Validate passed schema against its own draft-07 metaschema"""
         try:
             jsonschema.Draft7Validator.check_schema(schema)
         except jsonschema.exceptions.SchemaError as e:
             error(
-                f'Invalid schema {self.schema_f}:\nReason: {e.message}',
+                f'Invalid schema {schema_f}:\nReason: {e.message}',
                 os.EX_DATAERR,
             )
 
-        return schema
+    def _create_validator(self, store: dict[str, YamlDict]) -> YamlValidator:
+        """Create a schema validator for resolving sibling '$ref' entries"""
+
+        resolver = jsonschema.RefResolver(
+            base_uri=self.schema_f.resolve().as_uri(),
+            referrer=self.schema_y,
+            store=store,
+        )
+
+        return jsonschema.Draft7Validator(
+            self.schema_y,
+            resolver=resolver,
+            # For regex entries validation, manually enforce a format checker
+            format_checker=jsonschema.FormatChecker(),
+        )
 
 #
 # Policy model:
diff --git a/tools/kconfig-audit/schema/policy-v1.yml b/tools/kconfig-audit/schema/policy-v1.yml
index 10672226415b..2eacb5d2f485 100644
--- a/tools/kconfig-audit/schema/policy-v1.yml
+++ b/tools/kconfig-audit/schema/policy-v1.yml
@@ -17,8 +17,8 @@ properties:
     const: Policy
 
   #
-  # Optional base URL for the documentation page used by rationale
-  # links.  See `docs_hint`.
+  # Optional base URL for the rules rationale documentation page.
+  # See `docs_hint` @ schema/rule.yml.
   #
   docs_url:
     type: string
@@ -28,112 +28,13 @@ properties:
     type: array
     minItems: 1
     items:
-      type: object
-      oneOf:
-        - required: [name]
-        - required: [name_pattern]
       allOf:
-        - if:
-            required: [name]
-          then:
-            not:
-              required: [pattern_prio]
-      required: [expected, severity]
-      additionalProperties: false
-
-      properties:
-        #
-        # Exact kernel configuration symbol to check.
-        #
-        # Example: CONFIG_PREEMPT_RT
-        #
-        name:
-          type: string
-          pattern: '^CONFIG_[A-Z0-9_]+$'
-
-        #
-        # Regex matching one or more kernel configuration symbols.
-        #
-        # Example: CONFIG_DEBUG_.*
-        #
-        name_pattern:
-          type: string
-          format: regex
-
-        #
-        # Optional priority for a pattern rule.
-        #
-        # Higher numbers imply a higher priority.  All pattern rules have a
-        # default priority of zero, so specifying a zero here is of no use.
-        #
-        pattern_prio:
-          type: integer
-          minimum: 1
-          maximum: 100
-
-        #
-        # Expected value for the matching kernel configuration option.
-        #
-        # Values:
-        #
-        #   enabled  option is expected to be enabled (built-in or module).
-        #   disabled option is expected to be either absent or unset.
-        #   neutral  option can be enabled or disabled. This is used to exempt
-        #            one or more symbols from a `name_pattern` rule.
-        #
-        expected:
-          type: string
-          enum: [enabled, disabled, neutral]
-
-        #
-        # Issue severity to report when the configuration rule is not met.
-        #
-        # Higher severities should be reserved for rules affecting correctness.
-        #
-        severity:
-          type: string
-          enum: [fatal, high, medium, low, info]
-
-        #
-        # Optional documentation anchor for this rule.
-        #
-        # The rationale URL is built from `docs_url` plus an HTML fragment
-        # identifier.
-        #
-        # If `docs_hint` is set to `config`, then the HTML fragment id is
-        # derived from the kernel configuration symbol name:
-        #
-        #   CONFIG_DRM  ->  #config-drm
-        #
-        # For example, with below docs_url:
-        #
-        #   https://docs.kernel.org/core-api/real-time/kernel-configuration.html
-        #
-        # and the symbol entry:
-        #
-        #   - name: CONFIG_DRM
-        #     expected: disabled
-        #     severity: info
-        #     docs_hint: config
-        #
-        # the rationale URL becomes:
-        #
-        #   https://docs.kernel.org/core-api/real-time/kernel-configuration.html#config-drm
-        #
-        # If `docs_hint` is any other string, that string is used directly as
-        # the HTML fragment identifier.
-        #
-        docs_hint:
-          type: string
-          anyOf:
-            - const: config
-            - pattern: '^\S+$'   # URI fragments cannot have spaces
-
-        #
-        # Optional human-readable explanation for the rule.
+        - $ref: "rule.yml#/definitions/rule"
         #
-        # This text should explain why the option is expected to have the given
-        # value, and may span multiple lines.
+        # The base schema leaves `expected` and `severity` optional so that
+        # policy overlays can contain partial rule entries without
+        # restating fields they do not override.  In a complete policy
+        # file, like this one, these fields are mandatory for every rule.
         #
-        rationale:
-          type: string
+        - type: object
+          required: [expected, severity]
diff --git a/tools/kconfig-audit/schema/rule.yml b/tools/kconfig-audit/schema/rule.yml
new file mode 100644
index 000000000000..a6b1bfdb435b
--- /dev/null
+++ b/tools/kconfig-audit/schema/rule.yml
@@ -0,0 +1,117 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+"$schema": "https://json-schema.org/draft-07/schema#"
+
+title: Schema for a single kconfig-audit policy rule
+type: object
+
+definitions:
+  rule:
+    type: object
+    oneOf:
+      - required: [name]
+      - required: [name_pattern]
+    allOf:
+      - if:
+          required: [name]
+        then:
+          not:
+            required: [pattern_prio]
+    additionalProperties: false
+
+    properties:
+      #
+      # Exact kernel configuration symbol to check.
+      #
+      # Example: CONFIG_PREEMPT_RT
+      #
+      name:
+        type: string
+        pattern: '^CONFIG_[A-Z0-9_]+$'
+
+      #
+      # Regex matching one or more kernel configuration symbols.
+      #
+      # Example: CONFIG_DEBUG_.*
+      #
+      name_pattern:
+        type: string
+        format: regex
+
+      #
+      # Optional priority for a pattern rule.
+      #
+      # Higher numbers imply a higher priority.  All pattern rules have a
+      # default priority of zero, so specifying a zero here is of no use.
+      #
+      pattern_prio:
+        type: integer
+        minimum: 1
+        maximum: 100
+
+      #
+      # Expected value for the matching kernel configuration option.
+      #
+      # Values:
+      #
+      #   enabled  option is expected to be enabled (built-in or module).
+      #   disabled option is expected to be either absent or unset.
+      #   neutral  option can be enabled or disabled. This is used to exempt
+      #            one or more symbols from a `name_pattern` rule.
+      #
+      expected:
+        type: string
+        enum: [enabled, disabled, neutral]
+
+      #
+      # Issue severity to report when the configuration rule is not met.
+      #
+      # Higher severities should be reserved for rules affecting correctness.
+      #
+      severity:
+        type: string
+        enum: [fatal, high, medium, low, info]
+
+      #
+      # Optional documentation anchor for this rule.
+      #
+      # The rationale URL is built from `docs_url` plus an HTML fragment
+      # identifier.
+      #
+      # If `docs_hint` is set to `config`, then the HTML fragment id is
+      # derived from the kernel configuration symbol name:
+      #
+      #   CONFIG_DRM  ->  #config-drm
+      #
+      # For example, with below docs_url:
+      #
+      #   https://docs.kernel.org/core-api/real-time/kernel-configuration.html
+      #
+      # and the symbol entry:
+      #
+      #   - name: CONFIG_DRM
+      #     expected: disabled
+      #     severity: info
+      #     docs_hint: config
+      #
+      # the rationale URL becomes:
+      #
+      #   https://docs.kernel.org/core-api/real-time/kernel-configuration.html#config-drm
+      #
+      # If `docs_hint` is any other string, that string is used directly as
+      # the HTML fragment identifier.
+      #
+      docs_hint:
+        type: string
+        anyOf:
+          - const: config
+          - pattern: '^\S+$'   # URI fragments cannot have spaces
+
+      #
+      # Optional human-readable explanation for the rule.
+      #
+      # This text should explain why the option is expected to have the given
+      # value, and may span multiple lines.
+      #
+      rationale:
+        type: string
-- 
2.56.0

