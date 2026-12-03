Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292496;
	b=Qr3JQeiXOv7ZFi+b0wPUJwHjBaik9e6k5A2CW3ATqsRJhBooY6I6Cdl9VPL88nxtWDcU
	 qGJR8yOE0/xDZ77NI3H2D/Ip3pz8v2iyDuNSduCbnUZxip6rpI3KqP3WSI/ZgdlmXUdPT
	 EW5H26z1ufAi4nbwvxrwUtr+dztsnP178AowL0qFuMK89N8ugniYrXXOQk8BBJVsp9MAA
	 kDrd47wlYKh2HKqUEhS1KqklkVDjQ2gxxgI6ilo2XEfrG+actq0ENh10D+UEjNMj4kpox
	 aAsnFb8R43inyL6DJqCiDmH8t7xAkUZeCIRlUDaJjlo8ZCRIe11LAwEvTtozlueMF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JTp4AngGn5K0EOGVJtQUpD5Ns4ViObsuamkfq2RyhOU=;
	b=nnmRUP8+MeTbQqrE01Y8oh3E0dd5oM7FqKq1z3OM+YUmYU/WkxQCU/+c1uiAvd2U2ZIs
	 Hh5sf2ljGk+ncRAS+Z/yT+vywAY+WPd9iZTflu1obszPdy81kZ3XQBsN+Fd7XwlydE1uH
	 9rNSZOSGoSpXQWp6vxAqaTmWF4Y4k05Hb8o09nHIIhrp5LwghitVMmoRAyW4TeNvNCMm8
	 5pwE3ErP7g6nJQRhXrQN3kHe4EDYEiwXkplLZU/9nS7R1Tk8o28J+A+p5m2HqvH4nOKKJ
	 Czm63TPijH93rJrsftTmojktpp7Ea6k3jYp+ch2ERCWL1jZuDvWE4ffZtZFPzPJEVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c+/0cjAq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EF2E7606A330;
	Thu,  3 Dec 2026 10:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+/0cjAq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 49FDB1F00896;
	Thu,  3 Dec 2026 10:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292495;
	bh=JTp4AngGn5K0EOGVJtQUpD5Ns4ViObsuamkfq2RyhOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+/0cjAqfO+4SmlUwi2AKA7wf+zznd/LwkGHjGRDOP/cNstLUIMCpCvQmsqJA0oCc
	 9Syj6gDD24iTOJJJjU/HECt/RHbPsNxcxrGjwpzdadtVzGgIE25VR1TAvcaxc8SeEu
	 PZ0sELvIOtg0GAga1pMawuxiMeIzeLPM1WzovE1ia5E3OtOoJbpSH0fJfQEh8kGGXI
	 VdTdZ1LBarqBh6D2oZQcTH7paHQKukOhttQqPa4xOGu+1mIF7Cq1TpefZMb+SpWH/R
	 g8PPOHUycyPSS6C+wMKj1OLQzYfguaj968D+7S0S9hyvTzjFJytPD1qDnOLsPZ+lOg
	 bBoOtmOoSXnRw==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Dmitry Voytik <voytikd@gmail.com>
Cc: Nicolas Schier <nsc@kernel.org>,
	Nicolas Schier <n.schier@fritz.com>,
	linux-kernel@vger.kernel.org,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH v8] scripts/config: honor $KBUILD_OUTPUT by default
Date: Thu,  3 Dec 2026 11:08:08 +0100
Message-ID: <179629243417.508260.3537505855379476576.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261117132513.52725-1-voytikd@gmail.com>
References: <20261117132513.52725-1-voytikd@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Tue, 17 Nov 2026 14:25:12 +0100, Dmitry Voytik wrote:
> If $KBUILD_OUTPUT is set, use it by default if --file is not passed.
> 
> Fix the issue when the script silently updates a stale .config in
> the root directory, while the user expects ${KBUILD_OUTPUT}/.config
> to be updated.
> Handle properly if the config file is a relative path.
> 
> [...]

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] scripts/config: honor $KBUILD_OUTPUT by default
      https://git.kernel.org/kbuild/c/3591da24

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

