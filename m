Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564724;
	b=ahj2yh+2cCXHYKFBzcWj0Pw/ah0HS6UwifGkmV/BqHjvEVy6lTq2vLEbKAU42FirJdap
	 WX4yjwULwS9T0yacdT48uuUQt0wAGiR4byJ2TacUs8mDr8wRgYqQZ073Wr+ur69/Acogu
	 HbH0PmNbKF2GJvNl9C110fFZ0J+/H2h4pgXCl9myP4DW388kf1syT+YfWASekhA066vpj
	 nAH4Vo5FNZ4hb+MzkAxfyBhZTosocpKq5sI18J2sO+lZZT2NUuYWbzeM+3AMoKIVq6GcG
	 uS9JmRTyzJPHm3e7K7ampUL35WJtN4LI1onsABFaHPlFdSbKrgYxRum2cg0k816Yasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564724;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+l5WY+kEMnxqFFY2BofbcwetpmdEGtxpZmej+3UgtgQ=;
	b=QtXnCAXrHugM2y6VS0/nP6z3SbhrKQ3OS9P6Moeri1QXmuiSdMaLg2Dd/4idNgFc0Hzl
	 5mkpMcaLoVQtAMakcZ1Rjs+3inyv1t3y5h3jwUM79z2W12FRuhAt2CskifsOVt1wZn7V3
	 arAB/JWWF+BGn4zRFqnj3wGODgcNrxG/ogoR2lDWXEC85iBvsFqM/OIKsk8qD+IHZnLkb
	 eRI+rp5YigE6Xwo6sSLP2gNQbrcCVKX/Eszmx3Oc/GOodiUD6ANPB9z3HKKhCvKn8u0fH
	 M5YH6SB9ceSEEttlDMXB4JtVsnMEbySUeo6xrcu1D0Gz0aHAQlLvLCFuswWOfw6PoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oGKHLydO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xNu4U3i6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD337606A32D;
	Fri, 18 Dec 2026 03:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD337606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=oGKHLydO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xNu4U3i6
Date: Fri, 18 Dec 2026 04:31:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797564721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+l5WY+kEMnxqFFY2BofbcwetpmdEGtxpZmej+3UgtgQ=;
	b=oGKHLydOqatp/irGyPlvVMP9FCxs7N1PrkyPTUSbGO48hMi7NT8BLYkhlap2XkgpAJPIBl
	yuTjl6v9Ew+1WwE0T7gI36cK9h0VHQdEadK+vAxzGBK1xG9DBD8esvevQ8IRk/pXH1mE6F
	rGy+ZtkHFV6cLXNCP6wwady+SO52/q7ReBJX4wVczNVkQu69M3J9+jL9JpeRJNsq7TojrG
	VzWT561uAzHIFpOsbJSj1GAlrwM+AWaknNyI8bXaMijRZH3sSsk3AUx9gSzFo+5B0KnMzI
	uaagMylabc6OxCmEvj0GkWCDaNeYdf5Hx9BXZR3ValzVii42Cuy8aR3qbiLR7A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797564721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+l5WY+kEMnxqFFY2BofbcwetpmdEGtxpZmej+3UgtgQ=;
	b=xNu4U3i6kotJDod3ls5im/t4If3DeeQwUQwMXx7NrcxBpSuTwuoYBwlmkZ6025FIenHhBZ
	VfG4uN2eOWxjkzAQ==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] kconfig-audit: Add support for policy overlays
Message-ID: <aySpLhHm6ja_f9kS@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-8-darwi@linutronix.de>
 <sashiko-outbox-250779@kernel.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250779@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Medium] kconfig-audit: PolicyOverlayFile and Overlayer silently drop
>   pattern_prio

Now fixed in v3.

> - [Low] kconfig-audit: Overlayer._update_rule() ignores empty rationale
>   overrides

Empty rationale strings, in general, are no longer allowed by the schema in
v3.  This minimizes code complexity.
