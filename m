Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572083;
	b=iA4I8ILdhPRTDqQ+jdyBXTQPXWPqOJzlFv/mUmhogri+8aUc8Qd5TEKFZaEOIOpCUgeV
	 GHPwAPXPalBMGz1EfcyolSLONtkpFb1T+uMj40MibzLkwp4SE00X2T9QVqxV4rd64gRen
	 hyYd+qMnd649/BQPIR+tA7HrEiHcQRZUwihzT3h3+8h8btUzIqfBVrrjbMcU2jnivW7W9
	 J0nDgLOVR6YH0yqLIRrKjvFSSmECQedPsVTkKm426uCQ8LNgotSORkZ5XE90t4xpNgRhf
	 XsVleRHxw6kPJT94DHKaCRUUD9Z4tvTv/VjF4K9ZSSneJC5F7FyFiUx1M3PxI+MQpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572083;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S3KLARmeTzqDN7IrUvP7IQFQRsfwp77+GLABhuK0kmo=;
	b=OPCIlk5F5PyA7PhJdk8dJFYqahW4o3qktd9KZXUg8fzj3hvfPjPTq1ETsZBVocOCVHC4
	 /GNSqbFn05lKW/ku4CDrva5PgohWMWZvSIXgKJ6BP2c5RIX3T0Rwjmu7XOjiko8xN7N4j
	 RqV8Kj4fP0LqY4Gwxo0/9b0xa0cWhK+RyemIy1//xOqhKOprpdoUMBkWzmBmhcJd9uxcn
	 V7GHVRSXuhCDzi/hWYRhMheh8KwP+0+7wyrXwrWn+oJON01CD8/KHcqpvnetQkxEYt6Uj
	 j8q9S8pokjtBO83nNBoiQWfMTyOgk1DTMr4ROK2Gy/OgH/dktepAENlLXJGqxRKb+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxqa4ikY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E58606A31D;
	Fri, 18 Dec 2026 05:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxqa4ikY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4421F000D9;
	Fri, 18 Dec 2026 05:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572082;
	bh=S3KLARmeTzqDN7IrUvP7IQFQRsfwp77+GLABhuK0kmo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Qxqa4ikYFKBJCXkvyKD/A6B2wfLPlZAYzjrhj8LRXZA/Jb+iMl7fNIE5ZLw9c8MY6
	 wSuwW4U53/sECxnLmx+6Z3GVjSJF9CvlfHflM3zLiS/9idZQx9dwixYwjTPRAarUpR
	 u9KEOsMKfsisnEH7wteqC80LDKPIasAMZ3LGR5Nyh2MOnb8sEgElTmTD9/urEMfwJZ
	 8bOsgNGMhGyx96s0xDw6s7aWMjzQuhV6Ui/uNHN2BCP5N47xD5Rbq81fyzvvXEKiDw
	 bhbCY4NmxEtZELje9msiP5az87//tlqxFqmwDfpo7/CIzUagNaNUX+roiHPHzSHULM
	 ir8tcYMmRixXw==
From: Nathan Chancellor <nathan@kernel.org>
To: Masahiro Yamada <masahiroy@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 linux-kbuild@vger.kernel.org, Gabriele Monaco <gmonaco@redhat.com>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261216133055.294981-1-gmonaco@redhat.com>
References: <20261216133055.294981-1-gmonaco@redhat.com>
Subject: Re: [PATCH] kbuild: fix bash-completion for make on newer versions
Message-Id: <179757206809.2882854.6310196089542754890.b4-ty@b4>
Date: Thu, 17 Dec 2026 22:34:28 -0700
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=737; i=nathan@kernel.org;
 h=from:subject:message-id; bh=N2XRsBPjK3tk0SXrCc/9+4lICdYGjxMNiB91HyY53XM=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqR99mVQacTToqqaQ4t/L4Mjb/ch3D0hVV18/OTbO1X
 933osG8o5SFQYyLQVZMkaX6sepxQ8M5ZxlvnJoEM4eVCWQIAxenAEykbD4jw+ypWjM0D9jMv2l9
 5vWaGvsvbknGWoe/PEk89Sri3D2/HXsYGY6++zS9Jf/StcCq3zs0v/bkVb3Tj3PReDv70N95PcU
 JEWwA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On Wed, 16 Dec 2026 14:30:54 +0100, Gabriele Monaco wrote:
> kbuild: fix bash-completion for make on newer versions

Applied to

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-fixes-unstable

Thanks!

[1/1] kbuild: fix bash-completion for make on newer versions
      https://git.kernel.org/kbuild/c/4288bc8b9372c

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped or
reverted. Patches applied to an "unstable" branch are accepted pending
wider testing in -next and any post-commit review; they will generally
be moved to the main branch in a week if no issues are found.

Best regards,
-- 
Cheers,
Nathan


