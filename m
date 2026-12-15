Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366520;
	b=pbl74Vdiywc01olH3tjywDyU1wPAEYXgSgBucz14/xqsrzvuXIi6BA5WaosFtre83317
	 NNZpJ1pinoT7Om3VYOMrlx9ZDnT9KUZJ+rlyForX3GgB5D2Pv1E2GrmpbwoVwnAJgBGx5
	 HWepXnJ8/5YW0g2ZDuQCjeSV2Y3nilkSITJTm68EGvrPtd1a0Sqb5Pp5st7JVkfvfrycM
	 5QiYGAM+b6uxedyXte9/YE/JxYhTaLlcTk2f/TsmX0mWjWXQPvhZGOjLT2jvg4iev+4LV
	 vWFzmjhNpC+Iywj+1gRyyBB7MSpO0288ZwwYdttS5cuKBVJcwQjzdwRQjJljkCvuVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366520;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IVqHswGuW3Nv33NF+lCZJ/GiRRhR14+LG4kMfEcdXy0=;
	b=EiMFE4q75ExmSg7B7o93ecM97QBMq5WVjhNekkHxL7dE32vWKVYje8hlC+cRMg0m2ztl
	 KtEYmAgkaiZsbQHmVPuh6OMhdD08ifn/ptrzGLPs6I2s7SrTCF4mQVVQjhLXZUMD5l6x2
	 6ikCVvXj9liVoJnrOZd2SaYOftxAM2FaUiM+3+HCljVO1e0CxypJS/2pr+vLne3Hon0PM
	 tR9s1Svo/Oq3kPmu2qltHEVySoD1Fru8yP1AYFvNOAhT16DBETPIVCSBwT9BtG5kiSvnr
	 4BtFniYjMHXcSDvZkvIaOenZInk9atBwOH0WLbm7FnO4Bez68qAFftij9tisqOJXi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zpeJuq4k;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMe440Qq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBC5606A31F;
	Tue, 15 Dec 2026 20:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zpeJuq4k;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMe440Qq
Date: Tue, 15 Dec 2026 21:28:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797366517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IVqHswGuW3Nv33NF+lCZJ/GiRRhR14+LG4kMfEcdXy0=;
	b=zpeJuq4kEvkn8a9xwm2FR+6FcAnX/9wFdnzI0+nyman5JiHSmiNLkvriA1hlWcDtCeYYtO
	XtEuNz9ROIgB0KrC60FkJaUze1Uxhw23flMFePS1YFN7AulrQG0q3nHtOQORPUF52NlOJ2
	Ql/wxHoUYTaMsbtXGbIPK2jPxzGAsZCKwbU73HyaGX1El+PPCPwOvfeRqfTIngpaIy4gr8
	AJbKuvCCQhczJC651SIAj1TNPJy5GS1SQQm9sFhWzEg2fvxziDm/uTlFdTBkVnxFTkII/0
	epWbbS1agyRMiKntuXL2gtx69N49/393rXYaqr5A/z4NcUxDRto9VFZDQMFTzg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797366517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IVqHswGuW3Nv33NF+lCZJ/GiRRhR14+LG4kMfEcdXy0=;
	b=NMe440QqacLALZk4+isrtXhy4ygdfQYFt6PGhShEcHsNvryrzCYzGiTSY+OgRYTh4waaEw
	YCcmmetQEFBdKtDg==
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
Subject: Re: [PATCH v2 05/11] kconfig-audit: Split policy schema for
 component reuse
Message-ID: <ayGi80k39ghtnqxV@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-6-darwi@linutronix.de>
 <sashiko-outbox-250777@kernel.org>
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
In-Reply-To: <sashiko-outbox-250777@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:

>
> [Severity: Low]
> Should validate_yaml() also catch jsonschema.exceptions.RefResolutionError?
>
> Draft7Validator.check_schema() only validates metaschema grammar, so $ref
> targets are resolved lazily during schema.validator.validate().  Because
> RefResolutionError does not inherit from ValidationError, a broken $ref
> escapes with a traceback and exit status 1 instead of os.EX_DATAERR.
>

Now fixed in v3.

>
> [Severity: Low]
> Can resolving rule_schema_f and self.schema_f independently break $ref
> lookup when schema files are symlinked?
>
> If policy-v1.yml or rule.yml is individually symlinked to a different
> directory or basename (as in Nix or symlink-farm packaging), resolving
> rule.yml relative to base_uri in _create_validator() will miss the
> preloaded store key and fall back to remote loading, failing validation.
>
> Resolving self.schema_f.parent once and deriving both URIs from that
> directory would keep base_uri and the store keys aligned.
>

No, this will just lead to useless code complexity.  That is, it's not a
supported use-case.

>
> [Severity: Low]
> Will jsonschema.RefResolver and the resolver= argument emit deprecation
> warnings on jsonschema >= 4.18.0?
>

Duh, jsonschema 3 has different APIs from jsonscheme 4 here :(

Debian Bullseye and the like ships jsonschema 3, while newer distros ship
jsonschema 4.  I'm researching a clean solution.

Thanks,
Ahmed
