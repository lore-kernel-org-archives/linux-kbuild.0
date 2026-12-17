Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505053;
	b=B9LATfMYKgGcNL4Sbqy7ntoqlesLLkrFB1oatJQAHplZaQR89UuByY9twRO+GdwG0nhQ
	 Q2hWwrjz1Vz5MWGPGbzrGSyyP/Mpjnf6pKeLfQOYKg7TFKHN2xlbOq0FODXOCRN2qidpk
	 B78ah3S/F7SENwfaWLeSb0WFDhrn5825SZLWBbHL8e84lej7JWqZtJ1d0Pc5EU7hNRWI9
	 fkcINri+HmhY2vFZqlcUmSjSYoLN/PGNmMPSsQ73AKHlHjAY1JiQ1XOdS29WMIqsDpa66
	 AANmaE4PaQuU13KcLuPyjljGxKrMGSMHpYvaluQd+s54/QLY5Nz680JzSk0MTfbOuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505053;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UtZjMUuI7g6+ds17nVn7cuxkjmiUapcpn6cmbnbqO8I=;
	b=xKbavDSIArsy4+RqzUrUaMcb/wmOhQu34ZPU/gqgvFbnmb2aUBuYxXC1Y6kKuLyTvCjA
	 l2bsr8+WIjCAiqtvNmbCBe88NKABYyxevA6lN+LEuLZa/HbqJyZ8wZruZDQfLVizlQiJH
	 0dkAwV6BdbT62PCi+gExe+GbVR52QQv5/hxQUW8kWA7GI9Ih621KDmpEZq6M8lUUqdzuO
	 ArC2NJp2Ox1DlwnLhAM8f4D9ReTLTamNYFpgQTf+vera1U8jMimm4W2gv5m+/h9L3Ijmn
	 9nuCfHNm4q69GjaTae+ZTKqddIJr57jYVG1P6yi8sDFEcz+QA5dOAhUSU30rDljRmXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=p8FI4uSC;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B980606A31D
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 10:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B980606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=p8FI4uSC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797505050;
	bh=4a4YZna1GFERjyripBskUYDnDqYZTTWjpyqyN0AhlfE=;
	h=From:Date:Subject:To:Cc:From;
	b=p8FI4uSCpcTJP9UlKt1mbvqBYEu2OjbT2NVGN/rGSQ7bWF6dW/n1WUHwBO2NhsLb/
	 SxwS6rQlhbDmLNShlZQfgUEG50LgEzwG14YwZteR9R66pFUvGN6+5kG3iBbbBQvq1E
	 CvkQufLKvbsOJnIRSPCQw0mwt/jUC2fD2T/N/ehM=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Thu, 17 Dec 2026 11:57:25 +0100
Subject: [PATCH] kbuild: inhibit all Python bytecode writing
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
Message-Id: <20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBG4as0s3YSwIaoVzEuBP7aUQMNUGPT9
 O6iLr/FeysVZEGhU7dSxkuKpNigdx358RpvYAnNZJSx2mjLDzfLM/C01DFFdkuFTwFs/V71vTo
 iHAZq8ZQxyPs3Pl/+LrO7w9fvjbbtAyK2JYV6AAAA
X-Change-ID: 20261216-kbuild-python-bytecode-6c304409ed8f
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Manuel Ebner <manuelebnerli@mailbox.org>, 
 Sami Tolvanen <samitolvanen@google.com>
Cc: linux-kbuild@vger.kernel.org, 
 Aditya Merchant <adityamerchant08@gmail.com>, 
 Miguel Ojeda <ojeda@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505050; l=1857;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=4a4YZna1GFERjyripBskUYDnDqYZTTWjpyqyN0AhlfE=;
 b=0dGU7JODc9TJ5evtxKm8VjBW+BOxXhBoU3Gkhi+5yy+8y7HIKZO+fmh73QdIYN3Hw6pQ3Pkd+
 osyrmnwn6RtD1JRytnE676UsSRtzB3bKl0y7N+qAnJkcnXYzeEnTJFT
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

By default Python will write bytecode of imported modules next to its
source file. This is undesirable in kbuild in general and specifically
it modifies the source directory in out of tree builds.

Currently the problem is solved on an ad-hoc bases by prefixing a few
commands with PYTHONDONTWRITEBYTECODE=1. This is a lot of work, ugly
to look at and still many places are missed.

Solve the problem by exporting the environment variable globally.

Fixes: 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if available")
Fixes: a8cccdd95473 ("init: lto: ensure initcall ordering")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Changes in v2:
- Switch to PYTHONDONTWRITEBYTECODE=1.
- Link to v1: https://lore.kernel.org/r/20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net
---
I did not yet clean up the existing PYTHONDONTWRITEBYTECODE=1 in the
tree, as I actually have a better solution for KERNELDOC in mind.
Also this patch should go in as a fix.

The Fixes list is not exhaustive.
---
 Makefile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Makefile b/Makefile
index f60562fdd64b..d6ff57f20189 100644
--- a/Makefile
+++ b/Makefile
@@ -650,6 +650,9 @@ export RUSTC_BOOTSTRAP := 1
 # Allows finding `.clippy.toml` in out-of-srctree builds.
 export CLIPPY_CONF_DIR := $(srctree)
 
+# Don't leave .pyc files in the source tree.
+export PYTHONDONTWRITEBYTECODE := 1
+
 export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COMPILE LD CC HOSTPKG_CONFIG
 export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDGEN LLVM_LINK
 export HOSTRUSTC KBUILD_HOSTRUSTFLAGS

---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261216-kbuild-python-bytecode-6c304409ed8f

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

