Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956648;
	b=jWd3R/lUsDbeJl2BX3ZvrNzyssTeRHGWI3quPzkHrLDD5ZyXu90hIBvPdqE5aATQMwl3
	 dmKgHarqdx27aomp/8ksqMupcd8G+UjWXax03uZci3UqLhTtRGhqQGMmp9nWlMr9pdTO1
	 oKx6Yji+JBfdkfbUzQZCUdyJ9Ry6uZSVHmSDkkZw/TXzk88I7xNN+YcQI0yMfT5iGpq/Z
	 +3gX+jTG/DhCtMnbD+rRk0prgctA5N+6AtPj+I9mPnWtq61/+NIWlhr/KADxljO9ikCfY
	 eFeaQX4VCCPCTu9znEf1Ssq5joVyEp0E8B4xTAg1tT0+HMEDoyKW4rtVubWRUIyi+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956648;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=zhF7gm3zF5+Kn3v2iwQINyGAK+OuCdrS+cLmKZ1PatY=;
	b=gHinTk8/BjOTsp6kXumBSRfYJt1S+hu1g2y4L4pl/l0CpCvfVXMrfAR022WgOG6iooaP
	 5XOB/x81z0h4CmYes3befpobw7RB1MKsM93XP5ALPQZYAdHo0Hz23OqPiKNoPj2D4NewZ
	 WPqXxDsknIBGnzGnjEu/VUBlvXJpFjMoLNcAHERtvZFF3xuPI6rL3TUvShz1RcjFiyNWe
	 /pUKQp5y8L2eWo/W7xGKkhtoxXu4Yj5ngHo8naI9ZuYrxjQcQMmPh12X9YGyYCqImiCdc
	 Oe91ZTrmXY9woPLve9hRjA1BSFdQV95rlCa4aC3vOgxQ39wMkhj51cw81IpNk2rV1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEhS9n95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8644606A32E;
	Fri, 11 Dec 2026 02:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEhS9n95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A348B1F00A04;
	Fri, 11 Dec 2026 02:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956648;
	bh=zhF7gm3zF5+Kn3v2iwQINyGAK+OuCdrS+cLmKZ1PatY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=EEhS9n95HeqsBPIHnaxRxUQdLU+X3Y4uL1H2iYruR2dJPk36JsNmwDB1Fzv5oo+a+
	 4svgbrMmQ8C0ncxSLTFCG/C9K9nP5A+Z6lhdJVAzmbnFAycue3N39FlvbaDnoQ8PWx
	 Mn21CQDtuc4X0mo9N32a631BXDIp2FuNIM7oWrjF9sMk5f47eZ+ZfJUa+WLsRbP9oi
	 2DzVObxrUS/xvAAnIlva5feRhd0NdZwTyXRYt65qxTB2ldp5CswkL9WrXmxm3IVt2W
	 6786UxiOdsOGbM6i+vtB/akgLQURrS8elgR97RlGgC++2TBd957YFgqq8JQ2BwL8jb
	 NAcXYsyC6j40w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC2380331C;
	Fri, 11 Dec 2026 02:37:28 +0000 (UTC)
Subject: Re: [GIT PULL] Kbuild fixes for 7.4 #3
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210233204.GA2596880@ax162>
References: <20261210233204.GA2596880@ax162>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210233204.GA2596880@ax162>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-3
X-PR-Tracked-Commit-Id: a9690d17841dd050820909073ff2900ffa2b482a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b3b75d4f18c4fe2f2be3cb718095483d46330808
Message-Id: <179695664726.4018488.1959069012553900371.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 02:37:27 +0000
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

The pull request you sent on Thu, 10 Dec 2026 16:32:04 -0700:

> https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-fixes-7.4-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b3b75d4f18c4fe2f2be3cb718095483d46330808

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
