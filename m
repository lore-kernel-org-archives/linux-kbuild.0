Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364736;
	b=IodHvjflav9Rs6F4nIHUQsKGSp16AtL2DZPpPLZTVYPzKB5AxI4bGjqfdKGpeE8fjWYt
	 ZC6sBkIyQnIwVTOUKKITz2n6HTJPy7bZWDuLbRCmNAq8adgtWdYyGNzgBfFbBHHKdcIy1
	 RpVLGCWNlI6Dx6USm9vdzMG0+eQ6VkJxR9th/21HKnr+YsvlmD3WAdC4VevxvrD5+GVkl
	 cL5SqhlNnepBIbUKhx8+p0onVZ3TPUaoN/KVYOPNt2wbo5bxp2WpovtxeVkQoy0zuHYKK
	 r1By8AadAs9C80sGBjkwm9uVmEJnAsjUaNOzGUqb1DBg6a4tKY7f6hzhQBd0K8u7CpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364736;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=2KgK2UNxfRDET9/0B1rc8fFFu38WSU+eI6185l1d/qFJs1h6lqVhMFNRrsYEWsDVDHv3
	 1VmPTLawa6F8chmTa4bz7gZJG7ceTP8OkzUaI4IMyOyoaIP6f5omF9F0EsZ6fPJF4da6f
	 0Jrnd9ZXkw7FyFouxKgXsGc9/v2EGKAUDk1oul7plhmNPthFxxyGUHdIgsgPrrreTcV8Q
	 sETLwQ08pcLqZ/6Jm5xs1EhNcwcoOpwQmipa5gCcu/8k7sz5fO9+qsf4X5aJyHqfztm8N
	 EVo7nttVR3LH8iUx8k0RSp+Su4crG4d2UPGn0yEgROqBffVF0FtmkaPWpnTdmC9fMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iZnn58Ls;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmRN6Gs6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC051606A31D;
	Tue, 15 Dec 2026 19:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC051606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iZnn58Ls;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OmRN6Gs6
Date: Tue, 15 Dec 2026 20:58:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797364733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=iZnn58LswyewfUuJpwilTEKXzIqW9dwGwyMAjqosUYNEbdj+jeqTrCo74PVg0UDeKtpTrM
	uvVrn1ShJxQEUVC7/JvKgGs3EyTruOiuZreloRPWcPz7MOTRwxnnyARXucnOmfF8YgmaI/
	Tit5l6Fvy9TAf/0zOLJU/5d2Crw5JWhtcGjywtfRDNJWVmCrwBQEjgrDSvMquS4VKGA6Qn
	kyZuAa11x63lGRL/gJbGxtwybgoUqDy3Ly5BNxASvCOeIABVgrC3hNUH78Wt5MwhVBCnML
	N/3TGQMU8sEBcv4E43vPwao+/scFrqSMASvbFFWf4QxFBMTy7dl/9nWUcPx49Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797364733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=f9wHJRTL2cWJRozkSGyhTTvxp4Mo5l13ASzsV2YwGzM=;
	b=OmRN6Gs6XBf/xGAusnGvp4KiMTJVWTgobjg9+GITdcIxQR2vkGa16Ty2EwujmL7hKHVwVc
	t0GpBpKcaAj3qvCg==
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
Subject: Re: [PATCH v2 04/11] Documentation: Describe kconfig-audit usage and
 design
Message-ID: <ayGb-9riIZ-gNrzj@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-5-darwi@linutronix.de>
 <sashiko-outbox-250776@kernel.org>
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
In-Reply-To: <sashiko-outbox-250776@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] docs: kconfig-audit exact-rule precedence contradicts
>   _map_pattern_rules()

In draft v3, for correctness, _map_pattern_rules() skips symbols covered by
exact rules.  Thus, the documentation is OK as is.

> - [Low] docs: kconfig-audit enabled pattern rule misses zero-match
>   failure

Nice catch. The docs in v3 now mention that an enabled pattern rule also
fails if it matches no symbols, unless an exact rule in the policy matches
the pattern.

> - [Low] docs: kconfig-audit Invocation section omits -P / --policy-file
>   option

The -P / --policy-file allows passing an explicit file system path for
policy.  This is mostly for tests rather than everyday usage by users.
Thus, it's omitted on purpose from the document.

Interested users can stil find this option through --help.

> - [Low] docs: kconfig-audit omits duplicate name_pattern rule rejection
> --

That's on purpose as well.  If a kconfig symbol matches multiple pattern
rules with the same priority, the tool will generate an error.  That's also
documented elsewhere, so there's no need to make the manual unnecessarily
verbose.

Thanks!
Ahmed
