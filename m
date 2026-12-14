Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222993;
	b=WNMBVIE30B/wDiTExvxgx/cYwHbmtuo/p03VnX2UD1rGOGisV0Q0gqYvJtDsTpBbTcLS
	 Pvx5BLqkg/XLj7LQfLTycpTSg+QudCOp4OpDBnhzeslfWnkHlf093ftGGYyQtTZgeQHIP
	 maOR99v30zoRBzt+jwFlEpl4EhOg2QDvY4ql2O1y56Vv40NdSqne/La49j/zMGYdzSgqq
	 Pc8nxndb7REXBT28OEUs99e/jJBB31P3pWX7FZLQtGJku8E5lMRkHZPIIeCNSiNuMeiAN
	 zxQV+ApAHyDmk7OA9yJIofMRRZEByJORISfW+S2ZYOjY65DuWD7thHCAsi0UTFfhRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222993;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wef0wZFLw6CFWx+e/VIlS9Q46vJI1iOM/VefM5Qkz/U=;
	b=NqqQKo/zOyKuhWdnJFZi6ADyftPtpC7TBU6EBm0ZFirRdu9YfFc3P460mDn2vEJsvHxR
	 zYWez/kIYzPj+a+S4c/JA595h7D/d4eassxCSBIHm/zTkX2uKfb7KNnYarhI2hdnYBABV
	 9ZypxWqLIfwjTGMkHYhtBXXEXXI+ZSLuYtL5sYSDxl1CxmP/wZvG8pV2YonDke4vYrsHJ
	 UQBzUQgV5gIOFk21YragPrQoK5iaHSNLvFX/Vu+vk4rIVYGocFLNISZsz2f2FkvYJQ2Jq
	 +EAl7Xf9AboKz8j1MeC+M8uWE/a9G9Uo7Nk3dIrIRCfJhJGk9pJoj5i34YtOj9RQLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LuyruP/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60379606A31D;
	Mon, 14 Dec 2026 04:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuyruP/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4D21F01563;
	Mon, 14 Dec 2026 04:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222992;
	bh=wef0wZFLw6CFWx+e/VIlS9Q46vJI1iOM/VefM5Qkz/U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LuyruP/34LWKNp5w2i/CLDvN+zV99zTfhwibSKceoSP4Ehsz+yNqwApJEImitDIAn
	 nwdXiGAmDekvtjGZHtujeANtAOViKHYRpWDdLJS0cJ1m0epAm0+dSMUzwHnmCMau0i
	 2MQhi1bIvZ7dNM9TAyvlDJb6zMfcsNfAbGJ1a+3M+pqIh0dKaTmW+MjyZFx46UmMwL
	 DyY/5Qu7q0T/flF6b+Tu7NE4Y2IB6qFA5zhah5kLPiQZAtTwntN/3/JBTx89yWMfmc
	 Pfo4hwo2TKo53H+dUUmbzM8idWTzYcf9X07qrfCT7XLAEVvfb9BPfzfLhp9yyt0o/M
	 AhnhdZQRyjVtg==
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
Subject: Re: [PATCH] kconfig: diffconfig: ignore comments resembling unset
 options
From: Nathan Chancellor <nathan@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: nathan@kernel.org, nsc@kernel.org, julianbraha@gmail.com, 
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 info@daylightlinux.ch
In-Reply-To: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
References: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
Date: Sun, 13 Dec 2026 21:36:27 -0700
Message-Id: <179722298792.5840.1420297043350226165.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=701; i=nathan@kernel.org;
 h=from:subject:message-id; bh=Zo4AkP24PTu1119Sofi50szWVlY470f0bbwVj18o+ZQ=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNnyRT4rN7bEWRc2q+dbqk1YeGXyAZma1rkfLx5d6+TY5
 XjqaoNDRykLgxgXg6yYIkv1Y9XjhoZzzjLeODUJZg4rE8gQBi5OAbjJ1gz/40z1nzWcPnqPeT9H
 cZveh7S5t8yapZwj97y1PvOc32dRIyPDt8rA/7qGCfI/99p9FHVMnS78tiXViPk4R4Jc0He1tF2
 8AA==
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On 2026-12-12 00:57 +0800, mahuixin wrote:
> readconfig() treats any line ending in " is not set" as an unset
> option. For example, adding "# Status EXPERT is not set" below
> CONFIG_EXPERT=y makes diffconfig report that EXPERT was disabled.

How would a line like that ever get into a configuration file? I would
consider it malformed at that point since someone would have manually
edited it. If people are not modifying their configuration file using
our tools such as menuconfig and scripts/config, they can pick up the
pieces. I don't think this change is worth taking. Please keep in mind
that these scripts are not usually written to handle arbitrary input.

-- 
Cheers,
Nathan

