Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873994;
	b=WR52jJw4dQrzNFSJ0KkWLU+gBFL9nX3Z1OMFZyrCGlas4RetEb0eNNkUg6OKz+fK34Mk
	 Q68aEe98JAG/P64W3KshqkCPg+tMJ6zuMB+KIkJUor/9BHCn+9QCYBYxAT8uMS/W5EDsh
	 8UMK+9lQsGBisfVcFGJwMLe0Zu3G1kZ08jCiv6J4ALsE4ut9wmTS0yN75/bA6TRac0Z3Y
	 tBmlC9y7Cx5sP5J1nL223fnMrzFiXUkngvM9Kw6Rlq40RbuTl67JE3/+VQSr3zHdG+mYN
	 qJgVxgOL0e+7AnCSm0Twk29mO0NFBQdG/BGWO2xEdGWh5T1QODYWtMpOPeyDmPfV1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873994;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=RIsfwBTtFrmzEQLPnGMhJ1OSRJCYFs4h3OKtogFfxtE=;
	b=0rJS8Z/qIS46DJn66DmbGTU8bBbj0q81OLVEVHNscyhPY4B7Gkq/3QYSHjinuiB+4pO6
	 ytnTFnw6FXA4TEuvL18g32P3vuCjZ8FUllLxddsGrpZ7o8mLIWebhkHZWuWQicc+aEfe1
	 GsuKuIo0NwwJUU+8kPXTDhQPyeO+nnXOHju1PK2IYqm6s8fFi4twVuCp7M6Vyw1V87K4L
	 nzF50ZEvH/NvFdiX0SvFDvc/kj3LBPx2GrwaCGwqlXELC+pa/8lSw2eW2iqZN/Jky+3po
	 vScytZIfqqeIwV9UyycNdtl7gGHnOfYb4/Dy3ITfgxTZeYO9SfDPspW/flCzp1ZN2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntX6l7RU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB1460D51DB;
	Mon, 21 Dec 2026 17:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntX6l7RU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6961F000DA;
	Mon, 21 Dec 2026 17:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873994;
	bh=RIsfwBTtFrmzEQLPnGMhJ1OSRJCYFs4h3OKtogFfxtE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ntX6l7RUnoQz61PWOe5DT6Cwl/CzQjgkr7sFF5k2w5pBmTGkE0RNkjZj0KgkiyRml
	 KgJEseZkXgcDs17Kc2o34emgN9RMEsTnPDlqGIr1EKhEg1GWxVPe84qxzpahMcs5Vt
	 lBEK7Ko4DsJ8sz9JSZJiKKXWxvggdT7EqXpWXoiUjiIr6m8a39xcRuOztGV3dlDXax
	 2WjI9PQMnK/0vOeCoDfO2BXyoxA8ndrXuHjyVi38v6d8a3qvFQGqGAhkY1g0kW35+u
	 gyILhGQV4cRxkiGAL+Y1DTBCjFxXe5bwhUZxMU8WBTs2+hPC+L2x5SEBIpMGLfsO00
	 YKAH3B2nNzO5g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EA1DE3AC841B;
	Mon, 21 Dec 2026 17:26:33 +0000 (UTC)
Subject: Re: [GIT PULL] Kbuild/Kconfig updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayVNcc4lA-F1ZmQ0@levanger>
References: <ayVNcc4lA-F1ZmQ0@levanger>
X-PR-Tracked-List-Id: <linux-kbuild.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayVNcc4lA-F1ZmQ0@levanger>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-7.5-1
X-PR-Tracked-Commit-Id: d21580729e8ba701bf03ba9471c9b1ee42023df3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a3e4404bbb721136a8b0ba045562e1288db9ecf3
Message-Id: <179787399236.244640.1157314711551262316.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 17:26:32 +0000
To: Nicolas Schier <nsc@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Nathan Chancellor <nathan@kernel.org>, Julian Braha <julianbraha@gmail.com>, linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org, Armin Wolf <W_Armin@gmx.de>, Arnd Bergmann <arnd@arndb.de>, Daniel Syauqi <syauqicode@gmail.com>, Dmitry Kandybka <d.kandybka@gmail.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, Dmitry Voytik <voytikd@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>, HONG Yifan <elsk@google.com>, Hamdy Abou El Anein <hamdy.aea@protonmail.com>, Hamdy Abou El Anein <info@daylightlinux.ch>, Harald Freudenberger <freude@linux.ibm.com>, Kees Cook <kees@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Leizhen Zhang <lzsx618@gmail.com>, Liu Shuai <770722922@qq.com>, Lorenzo Stoakes <ljs@kernel.org>, Mathias Krause <minipli@grsecurity.net>, Miguel Ojeda <ojeda@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Nicolas Schier <n.schier@fritz.com
 >, Pavee Zheng <pavee.zheng@gmail.com>, Petr Pavlu <petr.pavlu@suse.com>, Sasha Levin <sashal@kernel.org>, Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>, Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>, Vincent Mailhol <mailhol@kernel.org>, Zuo An <zuoan.penguin@gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 16:12:49 +0100:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git tags/kbuild-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a3e4404bbb721136a8b0ba045562e1288db9ecf3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
