Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457754;
	b=KHJdXNW1FEar0EkUee/345I2nRrS+Bs01n0MLUY6Cr6KIURiK2XqL7xyr0x7ecqVwnjp
	 YdG3kWxsZ27UJqH6egdGSS+gYEAvTSua51LiLUAiBmOmNRsi2ANDNmvYZNYOroLLwdo1u
	 qww+LqRYaWQfewCJLU9CFCz+6o59Qy4pOlTYF+zlNd8Ah0dVVl/nVfegs7+hQ47rksd3E
	 XYJlX2KCSG+CDzs0XIaGeoGS3o9Wt4e2EsvgpeDjuQSW6rDFiWlgCNTe3i/m1/PRT80mY
	 Z+2ScYehAq3yNISi/s2NGnCYMFA2+cHOSRGADJEGzOu55pfW9sJGzAfPqLOFg+12Btw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457754;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Gj1CsgtWKZEQnBRRFHlm4+VJDpoxokPKbN4YFbjlNh8=;
	b=E/xslqZ9o2AeFSnIQjiO913X77ghsyqChshB1Qy6txEaA9Fdm5MQBeaLxniBbYhcuMeL
	 jKoL78pb+VYjLQ6fQv1v5RfBdb5C5iZwOla9nky2Ml+qWYw5I/gYpG/mFJKM0eFV/I+sg
	 FUGIDHVWt8gj+eEDYqzyhI2spOtMNuJY525Ndr56WHr5rMehtWfosm6BZ1uLI+W+SCw67
	 8X3+9mHY/ShX9wHp6saixxSzxB9rj2e5Xf9aR4mXLZBPQ3QRXbjhQcTi2wg8xA6ZmmZva
	 fJSBocQeObQHZDQvqEkXcMWNEaJJUh3wzuqymvsW+6Bo58kGeE1xq4h+dqDFvfLqeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jzb1xPZI;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23343606A338
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 21:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23343606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jzb1xPZI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797457751;
	bh=5ml11YWk1KbTka8mcsWem4uDUYFJRQmmWTB5V8d9Qug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jzb1xPZIwcuYJTq0QLt1mI7tj1Jy6GePLqU4yjrDnp8b/cSk/RLWvQLkx6+blm94J
	 LGRkvdYnze4VjBrEpVrWut0l5SFtruYCBhPn/OkFFY9orhTdR0OagfSeVKBk86JJ2d
	 N1QApt8gY87QFAcMAuyKJvt4cv2hqmvKH9scAqfs=
Date: Wed, 16 Dec 2026 22:49:11 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Jonathan Corbet <corbet@lwn.net>, 
	Aditya Merchant <adityamerchant08@gmail.com>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
Message-ID: <7207e5fd-9fbf-43d7-9a82-ea3a5ea591d5@message-id.t-8ch.de>
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
 <20261216123410.51775-1-adityamerchant08@gmail.com>
 <8733rxtheu.fsf@trenco.lwn.net>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8733rxtheu.fsf@trenco.lwn.net>

On 2026-12-16 07:43:37-0700, Jonathan Corbet wrote:
> Aditya Merchant <adityamerchant08@gmail.com> writes:
> > On Wed, Dec 16, 2026 at 01:04:13PM +0100, Thomas Weißschuh wrote:
> >> -PYTHON3		= python3
> >> +PYTHON3		= python3 -B
> >
> > This breaks "make htmldocs". tools/docs/sphinx-build-wrapper takes
> > PYTHON3 from the environment and, if it is not exactly "python3",
> > passes it to subprocess.call() as one program name. On v7.4-rc7 with
> > this patch, "make O=... SPHINXDIRS=kbuild htmldocs" fails with:
> >
> >   Build failed: FileNotFoundError(2, 'No such file or directory')

Indeed, thanks.

Generally this would be cleaner by using the standard sys.executable.
But of course that would also not pass through '-B'.  On the other
hand sphinx-build-wrapper calls out to tools/docs/kernel-doc and does
not respect PYTHON3 in that case.

> > Exporting PYTHONDONTWRITEBYTECODE=1 from the top Makefile instead
> > worked for me in both cases: htmldocs builds, and an O= build that
> > compresses the kernel with pigz leaves the source tree clean.

Agreed, I'll do that for v2.

> > Either way, I'm happy for a fix here to replace my jobserver-exec
> > patch [1].
> 
> So the Sphinx build wrapper can be fixed, of course, if it gets in the
> way.  In this case, perhaps the envvar approach is just as good, though.

As mentioned above, I'll go with the environment variable.
Passing through -B everywhere explicitly is also not tenable.

> I'd be curious to see what the difference in repeated docs build times
> is with bytecode generation disabled, though.  Some of us care about
> that :)

Currently the bytecode generation is already disabled, so it should not
become slower :-)


Thomas
