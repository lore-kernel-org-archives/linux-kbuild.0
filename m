Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660107;
	b=ffJSUBbYl5Y3P/1yTwybISJKvuRLkoq9MonJppOE25qovUyTLylo403p5I0K5KGmibyP
	 kk36FBBonleQRNx6TN/6FfQWnSy7eK8ZyXPiTd1HNZp75M3wpjPYbSn/NGVCgGVbhWEbe
	 xMrYHzcPaFgJRq2+OvjVrecyZVRlKqDm7NaRHcHFvoe+a8KaOkH2x2yelPYhUy7BURx19
	 /YWfBsvSdeFV2I+JeTtfpRPpmaKK3JNIErR0LU1gurJJ1BiJ0d1B1Uh3+hUQXfuMHKCGk
	 vYgOyUIbCkrKfbn/CSPErEfNld5JAknqg2A3Sc9nlvBXtArqTrT3lPQyml5orkx+x8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660107;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:Organization:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=HYMqxVJRSTB234d/XJNlEuo1mEld2FbgWMeb3JBy3Ck=;
	b=Qoqmryo95RfS32KHwSK9zdMYLkDReOvjMo4Bq4pK1HNoYnGvK20++D0bGGN3i4NB2S3N
	 felUZMtGxe//naF0WnIpRXUEt9K4Pw3SZ6cy0u15aOzsRxvffz9fbX7QZi606dNG3ShnY
	 h3ctGmRnul6WEdDMiNdtQnQr4AgHbdMc38EyFPlkXaeWJDwkBMLWW9cW5f4aSfzVYFjCo
	 9LRPZlAnihigpDgcyiSL9mq7X/8YHZ8CCflYnjDYwt0iSlIzznSBdaKjjDj2ckuJTEEG0
	 6KE0tXmPuwT+DC08YwN2n592joHVPR5/eNMpMTe0J8J1+J/DgZ/pWPorztV7cpOVnNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309D9606A683
	for <linux-kbuild@vger.kernel.org>; Wed, 30 Dec 2026 19:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309D9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from mop.sam.mop (unknown [IPv6:2001:8b0:19dc:dc5a::a1c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sam)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 806A4341F1F;
	Wed, 30 Dec 2026 19:48:23 +0000 (UTC)
From: Sam James <sam@gentoo.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>, Jakub Jelinek <jakub@redhat.com>, Filip
 Kastl <fkastl@suse.cz>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: use -fno-builtin-sprintf to avoid libcalls to
 helpers
In-Reply-To: <20261222222927.GA182344@ax162>
Organization: Gentoo
References: <d2d84c32a4897b4ac673a9012c0ca5fc4216b7e5.1797849682.git.sam@gentoo.org>
	<sashiko-outbox-284159@kernel.org> <20261222222927.GA182344@ax162>
User-Agent: mu4e 1.14.4; emacs 32.0.50
Date: Wed, 30 Dec 2026 19:48:18 +0000
Message-ID: <8733resg71.fsf@gentoo.org>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Nathan Chancellor <nathan@kernel.org> writes:

> On Tue, Dec 22, 2026 at 10:42:15AM +0000, sashiko-bot@kernel.org wrote:
>> > diff --git a/Makefile b/Makefile
>> > index e395e737b0a76..a23530f0e9a7d 100644
>> > --- a/Makefile
>> > +++ b/Makefile
>> > @@ -1179,6 +1179,9 @@ endif
>> >  # Ensure compilers do not transform certain loops into calls to wcsle=
n()
>> >  KBUILD_CFLAGS +=3D -fno-builtin-wcslen
>> >=20=20
>> > +# Avoid libcalls to helpers
>> > +KBUILD_CFLAGS +=3D -fno-builtin-sprintf
>>=20
>> [Severity: Low]
>> Should -fno-builtin-sprintf be gated to GCC 17 and newer?
>>=20
>> Adding it unconditionally disables -Wformat-overflow checking on sprintf=
()
>> calls for GCC < 17 and Clang.  That silently drops sprintf() overflow
>> diagnostics in W=3D1 builds as well as in subsystems such as DRM and Cor=
eSight
>> that enable -Wformat-overflow unconditionally.
>
> This appears to be a legitimate concern, as I do see some sprintf()
> overflow warnings disappear from W=3D1 when I apply this change.

Yeah, some folks mentioned this when discussing it on the GCC side after
submission.

>
>> On Clang it also disables sprintf() libcall lowering, undoing the
>> optimization that 1e1b6d63d634 ("lib/string.c: implement stpcpy") was ad=
ded
>> to preserve.  Gating the flag with ifeq ($(call gcc-min-version, 170000)=
,y)
>> would limit the workaround to GCC 17 and newer.
>
> Yeah, I think it should be wrapped in this version check to limit the
> impact of this change. Presumably older GCC releases will be fine
> without this but we can always adjust it in the future if needed.
>
> That said, if the GCC folks were amenable to providing a flag to
> specifically disable the problematic optimization, that would obviously
> be better since we could check for it in scripts/Kconfig.toolchain and
> just use it unconditionally whenever it is supported.

My inclination is to wait until we get a proper option for this on the
GCC side, which is already being discussed [0]. I can send a patch for a
workaround in the meantime but I don't see much point in that by the
time it lands in a release, tbh.

[0] https://inbox.sourceware.org/gcc-patches/ay1EXRkB79851sdq@localhost.loc=
aldomain/

cheers,
sam

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEBBAEWCgCpFiEEJaa7iN2bdkxrVUHCc4QJ9SDfkZAFAms1YAIbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25z
Lm9wZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXQyNUE2QkI4OEREOUI3NjRDNkI1NTQx
QzI3Mzg0MDlGNTIwREY5MTkwDxxzYW1AZ2VudG9vLm9yZwAKCRBzhAn1IN+RkJDH
AP9sghcoGHTgl/EjCv7Zs+gM09VdGlGPh50daJpE+lAwDQEA/4406YpNEvM/ozNm
CPCy2i6mOdTJyoL6kRIYmS4FaAk=
=SUzL
-----END PGP SIGNATURE-----
--=-=-=--
