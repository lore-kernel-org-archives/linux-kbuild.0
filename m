Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572182;
	b=g9xoKkQbEnc6eCrh24rCNGLVp7DlDJGVpMY6gRykogrg4A4mxN44QMKjw1A/b8xHqwdt
	 2zIhlXxfXtptjLyBVlpSbENNbdx+VzNAwDyjzrrt51ypV19Nl1zcf35trTwXdOlL7dkil
	 ewqR+bwJa2b3dp6J1aAscBb9Eedurhvhk9mlIZ5BBFlbZZxeWMzRku0wWBMvoO6oew54B
	 S9t7lRQimcPDSWeGDzXFgL3I3TNA61iMpiMS/WeahU9SIUReGJCQErJDAF/lnj1PzJs/g
	 B0sIMd96k2fAfuedWdtfyv84xSnJVH0fyINqazwtxWCNfG/BqBT0426wRnX/MHi9lng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=deGJw3uo7Z2HYAy7ooZo0o/23xAa2sRMBTLatbvm6RI=;
	b=nM+gTPA9mAo/zhR+3nV53KDuz4GfOmNbCJrX9/SVCzPvFZnzeMlpsWttxJhlNGOvESx8
	 mEJcTHYezOVUGxF96HAOOwPJ4dPWlds9/3mpE3j3u/YzCANYo4OeA9H9uwzfUBtd/23O2
	 2J9gFyPlt9yJJaxvYs7LYYW7jYcPbHTkRegurUarl2oQYvC8/udt4uNKM4d/2M8XSKL6a
	 2aUZcjpHSWPrzk0/Jtl13dANdhtguGBXroOCggAg31ZK5mSqmWWw6R/dRrOoSE2tau2CG
	 hH+F3qXCmaQE3lIXfUCmPqRxopltV53JgDV/6O65IpFeeHFnOXdyBJLu9HLZ8bWsjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnnYrSOJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29ED606A31F
	for <linux-kbuild@vger.kernel.org>; Tue, 29 Dec 2026 19:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnnYrSOJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8DD1F000D9;
	Tue, 29 Dec 2026 19:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572181;
	bh=deGJw3uo7Z2HYAy7ooZo0o/23xAa2sRMBTLatbvm6RI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LnnYrSOJeLwlZzkoSXNj/l/YiHO1JK1z++Hcj/SbqWSNyz6kULmQfztyi2TIsDvsn
	 Y6lI2QywLMTSmVxEjrOxtsub5Kilm1FcBaHadvYT6W39D27k2Xrl7f6oqySt3tyrmn
	 iBPrzIugXPmwOLGq+yHqCbaAy2StY8eFy+LhRSXtYR3Dth/xkKRbeZ/4yAASH8elQR
	 EqnFwa3wERuP9Us232XzwcBQCyRMOR+CEpCBrIWdByXbkg8Vv+H1S0vPfYU6g99yBl
	 UnnlsInfD+oTbvRRV5KsLMffBHocgyVkdVwheNRcBuFeEHRnRWeJ1IZZBl/gY1pMLz
	 DGVlk/wipPIjQ==
Date: Tue, 29 Dec 2026 12:22:58 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: medric <medric.zu@gmail.com>
Cc: Nicolas Schier <nsc@kernel.org>, Julian Braha <julianbraha@gmail.com>,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kconfig: merge_config.sh: keep file names with spaces
 intact
Message-ID: <20261229192258.GA3034582@ax162>
References: <20261229113744.2391358-1-medric.zu@gmail.com>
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
In-Reply-To: <20261229113744.2391358-1-medric.zu@gmail.com>

On Tue, Dec 29, 2026 at 02:37:44PM +0300, medric wrote:
> Passing "debug options.config" as a single fragment makes the script
> look for "debug" and "options.config". If both exist, the merge
> succeeds with their settings and ignores the requested fragment.
> 
> Iterate over the original arguments instead of joining them with $*
> and splitting them again. Use newlines between processed names so a
> word in a longer name does not trigger a duplicate warning.
> 
> Quote the base file and output paths too, and pass the optional O=
> argument to make as a single argument when present.
> 
> GPT-6.3 Astra identified the problem, wrote the change and ran the
> tests. Claude Opus 5.6 reviewed the change.
> 
> Fixes: 4b5f72145e3b ("kconfig: add merge_config.sh script")
> Fixes: 09280615a0d9 ("merge_config.sh: Use the first file as the initial config")
> Fixes: 409f117e2d6b ("merge_config.sh: Add option to specify output dir")
> Signed-off-by: medric <medric.zu@gmail.com>
> ---
> In an empty directory with merge_config.sh on PATH, run
> 
>     echo CONFIG_SMP=y > base
>     echo CONFIG_PRINTK=y > 'debug options.config'
>     echo CONFIG_HZ=100 > debug
>     echo CONFIG_USB=y > options.config
>     merge_config.sh -m base 'debug options.config'
>     cat .config

To be entirely honest, I don't think this change is worth the additional
complexity. This example seems extremely contrived and could be easily
fixed by just naming the file "debug_options.config".

-- 
Cheers,
Nathan
