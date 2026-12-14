Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268762;
	b=WFxxl+pzaLPJjZJxs3bEzgq3zNqLwSfmQ2J5s9UmW6Bd1KdMpBG2jVt0m5RIkFX/m3Vk
	 SkoN5YP8KKaRUEY/ycNtZwdnJeT92nRaX83uQJC2W/aVhIPV5CaUKvMVP2yDI3TsmtB8z
	 kcfluZvn2+CHRGw8okn0ywZ35rMbTCJpR5ie1Jhy15dPa1Dn/2ZN1ftRGfBjqapAnHErD
	 MFWKydeZO71l8E53iilg6UmirIum/OJm3uSPXgWN7oJfTtEv5Ke1hM3iAfvdSLDcasFqD
	 DWKSrRS7HGqu/wKEQsprHaKm/mUR4XVxKbcF24vDVIYtOhn4QwmJWVrh65Uwu66db7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268762;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=vFUconLNa0EuSDNZyi352M0VuuyrnsnpdRoR7XS1VXyGkl7d+fJufYogCho5oTjZqLDP
	 93ynSE4Bu4b76ce0dEw0ydhNtWyHxwhFT6bNqNWr2BNABdPn9KfG0HxCL/quEA3flARd9
	 bW3l9Ar+5oJJfk7BWGaYwfo5IWiWfIh4dHJRoMDoyyUUpJ1i1MyWuEm1c3k6o/VbvA+FP
	 3CrMkQI/BVhvdMZa8qZSNjhUX917Ju8NmSTNt/8wLmfiLfk6ObXnl70NNTJy5h1CRBw1E
	 S0u+vBeVAKzW4XHW74QJDUPb/uBLoknF1rcbscTkWkUY1HXv60XycbLIlc/oUz+gWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ypddEBNm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGgsKEtx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A760A3803;
	Mon, 14 Dec 2026 17:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800A760A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ypddEBNm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGgsKEtx
Date: Mon, 14 Dec 2026 18:19:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797268759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=ypddEBNmEkjSh+4hgDCaQpS2nVds9tCvyU0D6ISArRwG24BeY8H/gm6U/xvmiQW7lpJXzV
	U0T10FggUhTiK2NcQubNfbAT28xrKNkMICfAnSXhkKJkjQleiq+c6wKWj2nbqWl2ju7AiE
	Ls0VdhBO3k6hoNZve2eIR3FprqxYPWP6T59CYolv1JM3VJFlNyq5KHhvr5rlIoJw5QH9Vf
	qiGw4+V8UFwdbu0JHJuxi5JQYLnmKwQJ6XY2mCKU2VnmwZNjSHg/f6UALab/tijY+oCwGG
	32tTJPVx4SvBepSWrigWlxS/ignqJhlvxJ1Y9Z7Br68D1QsB9FamP1/zm88//w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797268759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=sGgsKEtx6QlNdiVDbBj4VuS9x5syphblrsFb7+LsEgx6MU/czynAnNsqLPegPlcprWUh5q
	1Ah4MH5owqsKyjAA==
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
Subject: Re: [PATCH v2 01/11] kconfig-audit: Add schema for policy files
Message-ID: <ayAlFQ7_RuJOXPg_@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-2-darwi@linutronix.de>
 <sashiko-outbox-250773@kernel.org>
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
In-Reply-To: <sashiko-outbox-250773@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] kconfig-audit: policy schema name pattern rejects lowercase
>   Kconfig symbols
> - [Low] kconfig-audit: non-canonical https:// URI in Draft-07 $schema
> - [Low] kconfig-audit: docs_hint schema pattern allows # in URI
>   fragments
>

The three points are correct are now fixed in v3.
