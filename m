Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338198;
	b=rOw0UVsvN53CFz0KY1MHahelS7Tstd6Z/a147F+S3wzvkE8tZDfor9Zg7udLAlmFhOT4
	 RfW6YulrNL57jQ7sR+dn69FPdI1KLI07LcbgKSaGK/IeCbW5LpNo/pqNhvMa1rMnbEt8i
	 hWvjLK0rG/yWzfrGf9L18BGgxfKzV7e6SLdtEKw5sSs3Lj6g2G9Un3MrfZjh8sNztz8e+
	 CIWQ4zHcee/eqfmJiUpfBlXpcxKPI8vAwSdp7INH0itpD1L1ykocf94XEFpW82jjrPc+T
	 b/9gl73pVemwevnn+Ku4nqr9vDwAv/j+h3xPEXZfwpKLCGMtwVKHZV7bWnOZxuJWzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338198;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=0IC6Z0OC7gwR56nyscwLBRNwayuT83SvvJxwBEYxd4u1pgzf0l619khPN7Qk1UH9JMeK
	 TJeWq8LAC8AJ83QfAVFHNnSz2XSEevVXRda1RdDCPiJ2s6qJtRLOZE32BPTmUNwf1KElU
	 mi69YrDcBIBQ6TLixtdCYyfkhrOhIwQnyekCE4ko+W8gHqAeovPE9H+dPquS4GAYauQP0
	 Fw2c75VazEd7MuqUpgWcB5imF34jE4FFsFjWH+7Bdpig5yG8aFxLOHRtv62/JxTBhngMU
	 CIF3trqrJBGdScOAz2ja6Brp+/RUb3TsAE6HxDveTNuyp+YQX4sBjDPq1fYAqR+27wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hMGyVvUv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sU3qX4sg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C275A606A680;
	Thu,  3 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C275A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hMGyVvUv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sU3qX4sg
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=hMGyVvUvYFnj5V7if+2H0NkvF/rIXYfGOMiG/q6euGldZN/ABN/B2eXpllEB8PG+OiVZxN
	1zSDeU+26QEmn1rKTkkBVYMDplkh/kf5kCLojTR8aVBXbyZEwkSnI8w+8Qbe1BoOCEcd1n
	CVWf44mQS293tipUTvefjMUVBf25Q+nAB1ZWEE770P91ngdyTutEN7OX+8/AIyGkWoVn/A
	unB5FOhlv/tGk2AsxgbrYiYqT83MrvZqDlZHvhPNrZTl4U6yqPr93YWIxctCUuoLXLXAyY
	qqPoU2MaiHnZwv39IupnkW+E9s9DSw+Z4utEDXn6NLZxcukpE8sJ6L2VqIoQyQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v7xZ2fg0RPwX1pRySm+x85aK8cU/qYTv2PIpZ7iYn08=;
	b=sU3qX4sgP1aneZFHYEKTmzNvRa6ySskExjtyExSJrujpUWKVEi/Z6iBm3InvzV0/zdDy2f
	XQhadHFawTfCuPDA==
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
Subject: [PATCH v2 09/11] MAINTAINERS: Add entry for kernel configuration audit
Date: Thu,  3 Dec 2026 23:49:10 +0100
Message-ID: <20261203224916.118064-10-darwi@linutronix.de>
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

Add a maintainer entry for kconfig-audit.

Put the PREEMPT_RT kernel configuration policy under Real-time Linux.

Note, include kernel-configuration.rst under the kconfig-audit entry as
well, beside its default inclusion under 'Real-time Linux.'  kconfig-audit
produces multiple links (with HTML fragments) to that document and I would
like to make sure that this keeps working in the future.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
Link: https://msgid.link/avWy2r1BcDatzwo1@lx-t490
Link: https://msgid.link/20261112175042.GD4107043@ax162
Link: https://msgid.link/awXN9RY3x5xEGFe4@lx-t490
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..93fe8d31b7fe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14475,6 +14475,15 @@ F:	scripts/mod/
 F:	scripts/package/
 F:	usr/
 
+KERNEL CONFIGURATION AUDIT
+M:	Ahmed S. Darwish <darwi@linutronix.de>
+R:	Nathan Chancellor <nathan@kernel.org>
+L:	linux-kbuild@vger.kernel.org
+S:	Maintained
+F:	tools/kconfig-audit/
+F:	Documentation/tools/kconfig-audit.rst
+F:	Documentation/core-api/real-time/kernel-configuration.rst
+
 KERNEL HARDENING (not covered by other areas)
 M:	Kees Cook <kees@kernel.org>
 R:	Gustavo A. R. Silva <gustavoars@kernel.org>
@@ -23597,6 +23606,7 @@ M:	Steven Rostedt <rostedt@goodmis.org>
 L:	linux-rt-devel@lists.linux.dev
 S:	Supported
 F:	Documentation/core-api/real-time/
+F:	tools/kconfig-audit/policy/preempt_rt.yml
 K:	PREEMPT_RT
 
 REALTEK AUDIO CODECS
-- 
2.56.0

