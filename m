Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278675;
	b=kg9ZTbOJHS8UDNc8DBGBKWVmTSZBURFekrr0RCJCQVhCJOMOydn8tisHHZtyCre2DK2D
	 gXiQ+/Ge0WB8rZcbVGRBoel7WRfFQ6CxS3awiCVp/meV2wi2PAx3b/EQaebdVrv+yVyWV
	 jOly/7bGubCwjbmMMCaIg298U5SBG5T403zWIx4LoKiCBvFSy7B+6JCK8dTD4DuaOx9dY
	 fRPSWA0SEOvAF8wuiJJTF1jCnXe26o2fybMLNrr6rmmsQb3bB94DRmjNvFAKyTpQ2Q94m
	 U7ucylg9dreK/VgziLBgtPGdvfMJo9dBWEcEM7tgIT8lqiYSRz7HIsubXGdrDRdFAaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278675;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=fZghGsueidqBYMLTM759kcJPjHCFGpEs0gKa0b/9uts=;
	b=uIVEOIhRTvWFx+JhdCzBvWK1oIxbNXdlI7Sun9adZ1p1CxDF0RVm11dryWZdl5WZNzf0
	 IgAlCa+7hxPDy/LM4eUXB7TP3sVQ2CSrRT1NbnW4+2vJYjWexwnq85QQ8kBAL3AjNlD/Q
	 Tlb/9hzus1iS0kI8gt2c/SYK2YowFKiQ935ic1ZS62GCE8qIG9Pei4y04k5VtQP7zPFOi
	 nr7ID1PFnElkBPkQLsCYJL53Ges6uFkDET3KOSjayvdFD1Neod7IFzHMQrs4pP7OHuV9w
	 c8Dd64ujzQoqb+ximBSky78aELe28gDbwZ8Yh2/6Gibz4MfUfG1Iwm3IZq7sZ8vFMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bdPNWjuS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BwvkSO7O;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1140B606A31F;
	Mon, 14 Dec 2026 20:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1140B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bdPNWjuS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BwvkSO7O
Date: Mon, 14 Dec 2026 21:04:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797278672;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fZghGsueidqBYMLTM759kcJPjHCFGpEs0gKa0b/9uts=;
	b=bdPNWjuSY/RTbs0/2guXsO+cMC2SLXrhHOq7TixnWG04JdCeSNOfJP4PPO9F1yfsJDd1+7
	NMOwHZd3hFdIvoTuIZgpXKvFmUnzgMbXULv8dhGONh8C5bzPmYOp9uxMTmmFy89DCgsp6a
	d6UUEAVuv/csbxUwcyv9LW1Vl9qr80I+Fpgqwb0TIDg5f5Ezoi2tBjrCu7St11RQ8jxrH6
	y8fbpUnWGAQfM95+cat0UQZBvOkNrhC6+uvEuYl4QPw4gPkxs+ZTZoAZhr2DnB1uaVMkGH
	23JmKhZVvdp+tdKuBlvh5whqL1GtGMgIOc2oiDHUriJmYcz17H7+4UWyfagwnw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797278672;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fZghGsueidqBYMLTM759kcJPjHCFGpEs0gKa0b/9uts=;
	b=BwvkSO7O1duwa+pVR1Y5JB+dYMPJrzJaTM+y+PRft1rTmuN41yN6FeEZAcq8gH335q+NRh
	qfpwTpXqHtiGWoBg==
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
Subject: Re: [PATCH v2 03/11] kconfig-audit: Add the configuration checker
 code
Message-ID: <ayBLzl6zyYe1uLR6@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-4-darwi@linutronix.de>
 <sashiko-outbox-250775@kernel.org>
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
In-Reply-To: <sashiko-outbox-250775@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> [Severity: Medium]
> Does KernelConfigFile.parse() reject valid Kconfig hex values that omit the
> 0x prefix?
>

The kconfig-audit tool just cares about whether the symbol is boolean or
not, so the current parsing code was doing more than needed.

I've simplified the .config symbol parsing into either BooleanSymbol or
OtherSymbol.  This avoids all the hex/int parsing landmines.

>
> [Severity: Medium]
> Should _map_pattern_rules() skip symbols that already have an exact
> SymbolRule?
>

You're correct here. For below policy:

  rules:
    - name_pattern: CONFIG_FOO.*
      expected: disabled
      severity: high

    - name_pattern: CONFIG_FOO
      expected: enabled
      severity: low

    - name: CONFIG_FOO
      expected: neutral
      severity: low

with CONFIG_FOO=y, both pattern rules matches the symbol, and
_map_pattern_rules() will report a conflict and exit with os.EX_DATAERR.

That's the case even with the exact rule override above.

I've modified _map_pattern_rules() to exit early if an exact rule exist for
the symbol in question.  This fixes everything cleanly.

>
> [Severity: Medium]
> Can _find_pattern_rule_issues() silently pass an expected: enabled
> PatternRule when zero matching symbols are enabled in .config?
>
> matched_symbols is set to True before skipping symbols overridden by an
> exact SymbolRule or a higher-priority PatternRule.
>

That is by design, to let exact rules override patterns with expected
enabled.

>
> [Severity: Low]
> Will args.config.resolve() break piped inputs such as /dev/stdin or shell
> process substitution like <(zcat /proc/config.gz)?
>

You're correct.

I was using args.config.resolve() to show the _absolute_ .config file path
in error messages. Thus, making the report clear from Yocto or Debian
packaging scripts logs.

I've now used args.config.absolute() instead, and it shows the absolute
.config path without breking estoeric inputs like /dev/stdin or shell <().

Thanks!
Ahmed
