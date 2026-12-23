Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023036;
	b=4Q+9wKkg28T19wVKK0CqefA7MHd0TGtxEA6V9L3l5rxP1fKo7Oc92rEQsmgOQIz/yQJZ
	 INtLvE4Jp+QxStYUnIibu74rSATQCW4tRPvyQu5ExenFzt+MxptUJ0IrYIahmEinkL+3t
	 lb2QTq40p1Kur+Fydu/wxXMCxJpJtKQnf+/6kBOnw3yqa0uCzsMkhcTKZfjYYdmulAjpE
	 +oa22vHQeE6dctYGqseDPOUnfnolc9eoiuL6iUYcRnrGaC1vdgb3Df/x5PR+AsVipOAba
	 8rVVTgxdLOD0w4hiyaq9DOG2Bv+kKIQj6XpSN0IYUWQCBznzeu9sETojZsZzHHPUMRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=scU/3leYCdaEbENFZbIegeSGHYh0g1RlSoBr15XKmqY=;
	b=aujxD25lHTS8Ye0uGFxGS/wB+wXjZD4dtDh9AHGuNHI400NVVZioqCg1i4smEMlF+ZKj
	 NyBz7Xta4aCrZVGWZ8LHuWwwNANbc7Phc7nADYihVqvVO+x4zBEFgyA6x+/MKa2dGKUzu
	 MVAPBoKhU/J3rSRNQq81t5d98s3bO4F2kbQ90THsxrDr8upNIWgyYXdKgZrw+Cj/CqI1L
	 2vbV5BLPJK3bkkr6Y4Owb6oS8suwMbJqpriB9X5/L7KxbCrdkPfpBluD9v1lEMokzeF03
	 Hzr6zCkGrckiTNUMJd3ak0jSBApNZnNWO8uwrw4RqUKX/nPIStrPx02SRK7JQAxO/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H4yeZZG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBFB606A31A
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 10:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4yeZZG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A55F1F000DA;
	Wed, 23 Dec 2026 10:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023036;
	bh=scU/3leYCdaEbENFZbIegeSGHYh0g1RlSoBr15XKmqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4yeZZG/9ghZ9/FgLLI5eX8cpSsMJFjU9EKhwrCoPlwQPPolY8f1oiX+dEYE0NPcR
	 jxYoyBG774iuB+28gz+aqule3c2fcsI6chPthVcvbgfc9SkDvf1ZnYZRcXEVxq3R2y
	 +mZgPb9Yp+0ErD1MELoxwao1KesNqO6C3qndTbGWHdpt8lQ85G/gqhptioae6Oha45
	 HDpmwphaDLLaG75Tq4LUTRx/FyBnXE2tJOjw+3Zn2G/XtOnzEYAIraQIRT8TZ4RMve
	 sugFN+ZTL8GgzOYW9Idc6OMjZRgX5lmFpgSglXfxhK+ujCawdVVHGco8GZYgUipVAb
	 bQljeZC9ba2wA==
Message-ID: <sashiko-outbox-285936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/3] kconfig: allow module defaults when applying a
 fragment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aliaksandr Samatyia" <grubian2@gmail.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Julian Braha" <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-3-80e5089793c3@gmail.com>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
 <20261222-kconfig-fragments-rfc-v5-v1-3-80e5089793c3@gmail.com>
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
Date: Wed, 23 Dec 2026 10:50:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kconfig: conf_read_fragment() misses unmet deps under
  KCONFIG_WERROR
- [Low] kconfig: invalid optional fragment entries suppress
  KCONFIG_DEFAULT_MODULES
- [Low] kconfig: sym_calc_value() promotes m to y when visible and
  rev_dep are mod
--

commit fb216a3b43aba4192b4b771ec4f634abf4198478
Author: Aliaksandr Samatyia <grubian2@gmail.com>

kconfig: allow module defaults when applying a fragment

This commit adds KCONFIG_DEFAULT_MODULES support when applying a Kconfig
fragment so eligible tristate symbols default to m, with a keep-builtin
mode that preserves built-in seed values and defaults.

> diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
> index c9974eceba03e..bd5c080ba8beb 100644
> --- a/scripts/kconfig/confdata.c
> +++ b/scripts/kconfig/confdata.c
> @@ -617,6 +617,34 @@ static bool fragment_check(struct fragment_entry *e)
>  	return e->optional;
>  }
> =20
> +static int conf_default_modules(void)
> +{

[ ... ]

> +	for_all_symbols(sym) {
> +		if (sym->type !=3D S_TRISTATE || sym->flags & (SYMBOL_FRAGMENT | SYMBO=
L_TRANS) ||
> +		    sym_is_choice_value(sym) || sym_is_choice(sym) ||
> +		    (keep && sym->def[S_DEF_USER].tri =3D=3D yes))
> +			continue;
> +		sym->flags &=3D ~SYMBOL_DEF_USER;
> +		sym->def[S_DEF_USER].tri =3D no;
> +		sym->flags |=3D keep ? SYMBOL_KEEP_BUILTIN : SYMBOL_DEFAULT_MOD;
> +	}

[Severity: Low]
Can an invalid optional fragment entry suppress KCONFIG_DEFAULT_MODULES for
a non-choice tristate?

In conf_read_fragment(), the early continue on e->invalid only runs when
choice is non-NULL:

scripts/kconfig/confdata.c:conf_read_fragment() {
	...
	e->invalid =3D conf_set_sym_val(sym, S_DEF_USER, value, true);
	choice =3D sym_get_choice_menu(sym);
	if (choice && e->invalid)
		continue;
	...
	sym->flags |=3D SYMBOL_FRAGMENT;
}

For a non-choice tristate with an ignored optional line such as
?CONFIG_DRIVER=3Dyes, SYMBOL_FRAGMENT still gets set even though S_DEF_USER
was not updated.  conf_default_modules() then skips the symbol and leaves
its seed value or default intact instead of selecting m.  Skipping
SYMBOL_FRAGMENT whenever e->invalid is set would avoid this.

[ ... ]

> @@ -695,6 +723,8 @@ int conf_read_fragment(const char *path)
>  	}
> =20
>  	sym_calc_value(modules_sym);
> +	if (conf_default_modules())
> +		goto fail;
>  	sym_clear_all_valid();
>  	list_for_each_entry(e, &entries, link) {
>  		sym_calc_value(e->sym);

[Severity: Medium]
Can unmet direct dependencies on symbols promoted by KCONFIG_DEFAULT_MODULES
silently bypass KCONFIG_WERROR=3D1?

When KCONFIG_FRAGMENT is set, read_defconfig() bypasses conf_read() and
calls conf_read_fragment() directly.  After conf_default_modules() and
sym_clear_all_valid(), conf_read_fragment() only calls sym_calc_value() on
symbols listed in the fragment, so non-fragment tristates and the symbols
they select remain unevaluated when main() checks sym_dep_errors().

Those symbols are only evaluated later in conf_write(), which prints unmet
direct dependency warnings and increments sym_warnings after
sym_dep_errors() has already passed, allowing conf to write .config and
exit 0 under KCONFIG_WERROR=3D1.  Evaluating all symbols before returning
from conf_read_fragment() (as conf_read() does) would catch these warnings
in time.

[ ... ]

> diff --git a/scripts/kconfig/symbol.c b/scripts/kconfig/symbol.c
> index 27138252c6676..b6706309d41f2 100644
> --- a/scripts/kconfig/symbol.c
> +++ b/scripts/kconfig/symbol.c
> @@ -570,6 +570,13 @@ void sym_calc_value(struct symbol *sym)
>  		}
>  	}
> =20
> +	/* Apply module defaults only after honoring migrated user values. */
> +	if (!sym_has_value(sym) &&
> +	    ((sym->flags & SYMBOL_DEFAULT_MOD) ||
> +	     ((sym->flags & SYMBOL_KEEP_BUILTIN) && newval.tri !=3D yes)) &&
> +	    sym_tristate_within_range(sym, mod))
> +		newval.tri =3D mod;
> +
>  	sym->curr =3D newval;
>  	sym_validate_range(sym);

[Severity: Low]
Can KCONFIG_DEFAULT_MODULES=3D1 promote a modular tristate to y when both
sym->visible and sym->rev_dep.tri are mod?

sym_tristate_within_range() rejects mod in that case because it tests
whether the symbol has more than one allowed value:

scripts/kconfig/symbol.c:sym_tristate_within_range() {
	...
	if (sym->visible <=3D sym->rev_dep.tri)
		return false;
	return val >=3D sym->rev_dep.tri && val <=3D sym->visible;
}

When a tristate has prompt visibility mod (for example via a prompt
condition or enclosing visible if that evaluates to m), is selected by
another module (rev_dep.tri =3D=3D mod), and has a default or imply of y,
conf_default_modules() clears SYMBOL_DEF_USER even if the seed had =3Dm.
sym_calc_value() then computes newval.tri =3D yes from the default, skips t=
he
mod override because sym_tristate_within_range(sym, mod) returns false, and
leaves the symbol built-in as y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-kconfig-fr=
agments-rfc-v5-v1-0-80e5089793c3@gmail.com?part=3D3
