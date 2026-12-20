Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728403;
	b=Rlr/9cfInxN/UPfU0BZCXxD1TgURsNISdz0EFoy6R35IejadxG+5z0SkIGcRp4P8XjBb
	 BpBd92MlQ0u6aqPyy8R+HrcxKEaTTrsAYaQm572Uu8G4+jCKr/UAMVl19mAeKyy7exXLh
	 SY3Ox5O37NbOaUSDjetQxSKe4KVeRScPUvOZQhGOkY67JnTTPFcSzrTyEqOEQYVYD2v7J
	 QRU6chkNWoch95mKM1oa5OXZ3VErNuTiMz3O89+oQhOtBVl7383EjfejcWKXYRdIAl7IW
	 48eaJBOqahAKBU54HI6G+pRgqLVjKLbMsZTcAJ2/wGsq6VivkdX9qYF3QHSxcmuiGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728403;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+3qTSwFakQHJ8Riuqd0iyQMZBFFO02WXjxF+dN80QXg=;
	b=nL1TOtMi6ZlV56sv+Ox/Lh3h3MaMsx62+iN4UBko3lxXtosxq2L0n8itdhKMegNfRwtw
	 2DbZdk4BTg8Gij4cHO9cnZCMrT21v/kRDS6NzFyqqvzMl4vTMNrIj8JQUYomb6koT3Per
	 DFoel4/5N8FjxKGdy7qV2JHiJza4+iCq2QZtypXW4BpQNxdbqFs9Tb7XvvIn1IF1ZSQoR
	 NnkZJ3J3CiYRPZRRMU9F7dBQ8WFxVUdA+3uVDVGJ8AmaN4Zdh7Y321mzXcimLN0QFybIi
	 btOOmKja3jJJxS2MJvBcNxqb7Fd+LO6m6nCb59kNJzMdLErJ76BdXAMZ9srRMqjSoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDMdlCjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA6D606A32F;
	Sun, 20 Dec 2026 01:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDMdlCjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1FBB1F000D9;
	Sun, 20 Dec 2026 01:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728403;
	bh=+3qTSwFakQHJ8Riuqd0iyQMZBFFO02WXjxF+dN80QXg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FDMdlCjdTPHzP3qFyhdtbPGCnxk7+car3r6cAwy8I6Yc9cCu6Sd7OmbcHJ8vJa7iq
	 ucvxDPGm+7xniBCWSL/BewNu3Kk/MgoKVq3Vbjn6WptW+tc65aBzO6+e8XW+y51ZCp
	 pzdLEj3XTBv2bhRljNFfexFN0d6PsF8/EnJ/4l2TNV8lI3z+4kvD/qKMV8AJd89ZFm
	 8qB4h15+KNT43bE1Jb25a+LwecNexg/gDQi6BT1hG644jzLFL5CdR0DArFoJlNK/Gv
	 4Yw8LA3lsnR8jkj1KD+pRSt3PbwF9nIe9ey038lL7NL4LyFl0FAjalECYrAG1sUOy7
	 EdJzFomFeFFuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BB68839D5FDA;
	Sun, 20 Dec 2026 01:00:02 +0000 (UTC)
Subject: Re: [GIT PULL] Kbuild fixes for 7.4 #4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219233211.GA607907@ax162>
References: <20261219233211.GA607907@ax162>
X-PR-Tracked-List-Id: <linux-kbuild.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219233211.GA607907@ax162>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-4
X-PR-Tracked-Commit-Id: 78630b946bdd7b6ff208d49aaab4aa1a5294620c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b40f3b02059978d0628f383f24ce8f74e74d3a2b
Message-Id: <179772840155.2549588.7704934321227148283.pr-tracker-bot@kernel.org>
Date: Sun, 20 Dec 2026 01:00:01 +0000
To: Nathan Chancellor <nathan@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Nicolas Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 16:32:11 -0700:

> https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b40f3b02059978d0628f383f24ce8f74e74d3a2b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
