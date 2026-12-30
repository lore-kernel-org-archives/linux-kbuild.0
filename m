Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630891;
	b=GlQeiLQUhtvwaUybbZOI9Tpm1ZeL+uILekRHrkUV83z/SJfyNgb/ZqWCZnWzXfAJzi+w
	 P1uRrNdLo5jMfBIXyFl7Z5TJvstAmgdbtF8XWOxCHS7G1teXik9N20qjLm5ghxm2a0YG6
	 1dSueeifFr0UXIUizLnmraT46mt/5r/zpLdMrvoZHSEw/TTi8+Ev+pfR6+5knc3PpnUdj
	 fZHfk+3nfSJvqOmqOitjcOj/6TGSHew+/aMqOlJmo9vehvzYo4YzgA//ktVWn2AEyK72R
	 fa83HAQoQB3gxQp6Sr4X7EOpn0nzccW27MR0aVnr33FlfrMoFjUldOhKmUGFDQBmy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vFHigR+jodrGujCpW8KdQXAdrHlG880GGjG4jWKMoBk=;
	b=uxzRO7j+es6UqyabsUsFGL5vOD1gFZ5K6TvnaI61of9D0ASI4TK1W+dYY0IORYx3i1UE
	 whm6dWj7VZQ3pb75qLEm/xc/39UAsCBkJSTRmFGhOKuLATjIwbx9icskYBGZDEku8WNYf
	 IQHwsFzAb+t9LJ14jpXI9ZFVuEvVzEGDFkxobgtdfS8D7OI8YuVN6xGQOSpVkeAMnb5PX
	 +HWgt6zONWz0nfgJjPkYwGw9tyiSJj3PnD+1G2r4YCwwB2qs+1hkCdQBKiqX28f30w3qt
	 vD/zrh5BTPElPiKlQRy+ed9k58XReCLdBxXxSSeXtk0TsCJV6iUdb89mq83Upm3PAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHwQtlYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8834C606A335
	for <linux-kbuild@vger.kernel.org>; Wed, 30 Dec 2026 11:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHwQtlYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBA71F000DA;
	Wed, 30 Dec 2026 11:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630891;
	bh=vFHigR+jodrGujCpW8KdQXAdrHlG880GGjG4jWKMoBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHwQtlYkOdpjZjEGFqhPEjIsmzmD404S10xC713lFG3BxJLMZk+a3xWjEQCT6uLH9
	 767SA2/MUKJkqks60RNLdtCFx2R8BSyKXqIaqAvMiezmhB4lE2NRva7Ce5kuYT7m8q
	 g/OFFvppP3QLr+LVzgWngi9tPqF6V/gQRgWKdArwmTTyotOk22WO+vxrz5J2S8oZkU
	 meXRyZQtBS3ysrrKL1TzZoMRPUQelT/wSYTbIyj6dDiWcmCpXn8ByjLlEXv1JgtS/D
	 rYkgLXRJDUNp9gE2a09GlZuuhn4qJNpxnNYxAOF/ouRwEtFViBLMRtVUNSjeQ6RvQ6
	 eToH1IHI3BPGg==
Message-ID: <sashiko-outbox-292760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kconfig: merge_config.sh: keep file names with spaces
 intact
Reply-To: sashiko-reviews@lists.linux.dev
To: medric <medric.zu@gmail.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Julian Braha" <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org
In-Reply-To: <20261229113744.2391358-1-medric.zu@gmail.com>
References: <20261229113744.2391358-1-medric.zu@gmail.com>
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
Date: Wed, 30 Dec 2026 11:41:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kconfig: missing Fixes trailer for a5b46cd1a08c in
  merge_config.sh
--

commit aa1d41fe37e66c9ac09e65639ed1d1239c8bf280
Author: medric <medric.zu@gmail.com>

> kconfig: merge_config.sh: keep file names with spaces intact
>
> Passing "debug options.config" as a single fragment makes the script
> look for "debug" and "options.config". If both exist, the merge
> succeeds with their settings and ignores the requested fragment.
>
> Iterate over the original arguments instead of joining them with $*
> and splitting them again. Use newlines between processed names so a
> word in a longer name does not trigger a duplicate warning.
>
> Quote the base file and output paths too, and pass the optional O=3D
> argument to make as a single argument when present.
>
> GPT-6.3 Astra identified the problem, wrote the change and ran the
> tests. Claude Opus 5.6 reviewed the change.
>
> Fixes: 4b5f72145e3b ("kconfig: add merge_config.sh script")
> Fixes: 09280615a0d9 ("merge_config.sh: Use the first file as the initial =
config")
> Fixes: 409f117e2d6b ("merge_config.sh: Add option to specify output dir")
> Signed-off-by: medric <medric.zu@gmail.com>

[Severity: Low]
This patch also fixes the space-delimited PROCESSED_FILES duplicate check
introduced by commit a5b46cd1a08c ("scripts: kconfig: merge_config.sh: warn=
 on
duplicate input files"), where a glob expanding to a filename with spaces
could trigger a false duplicate warning for a later fragment.  Should this
also include:

  Fixes: a5b46cd1a08c ("scripts: kconfig: merge_config.sh: warn on duplicat=
e input files")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113744.2391=
358-1-medric.zu@gmail.com?part=3D1
