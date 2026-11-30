Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070865;
	b=lRN4zpVrw6Kjnenu95e3ySSx8LDkPzYs/uEbryGAYW00xpmFRm3coN75yLqw5I2zK2Oc
	 tShM7OzyHtVkYhFia35YvHziao03Aco3adkYbWll6nuzIINHFbCkrkklwOGQU+W424J0F
	 xDTzxEC0+FJSXnf7Zrw6Up9u+pX908ET05tl9dDO0bMI0RnRx9IoccNPaAiw9ijCSmQxT
	 Hza7qvdWyeAuQfrC/SRwhnle5o2aSsxlX9ZyD4nxwKXAq2R+sTSTpAUf2TIXahjZ1JLhz
	 GbCD8sFMhmtqneS6pBjMtwVdKMZmTe6itRdi5Inj/GyPZ9q0UPYtsRg1BdMtrP88shA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070865;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mMsj0WgzTQUNxf1lw6GGnN1rIcviLZ/VRH81K32IKcU=;
	b=XcwzzsD562LrYT/ibM3tRLpuQvf8u8832rUnqFxe5+tROPH3VrpUTgXtNBWE6oSA+6YK
	 k8WpULv4fUPFl4nYsjoKNd0gM9ot8kBhTSrNL29TkEd99ihZdanIKFisOxhAw/U81tovd
	 cRvtNz2blSnGjJ1rdWqZxqa2MVHHaJlSMsM1EHzXnu9swNfq+eVEiCJXbH+QZpcSex1Xj
	 5LGkOShHNkXocgI8yb3qFBgMxKMHKvOC0SLkf3kQyJpK8XM0C5Nfxx8FfYw8OXYGY/qAP
	 mGEkrJpUa11pSUu51Qsv8/X33as/8kOPEdBAt/DWqHd3XzUDBonBHBIuOjEuXrQuV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T/X4rzvE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEB4606A325;
	Mon, 30 Nov 2026 20:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T/X4rzvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8300E1F000C1;
	Mon, 30 Nov 2026 20:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796070865;
	bh=mMsj0WgzTQUNxf1lw6GGnN1rIcviLZ/VRH81K32IKcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/X4rzvEq1XM1GmaFQzNOeNlt/bAC6QfTVcZOH8HPIzQj2wBRYlJoYPnrXaEBG+Kh
	 lGiqUaprRQa2WHXbnf2dc2OkyWfW69KxD2Ae4nLsuff3zy0DDWbDrDtsmAOtindpBW
	 9krNXfrv7u2ju4k2dLwtVV2dHiWLpEHMWX82/BNI=
Date: Mon, 30 Nov 2026 20:34:22 +0000
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Guillaume Tucker <gtucker@gtucker.io>
Cc: Arnd Bergmann <arnd@arndb.de>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, SJ Park <sj@kernel.org>, 
	"open list:DOCUMENTATION PROCESS" <workflows@vger.kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: kernel.org container images
Message-ID: <20261130-smoky-koala-of-mastery-ab4c73@toolbx>
References: <01a87de4-8de5-4ff0-941b-2e5932a3a19c@gtucker.io>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <01a87de4-8de5-4ff0-941b-2e5932a3a19c@gtucker.io>

On Mon, Sep 28, 2026 at 02:30:48PM +0200, Guillaume Tucker wrote:
> * Registry to host images e.g. registry.kernel.org with quotas and
>   public pulls

Hi, all:

Sorry for the very long delay. It's not a small change, so I needed to
approach it with some care.

registry.kernel.org is now up for testing. It is read-only and needs no login,
so any OCI client can pull from it: podman, docker, containerd, skopeo.

> The other topic is authentication for
> publishing images, I'll let Konstantin chime in on this one as it's
> entirely a kernel.org security issue.

I didn't want a separate set of registry credentials, so publishing
works the same way as for anything else on kernel.org: you upload a
PGP-signed tarball with kup. Each image is an OCI archive in
/pub/tools/containers/, and the registry is built from those archives.
This means that every image is also available as a signed tarball on
all kernel.org mirrors, and that "podman push" and "docker push" are
refused on purpose.

The upload path decides the image name and the tag:

    /pub/tools/containers/<repo>/<repo>-<tag>.tar
      -> registry.kernel.org/<repo>:<tag>

To publish, e.g. for gcc assuming you have publish rights for
/pub/tools/containers/gcc:

    # 1. Build. For several architectures, combine them into one
    #    manifest list:
    podman build --platform linux/amd64,linux/arm64 \
        --manifest localhost/gcc:15.2.0 .

    # 2. Export one OCI archive with every architecture in it. The
    #    full name after the filename is what "podman load" will call
    #    the image:
    skopeo copy --all containers-storage:localhost/gcc:15.2.0 \
        oci-archive:gcc-15.2.0.tar:registry.kernel.org/gcc:15.2.0

    # 3. Sign it:
    gpg --detach-sign --armor -o gcc-15.2.0.tar.sign gcc-15.2.0.tar

    # 4. Upload it uncompressed, under a name ending in .tar:
    kup put gcc-15.2.0.tar gcc-15.2.0.tar.sign \
        /pub/tools/containers/gcc/gcc-15.2.0.tar

Don't upload as .tar.gz. The layers are compressed already, and for a .gz name
kup stores both a .gz and an .xz copy, which doubles the space on every
mirror.

The image can be pulled about 10-15 minutes after "kup put", once the mirror
sync and the registry's next scan have run. To remove a tag, "kup rm" its
tarball. An archive that fails the checks (bad digests, missing blobs, more
than one image in index.json) never creates or changes a tag, so a broken
upload over a working one keeps the old image.

The only image there right now is llore, our maintainer container, which I
used for testing and so can you:

    podman pull registry.kernel.org/llore:bb9045c
    skopeo list-tags docker://registry.kernel.org/llore
    skopeo inspect docker://registry.kernel.org/llore:bb9045c

CI should pin images by digest, because a digest always names the same
image, even if its tag is uploaded again:

    podman pull registry.kernel.org/llore@sha256:abd5da381098a9d489bf7704fc01fcbfa4622d80cb895b4b7b82c5150572fd70

Large CI fleets should preferably not pull from kernel.org for every job. They
can use a local mirror instead, or skip the registry entirely:

    curl -O https://www.kernel.org/pub/tools/containers/llore/llore-bb9045c.tar
    curl -O https://www.kernel.org/pub/tools/containers/llore/llore-bb9045c.tar.sign
    gpg --verify llore-bb9045c.tar.sign llore-bb9045c.tar
    podman load -i llore-bb9045c.tar

For now, the registry runs without a CDN in front of it, so uploads and
removals take effect without any caching delay. We'll put the CDN in front
once you confirm that it works end to end for the toolchain images.

> One topic Konstantin brought up is that the registry would need to
> have an allocated storage budget.  We could then decide which
> images are the most important ones to host within it.  The current
> ones based on Debian are about 1GB each, which could probably be
> optimized.  I guess we might start with a 10GiB pilot, then 25GiB
> should be the bare minimum for real-world usage and 100GiB would
> give us some headroom.

We have some room to grow right now, so assuming the containers are not
gigabytes in size, we should be good to go without special quota
considerations.

Please give it a try and let me know what you'd like to change.

-K
