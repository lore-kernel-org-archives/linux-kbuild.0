Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008250;
	b=2bOiJJ9nvMq17HYtVVscoIgrTNuoShnFWzbgpR3llzOMsU+sNdaVjUwHe73zo/HpjQZd
	 UszWNwn5d/jooHmaV0tBNHxBoc+z69n1cREvGwGfN/ZniiXbCbKxW2FcOIVk95iEaQ2Z4
	 a1uQIOohv4+i7uypZhjK6xSuHcdZuUHmsjZKtCwl7JaIyMfUTM0/Qbtdu5kMjeEssevKX
	 hsCH/BZt7Oe0c1wEBdt29WKW1oAs0NF9b0UD5Oys7R7u4p8xyw5QNcSWtFQPQ2358YmOU
	 rARFe0Ghm7Gx9nJmpa4IFj+5vv+lDVj6yeRuyImw9UFdRY1fDOkgqNdfwdpTYb4rrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
	b=qw1j5CP7j54/SRAXGF6vbpSNHUvo+Hn56B2Q5bV8fGUZfSA+sSfokwBmMY8wYUteiDHn
	 TFqaPJIlYk4i8U3zqKH1er6zMzg56S8eo1pow8+BbCCvqTYOPjSnkTAFUrbuOq+WCf59y
	 QWPgwfHnb8OfP6x2loOaEnSEqj0eSH5GgHrTavpG9z0R4qFNYpHIWLAWRx7A4PsRxk8rR
	 pQPlUAsvNyIHQ8SjcbOmCykmnlrjvW2ODaDkQA95p7CIMX3ru1FZp3EVd1qoIfl0LNOd4
	 lCa//a7XwvZlxbZAmwyxZD1MR8+BOZxzqjsV10WT4fhBGLd7y5PDmkYNiiDwN1Ss+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyyJgYrP;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43549606A31A
	for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 16:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43549606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyyJgYrP
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce1416c5995so332616a12.1
        for <linux-kbuild@vger.kernel.org>; Fri, 11 Dec 2026 08:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008249; x=1797613049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
        b=FyyJgYrPQuk3f+LFeGtlbD2wU6QGP5BsiqkW0JeTlripoO7bi1IohH1dsMvtj9e3Ek
         f+uHeVCQXSq7ZiJVrwjyBFVCOMEOplsjDpe693J36APW09xm+l3uuB5Ih34LRoi5OT1p
         bkYliu9l5j4ahMAuJq8kaJHN4JCqkqVLXWfYGhLHfjYIwLIN36AUtDiSRkMWHAvt/wH9
         r/SoGyKLwOWOOiNHF1oRBVcaQgamqSCjLEQIDRn8QmXEYtqh1Ahux/XWWXerQdGgB80/
         nJA7O+3E14C58l+efFMfTxouqpQdbZD0LTqo8H3exVKWnZLGfQtfJ6c3SsEl9u67io+V
         XAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008249; x=1797613049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
        b=NvpnI8iS3yTFH24wjeFIheXaSm5ARRqNDUUCGSehE5DO7lULM74tE/Af/F545voYYM
         c5nvuJY4Ixonk88ykhCYPd0koteQovFdX1mfXpNuWMSlseHQp/OWSdCfdUmvI4ZEB38j
         q9pt+C0VadHJuJ6bIaEWkvvwA0s6ZD6POrQdzQDCN7QJB0ySe9jFodW9W7NPwpC/4Crf
         DQC7AicaawMHppoYyuBIJ25jpatMuXB9H7cZ6kjKHA8eNj3Q9LacMIfxC/iOZDXo81uM
         gIVQmhiV81lmkJdIy5a9O0Kzgqmm5LKyf2kAVXS4LTK9kaLsUawMWaeoBzb2aXPsAuJN
         V8mg==
X-Forwarded-Encrypted: i=1; AL+hErHpuPLqlg789aNbGQ7DJjW4WAJsTGcUS/gnInCAFjkPsTED7QhjSR/00Olg0BBLoT6l445l0+Y9pC7Owdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2glWEpYn6Bl/auaYz9keJ9+xiqsbGfO87p/A9OpjxQoa29AfX
	fqe+drOh6IX7+5Ol6vTX/0ij7B1pyeiLA+4IIRljzWn8EzTIfSnOcFP4gjdM9cBKRbBmYl/y
X-Gm-Gg: AZFdTZf/Qz4JvbNB05ThRQvtdMIieG/RZqaaQmksr0wiGOfr/YcMEVIk61kB5JfmTqz
	hnEUPUEj8DrZlwDFLyzSI26xWdY5rjTUi9SooZ1ZAy1cCMspk2rXczmr/JmRioYBNjqV1ZgtPgP
	omB0YkxDveUDfS6f0sC8Yefu5LccPWSwmUsXGaz0ZksF1pqqDFQPMowhxjfPqFyHncl2ISVD54O
	xeNwtiN9cPpvAMVFcnfRvETimoawfIYgPASmCirMJqxN9xTciGQgYEpNNj+FMpWVF0oAebNZX1q
	POfScGRPX3riGbgZtKrRBGmzx4j5/FWMACBhzN6f7AfUi3m6KNt2l+v+1pEgoa03eNAqmejzx4F
	EMiYL1wrXwy7Ey5xo9980gtF0o4slwRDkQVWJfZfDS/MM4TMs7mPre0Q4icRmRnFv3rJgY74D6Z
	nJ09u/O0BLOxxA41yTZJ6DEgjk0r2jw9ZGtM4GeueOKN5KHpW//vPvI5fBxeke4qgT9makXGtQI
	AhWi/RB4iC2cdRThRg3NwWWRKRLZfMkcAAv0Egwb/hVbW6MWQ6tau7yN6Z98BIMYOXLrTNTqAZX
	RiwA3AxaJekAs9UvsaShcaRXwMOJPqTk979PMDZSMXcItXobnVJHfPK6nMA=
X-Received: by 2002:a05:6a00:4b09:b0:8e3:fef9:e189 with SMTP id d2e1a72fcca58-8e7c809c8cdmr3527056b3a.50.1797008249476;
        Fri, 11 Dec 2026 08:57:29 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f5a8sm2195716b3a.45.2026.12.11.08.57.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:57:28 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	info@daylightlinux.ch
Subject: [PATCH] kconfig: diffconfig: ignore comments resembling unset options
Date: Sat, 12 Dec 2026 00:57:11 +0800
Message-ID: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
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

readconfig() treats any line ending in " is not set" as an unset
option. For example, adding "# Status EXPERT is not set" below
CONFIG_EXPERT=y makes diffconfig report that EXPERT was disabled.
With -m, diffconfig emits a directive that can disable the option
when the output is used as a configuration fragment.

Require the complete "# CONFIG_<symbol> is not set" form before
recording an unset option.

Ran seven regression cases in regular and -m modes. Comparing the
arm64 and x86-64 defconfigs also produced byte-identical output in
both modes.

Codex identified the parsing issue and assisted with implementation
and verification.

Fixes: a717417e7f96 ("kconfig: add diffconfig utility")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/diffconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/scripts/diffconfig b/scripts/diffconfig
index e6b949002..2c300853e 100755
--- a/scripts/diffconfig
+++ b/scripts/diffconfig
@@ -8,6 +8,7 @@
 # last worked on 2008 by Tim Bird
 #
 
+import re
 import sys, os
 
 def usage():
@@ -44,8 +45,10 @@ def readconfig(config_file):
         if line[:7] == "CONFIG_":
             name, val = line[7:].split("=", 1)
             d[name] = val
-        if line[-11:] == " is not set":
-            d[line[9:-11]] = "n"
+        else:
+            unset = re.fullmatch(r"# CONFIG_([A-Za-z0-9_-]+) is not set", line)
+            if unset:
+                d[unset.group(1)] = "n"
     return d
 
 def print_config(op, config, value, new_value):

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

