Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797936616;
	b=X91NE+kT13BO5Gw0Uiuc7TeCoF3so6556mMIMrRKl2URLquKa0YBCzCy/T9W2Sau3jOe
	 TuqiGcprtRRJmEApgbqaNHueIkEPRCBc3J0yzbtkNUdbdlhb3R4fXTKcXhtftr1OCPzwR
	 yDY0UUpaBTOKzFczUY+AL/GNqmHADddeJCaqkxLBPU+fKWve7fK+xr53QRWmJWlkEB+ti
	 96F1lF4aZc++NcllI5xJJFjj8Wx7/KCpJp0jEaN7WDHg3m3Dr7cSbOjSl2QXnq7YXwvn4
	 8Mi1tVsjWYJ13V3SCu7xZJds2M6ULe7NVo1W+wi5smzKuhcVG1t6qvL7d/BwGqBpVYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936616;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DGumwkB9/tsHaCWhYe4xYtSDO7Gc7vUC2dxTft4Xl1Y=;
	b=nm9CZFtnqYVP/yaHCQflKeLx2WJGR7auo/NBYTo+epshgLQsLG9pEiIhxdSWyP+iBg1e
	 7CDYl9nT1FnfeQoL+70gYQZhf4yYFH1xgCf88guznAvknmpQXOI1FT933ebafo2XmxmLx
	 weS5deR4rD1Ikz+II+mr2Nu8Fm676FmJXZ9eYg0rwelPK7sBcYpPc5x+mshlogN779CNF
	 94dk/ANuhZ2cDaRu+ShkqWxRNGPfxmUxk36G4ULy/r6tRyQIW+CGIzG/mKeHF/H5Qr5pN
	 UbVuXypRv3jF97BnPbA+8CrSFfr68uS+NifodwFcemp4wm1wrNkwlG1VeHJo4id9lkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcKfdlPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0C4606A333
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 10:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcKfdlPh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797936616;
	b=HFyl/2h78FaQRIqxzShBcMvbe3tPGiZ+k1bMf7+KMnLgb2rGNubq7uT83mT+C6zy2JVz
	 RxVHIq98nvBf1wfFyTpxJlXUgsKONYynaD4PUeQYQ8oOxWARAipIFMToolILbIosW+zZe
	 ooj4lHc+kw8Dn9oZ9NA2FYoSH6aLkHcl+GZexxoXtP3Dm3ZbiN5VLSAbYK0NVYoxpkTru
	 brxhLcPUX2i4s6LavPQgyQge1mugcNKMw7uKXIiZzdMjJ42c/JYHWLhwDksfQXBZ6oash
	 SfLrLO9qj47unjJc8TCkJqT3KLbjsC63YZlp70H1WTxY2JAX7RPvrWTGJgqnskQkLzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797936616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DGumwkB9/tsHaCWhYe4xYtSDO7Gc7vUC2dxTft4Xl1Y=;
	b=F7YighYs9E8y+F/orn/SA6u7YoZzgchIUXw5QISpG197YZa0sGLR+86woRjRwKZEkTe3
	 oNv8cMzFd/bHYVuPjfMvSOgjCGsnk9QJQyaX2AJMz2O9f22O+7JjuNuCCPU21o/eZKG/d
	 63p12miPG/GkMidoi7cBAJJWbY5AV75PHD77H+Faqr/kG40MYhScZs4UWO2NB3UjdnuUX
	 OT/7uTCIQw3rpOIjhYCsBRM22BC2DfxcAqHie0ML6I6n2LLi5pX7gDG3KzY3C1pB8rOad
	 mE+DSYso3o8b535unRWM/QIj0aoS5VlqsjS5kh9DutUiZ1ul5esLnaVlICcchvZadLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 210461F000DA;
	Tue, 22 Dec 2026 10:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936616;
	bh=DGumwkB9/tsHaCWhYe4xYtSDO7Gc7vUC2dxTft4Xl1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gcKfdlPhhIml0j70HQdmYpza/2WuaNbmZ3Nq8AC+8w9CVLBkGWg5f1i9reDu8jVtQ
	 gI3KE/ZjePME5cMxM6ILlj+B5u02hRqS7XWQgPwHJABcH7hBc33bpBz4ThIByaTggO
	 RQS4TYzseIcPbWZiSxHFApX/ElTbaicpgtQrhFzjLEYmF2CXQbOPekH8AlwmXnrMdG
	 Bcd7jjyM/hjMDlyGjYhMMqEST11WESBV4Jxmnqrk1U8lgioBiCdEjuEulZE5se1Rwt
	 oDErqSt96iaGX7eKlNOpEZkTIYQG3eYdUza3H0lUEzQVYN8hJQur3Yc7OGvMbbHlxp
	 OP99ND3M3Gb2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A65E256728;
	Tue, 22 Dec 2026 10:50:15 +0000 (UTC)
From: Aliaksandr Samatyia via B4 Relay <devnull+grubian2.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 12:50:09 +0200
Subject: [PATCH RFC 1/3] kconfig: share assignment parsing between
 configuration readers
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
Message-Id: <20261222-kconfig-fragments-rfc-v5-v1-1-80e5089793c3@gmail.com>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org, 
 Aliaksandr Samatyia <grubian2@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5436; i=grubian2@gmail.com;
 h=from:subject:message-id;
 bh=7Ypt/U8FV0S3Scj9QXifIdY9FmVOIGr+0hJqgoVKThA=;
 b=owJ4nJvAy8zAJXbqtMauyecKFzGeVktiyNYKfTqljkPsR2G8wJvHjxYWT1TT/XbyRPbVII+uO
 asOW9ZunxXTUcrCIMbFICumyOJrIznZhJfr3Lf1kswwc1iZQIYwcHEKwETOXGFk+G/zd5Vz2asc
 lpUsX0VPf6/sdX+2Lky4bmZR9lp5T2F7HUaGw855GtoPuW0D33/4G72L8eyrogjDUMGwaewvtv4
 p/yjLDABGAEtu
X-Developer-Key: i=grubian2@gmail.com; a=openpgp;
 fpr=4D3C1993340D0ACEF6AF1903CACB28BA93CE71A2
X-Endpoint-Received: by B4 Relay for grubian2@gmail.com/default with
 auth_id=1963
X-Original-From: Aliaksandr Samatyia <grubian2@gmail.com>
Reply-To: grubian2@gmail.com
Content-Transfer-Encoding: 7bit

From: Aliaksandr Samatyia <grubian2@gmail.com>

Separate splitting a line into a symbol name and value from looking up
the symbol and deciding what to do with an invalid assignment. This
lets a fragment reader reuse the .config syntax while treating malformed
input as an error.

Decode quoted strings in place with separate read and write pointers.
This also avoids moving the rest of the line for each escaped character.
Keep the existing treatment of unquoted .config strings and unescaped
auto.conf values.

OpenAI Codex helped design, implement and test this change.

Signed-off-by: Aliaksandr Samatyia <grubian2@gmail.com>
---
 scripts/kconfig/confdata.c | 102 +++++++++++++++++++++++----------------------
 1 file changed, 52 insertions(+), 50 deletions(-)

diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
index 2227d89d6..b4a339080 100644
--- a/scripts/kconfig/confdata.c
+++ b/scripts/kconfig/confdata.c
@@ -306,9 +306,34 @@ static const char *conf_get_rustccfg_name(void)
 	return name ? name : "include/generated/rustc_cfg";
 }
 
-static int conf_set_sym_val(struct symbol *sym, int def, int def_flags, char *p)
+/* Return 1 for an assignment, 0 for a comment or blank line, -1 for malformed input. */
+static int conf_parse_line(char *line, char **name, char **value)
 {
-	char *p2;
+	const char *prefix = CONFIG_;
+	size_t len = strlen(prefix);
+	bool unset = !strncmp(line, "# ", 2);
+	char *p = unset ? line + 2 : line;
+	char *end;
+
+	if (!*line || (*line == '#' && !unset))
+		return 0;
+	if (strncmp(p, prefix, len))
+		return unset ? 0 : -1;
+	p += len;
+	end = strchr(p, unset ? ' ' : '=');
+	if (!end || (unset && strcmp(end, " is not set")))
+		return -1;
+
+	*end = '\0';
+	*name = p;
+	*value = unset ? "n" : end + 1;
+	return 1;
+}
+
+static int conf_set_sym_val(struct symbol *sym, int def, char *p)
+{
+	int def_flags = SYMBOL_DEF << def;
+	bool from_config = def != S_DEF_AUTO;
 
 	switch (sym->type) {
 	case S_TRISTATE:
@@ -329,33 +354,36 @@ static int conf_set_sym_val(struct symbol *sym, int def, int def_flags, char *p)
 			sym->flags |= def_flags;
 			break;
 		}
-		if (def != S_DEF_AUTO)
+		if (from_config)
 			conf_warning("symbol value '%s' invalid for %s",
 				     p, sym->name);
 		return 1;
 	case S_STRING:
-		/* No escaping for S_DEF_AUTO (include/config/auto.conf) */
-		if (def != S_DEF_AUTO) {
-			if (*p++ != '"')
-				break;
-			for (p2 = p; (p2 = strpbrk(p2, "\"\\")); p2++) {
-				if (*p2 == '"') {
-					*p2 = 0;
-					break;
+		/* auto.conf is unescaped. */
+		if (from_config && *p == '"') {
+			char *src, *dst = p;
+
+			for (src = p + 1; *src && *src != '"'; src++) {
+				if (*src == '\\') {
+					src++;
+					if (!*src)
+						break;
 				}
-				memmove(p2, p2 + 1, strlen(p2));
+				*dst++ = *src;
 			}
-			if (!p2) {
+			if (*src != '"') {
 				conf_warning("invalid string found");
 				return 1;
 			}
+			*dst = '\0';
+		} else if (from_config) {
+			return 0;
 		}
 		/* fall through */
 	case S_INT:
 	case S_HEX:
 		if (sym_string_valid(sym, p)) {
-			if (def != S_DEF_AUTO &&
-			    !sym_string_check_bounds(sym, p))
+			if (from_config && !sym_string_check_bounds(sym, p))
 				/* hex uses 64-bit unsigned integer */
 				conf_warning("value '%s' for %s is outside the 64-bit %s integer bounds",
 					     p, sym->name,
@@ -363,7 +391,7 @@ static int conf_set_sym_val(struct symbol *sym, int def, int def_flags, char *p)
 			sym->def[def].val = xstrdup(p);
 			sym->flags |= def_flags;
 		} else {
-			if (def != S_DEF_AUTO)
+			if (from_config)
 				conf_warning("symbol value '%s' invalid for %s",
 					     p, sym->name);
 			return 1;
@@ -403,7 +431,8 @@ int conf_read_simple(const char *name, int def)
 	char *p, *val;
 	struct symbol *sym;
 	int def_flags;
-	const char *warn_unknown, *sym_name;
+	char *sym_name;
+	const char *warn_unknown;
 
 	warn_unknown = getenv("KCONFIG_WARN_UNKNOWN_SYMBOLS");
 	if (name) {
@@ -484,41 +513,14 @@ int conf_read_simple(const char *name, int def)
 
 	while (getline_stripped(&line, &line_asize, in) != -1) {
 		struct menu *choice;
+		int parsed;
 
 		conf_lineno++;
-
-		if (!line[0]) /* blank line */
+		parsed = conf_parse_line(line, &sym_name, &val);
+		if (parsed <= 0) {
+			if (parsed < 0 && *line != '#')
+				conf_warning("unexpected data: %s", line);
 			continue;
-
-		if (line[0] == '#') {
-			if (line[1] != ' ')
-				continue;
-			p = line + 2;
-			if (memcmp(p, CONFIG_, strlen(CONFIG_)))
-				continue;
-			sym_name = p + strlen(CONFIG_);
-			p = strchr(sym_name, ' ');
-			if (!p)
-				continue;
-			*p++ = 0;
-			if (strcmp(p, "is not set"))
-				continue;
-
-			val = "n";
-		} else {
-			if (memcmp(line, CONFIG_, strlen(CONFIG_))) {
-				conf_warning("unexpected data: %s", line);
-				continue;
-			}
-
-			sym_name = line + strlen(CONFIG_);
-			p = strchr(sym_name, '=');
-			if (!p) {
-				conf_warning("unexpected data: %s", line);
-				continue;
-			}
-			*p = 0;
-			val = p + 1;
 		}
 
 		sym = sym_find(sym_name);
@@ -543,7 +545,7 @@ int conf_read_simple(const char *name, int def)
 		if (sym->flags & def_flags)
 			conf_warning("override: reassigning to symbol %s", sym->name);
 
-		if (conf_set_sym_val(sym, def, def_flags, val))
+		if (conf_set_sym_val(sym, def, val))
 			continue;
 
 		if (def != S_DEF_USER)

-- 
2.56.1


