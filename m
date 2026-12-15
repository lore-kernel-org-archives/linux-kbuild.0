Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295187;
	b=u+y8/ZjWfLQ71MZPWZZK2u6ZYjQRZH7ofBBDRhI+UgUvmNpSDNqZgZ9+o8R7WSOAvhm9
	 bd3KKAKIpS97U7PUKyPuAXfWDVOiUnwUJuiFu9G88hMyMqlxT2x2xN2P5D0X16Lcnvmqg
	 6ipuTcWxfZg7A3PIjbmqFDV8LF1LPxbiKIy/x7d4UwYDEUB5o2EaIsWGIAkYTOahdQQK+
	 4b4PweoQcwd46NBV60Kuic6le4REUKkjuhunW99F+nQz7WQT++PuKpa31ix3fFFHJTtiw
	 3t6nPtk57vezoaOpZw0dcjbJGluqVzxzFAVpabHOee9PTQecrtNNOzT9JnJzbcJvH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X9HOM7Bd2fIwevMxWpU61czXTjjIhbP+1mgKBTRhIPc=;
	b=I+5P3jA9380uCGoJmFZ/f6i4rDa0dsBTst/wlSQuVi8cnIqKYRNiryp5pQYAPg2paVm0
	 qvFzdmpQ8Tvekew7cCMG6le0hoZH/TdAAJ6hi7K2l9s61FBhRnarUjoNueefuT1pgxdNC
	 uoDUo4H/aoCaijJI8kQJKKyAbm3w6T0hFbBN473W/kK2Bzjeu0ce4g1+IJ3m+QztUe0Ji
	 qTw1adXf+fCIdtTSzDEoaQycW9jJzhPuAV99w9RWnN8PKYU8srBuo2QemWGYANhoBnpYf
	 3keJMESTNEa0iA53Xhc8nblmarBUu0IUMycmueNuRCN2h2PBpD3cOqVDEw+X6xi0KLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gML76qau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12750606A31D;
	Tue, 15 Dec 2026 00:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gML76qau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE651F00936;
	Tue, 15 Dec 2026 00:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295186;
	bh=X9HOM7Bd2fIwevMxWpU61czXTjjIhbP+1mgKBTRhIPc=;
	h=From:To:Cc:Subject:Date;
	b=gML76qauU8NN0Wm7HLnxYrWSaLkGz2sUkmsKttbKNt+KzDiU5lTd3CulozDVZ8EK+
	 wTCaeXoqKSq5f0lp1CpahyA8Ps8sQV0gU0AFmsrtx1aPC7N/Dt/xToeaztvX+fokfu
	 4hZZMdV4KnFcR2eFeX7qqQtPpPRcmw6CvYQRZD96KN9EdV/PPd+5f870cn2NJs03Hy
	 UKWxIaakQjYhxPdZXMOUr2XoPcIx8pdXpuy/uphDtQlCVlAXjvJ2DYNOEu0lFE3zJB
	 cvZnwtYT0LV2OHW/sQRNtas1IYaShxPdH63PmT8J6MH171iOqeOThlduJquaTBsBWH
	 HrM3p3F2Tc2Aw==
From: Sasha Levin <sashal@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	linux-kbuild@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kbuild: Build the dtbs target directly in the DTS tree
Date: Mon, 14 Dec 2026 19:39:44 -0500
Message-ID: <20261215003944.737513-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Since commit bb95b7759d50 ("kbuild: Support directory targets for
building DTBs"), "make dtbs" goes through the single target path for
$(dtstree)/. That runs Makefile.build with obj=., which parses the
top-level Kbuild and the .cmd files of its existing targets, such as
kernel/.bounds.s.cmd.

dtbs only depends on dtbs_prepare, so in a parallel build of the default
target it can run at the same time as prepare. When prepare rebuilds
kernel/bounds.s, fixdep writes kernel/.bounds.s.cmd in place, and if the
dtbs side reads it half written, the build fails:

  kernel/.bounds.s.cmd:5: *** unterminated call to function 'wildcard': missing ')'.  Stop.
  make[3]: *** [Makefile:2253: .] Error 2
  make[2]: *** [Makefile:1671: dtbs] Error 2

Build $(dtstree) directly again, as dtbs did before that commit. Pass
need-dtbslist=y rather than the old need-dtbslist=1, since Makefile.dtbs
now uses the value as an always-/dtb- suffix. The DTS directory targets
added by that commit still go through the single target path.

Fixes: bb95b7759d50 ("kbuild: Support directory targets for building DTBs")
Link: https://files.kernelci.org/kbuild-clang-21-arm64-android-allmodconfig-6b2033cd1849c4b872180392/build.log.gz
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
KernelCI hit this once so far. To check the mechanism, I truncated
kernel/.bounds.s.cmd in the middle of its first $(wildcard) line after
"make prepare" on arm64 defconfig: "make dtbs" then fails with the same
error, and with this patch it builds and leaves the file alone. The
arm64 defconfig DTBs, overlays and dtbs-list files are byte-identical
with and without the patch, also for a clean "make -j24 prepare dtbs".

 Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index 64f6eb726a865..0e5ce53a8f57b 100644
--- a/Makefile
+++ b/Makefile
@@ -1677,7 +1677,7 @@ ifneq ($(dtstree),)
 
 PHONY += dtbs dtbs_prepare dtbs_install dtbs_check
 dtbs: dtbs_prepare
-	$(Q)$(MAKE) $(dtstree)/
+	$(Q)$(MAKE) $(build)=$(dtstree) need-dtbslist=y
 
 # include/config/kernel.release is actually needed when installing DTBs because
 # INSTALL_DTBS_PATH contains $(KERNELRELEASE). However, we do not want to make
-- 
2.53.0

