Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767165;
	b=zyfldXx8w/pfIA5KiKEZTny75hgB70OrpRNcCMQONaPAwDM6ECoRPu+jgipEhq5bmCrw
	 VNzDCLHGPyy5lUDzBeqk/fa5odyk7RyEfd6/m9PiS5rmCcm60CETGtY0EhN1M4QcOeunj
	 GMdDgL62mRHyGxiXVBKnJkDQry1SrvWQEOxOcGPoen8R07B3+emxi+AhrieXP9Npp87T+
	 ux/XNCYazq9pXM1is1e8r4bHbfxwK+yoHl6wrePAmqdzLxO1CpWmn6QcfRJtU6HHKRVrS
	 zDdTZ14Bk2ydZggXMwoo7KghIT/M0axyciE2zF9GoF1F/7r4wtYPZZTrAI8ALNDD+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WVVLQTRcH0MJuyeY44jImW1TDOjvip7Ne296QmG+YpY=;
	b=iUlZ9kbUEvi9l9Ey3/Ttr2oSlTttx0BZ8d2kbWdwQqW7dQvn/41WL0vIoDra/zPp3pI5
	 EKbkQvsZhKOd+feDJSG3TYz+pmy8aP/sfWEdv3Rx4G5c7PBb38q+wIrQ7MF3fh2LL2stL
	 UxrnmFyPtiBkTtTvHh0yjyY+xdpQjGrE/qu6NmFdAhxfub8vJDgySqDGVidEi+3WVoIf9
	 KAKP2wV02BSxQRVPWkJb1LO3GeW1Aepwwt+eqOI3ctHV/+AQUeu+7FUiHsxrBgeKDYXpW
	 1YyCt3+z2ghIdynFJ2tjPIVUk7NdWTEKBmRroctrKYAV8U/gWh/chYqdwRxFbsk4Hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAwEjlHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB43A606A31D;
	Tue,  8 Dec 2026 21:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAwEjlHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B191F0092B;
	Tue,  8 Dec 2026 21:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767165;
	bh=WVVLQTRcH0MJuyeY44jImW1TDOjvip7Ne296QmG+YpY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAwEjlHe1CMFGIk44ZnQFBCDrarayWx34xP6SNCGgnJzO0kL/lMdAkf3LMlODR8wB
	 w4PUtJuUSVXXxBfyqe0ONJyQkZOoJS8gqvO1o5u/hWtMbppniiSS7rtLUSH7E8oaIs
	 0DD0ePwc2IXthr/yFbfkpezX4Mc2i/uYFwgmENzWD1zhkQQKESsk9geYRfRthv3DZ1
	 CE0LhUavvUv93S231rlmOhpcLCAn+c+N/DcaNB/4Oaq2SsCX0vxeNp3Hv9V5KHpgI2
	 JXQ6nrNIIlXcyAzR+LAk9gVHu7dvCpiuoRvEg7Kh+otPWSomamqW5cjjVGursutheq
	 Zn9rdsEt91oNA==
Date: Tue, 8 Dec 2026 14:59:20 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Jani Nikula <jani.nikula@intel.com>
Cc: Kees Cook <kees@kernel.org>, Vegard Nossum <vegard.nossum@oracle.com>,
	linux-kbuild@vger.kernel.org, intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Julian Braha <julianbraha@gmail.com>
Subject: Re: kconfig transitional symbol woes
Message-ID: <20261208215920.GA858219@ax162>
References: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>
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
In-Reply-To: <782a2b14339bf1c3406375d8750d27af38175f5d@intel.com>

Hi Jani,

+ Julian, in case he has some thoughts

On Mon, Dec 07, 2026 at 04:48:12PM +0200, Jani Nikula wrote:
> 
> I'm trying to use the "transitional" kconfig symbols, seems like a
> useful feature. However, my symbols are in drivers/gpu/drm/i915/Kconfig
> and drivers/gpu/drm/xe/Kconfig.
> 
> Those are included from drivers/gpu/drm/Kconfig inside an "if DRM"
> block, and that is in turn included from drivers/video/Kconfig inside an
> "if HAS_IOMEM" block.
> 
> It took me a while to realize those if clauses were the cause for the
> "error: transitional symbols can only have help sections"
> messages. Apparently they effectively turn into dependencies for the
> transitional symbols which you can't have. The error messages weren't
> really helpful at all, but I figured it out.

Thanks for trying to use this and reporting the poor experience. It
definitely seems like we should do better here. I am not sure how
quickly I will be able to look into this though.

> The bigger problem is that I'd have to move the relevant kconfig symbols
> somewhere pretty detached from the driver Kconfig files to not have the
> dependency. It's ugly, and I fear they'll also be forgotten there.
> 
> Is there a way to ignore the dependencies for transitional symbols that
> are not immediately in the kconfig description itself? I think we'd want
> to use the feature all over the place in the drm subsystem, but as it
> is, this requires a separate "Kconfig.transitional" dumping ground
> Kconfig files included somewhere high up or similar.

It is possible that we may want a Kconfig.transitional file anyways if
we want to clean these symbols up periodically. We had briefly talked
about  letting them proliferate to a certain number of LTS releases so
that configs could get updated then removing them at some point upstream
but it has not been long enough to actually consider doing that yet.

-- 
Cheers,
Nathan
