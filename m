Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051148;
	b=CHoUXfXGO7dO31oQ9LuJde0zzxyUfR8HipBrdJJbOgyEq2A5M2MAnSPXDiwTs9Ks36E6
	 F26Esht1o8MBLbzScfgzWfcaxY+Gb34+/2W/fO/NqBwrFBnks2q7Y3ZP8pMNqTSMirAm2
	 Wzrk8R5sCXzSVirDlen2HcCJm/TnH5oL/WRH2RnqCLb2J1N7IF71GYNcmB8AEqGo/8hHq
	 kDF+FgNxRWXGZPnKhktqA3HjgbMYVVkYE2Ntn02cBReuETOHm3q8NQOqC/SmEBbUsgYsI
	 XPX0Rxxhv+7u1AR91HA1aTo7d78xZGeSMK7Hu45bzqthW080WXEH1HXdvJL9VHX965A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051148;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L4OuXywo8UrD4AySxkqN2eRhETxrUh3k+hUeL6sB4h4=;
	b=vJBqevAqRTCAQz4Bu03kj0da9W0sU7uYGJbh7fJ0+vnlRULqKll57/TwBizIiaySJsXW
	 wjCCszj+lDEF9jfTVkk0BiQ0sjGDpu5ay54hiLinmoFhVLKzpPDN5gh75rpGzA8lJRp8M
	 SH2EkGCu4ELkUOPhH0ZaQo+jteUy5OUYYipjve1162rJQukAgvTp84QHCdTAkVX6LEgRK
	 Z7lLU6xtByLd5UmAH3IvqulHeWyKpMwr+j4+t8ABJaTObNk/aKdkCiimjuEFaiTpNyavZ
	 f30FNq/XVqsD+m8N4Tjjdb0X4lhrSlrN6+VVP8aXNiAV08lyVHcCCEjzkSvfobZip9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0PS2FT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973EC606A31A;
	Wed, 23 Dec 2026 18:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0PS2FT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042921F000D9;
	Wed, 23 Dec 2026 18:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051148;
	bh=L4OuXywo8UrD4AySxkqN2eRhETxrUh3k+hUeL6sB4h4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H0PS2FT81TJXD9QK6PKKsBlTQa1ostuq3qeZfldvUuJExt0FmU/wmNFhkRiHIa5ac
	 isEYkHSkkmiJqJPA4IGnOK+IMAxXb89DozyGmf3bkMfrJBqyK8jxjyfmOD7BpqEEmX
	 h8KqQLNp3Hpqo3fYLcZ7f/Dq+q9lOZLWT2kkgLZcRIic/ASyWz8Sny1Oy/4uJzYbpF
	 VyBg8iS5dIO3PYL9PNox6wpFUjoQx03o9g2eMH9+1tKsnjQsiiAAt0rA3ULL1F1B8A
	 VQQFh5Mf7VOF6daZHlibPTzROk2gaTmr1hDvfn1GDVeR3yWafKPK2qeD+63N7dieWI
	 wgr0ysHWbYvkQ==
Date: Wed, 23 Dec 2026 11:39:04 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Seth <langerseth15@gmail.com>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: quote variable expansions in
 scripts/build-version
Message-ID: <20261223183904.GB3187487@ax162>
References: <20261222023407.41401-1-langerseth15@gmail.com>
 <20261222170241.GA3243299@ax162>
 <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
 <20261222224612.GA210245@ax162>
 <CAAY2dP=6ZvmvgjdXrzbvQGMDbNuCwv3Pqt0nr8GE8v-WLOKY-A@mail.gmail.com>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAY2dP=6ZvmvgjdXrzbvQGMDbNuCwv3Pqt0nr8GE8v-WLOKY-A@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:20:45PM -0600, Seth wrote:
> I'm a high school student who wants to contribute however
> I can, and small changes like this are within my abilities
> as a hobby scripter. I'm grateful that you picked up my
> first patch and that it made it into 7.4.

Neat, I know a few kernel programmers who started in high school. Stick
around and you might find some interesting opportunities :)

> If you're still interested in the change, I'd be happy to
> submit a v2 with the revised justification. I will apply
> your feedback in the future.

Sure, feel free to send a v2 with those updates. I will apply it once
7.5-rc1 is released for 7.6.

-- 
Cheers,
Nathan
