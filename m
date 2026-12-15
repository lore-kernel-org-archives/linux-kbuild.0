Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362583;
	b=gF2zxIwruprrBTjZpzAyfUBUmiNiOO07u+mFun+VoTZeAad/mePMlVJVNrjGpqDR4SvH
	 +SrvmcnvHjoKOQ7el0FmxAykg3sjo5G4kc8odcg/bcDaMcN2xULtfU9Pqyhzqo400Ohxa
	 iPsxOOKl85JSbOVvEkjEaY2SY+0ZHL9rydRxIfNcliFxhOWoMID4UAcF+JBffsfOwSbD3
	 fbyE+cgjKWTnxvIdpeA8j8DugaLD2iICDxvDT9FBL7d6CThoSxOaiDlvUcFfPeDQV65B+
	 lHIu78fviV91IuEdePaN5hWjQJ/rquMnylUn7s+a6yOuKO+SpOA75vxjqH0X3NNLhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JV5o9KMdJ/xrvuVBcrUds29pXrWRt7/60djadFbK0jw=;
	b=MDqYHDo7vh6HOwr6DiTahZgHdFx5WPOSSel/DTIgVo8YQM2/8A1XQmMTU+cb+U5aObYP
	 Cuyb1t0QkJ+EjkUzl/19qG1G7HkFXZ3jA8tEFAslAajkiTCYJOaFye82ZfHNcNxgC73pN
	 FI15fOmBQeGfKdeMT1c8eA9yp6tzkgdnUgCJdW0o9QGLk019iNoYHj8vztqLhViNJlHPa
	 Hlbexv9E6ZD6y2qLNiUe5NmMmWRJEOBFz0gjzVsDYYW1ZjBYEl0s3YV/Tzx+tQnsFdwfi
	 b8Vw8b8Zmrgs3+SGhfUvJYYE3KBotHw/VvqFaIIIMFG0LGbHG3CXgCHV8oOl9No84cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apAD+ROu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D81606A31D
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 19:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apAD+ROu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25FD1F01565;
	Tue, 15 Dec 2026 19:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362583;
	bh=JV5o9KMdJ/xrvuVBcrUds29pXrWRt7/60djadFbK0jw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=apAD+ROuFOgxYHAdB798+bKT+i4JGPb7GFXHZIXY0XQeVM+0efEXOeWReTNO/dXMs
	 Q8NM6G1vgjK+HcUBcyvFDkIn3yXPk1h/h9Hobp+1Djxt1nY032OHcP6MwW7N0ZG9k/
	 Zq57CSuD0+E1lfIS2nS0FOddrFtV6ZOX9T549b3zAgc3zoQt4YqGUibNvVU8gHL/LM
	 F4VpE0pVbzMVULa9rbQ0nh/NZeup6RkC4xYb9fcc+s+jlBuZx07dlgVRP7GD1ixa36
	 uf4cHmea0btax34f2BZDoOJII1JGe++QX7PIfg+058KUcL8FtmIG8ULowsW2hqvqcg
	 igRn5tmJ5L98g==
Message-ID: <sashiko-outbox-271326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe: remove local Makefile header test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
In-Reply-To: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
 <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:23:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: deleting uses_generated_oob breaks clean driver builds
--

commit 2bfc8601c7de86e721c0db716314de94258cdec7
Author: Jani Nikula <jani.nikula@intel.com>

drm/xe: remove local Makefile header test

This commit removes the local header test rules from
drivers/gpu/drm/xe/Makefile and drops *.hdrtest from
drivers/gpu/drm/xe/.gitignore in favor of kbuild's headercheck target.

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf62..59612b703e857 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -386,22 +386,3 @@ obj-$(CONFIG_DRM_XE_KUNIT_TEST) +=3D tests/

[ ... ]

> -uses_generated_oob :=3D $(addprefix $(obj)/, $(xe-y))
> -$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_=
device_wa_oob.h

[Severity: High]
Does removing uses_generated_oob break clean builds of xe?

These two lines are the only dependency rules connecting xe-y objects to
generated/xe_wa_oob.h and generated/xe_device_wa_oob.h.  Without them, a
clean build never runs xe_gen_wa_oob before compiling xe_device.c, failing
with a missing header error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797275828.gi=
t.jani.nikula@intel.com?part=3D2
