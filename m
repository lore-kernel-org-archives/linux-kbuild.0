Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540505;
	b=JkoGUIWpjWeMMVbcWh/P+hkCeokSMnGdXniXTqNnuC9/I8CuOK7pA6AlH+m5JCVIwr2m
	 1G4Bt6bIanCW1ZkDU4DmM5V34BQAr190TpqjbFNNu0z+T0+5yuGpi8IbKvhSDxc7m2PVH
	 bOnjCXHckJ7+TxEu8rJedSjfJxSxmYo2PeMAIfNi4ksIgXih6FkpScPOW0UguSdfKEhRy
	 VoegaqW9mil+C/ENGJazFsjUaa0/Pm4gTA9FVYcvr3VasabUjZi0qypLtORgtigx3B6yv
	 wJipwDkIVA8pMBTSzKC/6j0XBgYeQd71WHvDkT+xI9RbRVzjF+8+tAglCH9L1ZDfkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nVU8l0AlwnlUy0g6N9Nhg1u1ZxO6BfzXBGQtAfFNQPc=;
	b=LSeaiKXwkQfdA7ksVfCt4YCDnn7vp083NAIEladEeubkJrpX+fvHWbVerk0F4JI9f6P1
	 yxjpq/0KOcVDz3H9XeY8F5RO3tix0EoOnL0UTGtVp8qS0i/X07+TRz7R4IpNPjNMebgga
	 ZAh1Q+yF8C+aknn7TQEzv+QJT+6ptNSROQW94w2JMzG9C0+unBxrTqOxOBApSazV2/+Bq
	 mdifHom3Y9WZQVYMity8zM7G+7TL8r4vwHR+1yN5yyYQoq3kQVWkwqN7w3c1fNcfl8v10
	 WT417bTqr2ywRzoxaEBlzEYph9JD227PWzcAPgSfzvHOSonKIlDSmySqZSVDIMYqSpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJeWYtQT;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6624D606A338
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 20:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6624D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJeWYtQT
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58047a75c63so353111b6e.0
        for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 12:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540504; x=1798145304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVU8l0AlwnlUy0g6N9Nhg1u1ZxO6BfzXBGQtAfFNQPc=;
        b=YJeWYtQToNpYEgB7Oeo5i2dV28RgkiHDQBhecEDaMDDYOd9YgZn4k5OygdHwmeF9y+
         xCcYT99BnI1DRNJNyy3wH/jBS5uhA1gIGsH/4qMLrP9+CyLJ1BzeGNT7ojVgfDaPN+qq
         LAybFTpDKCY6OFy6AI3m9FxHtPRC1N1Ltl0vV/8fF90/xpqoqkyzfpKuChIKXCOl/Z7h
         qpHZSDxraBbRC60p+cvUagmotqIEogxLIlrzqclIW0Q3q0zKyFtyZXux7JI4V1aUZX9Y
         Ire5v9LmkVDV4TxaVNRHoA5StOX/kSH1QIkF0fqoqb3lDUqy2EM2iWGJRT2ZloNSTPkC
         rvBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540504; x=1798145304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVU8l0AlwnlUy0g6N9Nhg1u1ZxO6BfzXBGQtAfFNQPc=;
        b=iOLYiDB3vB89Wrq0NcwBcjVzXiWgSkE+WGwHYPak365l43xB68vEYwWq+xdmAPwZ8O
         aQggxoYDM37/s8u5HWY1CYGATm0BmQ2ruuqKETIFUNIBmdmhqvN+rD7xDkYTPce+QNJx
         NjBbrreRoLTlzP03zJCBCisBesSeuSttjpdWGUEJis3yL8z0J4dC5VK5eImMNCzEZa0B
         rJQYLOaUE6BiW4SkxyWJ53L+CanrLr9B/xMAddi0MK6uC7sKFgs8zarOOVnmlCmdRsCu
         9A6svsyXloXPLInAbl9GCYhIlWVTa5QgH67le/foabYJbow8f6Dwhg0nrC1diSI3Pe54
         kx8w==
X-Forwarded-Encrypted: i=1; AL+hErHjAKbsMzzvrV1R/vflEPR/JVk66Q4fHaWanVwwkEvIGAfQakYA+rGLLtC3I4+Qk5evZE0qzCrhuK4Jdow=@vger.kernel.org
X-Gm-Message-State: AB4q+uE//1Mu2RGWzd1rL2zZOw4ZGdHgYDlRnieC9FTpsnQIJlno5NCE
	Js3qYhn2y6crpaDwyA/8xSDtWJWmjAdSfXX1ymDjgua91hmc9e4JB4j1
X-Gm-Gg: AZFdTZfrOud74XnZX5VdvbAlgWfZM9odYkWzoihdFz4S3sDAbAMDpT8hfJnWefHzOyO
	5s03XdpqQqcc4C91kIam7vrT29VQtmQp4ADK1J0h6doePuyKrmKvDxjU6ccNkzoocDNi9C1V5LL
	ruV341dCDkP5OLiT/kPIzu2qiFctu2MhQUI6/84Gn6nV4iZLP2+CB4uB8H7ki8wgtFBMHeN4ZmP
	c9EGQ0tOMEmVMsW3rFuC4AiHx1JyPXOpneg1eqQhj3ZO4DC/lba6cBa33PaioDZANc38RhRafje
	kQrC6vr39DjCNtezSD65h03cWdfujorJgi+m4fH1rVFPY5pBvdR9vsLwN/skvFyeuRDT0C5uu+O
	6eRRI4lqmz2l87rTeNGPep47Jks3FQIDfqW9FTk3UESH9VZXQTAsxEWXdcLX0GyvBW8EX8zvS+c
	rjtpk6FZSRoluHvRQeLefUNATmcwMetrUJwHY4mxP+O6YQRXsnkSpAqPQicbv4ZMRBzXZRhuvyC
	IupyYnPNvSdwEyRhImElUfby8GP1Fm+4Cf8S07NSvNGWd5ez9ey7Eo5WbNiSev8HbBgXlZhZLd+
	+QDhcZkMLVMpjnTEDT+mratsG+iA2+0yeg2BnGxViA8mwoQqSfP5o2iCz3ndy8UOPH4ppC7g0DR
	cYA9QtTo5WX+dwhqbHjaFVNbTT6ucjTKX40V2TTKBZ39JRIgJb2uy4mG2LQ==
X-Received: by 2002:a05:6809:757:20b0:583:71b6:a238 with SMTP id 5614622812f47-58371b6a570mr564294b6e.63.1797540504397;
        Thu, 17 Dec 2026 12:48:24 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5827b8c0b86sm1890180b6e.4.2026.12.17.12.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:48:24 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	mikko.rapeli@linaro.org,
	linux-kbuild@vger.kernel.org,
	Seth Langer <langerseth15@gmail.com>
Subject: [PATCH] kconfig: merge_config.sh: preserve mismatch warnings with -r
Date: Thu, 17 Dec 2026 14:47:52 -0600
Message-ID: <20261217204752.52581-1-langerseth15@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The -r option enables reporting of redundant configuration entries.
However, the AWK-based configuration verification introduced an early
return in warn_mismatch() when this option is enabled, suppressing
warnings about requested configuration values that did not take effect.

When -r and -s are used together, the script still exits with an error
but fails to identify the configuration symbols responsible.

Remove the early return and the unused warnredun argument from the
second AWK invocation, restoring mismatch diagnostics independently
of redundant entry reporting.

Tested with valid and nonexistent configuration symbols using all
four combinations of -r and -s. All 16 original and patched test
cases produced the expected results. All eight configuration pairs
were byte-for-byte identical, and exit statuses were preserved.

ChatGPT assisted in identifying the regression. Codex assisted
with implementation and automated regression testing.

Fixes: dfc97e1c5da5 ("scripts: kconfig: merge_config.sh: use awk in checks too")

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/kconfig/merge_config.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/scripts/kconfig/merge_config.sh b/scripts/kconfig/merge_config.sh
index ec242e03f509..d2afc72f3319 100755
--- a/scripts/kconfig/merge_config.sh
+++ b/scripts/kconfig/merge_config.sh
@@ -296,8 +296,7 @@ make KCONFIG_ALLCONFIG=$TMP_FILE $OUTPUT_ARG $ALLTARGET
 # Check all specified config values took effect (might have missed-dependency issues)
 if ! "$AWK" -v prefix="$CONFIG_PREFIX" \
 	-v warnoverride="$WARNOVERRIDE" \
-	-v strict="$STRICT" \
-	-v warnredun="$WARNREDUN" '
+	-v strict="$STRICT" '
 BEGIN {
 	strict_violated = 0
 	cfg_regex = "^" prefix "[a-zA-Z0-9_]+"
@@ -318,7 +317,6 @@ function get_cfg(line) {
 }
 
 function warn_mismatch(cfg, merged, final) {
-	if (warnredun == "true") return
 	if (final == "" && !(merged ~ / is not set$/ || merged ~ /=n$/)) {
 		print "WARNING: Value requested for " cfg " not in final .config"
 		print "Requested value: " merged

base-commit: c562ba94045a68f8f6040d86f37c1a86e956df89
-- 
2.56.1

