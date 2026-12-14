Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259533;
	b=oY2EVcGHMKD8jXxgvCZR6Latm2jLAy0FTkD0MPQjMZNLHb45c6S8iUt1wdTkOt95VbIe
	 2CQLx2czOU4VJabhYcnEhzS+KTJAk5ub2WvTQ/PFmupTCfpNdyBWp83Vk5CNt3A3sQIj5
	 RC3Nlf0bRRE5/d0ROC9105b28SOrnL6ey9KE1+CGmaHLGOfrXhLxF2eSiIrWLyUKEhBkH
	 T9Bu2P4KO866+vokziGM5mxmm0Yyofsbch0PW+iYPKJeSZJmpI2QYyw2xAc3UsFV78JUI
	 x7MytXZnzQtraNwq4+vC0ZafyI4sfE9QWqp0E4hRMShkJg5RgFBMjwG2+0RW53v6UGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259533;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=QCUxxToUdtWoMdWU+rFJ0T/j9+J91G9BrGYwxpnmz1w=;
	b=qk3XTyjIJdFJ+Z3VaYzkY1bhSZ+SqicnuMvOHZ86N3fxp4lOtc6Wl1TRqW+51wQYFxMd
	 vNP/jIjQ93Eun3g8NgwtYsGxmMwbA3hs1g/pFzB3B6QfBjU2QmtbyxVWz7ZB31nTHpo5t
	 olS7NFizy9KWHXPudvesyT3kWa00cHfoX9ARMlSExgsa16DSUVjCQ2SURQZpgUyUobFWc
	 l8V8BvaCCDV+SV2xKKGZxNRPjOspIYLNQ7KOAoKMLkPM38vB6ca5q/cv4VXxuoux40cQq
	 QeCL+gg2Lh5xwbUGR7FrC7JdBfi+gyfUHLU75yzBzgze8c1XKumBNMrnvKare0/ubQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dCndPQ7w;
	arc=none smtp.remote-ip=185.136.65.228
Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0300C606A6A5
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0300C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dCndPQ7w
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 20261214144503eaa7b5b88d000207f2
        for <linux-kbuild@vger.kernel.org>;
        Mon, 14 Dec 2026 15:45:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=QCUxxToUdtWoMdWU+rFJ0T/j9+J91G9BrGYwxpnmz1w=;
 b=dCndPQ7w4771d89pYnWaPayvORTkkWr5JDWDoKrqQhlAodzucyxhOzXFFwgkXDQGLNAcpY
 CRCocGEPKyKRNKVg0i5F54BQd20Y4PXk7gtpvpIog1YuSl2cUorPx+YT58lEQaTnEWwfS4of
 AGgOWGnGj9KqyQrPcPoX6PwT7K2Ey8VpZbkWoPIHpiNbAXqy0jsujxMoONC2eEoDREsZxGST
 GAFv/huZb3C/AmuaIZObmyz76P+SJ7CBg+31SqEH8ZjVAWZ5sKOuFBbfsVk2h3i76lhldkhg
 7fhHGkNMCIIKhOOKn9eFNNsMpCNP0ykUkKnqsOBfix46DuUY7UxcuXJg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-kbuild@vger.kernel.org,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Subject: [PATCH] kbuild: build scripts/mod from prepare again
Date: Mon, 14 Dec 2026 15:44:52 +0100
Message-ID: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Commit 1b9279a567d0 ("kbuild: move scripts/mod target out of single-build")
moved the build of scripts/mod from prepare0 into the new modpost_prepare
target, which only modules_prepare and modpost depend on. Since then,
"make prepare scripts" no longer produces scripts/mod/modpost.

Build systems that prepare a separate kernel output directory for external
modules this way, such as the make-mod-scripts recipe of OpenEmbedded, are
left without modpost, and every external module build against that
directory fails with:

  No rule to make target '.../scripts/mod/modpost',
  needed by 'Module.symvers'.  Stop.

Let prepare depend on modpost_prepare again, except for single target
builds, so that the optimization of the above commit is kept. Make
modpost_prepare depend on prepare0, which is what scripts/mod was built
after before, to avoid a circular dependency, and let modules_prepare
depend on prepare explicitly.

Fixes: 1b9279a567d0 ("kbuild: move scripts/mod target out of single-build")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 Makefile | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Makefile b/Makefile
index 0f7431afd6f72..357b0e2c57dd6 100644
--- a/Makefile
+++ b/Makefile
@@ -1410,11 +1410,11 @@ archprepare: outputmakefile archheaders archscripts scripts include/config/kerne
 prepare0: archprepare
 	$(Q)$(MAKE) $(build)=. prepare $(if $(single-build),,prepare_checks)
 
-modpost_prepare: prepare
+modpost_prepare: prepare0
 	$(Q)$(MAKE) $(build)=scripts/mod
 
 # All the preparing..
-prepare: prepare0
+prepare: prepare0 $(if $(single-build),,modpost_prepare)
 ifdef CONFIG_RUST
 	+$(Q)$(CONFIG_SHELL) $(srctree)/scripts/rust_is_available.sh
 	$(Q)$(MAKE) $(build)=rust
@@ -1750,7 +1750,7 @@ endif
 modules: modules_prepare
 
 # Target to prepare building external modules
-modules_prepare: modpost_prepare
+modules_prepare: prepare modpost_prepare
 	$(Q)$(MAKE) $(build)=scripts scripts/module.lds
 
 endif # CONFIG_MODULES
-- 
2.56.1

