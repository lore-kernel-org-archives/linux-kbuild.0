Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273819;
	b=sG4iMv7XFBrU8QAxj6vib08F+/x0EHL+KXtS0X7jkhaxZvUi6AmRSgcUMkfdOh14+iE+
	 c5+IH2hq0tBkWI3oi0xDUYfmEHqiJ0L+JjRQ1UqEfOPcy59Wr/KYajmZjJ/NfRGlZ8cZm
	 iqkMJzSj++th+aSYZ3VeupKjRQFiBwXpc+19ncX9RyySeYhF97Tz8jvvUN+PaAsPrRm3a
	 afX5MfYNcNMyjPp7GlNOBaETfIsI2B8GeTc8rrnxVcPeLYpZ6xp+RaIdGhKuHdFR4mleT
	 fyZqWnossxVlAG5B5fVEhUdvSKxLG23p8E+ny8F0kgqHrE5KWBdiWITyM/s7qaknPAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273819;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ONd8fdXNLMN0cJUnYqsE16cvXT8a0hEjTEjjp74ulRs=;
	b=e56tZH+oHiX2vrjenepYKiHOkyYnbIpRRlgzN+PLkFpprlPvGEnPxSY4SpOWbFd4OSmE
	 UH9nATA2NIv66GRGhpqaZtBS95fJmZAhKzpUHQVuwRJHzI++V1ZKyNVcCrDZApXP2Oe0W
	 ojqNzAFR8e07Q1FvLiQinrKqpR25EXkJS0jpC69W4rs7iupM5fyECpgVp5YHoShy8tp4d
	 c0E2Gys/os4I6/k9kvfeg4hnFIgPxhwsZUbXg4Aj2hH7mG8czFzGHZG6CfHg7qXZCvCgS
	 NHYOhNtBKJJafkSPEuv4Y3kRghmd0ZILDX+Ng8IyhRs2vT2u0JB0GI/HkM+DQ4CMncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDlu+Cbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 57611606A31D;
	Mon, 14 Dec 2026 18:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDlu+Cbd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 709981F01564;
	Mon, 14 Dec 2026 18:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273818;
	bh=ONd8fdXNLMN0cJUnYqsE16cvXT8a0hEjTEjjp74ulRs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fDlu+Cbdbged01Tr1QQlZkXl04Nj7mky4hhhn+goCYOe3MOArgguMfFl4MUkRCJSk
	 ClWifFj0iyLw6kfPT334uITG/NUWhxd0pgZdnmWXx3A+gsPma7am1XAqVbms0hCT12
	 D5+KudWnOsi+IWbN+uw003kmnhJtV7URHPXJtz1Jwwvo5f6XEjSgo+OaNqMntrLhp6
	 TffpAX6+W08D+fBRTsLQEZkqKCI7LXIwK8KQgT7FtSYKTgCFdqxB9XlD3ZXTbc0fhW
	 MBHdJgmOjv3KywXJni0e9yK18Qi6vJsYlk3PBZAvxEiExhBRPT7uG0f/FTlKUDCXrT
	 7/S0qaNJmK3eg==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, 
 Daniel Syauqi <syauqicode@gmail.com>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <cover.1796024119.git.syauqicode@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com>
Subject: Re: [PATCH 0/2] scripts/config: fix string handling in --set-str
 and --state
Message-Id: <179726019788.1970986.10610384663477962994.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:56:37 +0100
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
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=JpMxxB7QvGwefObGAmKmCZtRmmWnYsyivDOmTGJnpUY=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrIAOpYWXXxIgBFLGo7hQLUvlrEwReUf/oViJ8O
 AJHmFtacyKJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCayADqQAKCRAHUgpwFiYS
 afyBD/9qiXPL3+vBR9Zz0kX/Hpoe3TmDO++/QOT8ONjp4opfCD48MBvSIDwAfD+Dy9P2aptcb7Q
 i5bnL4CUMoPAl2gau2PDBRRNcEFUzrWX8QmxnP3XYvNfGXlCtCCtwWNek5WTTRksubAnsb/1qVE
 8Zy8KF9+5clRn32YAbO0DDodbtRFvslG3orQ1LT2UoeB/RVaeZtW06+q/ivtAGB0fHmlA8i6BA+
 Y7P+qrCk7xHECitq0LLZO+SoN++cr2ok41340Zdyxvtk+PbZ8vPznLUSpwdeRGVPmk11WT6hnAD
 O6oza8NeU6PrQZTMB3kcL/L1B3fXGZXKD/S23mKju7g9gzqR0FGs5ngNiJbzpPir6h4OWBzV5Gv
 mbRwjIgfc8VAt2rDVBMbpjCRySRqztJWWq6wCMixz2kt9d8F6JbUI1ppITngLVgwBibwgvHt0SF
 0/nKueA5iaQtLb83hT7+CVkg2lvsqKMJ8+Gtm/SXiELHEUbLVSDPnj5vk8FK+idmT8KFcF5sp7G
 65UnJFafkKYldVP7m6o1A4JfZcrTI7NqwDPGPyzPoaZsdVConSK1HWEDCIq11rJnrZUdPj2MEtv
 KysGB3ZsYcIXp5p12n7tcjD+nJ4IRTYYpQT5ll3Co0fJFfHPuYrDdESuhzfOvCnUcD1alab82Eb
 zfiDgfXMvTHj1zg==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Mon, 30 Nov 2026 15:52:47 +0800, Daniel Syauqi wrote:
> scripts/config: fix string handling in --set-str and --state
> 
> Two operations in scripts/config can silently change a string. When
> --set-str updates an existing assignment, an ampersand in the new value
> expands to the old config line. When --state reads a string such as
> "-n", echo consumes it as an option and the query writes no output.
> 
> [...]

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/2] scripts/config: preserve ampersands in string values
      https://git.kernel.org/kbuild/c/6db2c1cd
[2/2] scripts/config: print string values literally with --state
      https://git.kernel.org/kbuild/c/14038ecd

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


