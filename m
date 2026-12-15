Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367939;
	b=mPP4CMCy7IXepmopmm8Rs4X2FWvmqgLCe5McmZOXzzUZcM6L1Ggl/qsUCQ0Q2eoRVFuF
	 4Fl9ApLzhcbX4H0mxfCYeDtu3Pw6zGMhJvCcu1ZbVnEUOU68xFulUMnB8wPJZuSJZ9Qca
	 g6oLCwQCIL7RwkFnmki2jXruy3nXqjRPF2NhM2ULCeEBXDdUNN2od66jCA9KnGOuRooNi
	 adYI3BpGqt46bqFhEqSQ0s9pAubThtH+QNDRJ7X3P8R/47ygCZADbMX80zWULEj9m94PX
	 83QdmSE9d1LCMTQzqFkbXTKOXTbMnRHT50wyYW8EnS8TY/NdxZ6b3OafV+Y45k666TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367939;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gsmFKqjnfCucpd91+lNCucmnlS+p+xc/ERvD0eihHyM=;
	b=B4/jJr9i8GLImSSiJbp3wpbEMGwlu6FKBTySpWYUXSLGklH3rz2Y3j+aywZGXZWCV1Nw
	 GyMmmIk3hy3D6cE/MZtZZMzTvxEwrs99tzI/jJW2o8OPSUwbYz469Yg7XGNm9FvsoUJZ1
	 vTiS33aMwaTP3Epo4A+qqWMZGx0Wdhp90IAO/eGw6FlsaHwP9bXslhx+B8WOtMXmeke1p
	 dMrS4A6tV3SMOVYnkzj4cjezmubQNW8dILJGRsLAEa2vjz5Ucsr1d5kyF1MAjbNFACNJh
	 SP8Ssd8vjKn8kTwlv3rsqDQfDpdApgpLvSr/+h2Pciq4n8zVIlNp1Nanu+BSb0ggXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dtSjTGQJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JMmc23wU;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD073606A31D;
	Tue, 15 Dec 2026 20:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD073606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dtSjTGQJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JMmc23wU
Date: Tue, 15 Dec 2026 21:52:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797367935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsmFKqjnfCucpd91+lNCucmnlS+p+xc/ERvD0eihHyM=;
	b=dtSjTGQJXccht5k0SlnT51rAub9A6CdySS3MbAm628AUSuQ8r0qu4ZssS1UT5bzxoNYj8Z
	4/Q82kOixjcposgEtt/Wmz/IeThe9bQEMymLDuEolHSAzxP/pPvNlZ3Bw0LgJkJwtYPBmM
	eDZKMMiBHiUEgtrj+0cbQ3lN8Gg5utUeP7JpOlf3Gr390cb1UxgGfUr2pkpR7tD30CAM6z
	vuCuVd5PtAG/kSA8LNwhqeRB48WBFtR93iFsC6O26Vab5W4JLKMPzVz3lXBl+d6vT9Ec6O
	A4aEeT4kxVF33TpNFPvX1QQv9voPTBLl50Mk8Eynbf5R2IMPA1YsaTHy11esiA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797367935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gsmFKqjnfCucpd91+lNCucmnlS+p+xc/ERvD0eihHyM=;
	b=JMmc23wU7cHL64EhgxBHe/PLr8LhZCIFXNWZdyugoOoqjDTVfCAtXwoXauVesq9KqL57q5
	3wtc7ub485UjHXDg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: sashiko-reviews@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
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
Message-ID: <ayGofV_rrL02u6Ya@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-6-darwi@linutronix.de>
 <sashiko-outbox-250777@kernel.org>
 <ayGi80k39ghtnqxV@lx-t490>
 <20261215203539.QQF9FZYL@linutronix.de>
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
In-Reply-To: <20261215203539.QQF9FZYL@linutronix.de>

On Tue, 15 Dec 2026, Sebastian Andrzej Siewior wrote:
>
> On 2026-12-15 21:28:35 [+0100], Ahmed S. Darwish wrote:
> >
> > Duh, jsonschema 3 has different APIs from jsonscheme 4 here :(
> >
> > Debian Bullseye and the like ships jsonschema 3, while newer distros ship
> > jsonschema 4.  I'm researching a clean solution.
>
> Bullseye is OldOldStable. Unsupported archived release. A clean
> solution would be the 4+ API?
> 	https://www.debian.org/releases/
> 	https://tracker.debian.org/pkg/python-jsonschema
>

Yo, Sebastian, thanks for reading my replies to Sashiko!

Yeah, that's what I've settled upon: just defaulting to the 4+ API.

To make things more palatable, I've followed the new python "inline script
metadata" guidelines covered here:

    https://lwn.net/Articles/1104646
    https://packaging.python.org/en/latest/specifications/inline-script-metadata

And added this snippet to the script:

    # /// script
    # requires-python = ">=3.9"
    # dependencies = [
    #   "PyYAML",
    #   "jsonschema>4",
    # ]
    # ///

So now this 4+ versioning is cleanly documented as well.

Thanks!
Ahmed
