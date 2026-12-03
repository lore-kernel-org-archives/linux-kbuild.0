Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338205;
	b=A08OO9XfxaYnQMaCNi9izeSp2A01YZ0RMfDSTpn41E4jlMgJzpzoJWIe85bN2PpLlOp7
	 yH92pJSc68LYBd1LdMg74gheC0pbSjFcdtrji9zOxkrZLtjaIj557uMe322yjsqwrTAXz
	 KFO36QixuN9MVV02RCJOe8jTlt+PYTThM8OP/b92aE/30SRaJhohXu5h2U74U/I+/fLDJ
	 nuEp4B48lekIzCzaHPH00+ilRFdbgovNeWQ+8OY3c+PjckC0yZZC/8460AL6qxJsNijYP
	 1Z1RizVWu89ksRC5mz9TkXf7xKzPevEnVfeE8l6YqGkcX51M01kcK3BrvbEFfdL9nXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338205;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=mv63MZuWzn9t+tqfWlI4CyObff/TyLjQD34ls1TjYHEt0TyYV9RrACuAPV8zlQCp876o
	 RylChEQ+F/sanBa1apRjAD8yMkGDLTnFa5508nvCRlfWSzcj24Gm/YPqiohCXMtRehgwJ
	 x3hhrGgdEsEo/IMIN9ILyo99+kDoQVrFyg0bSQMee2I0IOP87V/HU59M+VZ2sA8ss0hU8
	 2RZ1TfURnoJ/gLvOCnIKuTPukW0UpHmOv4NcRJq5yBPzD02U6ljM3DeQwv1hSvxqnknO6
	 +BJg2deuNS2mR1kLmZ/5fH3vOCXKSatfajXYc9fFEVDDPCX+QNvx6KyNG7GgQvK8TJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bjreO58F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/F6J+071";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D333606A689;
	Thu,  3 Dec 2026 22:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D333606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bjreO58F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/F6J+071
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796338203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=bjreO58F1vd9rgxm1vQdUHwLyxiimltc6TRmPfvK+ZshrwwGu4EL7xYJL9TeeH2t+P6+NB
	GrEEv/yea/+VioYoYSS3aVQbmdGIw28T+2gNFGqHLkOfLYYVMgDlmW1ZM8S+diYw1T5mmm
	zG1Sx3EwfYs798TiOcgzoGATzlU17bCswHcbGuRpLzjTbQzXZAYpEj66uOtnUMdLMvhWi6
	qNsswfdJA1HwDZNxCzXTxDkyd2mvWXBLA4aQmWx29UoRmXOhbyCrhw14cxGDpHfW+GmLq3
	jPZggXq5f7VWN4u+XG65IeuNxG9WNluMGExjDjh58YYLg9A0FNyPrbWFfmP/Cw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796338203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/f49ngv4peaQ2DS1DI/A1wk8gq5E2wvaBmlg1hu/+U=;
	b=/F6J+071OF8HsQNyME4r9abaEmdXM8nrD7zRqFlz82NQlOkVWNdE8Zy/XXwlgOF2shvHtU
	vQQihbhim+lKILBw==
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
Subject: [PATCH v2 11/11] Documentation: Describe auditconfig build target
Date: Thu,  3 Dec 2026 23:49:12 +0100
Message-ID: <20261203224916.118064-12-darwi@linutronix.de>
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

Document the auditconfig target, its POLICY and OVERLAY arguments, and the
diagnostics it reports.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 Documentation/admin-guide/README.rst  | 29 +++++++++++++++++++++++++++
 Documentation/tools/kconfig-audit.rst |  3 +++
 2 files changed, 32 insertions(+)

diff --git a/Documentation/admin-guide/README.rst b/Documentation/admin-guide/README.rst
index 77fec1de6dc8..6f78988d4005 100644
--- a/Documentation/admin-guide/README.rst
+++ b/Documentation/admin-guide/README.rst
@@ -256,6 +256,35 @@ Configuring the kernel
       should probably answer 'n' to the questions for "development",
       "experimental", or "debugging" features.
 
+Checking the kernel configuration
+---------------------------------
+
+The kconfig build system can validate the generated kernel ``.config``
+against a selected rules profile. Running ``make auditconfig`` prints
+usage information and the available profiles::
+
+  Usage: make POLICY=<profile> [OVERLAY=<overlay>] auditconfig
+  Available POLICY: preempt_rt
+
+For example, to validate the current configuration against the PREEMPT_RT
+profile, run::
+
+  make POLICY=preempt_rt auditconfig
+
+``auditconfig`` reports kconfig options whose values do not match the
+selected rules profile. Each diagnostic includes a severity, such as
+``FATAL`` or ``INFO``, plus the suggested configuration change.
+
+Apply the reported changes as needed and run ``make auditconfig`` again,
+against the same rules, until no relevant diagnostics remain.
+
+The ``OVERLAY=`` parameter specifies an overlay file whose rules overrides
+the built-in mainline profile selected by ``POLICY=``. It is intended for
+distributions kernel packaging scripts, CI systems, and board support
+packages.
+
+For more information, see Documentation/tools/kconfig-audit.rst
+
 Compiling the kernel
 --------------------
 
diff --git a/Documentation/tools/kconfig-audit.rst b/Documentation/tools/kconfig-audit.rst
index e83eb56e43ed..7c1280e7e352 100644
--- a/Documentation/tools/kconfig-audit.rst
+++ b/Documentation/tools/kconfig-audit.rst
@@ -37,6 +37,9 @@ Example invocation from within the kernel tree:
    ~/linux$ make defconfig
    ~/linux$ tools/kconfig-audit/audit.py check -c .config -p preempt_rt
 
+As described in Documentation/admin-guide/README.rst, the checker is also
+used by ``make auditconfig``.
+
 External dependencies
 =====================
 
-- 
2.56.0

