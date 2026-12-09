Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829530;
	b=M3ChqvYWGFHWcEuY6pIFNNvlpX+XNwTmfKRys5pI8+OKGM2oGw1nk1a5DaILfoyYNwEK
	 KPrv4SaxJ+/RagLaOAhvv4q+Frqn7dVTf3m3cCjWDNDVHwfqgWZxkTABMwZP9ajem9rBc
	 vC2LcWwsMVs3EpOaR6O2ylWMWfdS4cAb/kPIljCOGG3mosy+UaLsM4xf81EJUNaSih3e2
	 7VtEQw9bF95bzqUwNNSSQsk8kOhmteIKerqBRQOTH6JOF4hnBa12LlP0Ok5Jl0+1Ozxfx
	 JoFz7ciY8tO3xzCf+wQawAVTbpHZyevrWNNJjblRP6KJrhg6EiJAD2xMgG0Jqx9HC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=g+ekKnth3XniID9rcWET3L6QHVHxhsjAbpvWK+dq9Oc=;
	b=HfMzr7JXMxDcciMqq8AonXx7jibu2QPadm65SatC8qQb0UCrjtNxSanzk9RfhLtvYL6x
	 ks7fIeq+UjusP0PRY+Nj5yC3uEQNDoi0F3Gl0+A4HRzAl4IuPo4L9LF9Wmj5AuDpx7SnD
	 YNz4gWbZIzT8wSt3f9o+YLzD5vJiyGRpaKwNGvceME7NitOip1r/M4Mq/Y3whYPfwSfQF
	 zp4Dy/MQJPJP4ZdabCcXAt7M9lwfVqCoiFi+is4uisP4WD0MqmvOOwRL1/pnidp9swPap
	 3bXuFYLZ4Unf8MX36Lc3qzyXO9Twiksn03yewP6zH2rCgBnEih5qqtj4rftsEDZt5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ob+8bll/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F9A606A334;
	Wed,  9 Dec 2026 15:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ob+8bll/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36D591F0092B;
	Wed,  9 Dec 2026 15:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829529;
	bh=g+ekKnth3XniID9rcWET3L6QHVHxhsjAbpvWK+dq9Oc=;
	h=Date:From:To:Cc:Subject;
	b=Ob+8bll/RuuvHjF76j5IZJ9lbcFt5ePNMZNbA6zAUHzZ+WVnI0hgtJI9wsdPgrP9V
	 HWNZO3NUbuviaAklJwxc95T7R7cuPr86GV0xdpZl7m7zNNTsq6TXSSJNeZsm+JlJ4L
	 2lkn0nX089RDUz+iRp1qrwM+YYTUDsGmv3wmeU7uhypFlNl6OiqdMdfr06EWhxnMJ8
	 VePmvYoDrh9zdjXJEkNFvjgaHQ/Z79sw/Bwl7vkqc1lBnf0JAUr6qm12dVbrdFSJkl
	 jYA3UEDdxmm4CnY8CSykDUZ5fl8cMFECYoLXED0MJ5x1mJa9ida0/How002ZAcruA5
	 6eiHUO8kwgr6Q==
Date: Wed, 9 Dec 2026 15:18:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: KBuild Mailing List <linux-kbuild@vger.kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: linux-next: manual merge of the tty tree with the kbuild tree
Message-ID: <axlxVUDpyCN_Akof@sirena.org.uk>
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rPWP0Pxpo0E5epGG"
Content-Disposition: inline


--rPWP0Pxpo0E5epGG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tty tree got a conflict in:

  scripts/mod/file2alias.c

between commit:

  1030e26939a1f ("file2alias: Include the needed device-id headers instead =
of the catch-all")

=66rom the kbuild tree and commit:

  89e9e9d94b9d5 ("file2alias: Include the needed device-id headers instead =
of the catch-all")

=66rom the tty tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined scripts/mod/file2alias.c
index 08b45e096c164,fbebd441f275a..0000000000000
--- a/scripts/mod/file2alias.c
+++ b/scripts/mod/file2alias.c
@@@ -162,6 -162,7 +162,7 @@@ typedef struct=20
  #include "../../include/linux/device-id/scmi.h"
  #include "../../include/linux/device-id/sdio.h"
  #include "../../include/linux/device-id/sdw.h"
+ #include "../../include/linux/device-id/serdev.h"
  #include "../../include/linux/device-id/serio.h"
  #include "../../include/linux/device-id/slim.h"
  #include "../../include/linux/device-id/spi.h"
@@@ -952,6 -953,14 +953,14 @@@ static void do_slim_entry(struct modul
  	module_alias_printf(mod, false, "slim:%x:%x:*", manf_id, prod_code);
  }
 =20
+ /* Looks like: serial:S */
+ static void do_serdev_entry(struct module *mod, void *symval)
+ {
+ 	DEF_FIELD_ADDR(symval, serdev_device_id, name);
+=20
+ 	module_alias_printf(mod, false, SERDEV_MODULE_PREFIX "%s", *name);
+ }
+=20
  /* Looks like: spi:S */
  static void do_spi_entry(struct module *mod, void *symval)
  {
@@@ -1567,6 -1576,7 +1576,7 @@@ static const struct devtable devtable[
  	{"scmi", SIZE_scmi_device_id, do_scmi_entry},
  	{"i2c", SIZE_i2c_device_id, do_i2c_entry},
  	{"i3c", SIZE_i3c_device_id, do_i3c_entry},
+ 	{"serdev", SIZE_serdev_device_id, do_serdev_entry},
  	{"slim", SIZE_slim_device_id, do_slim_entry},
  	{"spi", SIZE_spi_device_id, do_spi_entry},
  	{"dmi", SIZE_dmi_system_id, do_dmi_entry},

--rPWP0Pxpo0E5epGG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZcVQACgkQJNaLcl1U
h9CpCAf/b88j6O1zFcLvhYki3JO1Z3ghX5wve+ZU8+J6IKYoxeU06aNSLdiZKROF
bPHeN6r8YIb2AGadxyy6GszhtCUjcN3cUlRgbjiK4KQhObcb7FmQ0aMOuDJdXuLO
b6uuUyTWnJjMC+crSuYHxzzJd0uChHnt0IB+SWLg8X7b1JPdSchCahrayk8A66om
REjutSllXkh3lqeYFBMBTKoNjKba9ERDwIuQ2OsigjbYZ1eAMIN3DdqHvIoi0qS/
uLg6vdJc4gBpoabzurNvj23uoOUMwakLKL9hS2uEwirmM25W5pQzaA3dV2lBtRx4
+cGlhpy01AAay2MJpJgGIdiV3ruZow==
=N2wm
-----END PGP SIGNATURE-----

--rPWP0Pxpo0E5epGG--
