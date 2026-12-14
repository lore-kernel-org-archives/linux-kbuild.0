Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282893;
	b=bLJjb6Vj5lyEH20+onjuwydgMGEfiSX2WZy+spQeC6cZt1ntK3zK2Krv7zi/baooYYE9
	 OzOW8QSNXMNuEjeu3Ky16zjDQVYwYWTCcOBqeGjJb1xyf5Fzyj47p91jpEulEQ4fd3Oqi
	 PH7vIHMAylwX2yoFrVrKDzbRz6TxE76bzAmV4oulUv8pS2htYoBKAfe6y/whdhrkkRYPq
	 jWW/9EAJAXCqT3DBxUaHW6XmPgog9EPUh9MbkcXpynUTO4UVrqQuOUJ9/OlIgdmpQi8T2
	 hu9KALjLVSThjzFZfac5ehh7F6uOncbdM9KgPSChrG3H3emazcgQ+Ust8CHA0nZ2uLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282893;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=aaJ2E28ym7LLJFpDwz8TYDQWy8+hI8p8n9P5+1R1AGJlppfivLTM9QHO98STJwoT5w9+
	 oqX4Ky8AkNbDYqAATh0XaM16CKoRrh9Iivjd3kVrfYMTZ0SwGOui7Dh9jVdAuyJp7teyn
	 TKW5uIsVUT07P9XIdupFnlGTFtX4oDjlkOMWIUusl8pTCdB6ZDZS9gk6sJJLxWZGTWF0W
	 Cnl0ZwE81AK9csVtdJRXTrHmsCTlfYJw5LVk9VTIeicJTo9Wj17zByOh7lOvPMU2FM5fQ
	 vPsFQOLu0c9O1mdJ0hefxp5uRzCObpo7Gp9Mivon/yLG2CUbpPQmt74qhvgOaPSa1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J+pJw0xQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6bWTHsj+;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DF606A31F;
	Mon, 14 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J+pJw0xQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6bWTHsj+
Date: Mon, 14 Dec 2026 22:14:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797282890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=J+pJw0xQjKWZ3igqARA6sP+XDTLbdK/6o+r/ZOdfTooxQ3NTxUjIfM0yJ2p0IA5Lc03i9O
	gkPAWFEt3HlqJg+hU59+eP+sffYiSUotTOljACGtmkzVAqdeZQKPYv13ofcN1jZgEzwYct
	t1X2WftGusn1+ibYQsgOuKTk23mZG3d03hmRUDSsKdNNhW2WLF+eNt4pYS8kLW+sFQOKtu
	vLnEd90nh3Nyoh16JCOVH8JjeWd03w0M34/qWoM2jsF56wyeB3moTOpbRZ4YyPP0wTLNdT
	qC4I9p++9GWGGjYJJCynZzxTC3mBCtqwu2fIsjqDN9OHoqmo0+pngFujkhaypQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797282890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gr+uOVqsx7jeK133f5kLg4W7c5crCsZJVzB13ZBVFxg=;
	b=6bWTHsj+6Hy67hYFLcO8vARCzeph1x1RWF3AtJuHrkFp5oKkKcAkliut2tnl/R6SmK9Xx1
	UNPYrbu+VHerCfDA==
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
Subject: Re: [PATCH v2 11/11] Documentation: Describe auditconfig build target
Message-ID: <ayBcSMRmgPZax_p1@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-12-darwi@linutronix.de>
 <sashiko-outbox-250782@kernel.org>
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
In-Reply-To: <sashiko-outbox-250782@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] Documentation: README.rst wrongly says auditconfig prints
>   suggested changes
> --

Fixed in draft v3.
