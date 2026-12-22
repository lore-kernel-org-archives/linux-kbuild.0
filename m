Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958966;
	b=DUPuuwCKM9QPxg/78ZHaZwedCCzmX+S43bNHDoKckZguJxMboLasTqT3dwr9JTa6b9aE
	 gbtndokbIVlPcR3MhBkt9ZbS+2Bh8nFNa94G1N/ZviGjJ5kNmOXGAt0n3Pm+3Tx+QutE+
	 fg33I16EOGQRplgg0OBLd6dJ/En179C4JBwsTB1D5obe7smdULjEuS2bE5p3OKsUvnrI6
	 GBkPKNdMVKc5ULMyr9cIRnRyZZ4faL3KoE7AUpqa/1od56R6FicwXxJ0wlB9UIfa2cX65
	 K18456QW2knxeVRu5sTWt9xpeyv9Fr3MefZwlYiJ8Edpj+tbocfbQV9HCPkqtE/41Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fklq71rdkc/pv9+xDZA1riM5+chwC/LiJO+UA1D5404=;
	b=1nfmvdQdBcqJnXpJVj8YxUbTByF8dw92Tt8U/YgrB+qJfoZZJM98qdgWsfTucxajz+NS
	 lb5qn8M0FMfwv9Ae8iaK8Q3H7W0yoPnjiHNvH+MZ4EOQktvCp1m9mlCBUgo3DCVYCu1sO
	 /aLbaiQT3iic1Ad+0zOcjkwB5Eku/mCRkJAVFGGkkr0q2w47YQJt3bmmIoxKxUrvB/pmu
	 qw+gfK15+khEFz1vujtjt59KyeS3rhTuvCQPBXijFyuCfL3P0C4rF+7wJrCW9TQhyIB3z
	 GziJp3HSxREFU6pPbk2vAYpufjDz/pleuJ5hWmS9Y8YbNyjLyXPGj3vNEOfOZDIcZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5TsWCxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF80606A689;
	Tue, 22 Dec 2026 17:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5TsWCxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE851F000DB;
	Tue, 22 Dec 2026 17:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958966;
	bh=Fklq71rdkc/pv9+xDZA1riM5+chwC/LiJO+UA1D5404=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z5TsWCxuChTJVBgXxIMTBAGzVZdc31mHqrAd9AwxJ/mZE3FFvrMWWUaJdlMtjb4OZ
	 jadigUdrK24/1GOlyKFWUwrZLW9zrdBeUgfNEHyTwMyjIdwc0mbnNp/oPG9PsceHaS
	 MuYTUoyg+NV8wSaNqusIlgs8D7Sda5nzKBYxKk6ELwXz7WFgJJaV/fk3FkAbXOqAx2
	 Fdcj9N9807wcODqbq4hlxuA2qABbh8m9urCk/IoPKkhBXb/JY83epEN4Npynad9zDA
	 r1+DXTTNUP1X3z3ctFMzkirLk9PwDWO8xJHqvuNShgqi4EdXvEu7BFkEuH1cQEWZGS
	 4/mWsbBMg63DA==
Date: Tue, 22 Dec 2026 10:02:41 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Seth Langer <langerseth15@gmail.com>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kbuild: quote variable expansions in
 scripts/build-version
Message-ID: <20261222170241.GA3243299@ax162>
References: <20261222023407.41401-1-langerseth15@gmail.com>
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
In-Reply-To: <20261222023407.41401-1-langerseth15@gmail.com>

Hi Seth,

On Mon, Dec 21, 2026 at 08:34:07PM -0600, Seth Langer wrote:
> The script increments the build number stored in .version and
> falls back to 1 when the existing value cannot be incremented.
> 
> If .version contains the literal string '40 + 1', the unquoted
> expansion of prev_ver causes expr to interpret it as an arithmetic
> expression, producing 42 instead of falling back to 1.

Thanks for thoe patch but I don't really see how this could actually
happen in practice. .version is fully controlled by this script, which
ensures .version is always just a number. If someone has manually edited
.version instead of using KBUILD_BUILD_VERSION (which appears to be
undocumented, which we should probably fix), that's the bug.

-- 
Cheers,
Nathan
