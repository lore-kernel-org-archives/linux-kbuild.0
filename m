Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514294;
	b=v3ql6aHQoWLuA/8gnRJcssAX4FdSI/QQ6JaWRpdXdq14jfSChz5UhcgFVsO7+cGWHB31
	 u2b/KisH0MmjtVf59ixaWruhHUHJ2wjoC3skTalHNPsz6sMLfvh+oajtuwVZjPvk3g0py
	 kRwOlv9/aDKQkv4iBdIrr5MBUZ6ufATt1i/X/0cFtB5mBI6oFbMMWolh4t+jf34MH+PVq
	 AakZCnk/tPi3nRbnwCaZNuGzczGrKQK3omNS8WG8Olzqh1pPS0sttS9c3/sprBlVyBS7A
	 a6ODqnydvXEk4QSwuIG78rOvRl+ByAO+/w4EnpeCIHbgMsG2UjUBh1cRjiENWgJnmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=njvUrUFjOXuvKXk7pWuU/KnXJQoyDiGazvLurxycsvI=;
	b=QwBeqTBSjfCQasqFqXG9L3KIwO2iCdL/a2l9QAbr4Eny8HDrb6hhDnJbrZEwm7hKuLBs
	 A9iqJfXxO1qcCRTvx0zVRM7ARmTmG8VQ3IaW/Wo7Uzb4EDHuq7KecDZZAL2g00iK3zRYY
	 RQ7XfKQR23wVAdIQgP7/2XuWLWMyW9vNrbUmlG9aa48CCSlw/GKLRbeiGyNW1yCKF7SqU
	 yUXOHoqbnxznDLaaDbm+dCagIAit09umw7NTdkh9oyHKOxBjxtPWgASueL7NJkzydwNkR
	 NHnZRjvTJjifbcGDVDyBZOBC1YwNuL0B/rhFNZpQLU10bDEfpXQ6/suepgRz1fkz7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhwfUIQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C0B606A31D
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 13:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhwfUIQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EBB1F01564;
	Thu, 17 Dec 2026 13:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514294;
	bh=njvUrUFjOXuvKXk7pWuU/KnXJQoyDiGazvLurxycsvI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GhwfUIQApWvCAcgEwaDf8oja8VUqRPxJQ1UFCGmgiiunBohRyr1vIMTE1deNWhLYM
	 pnJ9jGYctVHJqsdNlkorVtJtrVbWFy3bjVA4BItLVVYkZTqMumpdio512AwRKLHg13
	 WJVGG0E0WAKfAlMmD0os7jrKcBc799L3wdiw581b6nyF9zzoUBIu6TuHiL1waKy53o
	 b+OcRmCE9Pqzi6BSfvuvW1b85C3ZoPXfTVt6fRv02t5mPyDGy/GOZPePCaaIXd8q+N
	 y9WXZYpNeW9I0QGDO74AZKamx8oznAkJnWfnfHy8lNy+UuP2urrTbFldxNTKw3wwPp
	 SuGPSLALKLCHA==
Message-ID: <sashiko-outbox-275365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kbuild: fix bash-completion for make on newer versions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, "Masahiro Yamada" <masahiroy@kernel.org>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
In-Reply-To: <20261216133055.294981-1-gmonaco@redhat.com>
References: <20261216133055.294981-1-gmonaco@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:31:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kbuild: missing Fixes trailer for eb47ee018173 in commit message
--

commit 7b42456a2eb1b9d1a8bc09de7a9b8da4c97099b2
Author: Gabriele Monaco <gmonaco@redhat.com>

> kbuild: fix bash-completion for make on newer versions
>
> Newer versions of bash-completion, like the one shipping on Fedora 45,
> moved some core completion scripts, including make's from the completion
> to the completion-core folder. As a result, the make completion script
> breaks on these systems.
>
> Add the $dir/bash-completion/completions-core to the searched dirs.
>
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>

[Severity: Low]
This fixes a bug in the Kbuild bash completion search path.  Should this
include:

  Fixes: eb47ee018173 ("kbuild: add Kbuild bash completion")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133055.2949=
81-1-gmonaco@redhat.com?part=3D1
