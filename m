Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275585;
	b=xNPsk09CeKLBC/ydMgKMEHLsNZzUF+5F2Rmim4ZVKs3l9uaeyhA35x2XiRwvJJBJtKo2
	 r/zX2kTpI237b9+9kWtDlaH+Dz+qIra0iHWKuyl/5LGGmLFce7SFgG3cdrhJFgeh1FMrC
	 GnyfoIeQ+qqb78sLXHZZw82Ql01lkI2FWJpP+h3GQ+v9UKxO7mGrqsHypux/q2UtHciy6
	 21VAfwgNA0qXmkOEK2jQjN+S8BM0i0fSIE0699TUWy0FzNkH3RYgL+RugJwb3xV8V1o2E
	 b3qoOfa9NO4CpyiTVw+AJhOkeZ1ranZWtnFnt+kR3ExT5CLLj2AIkDEd9hzDwJRblag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275585;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/z5gFG7zDDEqk6pg3DWWlUr0rl8/+I79cNa/1TzyIlo=;
	b=v7fUZKyuk1LPYQ3D1Fdjamusb4AwNJL2jBFDeEIMiVNyTETTBfa3Nxy03ewH+zEVfA70
	 2IfER10x6/X3DWuewI5Q1M3g95fpCgfUit5Hhn+MxYnJzZl55/dQ6hZ9IDYDLJPArRiER
	 tJ9au2IOixC0iMLwWcTrxBahXHxi3WSDEi8ZrZQdMPIlX+Pz0sVu4gL7XLdlN0eLCnxiL
	 HW24zc4Bwr0wrWLHveMoTmz7c2LS6ANRB55llsHj35lbSNz4SNyBJzO0FGQzNDUskLlpx
	 /JavdBEF+FIkjqVOorpvYo0q7gDE10Xv2VmY1f4i6D1hLb147YsYCxwBHueawDZHMCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/svQdZf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 345A6606A31D;
	Mon, 14 Dec 2026 19:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/svQdZf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8ED741F00936;
	Mon, 14 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275585;
	bh=/z5gFG7zDDEqk6pg3DWWlUr0rl8/+I79cNa/1TzyIlo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=O/svQdZfJux7qf/EKXMZoG4zAZ/MdJU5KVl2yT5vDmtk/PqKC9AUwminpV1fMQPbt
	 tb/fbfUcaaGRi2lwsVqUOoPi267n5MKXwX05i43H81oAFXKlpVRkUKf29NDRiTWtMt
	 sjvawea4SG8BCMWqt22a1X1cop0PCAVytbpOnoM/gaKxxUAlXy4hs7trHcymAXMB2Q
	 zSBMuqQC6F0FfWHFOh127XVKAT5A8nlB8CYoe22T7mTwodLansZ8dAV/MXAXu1uleg
	 B/8vug7P3kPHx3FYbaw38U9eVY7GmWV+WL7X5Ec8H+tnsXDh51IGJUlR3NXu4u4GHX
	 FVpGfd0XLtrag==
From: Nicolas Schier <nsc@kernel.org>
To: nathan@kernel.org, liushuai <770722922@qq.com>
Cc: linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
References: <tencent_FDF5C602F70752FC57BD7A0CF7EEDD51C107@qq.com>
Subject: Re: [PATCH] scripts: diffconfig: return failure on input and
 argument errors
Message-Id: <179727550552.1988161.1316339048142620518.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:11:45 +0100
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=742; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=zZqDTEfiyj4xyDvNgV9d+0sIqUN1fiUAhjJv+8VZhoU=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrID94aroDeWAOu/gGrdyVApAi/XNF94FP3UPQH
 OMCBZ4HXhKJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCayA/eAAKCRAHUgpwFiYS
 aW/dD/9kXs84VObmqRVOsPFq5H0UI0FcJuHoUe3BbAEyT+YfezVWnrTjv1krxKWxfFhjo4r1ebD
 6sC9XtTHftCn6CJ7pg8kHLB70Zep7k3c8hPcJ+/NHPXECjbhtJ7degJWv9eBuvyGCWjlZjfO+1F
 Ui4307DhAkwU9snZcnYSq1njfZrrNub2/7Huw8F6VKOXxjdf8zgzFYlgBbebzuQ1QwpHEsdS9ZP
 ZKgQxUu5yy6TMJ+C9GxNUIjFSqIFOQTIoHHHEUAmTUUwPeRdH8AMinpQYs8jqAw1TsSY+yxgjXO
 68SJMIs1Y44Kv2rmPYcOS0ci1BFuFu1ELnpdECIMsz4CKAgL3INh759EzCsySIwxwCcVpPCcYOL
 6ZSecFKLBU4OOhmEh8vGuvZGTbG8Ql4V9YceCY/49SQuv9N7Siy1edvw48hQrWjIrVjetYbAAd6
 Op31X1HfldTiK0zeXZwK8a8WLXME3v1XdSYHRqvNdveCWsRGB7UuUfF/4elVyF6Q86haCEfoHdi
 ZGlx2/IleC7072ZgQffcEOy3oRVoMs/gV8s1924XX4Vge39eWDmvPZYE1nSxg85dTHXFaIVjXkI
 plg85Kt3PUfprlGozZhESohGSPnsoy2FmcOL2+K7sgXAlpFy/gtEH1ZExL+3BFCCt9pjQ5TBH5z
 jS21/dhX7IKd0EQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Sat, 12 Dec 2026 18:44:18 +0800, liushuai wrote:
> scripts: diffconfig: return failure on input and argument errors

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] scripts: diffconfig: return failure on input and argument errors
      https://git.kernel.org/kbuild/c/a39aa914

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


