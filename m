Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566842;
	b=0sV4lL6lIAGOCyHfkJewlefxewJfLpsbT1hx0MP1FIburJ2GMyW/7sSXcgWPT11jfdss
	 gylubGqEpi3pcG/dciS1qrsZj77xXPbzGMgsMjuueA4bjwxpbW6Gport0q5j+QXvRY+vj
	 K/i18sF2FhQKgw7+ZcC7O8kj5As3/POEmVGY9Z4GEfj/IpDgdcrELydSoWTAPcrDTnIyS
	 frFRYYQ1g7vt86KmcO7AI+6kwnJfKVw3L2w+uGd0ay5NFJu2WEqfHslIKXTHqH1C3GTMK
	 11fWki940CTDlHKV16nEUw1HKyGZ6ea1+FQT1di8BhnC9Af6/C/VAzxLKWcspvMLu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566842;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qdK/QCGJ1P3PmZtktN7ecMxkkDoIH7l3P9z+nLrwOY8=;
	b=sMfGNtjPl33Pg4KUSXK2RhB2F/hzyrwjtnCbv5jB9xyVDNTsPYtcIx+rTXSG9aXVDAR0
	 4vJD9VDGuYfoLKO1GsSwECXoNqMAV9RrjowrqLhIkOeL9EvdmHmpAarzUJu/gCIjn9v9z
	 //T2IHUooqbhzHUDRXiLdfZ9SlQNcxXNfBCnzokRf5873qWLXhi/LqcXNKVQwjlLahc1z
	 NFoYC1fkfve97oH7R1vop/He9vDADYJKrtmHkxkLrwSRs/W9cfquzshWtqyB6lk5sCi6N
	 BsYQ9LGZhjmAGdDNNNMfqB3+9xTPO6x6faFSr7xgH64+4jqzeyjpxwRO4SWW3c6ccdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Kj89U0c/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZyezaKyY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA048606A31D;
	Fri, 18 Dec 2026 04:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA048606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Kj89U0c/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZyezaKyY
Date: Fri, 18 Dec 2026 05:07:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797566839;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qdK/QCGJ1P3PmZtktN7ecMxkkDoIH7l3P9z+nLrwOY8=;
	b=Kj89U0c/Ohn5yDQULHiRFEfNsnxK4Zs8x8WyAL5m4SQG/jkPw/Run7JZewHZDH8Go4FnQW
	aqnUY76NUxVKlL28sYLQ/FAcWU+tc9v5Eul8lAPKVKAhb2cTvnxJkdkt7wC96e3aPJ70m8
	MwB9TUCt+4sz9r/NGOiZlnj+jyTLR/f1ZWevWzPv7xwUyw3ihksuzivOGeVmqS7sya670l
	f3HETseDljAOGkGxa7/nx+dvl3Bhuej9cb2VsTSkEclfgksA5dYlG0qVdPIbifxEk8Yzxb
	PsWey/SjoZKn2Pa3C3MfcDJllnCFrSJ1yVSQdecOT74noBbiA5q9srNwSE3fnA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797566839;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qdK/QCGJ1P3PmZtktN7ecMxkkDoIH7l3P9z+nLrwOY8=;
	b=ZyezaKyYlth9AiHSgLSS7B40TXPYZfIPYlIjbAco7/uNNGc5WEXXBSLDcees1ae1vpKq1P
	x6I77PGCI5KvxbDA==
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
Subject: Re: [PATCH v2 08/11] Documentation: kconfig-audit: Describe policy
 overlays
Message-ID: <aySxdQIKeBdqxg1m@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-9-darwi@linutronix.de>
 <sashiko-outbox-250780@kernel.org>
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
In-Reply-To: <sashiko-outbox-250780@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] kconfig-audit: pattern_prio documented for overlays but
>   ignored in audit.py

auidt.py in v3 does not ignore overlays pattern_prio, so current docs are
valid.

> - [Low] Documentation: kconfig-audit: Rule fields intro contradicts
>   overlay rules

Slightly reworded in v3.

> - [Low] Documentation: kconfig-audit: docs_url global overlay override
>   undocumented

Now mentioned in the docs.
