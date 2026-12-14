Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269371;
	b=ZTAEjO1gZ8UVdRGHDNL3sHinSRjA2Yj7zK6fWtSR4Q63lsl5dXgfybxx0nELYZYVV2O4
	 DfzNOLsLpDrl1WFPuRTkS5ejO5t2Y/VoTu0W6vKPNkKEE3ab8odxwy6IHBuo1JasLgwaN
	 SExcGjzzJks52qMtMt/Yg10lwgk87mnm6wCKsm/S3HveFbEHKUHKZQflLxaSp4qhC/DQV
	 Lptw+mx/6hzOHPhhtWGBsCqWqDqox274eiSW5Vh8Ez4Iaa/pn2cFyejIJ6/BesbUBapaR
	 JgfIH3m2kSIvKtJWgsLgohPaQ5bKFEE6v5aW78q4q2F9eqT2jh+yfIgCm5XvJa+DtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269371;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZFvlVmldTYQfF+dMg/KYIBedurOVhc5C3Yok86QgLgk=;
	b=wYLZ1Z5CbPsOMh2g+b/h3Rr52B4fQP3onO7Pis4MD9WLxHcx+92SnPqQ0rovHmHAgrWe
	 wGS3cYhI7AmQgvbavFo2jdm7Mj6b0E+5sMx6bLeoVdjJiACxeY0STwwVjvT5e8V4q5kvc
	 W17NUZUuzacpMI+hs1yr1QoHC3uFNWcgKXIXLOq6s5QFkFi5xsXoNkLUWWmQBATP9HLVm
	 enVj/FK5W4WqhznTgg1ACHIXz+8Kgl5WgEspcQ2Nx5Lsf5Gfa+tzuEe4la2sEFY8z/Mtr
	 YBAql1B6XmDV9dLqz3CbfPwcTKEY7SqN6eof8GvF/MeMePDUV7gqzukHDrXzUfpYWEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ULakAvHN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xEwUPGfE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778B4606A31D;
	Mon, 14 Dec 2026 17:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ULakAvHN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xEwUPGfE
Date: Mon, 14 Dec 2026 18:29:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797269368;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZFvlVmldTYQfF+dMg/KYIBedurOVhc5C3Yok86QgLgk=;
	b=ULakAvHNlAs1s6vXK19aGtmNqTw7zlyvs9ajlLn2Ulqya9915IzvEUgWiy6ulWO8RN2aAv
	hgHL/CKMvyVNZSzWJBNu2YYy81AWnGXDXEOAEOkqMMyMoJ9qIBeKT+xwdks8vBCvd1PJt7
	T+R+I9FAfB/GQV0VopdVOItV8d7knzS/kuqw83F5dZR0VccFAt4FBwxx8qJdjB/oqBgkgZ
	ma7ocOFoZcehnTdKzUMPPdSdkVajQNTKrPz3zKrckgVsQyo0MxOmn0VWdhUtJRIrtC+0RB
	OqT2q+/SRDBLvA/9AyBunlCGshkfoOeevV/IVC3U1BmcqJcPtZphJts2tjtH9g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797269368;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZFvlVmldTYQfF+dMg/KYIBedurOVhc5C3Yok86QgLgk=;
	b=xEwUPGfEoSqv9Cm+Dqv9+MqJ9vT4mhrBPtTMZhRlOheuKEHDL8M/KQ6tsIidMMMDT6fdVu
	sY/kyLmazYohA+BQ==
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
Subject: Re: [PATCH v2 02/11] kconfig-audit: Introduce a PREEMPT_RT
 configuration policy
Message-ID: <ayAndg-6Zbfev4MI@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-3-darwi@linutronix.de>
 <sashiko-outbox-250774@kernel.org>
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
In-Reply-To: <sashiko-outbox-250774@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] kconfig-audit: dead docs_hint anchor for CONFIG_RCU_NOCB_CPU
>

There's a patch that will be merged mainline soon which defines a docs
entry for CONFIG_RCU_NOCB_CPU:

    https://msgid.link/axbrtasNDcyFrK6G@lx-t490

That patch will definitely hit mainline before this kconfig-audit patch
queue.  So, the docs_hint marker is valid.

> - [Low] kconfig-audit: SPDX-License-Identifier placed on line 3 instead
>   of line 1
> - [Low] kconfig-audit: unanchored CONFIG_NO_HZ regex in preempt_rt.yml
>   over-matches
> - [Low] kconfig-audit: preempt_rt policy flags CONFIG_SLUB_DEBUG at high
>   severity

ACK.

> - [Low] kconfig-audit: preempt_rt requires CONFIG_EFI_DISABLE_RUNTIME
>   without EFI

We'll need some conditional logic for this. i.e. something like:

  - name: CONFIG_EFI_DISABLE_RUNTIME
    expected: enabled
    severity: medium
    condition:
      - enabled: CONFIG_EFI
    docs_hint: config

I'll think of something.

> - [Low] kconfig-audit: preempt_rt flags DEBUG_ALIGN_RODATA and
>   DEBUG_MEMORY_INIT

ACK.
