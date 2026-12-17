Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468547;
	b=3VUxrfoyrk2LdV0Jqh1pI6wQg/0ZpQ4R4BCrgBeY9sHgFRlEpbE6xFySiGWQ0zG0pOul
	 Zm4Naq4EbmlwaZMas/wwHqauheIHfW8y+DyAVUL6O2yIioAc1IapdS5mXELexVWvs67Al
	 f/hNE8+wYeK9qrQAHxSd+I2zRHk+fp1vxPpTaZPVTDOpYNaVOihohh1A62F21qDF/v7TH
	 Z45pigw4omYpppNaXZd/B7ci6CrDgoW13dmlnSbcWZ5zADE/J0woUNIlc4micIBAH8q5N
	 noIfJ7MITUNVfssk1hbs7V3r4E4fNd5zcRcvFao8yXvGAT2y1CI+KVDEQt+RmJLFxdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kl6TD35C0FZFFjbU0WOykzq2lRF5YB0n6VczRYYzCSc=;
	b=ZaSFSk5K1ulxQ4qA5DOk75/G0af/sdJ080+bR4DN9nskP+m/O1sUrlLFoM8BQesbFfDC
	 tC78f/P225RsoGnrp5xexPnNvRze13ciDsJ+6TV1TJmSRQwra4RgLU4SjQU8Y3wk/T5ka
	 m20kb3nwHQ8kt1q4r4memunkXFwK67nMHKgFp/SLZD29wBgs6VCtH79y97cIir/DpM+nH
	 oFss9tGrDMJfY/e4tSfVvKMBb3v1AdKRcpm+IIsacNKZmtQT+zqSilZ537SqpzOVpqKjd
	 0siH0HxTqnqXpZxtV1NU7q6SRSAYV1imOnuTPdfR7zrb9/USWGJZC6tYEBPAzVUXCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYw25Ypy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F433606A31D
	for <linux-kbuild@vger.kernel.org>; Thu, 17 Dec 2026 00:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYw25Ypy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A859D1F00936;
	Thu, 17 Dec 2026 00:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468546;
	bh=Kl6TD35C0FZFFjbU0WOykzq2lRF5YB0n6VczRYYzCSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UYw25YpyFXbrtMCgkYFjlHSx5xBQJouGsQU+HBXwHbHmqTcWiTBWwTD8c12qqOrrX
	 XXRJ1fxtMQGfNPyo/nRV+OuPZYCZ1ICVpLm5wTFTe9vOeSUR1usXTSq/luVzUakKL6
	 zBT0o644Hgz6fLWXstFcHlrGM2/PN06zG/caVrA6Nbgr7kXFFi7baewnxwKutSr1zD
	 3NxmuWYunOHQ6FokDaqwmn7w3VwvPWVuRo4DX5RsTdt933OroYpSktl7AXGgmGVGvJ
	 2a8xKUybCouNdGQ1lewlN9ov1JkcvCZ4koMx7DBSMGOtAYEEUMRZ5GdQwUq9qNrESI
	 3aOFAXOXfGWSA==
Message-ID: <sashiko-outbox-274286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kconfig: menuconfig: add search history
Reply-To: sashiko-reviews@lists.linux.dev
To: "Talel Zighni" <talelzigni24@gmail.com>, nathan@kernel.org, nsc@kernel.org
Cc: julianbraha@gmail.com, linux-kbuild@vger.kernel.org
In-Reply-To: <20261216004837.148342-1-talelzigni24@gmail.com>
References: <20261216004837.148342-1-talelzigni24@gmail.com>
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
Date: Thu, 17 Dec 2026 00:49:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] kconfig: empty history Up/Down steals focus in
  dialog_inputbox_hist()
- [Low] kconfig: search_history_add() appends consecutive duplicate
  search entries
--

commit c25dd8327553e1e7cdc31372b1e42f81e45ae7e9
Author: Talel Zighni <talelzigni24@gmail.com>

kconfig: menuconfig: add search history

This commit adds a 32-entry search history to menuconfig by introducing
dialog_inputbox_hist() in lxdialog so Up and Down arrows cycle through
previous search queries while preserving partially typed input.

> diff --git a/scripts/kconfig/lxdialog/inputbox.c b/scripts/kconfig/lxdial=
og/inputbox.c
> index 5e4a131724f28..b8cb84828b858 100644
> --- a/scripts/kconfig/lxdialog/inputbox.c
> +++ b/scripts/kconfig/lxdialog/inputbox.c

[ ... ]

> @@ -110,9 +149,42 @@ int dialog_inputbox(const char *title, const char *p=
rompt, int height, int width
> =20
>  		if (button =3D=3D -1) {	/* Input box selected */
>  			switch (key) {
> -			case TAB:
>  			case KEY_UP:
> +				if (!history || !history->len)
> +					break;
> +				if (hist_idx =3D=3D history->len)
> +					snprintf(saved_input,
> +						 sizeof(saved_input), "%s",
> +						 instr);
> +				if (hist_idx > 0) {
> +					hist_idx--;
> +					inputbox_set_text(dialog, box_y, box_x,
> +							  box_width, instr,
> +							  history->entries[hist_idx],
> +							  &len, &pos, &show_x,
> +							  &input_x);
> +				}
> +				continue;
>  			case KEY_DOWN:
> +				if (!history || !history->len)
> +					break;

[Severity: Low]
Should KEY_UP and KEY_DOWN keep focus in the input box when history is
non-NULL but empty?

On the first search in a menuconfig session, search_conf() passes &hist with
hist.len =3D=3D 0.  Breaking out of this switch falls through to the outer =
switch
and moves focus to the Help or Ok button, so subsequent typed characters are
no longer inserted into the input field.

Using continue when !history->len (while keeping break for !history) would
keep Up and Down behavior consistent whether or not history has entries.

[ ... ]

> diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
> index ebfc5bd09c1c2..5687ba3a8a27c 100644
> --- a/scripts/kconfig/mconf.c
> +++ b/scripts/kconfig/mconf.c

[ ... ]

> @@ -381,6 +382,21 @@ static void show_help(struct menu *menu)
>  	str_free(&help);
>  }
> =20
> +static void search_history_add(struct input_history *h, const char *str)
> +{
> +	if (!str || !*str)
> +		return;
> +
> +	if (h->len =3D=3D INPUT_HISTORY_MAX) {
> +		free(h->entries[0]);
> +		memmove(&h->entries[0], &h->entries[1],
> +			(INPUT_HISTORY_MAX - 1) * sizeof(h->entries[0]));
> +		h->len--;
> +	}
> +
> +	h->entries[h->len++] =3D xstrdup(str);
> +}

[Severity: Low]
Should search_history_add() skip appending str when it matches the most
recent entry h->entries[h->len - 1]?

Re-running the previous query with Up followed by Enter currently pushes
consecutive duplicates into the 32-entry history, requiring extra Up presses
to get past them and evicting older distinct searches sooner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004837.1483=
42-1-talelzigni24@gmail.com?part=3D1
