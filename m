Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263109;
	b=CjOm+CHvuMNoMPTezwit9sAduTIyctQtu2N6wK9DRQYYTmRETGxqwLN65pG6AEhn3alc
	 UaPWgLVVrrl+7idxybBFdYWQ76nkXT6r6DiOObCkrUshglvTIJ/23rZT+XwM1vyzxBqGO
	 NCtHLfyDdG518S2AQoLMgMcvgjlZEWgp1hascSoGz+zFOprbbxJs3EmOaLvxmftx3bBGo
	 Zei9BmvOTM+UF6VlYaw+MtaLiJjCJGUh7Ds5wi0O7kAW9Y2jGqB+1dDU6Pj+qJ7Wp91OW
	 xliyG2uJ3bw0ai5FG6Uq3QeBQems9dktOAdjWiaWFDRGH1XS9Q/NHqdM6jk3BWv0TDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263109;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKh2oe867+a+M1SqjhTttIWEX0f+fxeGe0mDH3Vi36s=;
	b=MEKeHyXYlkIAhUhcpdqLOLUOVTfN+OOgs4TgA3ZLQfEZcGDGBXLBGJdbXkysGrCWEl57
	 8chCxsfprNeIaiD36J+sWCaF2YeU7tJ+eHZQ8nnE/S1FjoIUJ7zSQ1a4zJ439dc/5B/fD
	 zGd4eHsaAUrW91fa2QiJYN1xdnCfZG0yaOQ4/M9kuBN9wnZ2hr6xJYv8tCRJX0DME9D02
	 07kxThdWjB6A3UOnz72DzmRDSFA7sKUJuRJDcQ12/C30KPsBzZOtJtVZk8x3szq96NzQm
	 p/mxwp6a7zZunhZxRL0G5zrnnObLYDnJkAXNJLJv7bVw+q+81KoLG00x4Zosi1qo9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RC1dNWx2;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC820606A338;
	Mon, 14 Dec 2026 15:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC820606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RC1dNWx2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797263104; bh=fKh2oe867+a+M1SqjhTttIWEX0f+fxeGe0mDH3Vi36s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RC1dNWx21BnybXsVgVrdPJx2WLzZ+jsKD+iXUVSwk5LZ6U6pGAzRJpUcWXdstc4XJ
	 kuocXbE90w25T33TlaBRk1tpwp1+eUmwrwwx523BIF8bAxcDfqm7rQF2u2eFviJHmk
	 1mtcXdsiTFgk7Iids9NVAf2TpEqRIh9wQNypoEto=
Received: from localhost.localdomain ([123.116.51.103])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B1A0EABB; Mon, 14 Dec 2026 23:44:26 +0800
X-QQ-mid: xmsmtpt1797263066tm8z2wlb3
Message-ID: <tencent_5252CCD7BEFA1277805D0041894669F76907@qq.com>
X-QQ-XMAILINFO: NeshAIv1+ONRumzf/xH01IjJ1HCoYi9TX+G55MxaxxkE9+SFsP6oZJ+K4txCzf
	 9+f/fPoo691xQ1lCnjfJv7atb3c+k2Ub+BGuX+f3z10ZWXEOU1dq0VE40VlrgW0u2vqKwMPt23SI
	 WKLLsjtDSPKKv3LlLmz/qRaF4KdI6vZw7HTRrZPvGIceMjOazLAOCtEP0SLT+DKO94SIUGuvYO9W
	 sQ+m+Fy+P5DQM0EMbHg8XX8auGE/SJr83FsN8vmK5aFUxSd2c5zeLJyk4LiaSw3R3lmERKgZ/6Cm
	 r1X8EpcabIeUHnCUq30z78izyPmdhHEQjvd0h1/20eslFqo5iynGkaI7DrhtWLxIohd5YYgZLI8Q
	 UME+xudu5VyaHlyZearTbAW4Cqvswc/Zxbqm/VGXPoAL0cmwJfilaR97Iu7+jg6xK0PWwqs5edIG
	 e6KZH0tIPoL9G+s9q/OOAy3YlCWyk3qLRjJKtBI3cQuDxWFTK9ouQt0/q037lkGDPazns9Vs7G6k
	 +M7hTEfTCoyIO6T1jAwSRWXT5M4abyB7dBEI+6u/Rici0dWlUhnAI9zy+0Dipy92ft2x81uU26ZN
	 MCiaRAoaraeCy6bI+BDNndrA+PERmOrUCMm2tKMi/G/kekpmQjF07rEpHwqmlGA0v3hbc6nrbq5a
	 e6Zu0WEebMEmfYe4V1n7gEBGp1MECVAFrhf66bWyNTnqR17QQMgBDF+nCgqCxgFr4Bn8v6gNyUkq
	 5L2VDpWfSVnUmIlXEdnNOgf5qCE4EsiZZ8GOlQ/6BT2AQIfNb6S3lE/JF+LbeODtj2c/xoxMtQI1
	 woby72EP1KVWLXnexgUPU+X/XXZ9Eas4vKUFNcwFJXmruLuUtwzK4hMrAl1dEZVUn17gf3XoH47U
	 0zdxeUpHiw2qaKyMYASpmB5YSt4izZ68T8OYZkT9CG54k7puQvLMdO7ZncGuFktciHz1sb4VIjul
	 t54KHGmiHJtQlkCV9ssANKrVFwo13uuHC5OKN3rgOFxt+QpCTWMTH3Jw9uPNHVIKzItWHnNRsI/O
	 GhJeTQIdZdf8qczCtYqGZ5mKsWtqQV7MxFKvU2zuKJfZryVR5vK1r27IMeci4=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Liu Shuai <770722922@qq.com>
To: Nicolas Schier <nsc@kernel.org>
Cc: nathan@kernel.org,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scripts: diffconfig: return failure on input and argument errors
Date: Mon, 14 Dec 2026 23:44:08 +0800
X-OQ-MSGID: <20261214154408.21838-1-770722922@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ax_96rtjnxxuq8Tk@levanger>
References: <ax_96rtjnxxuq8Tk@levanger>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Nicolas,

Thanks for the review.

I'm a human contributor from China -- my real name is Liu Shuai, and
"liushuai" is just my personal pinyin habit, not a nick or an AI agent.

My intention was just to help fix a clear bug, and I understand the kbuild
policy: I won't use AI to scan non-build kbuild tooling going forward. I've
also manually tested scripts/diffconfig outside an AI environment.

If you prefer the standard spaced name format and are okay updating it
while applying, please feel free to use:

Signed-off-by: Liu Shuai <770722922@qq.com>

Otherwise I'm happy to resend a v2.

Best regards,
Liu Shuai

