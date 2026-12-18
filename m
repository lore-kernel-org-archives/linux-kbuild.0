Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605167;
	b=wSRxbend5h93Uiep/RRyzfUlTI9fqfvIxei7sJKdoOJgIJWt4Au0NeI4Tpy/wYUJ4Szh
	 cDlQGN5ouawSKJas0KWArzjRVhT8VWeXhqsNMoxf5v8wJ14YMT3YsJJJY+SXw+ultihTV
	 EfBs8pB/RH7OFP70Ta+KFVrSt3jKGKDI097r3n/ZZTvp6kNDns5JElOzZ9JzeaSzk93m5
	 ZRdc37ZN45eFkjcpLy3SsApyIvY5ZmNqbQCNxiCJNpHa6CRWLqaCd3VRv+rvexn5z1+Fx
	 WdmI9FcftmE6tIusTL/bXfudkBGzJcNDBn+qoC1HPA54ZjB4Y/SoZ+deBVzVqytTp0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605167;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HQL6sS084cUpJEnkvFh+TYx/S8xCP6lg64hrzf5KNjw=;
	b=Prmh7Mq0cKM+61XtmJED0DBjKN32ieaTqOJwPpqDACA40NO66Rlf3A+p36pF0d0U+GBN
	 ESmzApaF9MpEYGKsDDtVMsXeKGGwzP1JOjQO9zctFl8W4uXgDRCSssQF2Jx+ujfI6ZfdW
	 AChOzjucxKl1w8/KqlQ6acP7NvA8+3py0Qmnngex3uI/JJTuq/bmRJAs01osEKmDFVNqh
	 7HEPyIMJ3CR9FeZbt3dWki4sGJFVN+rm+Z/HupK+i+zjzTkydX8VDS5ZegcXCK37lfUZj
	 D/YZxOWYuwfDqJ6lTMD5l1I/T7sCRYxYl7h0sAtYlUxR25xIGEJyCYTlDx+wkolsdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvpnPVp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BAD27606A32D;
	Fri, 18 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvpnPVp4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F6331F000DB;
	Fri, 18 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605167;
	bh=HQL6sS084cUpJEnkvFh+TYx/S8xCP6lg64hrzf5KNjw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FvpnPVp41+fPkowjNtCqNA3w8xSQdvvKu5LBUp7WZQdojZM3XmVxvY5DTNFcOPMx0
	 2UNFLamjZOGEn3LjM0tQprlcwaAoBMkf2V5gz4CRP9kSBH8JxBFPEbCLOpqDTfVrcB
	 PkiiOGAfuKaFp0s4HDyKFzvJex8PMFgOEAmY8Nx0WVNe9v7gps7fHhU/iFo2czMBbB
	 pV6nPuBADoXgPnmC5jKZFr+Bi3sg0Ff1kS7ZlqcpzPK1n6+aL83CxVLZG2IbxP6xhp
	 uHb+lh/6Wex5e0y+buRj1KIUvbrGUnGG/hOCuyYn7Cl3BQlmlyinE4609K4gYv6t8f
	 HQ9tx9ERL704A==
From: Nicolas Schier <nsc@kernel.org>
To: nathan@kernel.org, Hamdy Abou El Anein <info@daylightlinux.ch>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 rdunlap@infradead.org, breno3011alves@gmail.com
In-Reply-To: <20261201221029.16263-1-info@daylightlinux.ch>
References: <20261201221029.16263-1-info@daylightlinux.ch>
Subject: Re: [PATCH] scripts: checkversion: match complete version macro
 names
Message-Id: <179760514940.2554496.2790934017132623882.b4-ty@b4>
Date: Fri, 18 Dec 2026 15:45:49 +0100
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=739; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=Z+6AwzfEQQgarMLCcrScwi4ORRA7HwoIKAHavxgw1YU=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrJUcfGbBkLbirBSFBlOKd3wElq2XPQF2lCstei
 FlB6WeK6LyJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCayVHHwAKCRAHUgpwFiYS
 aaMeD/9qEffe/if06YuaOQfqXoX106QIpRgx2aGhXwsFuEgCSZ3nGzfzG+VJ+BMJFlQdk76Agxf
 xu1d03r69MLF81Oq68ZF0AcdkPX+jEDPfmlkFBaK43/Od2JJkMSDA3pRyMcbW3T8KLuiAIh0srs
 vUzoyAOzghQdLnrT7XtIYSUTsUHg9TiQQC993OzuFx7FrUE6ntvRRMayp8peWDPnnXIOthXqrG1
 p6BM+S115RhwZ4E0uA4RG9/enen+3y+5IIGr5uGJWiyjzaZeCBCd9UnB/zlOEiFR3UcYXg2Jldi
 wROknObYu5GIHm3n++m00gS3eMgy/imFJpSy4lDoyokgA5ckQhYKZYnyLA6D4SSyCU8PcX6UNYv
 uQJWSTtJeCiAF0hdj8Kto9W4472ATKKCCHHLBdkVDHtp315xtpSNQlgy1YVpijxTWbQak62ax/q
 bXP3KKUOKUBZn+J+dGWSE/3KbLSjsY04AVoyZFYgilxNxX+HHvcDmAlI75R0pj9pgaFjbhOJ1o2
 TUqKngrjohICnza1dgZUpqePayKNDQCcCRVqvuk7UokxjWFWWc3tCWOxenlwScNO9gy0IwjugmF
 bkvcUP6Xx6iVvQlVt2zFwbjg8xIikhxO497MyJkLeX3UexrdytWgQqozmJwWi7CUNJW9eJOD6Qo
 MxSszqgFhrzVtBQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Tue, 01 Dec 2026 23:10:29 +0100, Hamdy Abou El Anein wrote:
> scripts: checkversion: match complete version macro names

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] scripts: checkversion: match complete version macro names
      https://git.kernel.org/kbuild/c/3cd93e90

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


