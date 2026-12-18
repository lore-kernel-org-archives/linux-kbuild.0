Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572105;
	b=ZY6+s7WWkLGloP5MkxmH9SC2mtHosLPX+BjFa3qpbJodtskkGKroBmnlbXYR222vUKpy
	 DiGUM1ZnJEeilLlYjRpGSu45z3D8QxegPhE81uyYzOmUKQoeZqiklwrvrPelmTcEz40ra
	 l7IUtOkJiKUOz82k6pJdlstqjkvaRpIiRGtj8Iai5wjku0rrXrtP8N+3EVgLWkx8MTNgC
	 DwUiDMksyVWVNs5dtv9xUZFDkhSTF5DWoGZqK2FKrVIbKJZAvXeeCDHCknjgyKYAHtiZ8
	 aSt7vpUVt3fABrmOqcdp3DQUxc7Z6owIxqOAaWmCEA8hmYmIFAjSgsRhIi9eK3RPEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572105;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yW0v/F2ubdSuXYEyYM82UZNZ/KkGNusYM8L+OXwea74=;
	b=GMIwk9z+bk74ICvDCy74uS8wUingTFeijpF8yXBSpR2rvePvgTQo9eduG7sH1yGMBLcd
	 Xy2CHNijdA9JWstLQLSxMF8ep760hZSmTyMvcljjQ+H4CoqOryfy4heJvEV3EOb6m+iNn
	 EGlt1WiJ6q1aHrzI6W+/OEe4Dtuo2v48zJ+0sv7O4lqX7JTy2RdpbkOBpn9+kc+8IMUen
	 q46c+4abQTD7Z/KcCjYwxYKst8uYhV+2fwLZHO7RK3xL+ZwEuyk1YFlNlIX0tywkpZzZ4
	 gUxw/HNhrw/5eB1g+gNxOKkwDEtoEMZ+Y7e7mtexuwP70CrTZdRRkmjQ6O4YcmsdyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JERjEeRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBB8606A31D
	for <linux-kbuild@vger.kernel.org>; Fri, 18 Dec 2026 05:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JERjEeRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDDD1F000D9;
	Fri, 18 Dec 2026 05:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572105;
	bh=yW0v/F2ubdSuXYEyYM82UZNZ/KkGNusYM8L+OXwea74=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JERjEeRaRC0OJuKHy9Ph7FyKfUfY8LTiNysXV44B7W6lnFLDRrHHujnz4jLyHObVz
	 TVsmclzqmE27fU1Prl6jEinjTUogQ0bcFm5Jd2sGti+ff40VWNsPYqDwzumFEE8klh
	 iW/fEn1rZ+tx6Io5o555YYezyPWBRUQ910flOuKrFvFPc0gPP0FLAfarqT2hWppwif
	 YhFiHz1JPuceGthyTsvFOXBZtrptBXKjSaQc6MnXS0DLtd/n3xuE5z/Muswm2nJ9VJ
	 eB6ov2BQrLub/8o57nG3jMFU1jQ++HC+005t+GvVwV9vtWP9J5fUiPmjUSd/ooHuZG
	 XisO+PMxk9NGg==
From: Nathan Chancellor <nathan@kernel.org>
To: nsc@kernel.org, Seth Langer <langerseth15@gmail.com>
Cc: julianbraha@gmail.com, mikko.rapeli@linaro.org, 
 linux-kbuild@vger.kernel.org
In-Reply-To: <20261217204752.52581-1-langerseth15@gmail.com>
References: <20261217204752.52581-1-langerseth15@gmail.com>
Subject: Re: [PATCH] kconfig: merge_config.sh: preserve mismatch warnings
 with -r
Message-Id: <179757209919.2882854.12450987033089600981.b4-ty@b4>
Date: Thu, 17 Dec 2026 22:34:59 -0700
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=745; i=nathan@kernel.org;
 h=from:subject:message-id; bh=Xa9bl+4uYBY1D0TeCyHTBJKBC8kAjuCAIPly50saTgc=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqx1i9nxsfcV27ZFJxrUsm4xHTkG0en9dyrpOuXRF7X
 l3y0jbTjlIWBjEuBlkxRZbqx6rHDQ3nnGW8cWoSzBxWJpAhDFycAjCRy1kMf4XWLLbQMmiNVHlo
 O2/Pm7sLTFyKP0YaLHwo78kh7nK62peRYTvn9ZkBc4S3HvaOVv7b7hVklV/eaF13L6XNNEHUdL0
 7CwA=
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On Thu, 17 Dec 2026 14:47:52 -0600, Seth Langer wrote:
> kconfig: merge_config.sh: preserve mismatch warnings with -r

Applied to

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-fixes-unstable

Thanks!

[1/1] kconfig: merge_config.sh: preserve mismatch warnings with -r
      https://git.kernel.org/kbuild/c/45906a16c1b14

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped or
reverted. Patches applied to an "unstable" branch are accepted pending
wider testing in -next and any post-commit review; they will generally
be moved to the main branch in a week if no issues are found.

Best regards,
-- 
Cheers,
Nathan


