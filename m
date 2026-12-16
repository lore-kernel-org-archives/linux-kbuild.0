Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432220;
	b=ZTZcLN6OC5p1E7u7zsYnLWZ67RrnGBTMKNjpGnHOIh1x91/bqnuOs0goqHQ0G6CG3QTq
	 vVj64vWDdWQUm6aqu9BhoXdvvEsoBtuFeSRH9hvS/hq7tL6L53W1QmVh09ML7N5w0FoSl
	 Lh65LZaqTOfThwvH9oFZIcTN8u8CiEoaaq9r8En5IfCMNVIemLEycdbVVS6NWJ+Sgez5w
	 A3cNgHxluewWVdAJmYt2weJ8eSRTEp8LCQY/QTx8kdWpN3zCs0zkSlxqBSUDDo76I9eJq
	 MQdkjONDdYazHVa68SKfeDyMmwFhtwg1x0WUgp6flzEzBIAWCI3kA9jOaG51OdQlLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432220;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eRMyH2lShqSGDwiV9CxP5mxY2KqYrJkkbHpPsE9CKjU=;
	b=xa1Fg+SMcxi2pZJi5QblTsF/2hWRuCm/HoPyuFeyD+c7vDgOG3jiw77rgbUqFIg+BOwk
	 zQWnMN5To6pvgKwFy2j2trphbgsSoRl1WYceReJF95Afjj9z+FNlGR4a7jq81glWiSC28
	 wEcUwTMKLw0/RJzF3JPfAfDnTyxQzPegaM78sOA7JBfN6/CGjHL7BhqQqhrcyfaqVzYWb
	 w4u9Jy8qpnlRQ+EHfQZr3ZvTLsJOv9ECAsh97nbcVNuYg/vJLlMAQMzmZ4tif2AjXmS1I
	 BDcR6/rclrJK0yHjs6qKU8Jrl7YmrBybeYaKnXHYM3Hp9BY9bXedHJkueG/tdZlnT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Nq0QUKp2;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780CB606A31D
	for <linux-kbuild@vger.kernel.org>; Wed, 16 Dec 2026 14:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=Nq0QUKp2
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 7B2374065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797432218; bh=eRMyH2lShqSGDwiV9CxP5mxY2KqYrJkkbHpPsE9CKjU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Nq0QUKp287/fohzxiyCRKlNYlaSlLabXbrS3sC/Oc+J/XQ7G2TGtSXfDEy56Imh0d
	 y8ztb2JRBI5JvvLrNjhksnkbPccTkPpA17qEZsN8bJhUQyjMTScrM7IU9UNWnoVMQ7
	 /Hk8yEIWJKP569ttbLCpfaTqwSOh1PzfYR9ECxjVkLc+dAJgf6Ukhd5RAJ2OZWO2t5
	 JWsCjUiNV0lP3POczEyNsbHBsH6moR4jSj/FmbLg4ChdZd8B0QMoPpNSddzMgsNeRv
	 N9GrJvMexljK4amuLsiZE29ua6qwitFNaL+stJEGdKquFwLZTb6tl3OvlwO09+mMg+
	 PTVjoHz1GDr3A==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 7B2374065D;
	Wed, 16 Dec 2026 14:43:38 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Aditya Merchant <adityamerchant08@gmail.com>, Thomas =?utf-8?Q?Wei?=
 =?utf-8?Q?=C3=9Fschuh?=
 <linux@weissschuh.net>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner
 <manuelebnerli@mailbox.org>, Sami Tolvanen <samitolvanen@google.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: inhibit all Python bytecode writing
In-Reply-To: <20261216123410.51775-1-adityamerchant08@gmail.com>
References: <20261216-kbuild-python-bytecode-v1-1-60130d696e6b@weissschuh.net>
 <20261216123410.51775-1-adityamerchant08@gmail.com>
Date: Wed, 16 Dec 2026 07:43:37 -0700
Message-ID: <8733rxtheu.fsf@trenco.lwn.net>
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
Content-Transfer-Encoding: quoted-printable

Aditya Merchant <adityamerchant08@gmail.com> writes:

> Hi Thomas,
>
> On Wed, Dec 16, 2026 at 01:04:13PM +0100, Thomas Wei=C3=9Fschuh wrote:
>> -PYTHON3		=3D python3
>> +PYTHON3		=3D python3 -B
>
> This breaks "make htmldocs". tools/docs/sphinx-build-wrapper takes
> PYTHON3 from the environment and, if it is not exactly "python3",
> passes it to subprocess.call() as one program name. On v7.4-rc7 with
> this patch, "make O=3D... SPHINXDIRS=3Dkbuild htmldocs" fails with:
>
>   Build failed: FileNotFoundError(2, 'No such file or directory')
>
> Exporting PYTHONDONTWRITEBYTECODE=3D1 from the top Makefile instead
> worked for me in both cases: htmldocs builds, and an O=3D build that
> compresses the kernel with pigz leaves the source tree clean.
>
> Either way, I'm happy for a fix here to replace my jobserver-exec
> patch [1].

So the Sphinx build wrapper can be fixed, of course, if it gets in the
way.  In this case, perhaps the envvar approach is just as good, though.

I'd be curious to see what the difference in repeated docs build times
is with bytecode generation disabled, though.  Some of us care about
that :)

Thanks,

jon
