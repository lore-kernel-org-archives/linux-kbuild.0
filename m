Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400029;
	b=oCb6v29pEsth+m6EsGc8YNYY/5FrjUBk27nJUDqE63HldaLrlt1tGuqsPgBKinz+nMg6
	 Qr38XAgygMW/dHXHoPVN2l0fXNNRM1K9mgaOd9INc5Qm7cospBhsLxkmVu4wKOmIAZgAV
	 nCPeoYhrddXm39pj5Za7By2H/0ExXaZRRuFL7Ox9RYBEGuW7aIXSlayGIytwMh1JWWH3z
	 XONoq7kIsm6XaaV0pZKKeQsGKOIXpkW2BApj3kXTDdo2t2YMSTmiUpP/h44hCi0+M6FEO
	 u0WW6YuaxFT+82g0yU9HLOhKgCjPDKQlBK7GRiBlZbad9nq+tzaDx6Mx9ADZ5i9QItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400029;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-Notice:X-purgate:
	 X-purgate:X-pfmilter;
	bh=RZv7LrLwlzYkSlwucTZp9RU+HezwvYYILKwZph+Wbjw=;
	b=uM/3Avuq1mgqSxkUxJBS1bvPYSchUjUZElcFAn+XeFld7To4p+VtUFKjsGzFguirvhyc
	 kM89OLSw79tirVWkEGXjpLYEYUw0S8IX4Lkmhb1y4WxUmHaQ1hdDEyimTm3OxnO5JOHMq
	 +tOYsov+W8VR7ihhISCZ37+/j9Jjy9xgvSIax+3Vub6/lsIibm35mCgeJTwZhJ+UDNffD
	 tec+QBgBhQtyp4CMFo55MMYGvZsHz4RBjpyHPXCcVDWt0rDHhZTLjnKzzaogi1HS7+GcZ
	 a1T33h8Br7Q1yZ84q+a6FP+htED99vwd5pXxi45V7c0kngYqb+G2vaVmKDsGbZMzOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=oah2DdRT;
	arc=none smtp.remote-ip=212.42.244.94
Received: from mail.avm.de (mail.avm.de [212.42.244.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FF9606A338;
	Fri,  4 Dec 2026 16:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FF9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=oah2DdRT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796400017; bh=zkUdQERQ5OhNsqVPh/Tw8nnobD+bILq5+1zeJpIuNEw=;
	h=From:Date:Subject:To:Cc:From;
	b=oah2DdRTQKSRBILY03LTyA3JG77/8sENizKKPDPXZjgsoCcVX88WTayOJetcaiXMK
	 Irgw2q4p/Ju18JoW1r/w5JOA/ZUfCNwZ1C4OZTibcnfHEAV1QpSdnaTzKDnD13TMyP
	 VwrO/fex7/rG7049RMCK9BmtQ8KoC/UICbkDARLDgstbDMnBtMEVo9TYJKI4QDe8Oa
	 GvIOd0hUXkJhpYWM86WI3YxZiX7dLnlqAK5sIHWfmPa8HvZUAzXRvOLA5CzllKJar6
	 pHEzA04ISaas6j4vhzANWAnEkOJo40WgGTOJNT0wbStZeYt43OuIdz9bqcTNriNN40
	 diVJrPgU79f/w==
Received: from [212.42.244.78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b12e391-072e-7f0000032729-7f000001c2f0-1
	for <multiple-recipients>; Fri, 04 Dec 2026 17:00:17 +0100
Received: from mail-auth.fritz.com (unknown [212.42.244.78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 17:00:17 +0100 (CET)
From: Nicolas Schier <n.schier@fritz.com>
Date: Fri, 04 Dec 2026 16:59:50 +0100
Subject: [PATCH] kbuild: m68k: Use target specific temporary files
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-kbuild-m68k-use-target-specific-temp-files-v1-1-afcc9016a0ce@fritz.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNywrCMBBA0V8ps3YgDaEVf0Vc5DGpYx+GTCJC6
 b8bdXk29+4glJkELt0OmV4s/Nwa+lMH/m63iZBDM2ilh14rg7OrvARch/OMVQiLzRMVlESeI3s
 stCaMvJDgSMFbY5Uzo4cWTJkiv3+z6+1vqe5BvnwPcBwfeKXE0Y4AAAA=
X-Change-ID: 20261204-kbuild-m68k-use-target-specific-temp-files-7edca4a0b47c
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@uclinux.org>, Sam Ravnborg <sam@ravnborg.org>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-m68k@lists.linux-m68k.org, 
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Nicolas Schier <n.schier@fritz.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1922; i=n.schier@fritz.com;
 h=from:subject:message-id; bh=zkUdQERQ5OhNsqVPh/Tw8nnobD+bILq5+1zeJpIuNEw=;
 b=owEBbQKS/ZANAwAIAYjGvJyImm24AcsmYgBrEuOC69slAuGdqbHTfIW+5ge8i9vh6r7p8A+IN
 4AZRFQhMrmJAjMEAAEIAB0WIQQO/4WJ63TpgecLpGmIxryciJptuAUCaxLjggAKCRCIxryciJpt
 uHy6D/4kgVhbqrnQf3HoRsWENvZ2Kt1T7yzhpk/pFCZsY19ftIl+N5nB2ahwJICRYA3Lxvhx71/
 8tV1u7TYD/tWn97Lf/VCGq6dvHlcOLq7OZFsswrfHGG+zX+SqDFzvmpLDZree3NBBrPRVoWUzrA
 1Lw2G4hRcdfpUA9N5XhmGWAMJIyaiq/PoSw4xnouDBu2S4QKVKh6kAG1/im1mn9HjLBUhgCQsNb
 01/HbU6dMjOIaqBGcAdIRPqH462gLKItsvQqAYmkxOIBb9zYYoTmI4j748OL+qAkYYy57MH5I3/
 JCTqF3HodvVBWKBhwWSzL7F3JGa26hJP+ZmCjI9EKn7vJXH2NeSqCmlvahm2ztrMm4DHN7QwHsB
 h32OGSe7KSCQbIT8sar8cgr4puY5VwlpoTkyMYQPSUQBwGE5etCRV8UIR7/Arl8YO20k4aUYw9X
 uK1kiq86J2a72E93m2R4FkkWV4Lm6tYfNLI3WKcZ9zGbvSNWF4pKj7fZkKrNZ/iD5aGDXGx4yDX
 27XqROBzvtFd6Xzsrd6GndjiRYKAS6T6WJRVgE+A1R7H55TFaLF46T7mhtH2mxVQ4ybYszZtd90
 um7NuUshjaTxBTVLxw2ujEcHeUZjdePA9li02khYJcglBiE3C6EJ18ZVqIw61TbgnugZKJthj9z
 BBXnsYba4koqAIw==
X-Developer-Key: i=n.schier@fritz.com; a=openpgp;
 fpr=7CF67EF8868721AFE53D73FDBDE3A6CC4E333CC8
X-purgate-ID: 149429::1796400017-57DA5A2B-A61EB821/0/0
X-purgate-type: clean
X-purgate-size: 1924
X-Notice: Whitelisted
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-03  mail-id: 86A20A06A2  external: no

Use target specific temporary files in possibly concurrently run
targets vmlinux.gz and vmlinux.bz2 to prevent mangling and build
breakage.

A later beautification may provide a central cmd_strip macro in
scripts/Makefile.lib and use that combined with cmd_gzip or cmd_bzip2
here.

Fixes: 281eff5322fd ("m68k: merge mmu and non-mmu arch Makefiles")
Reported-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Closes: https://lore.kernel.org/r/axLT1tUkIwtwx4W7@monoceros
Signed-off-by: Nicolas Schier <n.schier@fritz.com>
---
 arch/m68k/Makefile | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
index 0abcf994ce55..0a8d99d62319 100644
--- a/arch/m68k/Makefile
+++ b/arch/m68k/Makefile
@@ -103,12 +103,12 @@ zImage compressed: vmlinux.gz
 vmlinux.gz: vmlinux
 
 ifndef CONFIG_KGDB
-	cp vmlinux vmlinux.tmp
-	$(STRIP) vmlinux.tmp
-	$(KGZIP) -9c vmlinux.tmp >vmlinux.gz
-	rm vmlinux.tmp
+	cp $< $(tmp-target).tmp
+	$(STRIP) $(tmp-target).tmp
+	$(KGZIP) -9c $(tmp-target).tmp >$@
+	rm $(tmp-target).tmp
 else
-	$(KGZIP) -9c vmlinux >vmlinux.gz
+	$(KGZIP) -9c $< >$@
 endif
 
 bzImage: vmlinux.bz2
@@ -116,12 +116,12 @@ bzImage: vmlinux.bz2
 vmlinux.bz2: vmlinux
 
 ifndef CONFIG_KGDB
-	cp vmlinux vmlinux.tmp
-	$(STRIP) vmlinux.tmp
-	$(KBZIP2) -1c vmlinux.tmp >vmlinux.bz2
-	rm vmlinux.tmp
+	cp $< $(tmp-target).tmp
+	$(STRIP) $(tmp-target).tmp
+	$(KBZIP2) -1c $(tmp-target).tmp >$@
+	rm $(tmp-target).tmp
 else
-	$(KBZIP2) -1c vmlinux >vmlinux.bz2
+	$(KBZIP2) -1c $< >$@
 endif
 
 CLEAN_FILES += vmlinux.gz vmlinux.bz2

---
base-commit: 3591da247d764905231f3a0b27bc093378508182
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-next-unstable
change-id: 20261204-kbuild-m68k-use-target-specific-temp-files-7edca4a0b47c

Best regards,
--  
Nicolas

