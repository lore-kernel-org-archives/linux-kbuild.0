Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840727;
	b=GzJaewKb8v08qPmu2fzVTx9Yfqo7bLhAb837qBRR5Sl0RGB3L6DhrfOZ5MiDEQI+X4bU
	 XE1d188RfBkpPbNu2A0yR+zmFewAFSuhDd87+d4aeNSH4CPuQYD/IT970AP9obuZaR/2A
	 cebmZvkqZiLbJhKJBDfSRZVeiXzORjqS3RulBTSTpzuKO+a/t5XjG8NIz5bGYLoNJVr1G
	 q/ubWkhvMuL+zUxJiCvMV0m+91ESc7uH+WUH3B6NoYodpdoHorx/eVdxChnMHqNaQr2WX
	 dAksnlsi8j9AJT0O9vRq6xkUC7rHgHPTNpJxB1NF5EUAkDwtyT2pBeOxnv0abwrn72g==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840727;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=M7enH09AVQrU6Vx439WVotuIdy9r/rLnGrJAlgeDxMhIbfDq0YFibF/rsXKqqk40/a9b
	 nN2JXMFVsdQkIZqQ9EYplpVjfJexscaX4ShOeVeF9e0rKE8FAxdOwD2qqBa3fjNVtRRgb
	 OajibA7nYDhEztwOOewhv+0jmQdXiu5DJfYvpTYNMliicocHzSmMgb2B76tLvQCKTkZRm
	 5rV1s94JU/7HtrV5b6jjV25JnYGd3xaPRmo2Kr1ioszeREfhxd37pyqfcD3FIWHOsYFi6
	 VBzbgwx63oX1E6SXfjrpcCZpHytg93ouYNNhfurOuC47lyx9rEZ/vSkyPkv4OoAkV7g==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b="bJb/IH6F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
Received: from maildeliv2d.shibaura-it.ac.jp (maildeliv2d.shibaura-it.ac.jp [202.18.120.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A62606A31F
	for <linux-kbuild@vger.kernel.org>; Fri,  1 Jan 2027 21:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A62606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=D50mPT22;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=bJb/IH6F
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.198
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798840723;
	b=TNK+Ywjp+s78w2iUb1LNZ9iPA8emebiw+DeqJwibzTj0vXqMZa28emIMlIbWQo3aMTH+
	 xottKRjDVPG3Hwiv7YRt/0TvWyIwk5ke/njetvGpDl7pList4vGIBm0eU2iFKxyRktykF
	 WXV7U8AIIF1hfMU8he0nQuDiezrOeBnw3E=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840723;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
	b=XS1Oub2oWj4eXQEx86kjVcPLg61xbarKGm3ronw3x9k7LK7shlYwexvW6PoLgKmaP0YP
	 DCJNDq5wYhJfAgWb1gNgID/xtQkkxdj2DV5mWp/BSCCFSCKWoZ7el4C9znn9TpDy0EIOb
	 uALfFiKYnYDZueUZZVDl0n+9wBkx691FE8=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.198
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798840723;
	bh=t4LsLaf9PlTmC0RJKxxpzVuJam6wyyAcmON4PjubYAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
	b=D50mPT22yiTJZT6cYYJbP7hzGEpjJLgxXAUAqp1hE+0MiwmzLrmVFt/GR/IP3fQPm
	 hlLbj8rtsyaj0eR757UZHXFONjzzzktnzrvpYIgmWoKoCvzt4+4yVLNr03xfrrgq9s
	 Erz7TvK7ey8/Q1wLUowWwPEk2bwyoQk+Pkxab/gE=
CBR: GWALL_O365
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by maildeliv2d.shibaura-it.ac.jp (Postfix) with ESMTP id DE6335A00FE
	for <linux-kbuild@vger.kernel.org>; Sat,  2 Jan 2027 06:58:43 +0900 (JST)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so10615606b6e.1
        for <linux-kbuild@vger.kernel.org>; Fri, 01 Jan 2027 13:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798840722; cv=none;
        d=google.com; s=arc-20260327;
        b=aQ1nR57wvqRB1uZ85+lcXrkrdxRCz3XeihpzFqbeQWCREDsWIURZb8aJE+rFQ3KiaE
         3ggFYxWF+eAHMnPYnfj4pPohdCzlonINF+JMuF8U1BvVTud52Ke1xM6mVcgMGm7vrOTy
         YDIY94VE2+OB0i6yJCesVazXcfNqtoZoj5Asp58SawbC/sZFMRbUvlW1W+55Q4z2J7rA
         t0vw1YQ3ANgUjf5w0ifKgWnXoSvK4CzA/c3emciWdvYnRC9I8AAuGPWi/k4Gj7t6Iyfo
         +1Edx0tBwDcEh18Yr2dQ9SqNvFtA5ijev30ouYEzuGjSacpr5oIOXtepKhMVidEgefR7
         gxEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        fh=Wc4bIIV2ohX7+ZqQOaBHXKJ0AMwrpbwBr09myRNds1U=;
        b=nLzL5azq8lFnNi8VGTMMF6g+r8A9QCaFRbk309DiTBC4pm9iu6kE+knVwEQO2w8Wvn
         Rm92rjeT5JlM7pfjzHOA8E113uWDQuCvq1/VnSBdm0so0zbasumtKV5bkdpcw0MUH/Zz
         ygbQ3WcAOwYWGvliE4Tn5vtmZ9dYUosw/1PvIx7jTZuko/widpKUSKwh8a6r5uP+zGk9
         zziPTZrKoS0bjBcI709w1FVHnrIHnd35dTpRHO++acb6DiVFg3E2sKgl0id9d1jI0uPe
         L6CNDI1A0gxnjmSQePDEpzqhtM3y/+yUOy61RhDnqgrXjY8cqXWw3EL2UkNnpn/9Nuh4
         GcLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798840722; x=1799445522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=bJb/IH6Faobm1BjpXtvFJR/2rHCvlKYGKS1jp6lVyg3jH8LT3+5TMHsjcn3dbFZzBl
         Ce9MwvA8idnyu8h1bJFiMRvxHJZCa6MK1Hb7jtsZu39fTgB2UEJDm21pz9mwMrAe+Gtu
         cCIXcjEebNk//h8cnhrQ7Oic5D3u8ZyV7P7w8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840722; x=1799445522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bQW7iOwt+vSoGXRR5WFJWGfjBY5B4b0l/sEscyXmQSE=;
        b=yc4A2FCci5+xN3obZYvgoQ1saHGAt0Nutz/g1HSN1NYEi41+lGYf+dyXNoyHxDUSfO
         sTBswYQ2eQp9etILpJMAFf6rn4SUjCM5dSp1EgtxIQKvUsyx3PPjtOf/skRqvaUtnII4
         H6l3JCetr2mBP/ijsx7JQPV5gkiKi2MibiXWO4zuPQxfDXu2MZJGNc0yLxhCTSrXhLDZ
         wXA1JylVHe4TNr0W6hYacwNrZdyiAKJ3mu2DJeE4YNblYsvhvnuEPgujKgLriVYLlAS0
         nOntJc1bcd9IkqGsSLw6AwU5Go9+hdVO0SSj0Q2SCNT+vXD2HB95OTZmLqScBDLETxi2
         N1Cg==
X-Forwarded-Encrypted: i=1; AL+hErH/WDIVU8TSFwi3Z8LP6zHXEXbJvxh9dmK25waDh8I1ady/nLBmmwy0DaXzr2C6ZjrFpJRnLySI1sVUHpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYNVZTvqAvqqhtBEJBqgegV1zk6N1UBI2hWf+6ud44wTiaNy5U
	HEIcO9A45Fayd6kOzrHeaJP6bzXxZDPOzZJqtcxRUUNZAn0BCBdwZYVlTOk6hxS1uWOHMbltP8e
	MAV4ksKlNwN6plX/PT+nBsXnLdLLKO73eRSDgw6blsBpctJ2uAmCeyMNC5sC94IQ7G5jfeV3J2x
	bA8SxWC5p8ruQhnh6r9Q8INp4vM1qX7zg/JquZBzD4MzFjXTaPqmEnagjfyvAOh1U=
X-Gm-Gg: AZFdTZfwAr4HHKF6uDFrusFrockvbeTkcNJ+lU8nPAl9pFqIzOQbxGrRpvSPH9arSqT
	O53mVnvw03jzyhf38HPpwmudkn1W8/TmRvze859QA1O9RVGjxpmMT5fQvc12EXUSXmEFvkGCY6M
	n7jIicahzRJBWuKClXLXOXF4JvIqlGjlgRy8Qirndz3DI6Gtqs/ClqF2mnMpDp0sBujUOh0+K6B
	YN70nVHk6KXpg3JsHwJRD9HNeU=
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id 5614622812f47-5899c4bfaa4mr29055550b6e.21.1798840722394;
        Fri, 01 Jan 2027 13:58:42 -0800 (PST)
X-Received: by 2002:a05:6808:15a4:b0:571:846e:6f06 with SMTP id
 5614622812f47-5899c4bfaa4mr29055538b6e.21.1798840721936; Fri, 01 Jan 2027
 13:58:41 -0800 (PST)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
 <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
In-Reply-To: <4f0dc891-3826-4b92-a58f-eaa3962d7f8c@infradead.org>
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Sat, 2 Jan 2027 06:58:31 +0900
X-Gm-Features: Aa3M54q8UrB0_a2_vMSkGN5G7dceHCmTj9f-CO1lQAGXdJkD4fOZwiKua8kLXvE
Message-ID: <CAO+_YLWjPWZxeNHw8t8cAcmd-R8YKW6ZxY94k36WLyd2k5Ftjw@mail.gmail.com>
Subject: Re: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Randy Dunlap <rdunlap@infradead.org>
Cc: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003d3cec0664093e3c"

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Randy,

Thank you for pointing this out.

I apologize for omitting the actual patch in my previous email.
The intended change was as follows:

diff --git a/scripts/clang-tools/gen_compile_commands.py
b/scripts/clang-tools/gen_compile_commands.py
index 8d14b81..858a859 100644
--- a/scripts/clang-tools/gen_compile_commands.py
+++ b/scripts/clang-tools/gen_compile_commands.py
@@ -57,6 +57,6 @@ def parse_arguments():
     parser.add_argument('-a', '--ar', type=3Dstr, default=3D'llvm-ar',
help=3Dar_help)

     paths_help =3D ('directories to search or files to parse '
-                  '(files should be *.o, *.a, or modules.order). '
+                  '(files should be *.a or modules.order). '
                   'If nothing is specified, the current directory is searc=
hed')
     parser.add_argument('paths', type=3Dstr, nargs=3D'*', help=3Dpaths_hel=
p)

Best regards,
Tasuku Arai

2027=E5=B9=B41=E6=9C=882=E6=97=A5(=E5=9C=9F) 1:57 Randy Dunlap <rdunlap@inf=
radead.org>:
>
> Hi,
>
> On 1/1/27 2:20 AM, Tasuku, ARAI wrote:
> > Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head") removed support for passing individual object
> > files, but the help text still lists *.o. Such paths are rejected
> > with "unknown file type".
> >
> > Update the help text to match the accepted inputs without changing
> > input processing or compilation database generation.
> >
> > ChatGPT assisted with the source and history review, reproduction
> > tests, and preparation of this change. Claude assisted in reviewing
> > the proposed fix.
> >
> > Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
> > placed at the head")
> > Reported-by: Omer Zalman <omerzalman42@gmail.com>
> > Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=3DShsG3BwVqx56-3F=
TXRARvFXVoXEJmj6Lg@mail.gmail.com/
> > Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
> > ---
> > Omer proposed restoring *.o support in the original report. This
> > patch instead corrects the help text, since support was removed
> > intentionally in the 2022 change.
> >
>
> Where is the patch? I dont' see it...
>
> --
> ~Randy
>

--0000000000003d3cec0664093e3c
Content-Type: text/plain; charset="US-ASCII"; name="gen_compile_commands_v2_body.txt"
Content-Disposition: attachment; filename="gen_compile_commands_v2_body.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mydjb4560>
X-Attachment-Id: f_mydjb4560

Q29tbWl0IDMyMTY0ODQ1NTA2MSAoImtidWlsZDogdXNlIG9iai15IGluc3RlYWQgZXh0cmEteSBm
b3Igb2JqZWN0cwpwbGFjZWQgYXQgdGhlIGhlYWQiKSByZW1vdmVkIHN1cHBvcnQgZm9yIHBhc3Np
bmcgaW5kaXZpZHVhbCBvYmplY3QKZmlsZXMsIGJ1dCB0aGUgaGVscCB0ZXh0IHN0aWxsIGxpc3Rz
ICouby4gU3VjaCBwYXRocyBhcmUgcmVqZWN0ZWQKd2l0aCAidW5rbm93biBmaWxlIHR5cGUiLgoK
VXBkYXRlIHRoZSBoZWxwIHRleHQgdG8gbWF0Y2ggdGhlIGFjY2VwdGVkIGlucHV0cyB3aXRob3V0
IGNoYW5naW5nCmlucHV0IHByb2Nlc3Npbmcgb3IgY29tcGlsYXRpb24gZGF0YWJhc2UgZ2VuZXJh
dGlvbi4KCkNoYXRHUFQgYXNzaXN0ZWQgd2l0aCB0aGUgc291cmNlIGFuZCBoaXN0b3J5IHJldmll
dywgcmVwcm9kdWN0aW9uCnRlc3RzLCBhbmQgcHJlcGFyYXRpb24gb2YgdGhpcyBjaGFuZ2UuIENs
YXVkZSBhc3Npc3RlZCBpbiByZXZpZXdpbmcKdGhlIHByb3Bvc2VkIGZpeC4KCkZpeGVzOiAzMjE2
NDg0NTUwNjEgKCJrYnVpbGQ6IHVzZSBvYmoteSBpbnN0ZWFkIGV4dHJhLXkgZm9yIG9iamVjdHMg
cGxhY2VkIGF0IHRoZSBoZWFkIikKUmVwb3J0ZWQtYnk6IE9tZXIgWmFsbWFuIDxvbWVyemFsbWFu
NDJAZ21haWwuY29tPgpDbG9zZXM6IGh0dHBzOi8vbGttbC5pdS5lZHUvMjYwOS4zLzEwODY3Lmh0
bWwKU2lnbmVkLW9mZi1ieTogVGFzdWt1IEFyYWkgPG1mMjAwMDVAc2hpYmF1cmEtaXQuYWMuanA+
Ci0tLQp2MjogSW5jbHVkZSB0aGUgYWN0dWFsIGRpZmYgb21pdHRlZCBmcm9tIHYxIGFuZCBjb3Jy
ZWN0IHRoZSBzaWduLW9mZgogICAgZm9ybWF0dGluZy4gVGhhbmtzIHRvIFJhbmR5IER1bmxhcCBm
b3IgcG9pbnRpbmcgb3V0IHRoZSBvbWlzc2lvbi4KCk9tZXIgcHJvcG9zZWQgcmVzdG9yaW5nICou
byBzdXBwb3J0IGluIHRoZSBvcmlnaW5hbCByZXBvcnQuIFRoaXMKcGF0Y2ggaW5zdGVhZCBjb3Jy
ZWN0cyB0aGUgaGVscCB0ZXh0LCBzaW5jZSBzdXBwb3J0IHdhcyByZW1vdmVkCmludGVudGlvbmFs
bHkgaW4gdGhlIDIwMjIgY2hhbmdlLgoKIHNjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBpbGVf
Y29tbWFuZHMucHkgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dlbl9jb21waWxlX2Nv
bW1hbmRzLnB5IGIvc2NyaXB0cy9jbGFuZy10b29scy9nZW5fY29tcGlsZV9jb21tYW5kcy5weQpp
bmRleCA4ZDE0YjgxLi44NThhODU5IDEwMDY0NAotLS0gYS9zY3JpcHRzL2NsYW5nLXRvb2xzL2dl
bl9jb21waWxlX2NvbW1hbmRzLnB5CisrKyBiL3NjcmlwdHMvY2xhbmctdG9vbHMvZ2VuX2NvbXBp
bGVfY29tbWFuZHMucHkKQEAgLTU3LDcgKzU3LDcgQEAgZGVmIHBhcnNlX2FyZ3VtZW50cygpOgog
ICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJy1hJywgJy0tYXInLCB0eXBlPXN0ciwgZGVmYXVsdD0n
bGx2bS1hcicsIGhlbHA9YXJfaGVscCkKIAogICAgIHBhdGhzX2hlbHAgPSAoJ2RpcmVjdG9yaWVz
IHRvIHNlYXJjaCBvciBmaWxlcyB0byBwYXJzZSAnCi0gICAgICAgICAgICAgICAgICAnKGZpbGVz
IHNob3VsZCBiZSAqLm8sICouYSwgb3IgbW9kdWxlcy5vcmRlcikuICcKKyAgICAgICAgICAgICAg
ICAgICcoZmlsZXMgc2hvdWxkIGJlICouYSBvciBtb2R1bGVzLm9yZGVyKS4gJwogICAgICAgICAg
ICAgICAgICAgJ0lmIG5vdGhpbmcgaXMgc3BlY2lmaWVkLCB0aGUgY3VycmVudCBkaXJlY3Rvcnkg
aXMgc2VhcmNoZWQnKQogICAgIHBhcnNlci5hZGRfYXJndW1lbnQoJ3BhdGhzJywgdHlwZT1zdHIs
IG5hcmdzPScqJywgaGVscD1wYXRoc19oZWxwKQogCg==
--0000000000003d3cec0664093e3c--
