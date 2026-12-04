Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409888;
	b=juINsnaXNygjasBB79IkTwRC1jWnXe+FFsgxkHUV4mbTSMEEEjpl8l4Q5AsMEWMkftsw
	 mrwCxahh2gg3lMMqhcuNOgcaRLu80BQCob4OqaUzRTTHsiH1hTXTISREDdVe5oV3OE/b2
	 ccuPy6s1s3NQZBbOa0FTZkPdtlupp0DImiD//v43XnCk3SEnI7+7LgFOaHdsxgIa/kdrF
	 f2+eY0/MpgeUHq+gw1EkC2yLQ3wQm0WE6Xa0+34Z2dhsnoSu82U1yItR3QtUzgO2JZ37m
	 WGUqQoESo+qIzaJaRO2Va56pPJgMpN2xZZa6gc/7KR9GmouKy/S0pIBjVm4AN9VmMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409888;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0c9ogRQrJkzTtjIl1veIXti4iGhyItNv1G5ljI0AsE8=;
	b=pFxapLySYu+xIPaT8qt4dikjSjxY4/mNXOyKD2R1e/2MpX7RzZCXV0OmNh/2ooMCusnO
	 0NqNOGbNGgIJs+L7jdlBLSAwoZMGZ/huZlmoE8jTFNP196OXEzXS/2Lf6CFIa2Gx2XnXN
	 5DS9BnnKeuaz0cJWJ+LEoeuXgkgytBMb1fFcf/GW0X6WXS4UCUkCS1imLKEQicWD6ZbIN
	 PQePos+aNo8SnFjJ3iCmf1XnQgJNHGvIJdlIOR+OhuKLBJUWXg3vUl3wVLoIU0GigG3Wc
	 bFjUxa3qmPYHI65tHkaOdEEjkUFD2x9l2HLjJaBI79NF9J0mrpOx/ay/OURSMQuNd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj2Dn7oG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3048A606A332;
	Fri,  4 Dec 2026 18:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj2Dn7oG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E3351F00ACD;
	Fri,  4 Dec 2026 18:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409887;
	bh=0c9ogRQrJkzTtjIl1veIXti4iGhyItNv1G5ljI0AsE8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Uj2Dn7oGvqnY2fiPr1YSju3cMVvDOqpUcDORUQjM4LZMZSDOzliluy8UjcKDS3X2/
	 w/xqElqBbRCCQj2dUH/Sxw2AOVg4BYIjgv1U+GF/3AAH6n4m7Fs+LQC1heeJ/7ODiz
	 oUqQvN3eH0Z4yT5saUg832ywGZskbOU3/DiHKadE+3OlDL93CPxVPhTYS0CEAsefGA
	 GoP596+DzMO/PGjeORXYuHSy4sQKeW3l9P6PUfGt1wn9lH7msnuekAGxAlgowoVYRg
	 S51rkyG/DNJIawMXM7aGrk1rlmPT0at0SY5fATCgolSVAYrsA6CcT5d13dzyYaj1pr
	 3Ap49TnC0BHuw==
From: Nicolas Schier <nsc@kernel.org>
To: nathan@kernel.org, Hamdy Abou El Anein <info@daylightlinux.ch>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 corentincj@iksaif.net, mmarek@suse.cz
In-Reply-To: <20261201221013.16216-1-info@daylightlinux.ch>
References: <20261201221013.16216-1-info@daylightlinux.ch>
Subject: Re: [PATCH] scripts: extract-vmlinux: return failure when
 extraction fails
Message-Id: <179640574544.634644.16506957327491211213.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:35:45 +0100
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=749; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=973siYfNsUr7x7Q/fYM//C/mQhghXcSIo16GwEcZGhI=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrEvn2LSJs1MbQEvwu1TRFmr18Vu830WjdxvggI
 W9fk/MLyb6JAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxL59gAKCRAHUgpwFiYS
 aUevD/0WrlubR+hwaBEYVf95HZsc/31Pb9MRC1T3eQWpsg2MtyXnp1HjCGcPrmwZZvyR6ifWbyP
 OEBnNkTWwR85WOJnV2WRXRxCDKIwQo9HiC5o3+OOyvU0o6KH8OZQF5vUaO0Y3HVXvTJcGBMVwEC
 GASOqu98jg47bXoa4nlag2uvLrLw3Ovqc5gNv9z5+yQFRZvSn9JuGtEDC/uRPHVBaEszGMT70Nx
 sKB5WLalTxymE6G4xTP4DVjL60CyfF1OnUx4shJQHR/d6oxvJerFv+JINWnhXL0Jr7aZ8rnq725
 LgPiB3/OpWmgLi5Cdp9OtH+7/wWMX2xF/ibMzwtKqd0j5M8FhCmGKWwCCSg2n9yLLtmgShIhN14
 a8WHALh4fUR052PF3UQrs5Laa2gaSikz2JEEHUhGAiG5nxR0+06ueMgJVxvxgfJ0PPPgJapRSWQ
 y8W8dLg2TUhlpAKLE/qdEsDJB0VfnaYWJA1pJSfYhRUQEJK8wow39SyBp68Wv03B8Viydu5lueS
 pw+cd4zgjoFOLEcb+P80y7yZ+ZfwSNASrZjgxqAqk+Dm1EjFYSpUk4wvTGsqF45v7ndXHsptG2h
 1NAvl4Oev6eGMoPHp6+lfpqwi7kejUPNqVBqyL1TmeMoreYB5tS8iSScwS9U9ul0FWMvFVcTTln
 QpYnPflosmig7pQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Tue, 01 Dec 2026 23:10:13 +0100, Hamdy Abou El Anein wrote:
> scripts: extract-vmlinux: return failure when extraction fails

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] scripts: extract-vmlinux: return failure when extraction fails
      https://git.kernel.org/kbuild/c/cbab1b30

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


