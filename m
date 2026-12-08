Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715941;
	b=zP10OZ765Z8gXq2xRPVmixEBP4Q/R5P5YNUMs7gE9rZwp33g3lRATieSb5k3BaspuB/p
	 oIuT17wHP9h/UNoW/D14uhISb6H0MH+7PKQoLzu9c5Q5IfOCxU9MmXEInIvQ62L9Fow8q
	 C9FfEt0HKid7LYI2/igP1pWcxLEk5kfvJXSTCOgcIQRcjmZUaDx+bXEKx16rFZSdI0KIf
	 iJ5iJPg0F9hPG8Cmk19llsN6f37Pj/nWIc7DqawGWgvcRSqYLhrCCuOaKDmOCRbVAoeLt
	 rCt+Yppmgf5yjqlTzEkrTCCIzmsOrcgtMdvTFpZ4c8v8rnbcrytlLKOaQsd0xLgtp3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715941;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uYCtfC0ZAGxeec3SXTaY6S+C/nYd5Pt2oiLbUmFc1Qs=;
	b=h9m++Zoefq8BogIJVtPl+JA+9PDqw6s5QOIXCWNNCSXs23oZN4M9NRheov8uZjzUOLxH
	 +ctHcQn3ekDW1isGSSORyiKyi1yyadhIKaNGY5A/BhEJ4BBf2Z6jy1TMhfhywj+KjHK6m
	 L/GKh5osFOmtn4rlz72FMlBArKacyTYbvUZoZomN9sKlWwLYZDQKedOxylNcCSgy/yAob
	 uKcEmLE35RX9qCYMdtk4aq46WWWhwuZZxaqrQUKFs7pgmNiQFLzM9FELv+lBvCs10gRWU
	 NWhKVVNGm906oBPMUlUOPVeOH0ec5r0Ymxi7uGZ9sce+yk3DbSNjIjScNSgv0M4AlIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hpCbx+/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8D42B606A335;
	Tue,  8 Dec 2026 07:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpCbx+/Q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A94C51F00A06;
	Tue,  8 Dec 2026 07:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715941;
	bh=uYCtfC0ZAGxeec3SXTaY6S+C/nYd5Pt2oiLbUmFc1Qs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hpCbx+/QXcyXG7DmpoOBrJQxjbcwDFNINgJXvlXrtGS3GcTraJsN0gXqqfIV1In/f
	 5Aop9csZs0V/SIuWFUgDYG6gGGH+Z2lII8JCFNbs7CZMav/xDoC5y/U36GAXQ/NXUj
	 qKR7V0gHP9Rn85chQl01UISJ+6ucmZEbx7L9V9qGYHwfiwDOQI8AHATDGXnhFaYgtQ
	 Fgy52SOldwKsvExDVw2u64rxxuQNztHFzhqEoGdUDbClzkAMuqYU7A1r3gmJC0ZXlv
	 wmzAwhq8zxQK/MlKpoDN72gmZ+milvkSM1wpaZyK650geAN5Iwo1+W+ZAcdSxl7VVb
	 OCufiGxJYWmxw==
From: Nicolas Schier <nsc@kernel.org>
To: nathan@kernel.org, Hamdy Abou El Anein <info@daylightlinux.ch>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sam@ravnborg.org, tim.bird@am.sony.com
In-Reply-To: <20261201220103.12350-1-info@daylightlinux.ch>
References: <20261201220103.12350-1-info@daylightlinux.ch>
Subject: Re: [PATCH] kconfig: diffconfig: preserve a final line without a
 newline
Message-Id: <179671408627.973076.18228431222018647989.b4-ty@b4>
Date: Tue, 08 Dec 2026 08:14:46 +0100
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=806; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=NhZf7Pg0DYiqk4z6HE0PB2SLOxhwhHbmLO3moW4pxj8=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrF66BGLGl4X9xHoh/zbG/gl9EciOtK4+rZQo70
 pJTJVxh/0iJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxeugQAKCRAHUgpwFiYS
 ac6JEADmBQaCZJ5f3fIhye0+D9V3SfCyH7EQSgbsT0Q00qA4GFjqqcYWeVh1aUpxZullir1VKFu
 2zqZ60E1fZrS+ufuem1QGv7EgaXPrJaUe+Afgp57QJ4B2wT7LgkZ10HrnCb7OEsc8+B9C0x0T95
 5NmXJsjflFePbMYHWGqo/DkurfOiL3Nj3+YHMdZW7NV3+TGM4xbpBqVbPHkrhDbYqpx9PMDvKBf
 ABmXsK5T7gzHzSnj82mFWEqK54GxFOtCI5IsGVdMRL0Zg0u8QodzB5PkFa3NDnpszlduEv3IbCC
 QZAZiUpszBTJ0KJYIL3awCMyvW5RxGXQ2PHflVdFfl7Uf9+UYwUw4/0hoKVfarDgNXz6VpdRZ4y
 7Pb+LwD5k5YsVQnCGg4KXhMo2tg1y+8n5YRO/XRI/sPw2cHogJdN2+ov8xtfu3CSzUdpV4Vw1ho
 1PCpk1PwJdKQm91R4zF4bXZeloSoiaEicKpaWVMuym/TQTdthWA2G6c0QP4Sg+8WfhhpTh4wn2J
 nHAenTIsx2cTc2b/RwoE+xhFYTKd+mqHEhamQECwT38h170yWCSkCQZ0z09OFo0u/MhKL3nRlks
 CSRfRhUlhNtrAaKU7kfiqut0PN/Cgk2l7x1z09k/LjDEKTHpK9wAKqB2TiqHxi9EhmOYVjcYALn
 Bh/+fv8c7iXjsfA==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Tue, 01 Dec 2026 23:01:03 +0100, Hamdy Abou El Anein wrote:
> kconfig: diffconfig: preserve a final line without a newline

Updated the rstrip("\n") to rstrip() as Julias suggested.

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kconfig: diffconfig: preserve a final line without a newline
      https://git.kernel.org/kbuild/c/4b985799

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


