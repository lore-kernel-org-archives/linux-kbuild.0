Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023036;
	b=zutZ2I7re1HuOm4uPJ2xEQX2fD866hmqCdAz2qyah6kazIf3mOeVrkN6hKjBzTsMhYZN
	 igB4n7uat7QVaNUMWVKcz6Esfh9UU98O80RAE/OEbv6547rACpzXeEZtogWAuyhjekgGi
	 B0xg0s9hEndOXfoB6fY/Tw421vhcGokEpX9s4uCtCTIquoZrpRfilbwOcXGK5kX+ywGGj
	 byc/HJOhuCBidbJq+yi4G3UNe+95jWGz8M8KN+CfIuC3PH2El6Lx6SHPXRsho5atnFM0r
	 G6csMfMrv7LvROBqPzKoFDsfgg5Ek9EDutXkKuIYIm2j3/HRqIvFTCjVIAJYjg2J7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cgyfc+39SEWv5kMzNeqBTkyPh6TTLbBpucI9pGlcGNw=;
	b=Q5N1ajRwHjPspX23orqUzEc3kJCRZKqaTeOtYoLe3/jwJyn5JA30LI8ekvg3sFdmabac
	 QAQYySkWBO8JUhLa0bEidugaueWetVZ6JZng4RR77KRH2QOVbqs3OJ4ZvpsGJvQbV7G00
	 UWEVfdd4F0Bza0SX9GTkGwBpSXeUsUI1eXRC2I14SY9QwUUFhfYdTnHAEs7o6nZpl/wTV
	 SyDD3oLKpytcnulSGaXx+t2soqe0aDlVUaYswtfiAwN6dXZ60Edud65uvrCN0r4YXOZ+z
	 9IU8yuNjsXiOyrk2MlTrpRJSx2V+kBr4eOZ1SMan7Otkp/+ODPVjvNMvUfR4T/zvbSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH+2Vuqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30996606A31A
	for <linux-kbuild@vger.kernel.org>; Wed, 23 Dec 2026 10:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH+2Vuqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4771F000D9;
	Wed, 23 Dec 2026 10:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023035;
	bh=Cgyfc+39SEWv5kMzNeqBTkyPh6TTLbBpucI9pGlcGNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YH+2VuqvnsZeG3+09tqNYgAgbdCOFJXcfCoY+5r/Ms5GYNTVPq/b9zNXzazmBTVpy
	 lN4sW78CSNH+CqrBk0w8FLwU686flI6breQAxBjzrVpaaUAn7CmchxqtiQ3urdk9VY
	 EQqPjZLqsgwXzWLWUdmskHeoxA5kBhcH9wzRgtw1hk4r4KLxC3gcZ8P8D9a45KubMV
	 48fNSQLp83l7CDIemIvddundD9FFeEU88+x9r/sxGvKZR3ovzXkybor1RDNc2B3ht6
	 yqM9XdoVTu2MumYd/S/PSivQS0lAUs8DvOCljgfYALZP5Jt8Q+88uRIt9ACrwSY5xx
	 6IFOyuI/8hg0A==
Message-ID: <sashiko-outbox-285935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] kconfig: check fragment requests against the
 resolved configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aliaksandr Samatyia" <grubian2@gmail.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>
Cc: "Julian Braha" <julianbraha@gmail.com>, linux-kbuild@vger.kernel.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-2-80e5089793c3@gmail.com>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
 <20261222-kconfig-fragments-rfc-v5-v1-2-80e5089793c3@gmail.com>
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
Date: Wed, 23 Dec 2026 10:50:32 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] riscv: rv32 defconfigs run intermediate defconfig with
  KCONFIG_FRAGMENT set
- [Medium] kconfig: conf_read_fragment() skips choice priority update
  for =3Dn requests
- [Medium] kconfig: read_defconfig() skips symbol evaluation before
  sym_dep_errors()
- [Medium] kconfig: fragment unset directive sets S_STRING symbol to
  literal "n"
- [Medium] kconfig: conf_read_fragment() rejects valid # CONFIG_ comment
  lines
- [Low] kconfig: fragment_check() skips value check for transitional
  symbols
- [Low] kconfig: conf_set_sym_val() corrupts string value before
  validation fails
- [Low] kconfig: conf_read_fragment() skips duplicate check after
  invalid choice value
- [Low] kconfig: conf_set_sym_val() skips 64-bit bounds check for
  fragments
- [Low] kconfig: conf_read_fragment() silently ignores malformed ?#
  lines
--

commit 5352797953b6c83182d317221866d108e50d074b
Author: Aliaksandr Samatyia <grubian2@gmail.com>

kconfig: check fragment requests against the resolved configuration

This commit adds KCONFIG_FRAGMENT support to defconfig and olddefconfig,
applying fragment assignments after reading the seed configuration and
validating requested values against the resolved configuration.

> diff --git a/arch/mips/Makefile b/arch/mips/Makefile
> index c84e5dbcb25c5..6c86c2764f353 100644
> --- a/arch/mips/Makefile
> +++ b/arch/mips/Makefile
> @@ -525,7 +525,7 @@ $(generic_defconfigs):
>  		grep -Ev '^#'
>  	$(Q)cp $(KCONFIG_CONFIG) $(objtree)/.config.$@
>  	$(Q)$(MAKE) -f $(srctree)/Makefile olddefconfig \
> -		KCONFIG_CONFIG=3D$(objtree)/.config.$@ >/dev/null
> +		KCONFIG_CONFIG=3D$(objtree)/.config.$@ KCONFIG_FRAGMENT=3D >/dev/null
>  	$(Q)$(CONFIG_SHELL) $(srctree)/arch/$(ARCH)/tools/generic-board-config.=
sh \
>  		$(srctree) $(objtree) $(objtree)/.config.$@ $(KCONFIG_CONFIG) \
>  		"$(origin BOARDS)" $(BOARDS)

[Severity: Medium]
Should arch/riscv/Makefile also clear KCONFIG_FRAGMENT for its intermediate
defconfig step?

rv32_defconfig and rv32_nommu_virt_defconfig invoke defconfig or
nommu_virt_defconfig with 32-bit.config without clearing KCONFIG_FRAGMENT.
The intermediate 64-bit defconfig then applies the fragment before
32-bit.config is merged, failing on 32-bit options or applying it twice.

[ ... ]

> diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
> index b4a339080c161..c9974eceba03e 100644
> --- a/scripts/kconfig/confdata.c
> +++ b/scripts/kconfig/confdata.c
> @@ -330,10 +330,15 @@ static int conf_parse_line(char *line, char **name,=
 char **value)
>  	return 1;
>  }
> =20
> -static int conf_set_sym_val(struct symbol *sym, int def, char *p)
> +static int conf_set_sym_val(struct symbol *sym, int def, char *p, bool f=
ragment)
>  {
>  	int def_flags =3D SYMBOL_DEF << def;
> -	bool from_config =3D def !=3D S_DEF_AUTO;
> +	bool from_config =3D def !=3D S_DEF_AUTO && !fragment;

[ ... ]

> @@ -359,8 +364,8 @@ static int conf_set_sym_val(struct symbol *sym, int d=
ef, char *p)
>  				     p, sym->name);
>  		return 1;
>  	case S_STRING:
> -		/* auto.conf is unescaped. */
> -		if (from_config && *p =3D=3D '"') {
> +		/* auto.conf is unescaped. Fragments also accept literal strings. */
> +		if (def !=3D S_DEF_AUTO && *p =3D=3D '"') {
>  			char *src, *dst =3D p;
> =20
>  			for (src =3D p + 1; *src && *src !=3D '"'; src++) {
> @@ -371,8 +376,9 @@ static int conf_set_sym_val(struct symbol *sym, int d=
ef, char *p)
>  				}
>  				*dst++ =3D *src;
>  			}
> -			if (*src !=3D '"') {
> -				conf_warning("invalid string found");
> +			if (*src !=3D '"' || (fragment && src[1])) {
> +				if (from_config)
> +					conf_warning("invalid string found");
>  				return 1;
>  			}
>  			*dst =3D '\0';

[Severity: Low]
Can this in-place unescaping corrupt e->value before validation fails?

conf_read_fragment() passes e->value directly to conf_set_sym_val().  If a
quoted string lacks a closing quote or has trailing junk (such as
"value"junk), the loop overwrites p in place before returning 1, so
fragment_check() prints garbled text to stderr.

[Severity: Medium]
Will an unset directive like "# CONFIG_SYM is not set" set an S_STRING
symbol to the literal string "n"?

conf_parse_line() turns unset lines into value "n" without recording that
they were unset directives.  Because from_config is false for fragments,
unquoted strings fall through into sym_string_valid() and silently set
CONFIG_SYM=3D"n" instead of rejecting the invalid unset.

> @@ -388,7 +394,16 @@ static int conf_set_sym_val(struct symbol *sym, int =
def, char *p)
>  				conf_warning("value '%s' for %s is outside the 64-bit %s integer bou=
nds",
>  					     p, sym->name,
>  					     sym->type =3D=3D S_INT ? "signed" : "unsigned");
> -			sym->def[def].val =3D xstrdup(p);
> +			if (fragment)
> +				free(sym->def[def].val);
> +			if (fragment && sym->type =3D=3D S_HEX && strncasecmp(p, "0x", 2)) {
> +				size_t size =3D strlen(p) + 3;
> +
> +				sym->def[def].val =3D xmalloc(size);
> +				snprintf(sym->def[def].val, size, "0x%s", p);
> +			} else {
> +				sym->def[def].val =3D xstrdup(p);
> +			}
>  			sym->flags |=3D def_flags;
>  		} else {
>  			if (from_config)

[Severity: Low]
Should fragment inputs still check 64-bit integer bounds via
sym_string_check_bounds()?

Because from_config is false for fragments, overflowing S_INT and S_HEX
literals bypass sym_string_check_bounds() without an error or warning.
sym_get_near_range_bound() also saturates on ERANGE, allowing out-of-bounds
values to be written to .config.

[ ... ]

> +static bool fragment_check(struct fragment_entry *e)
> +{
> +	struct symbol *sym =3D e->sym;
> +	const char *level =3D e->optional ? "warning" : "error";
> +	const char *actual;
> +
> +	if (!sym) {
> +		fprintf(stderr, "%s: unused option: %s (unknown symbol, wanted '%s')\n=
",
> +			level, e->name, e->value);
> +	} else if (e->invalid) {
> +		fprintf(stderr, "%s: invalid %s for %s: '%s'\n", level,
> +			sym_type_name(sym->type), e->name, e->value);
> +	} else if (sym->flags & SYMBOL_TRANS) {
> +		return true;
> +	} else if (!(sym->flags & SYMBOL_WRITE)) {

[Severity: Low]
Does returning true unconditionally for SYMBOL_TRANS skip validating the
resolved value?

When CONFIG_MODULES=3Dn, sym_calc_value() promotes a tristate transitional
symbol requested as =3Dm to y while def[S_DEF_USER] stays m.  Checking
!(sym->flags & (SYMBOL_WRITE | SYMBOL_TRANS)) instead would still fall
through to sym_user_value_changed(sym) and catch the mismatch.

[ ... ]

> +	while (getline_stripped(&line, &size, in) >=3D 0) {
> +		struct menu *choice;
> +		bool optional =3D *line =3D=3D '?';
> +		char *name, *value;
> +		int parsed;
> +
> +		lineno++;
> +		if (optional && !line[1])
> +			goto malformed;
> +		parsed =3D conf_parse_line(line + optional, &name, &value);
> +		if (!parsed)
> +			continue;
> +		if (parsed < 0 || !*name)
> +			goto malformed;

[Severity: Low]
Why are malformed lines like "?#" or "?# CONFG_FOO is not set" silently
ignored instead of failing?

conf_parse_line() returns 0 for any '#' line that does not start with
"# CONFIG_", and conf_read_fragment() continues on !parsed even when
optional is true, silently dropping typoed optional unset requests.

[Severity: Medium]
Can valid '#' comment lines abort conf_read_fragment() as malformed?

conf_parse_line() returns -1 for any "# CONFIG_..." comment that is not an
unset directive (such as a commented-out "# CONFIG_FOO=3Dy"), and for every
"# ..." comment when CONFIG_ is empty.  Unlike conf_read_simple(), which
ignores parsed < 0 when *line =3D=3D '#', conf_read_fragment() fails on the=
m.

[ ... ]

> +		if (sym->flags & SYMBOL_FRAGMENT) {
> +			fprintf(stderr, "%s:%d: duplicate setting: %s\n", path, lineno, name);
> +			goto fail;
> +		}
> +		e->sym =3D sym;
> +		e->invalid =3D conf_set_sym_val(sym, S_DEF_USER, value, true);
> +		choice =3D sym_get_choice_menu(sym);
> +		if (choice && e->invalid)
> +			continue;

[Severity: Low]
Does continuing on choice && e->invalid bypass the duplicate setting check?

Because SYMBOL_FRAGMENT is only set at the bottom of the loop, an invalid
optional choice line followed by another assignment to the same symbol (such
as "?CONFIG_FIRST=3Dbad" then "CONFIG_FIRST=3Dy") is accepted instead of fa=
iling
as a duplicate.

Setting SYMBOL_FRAGMENT before continuing would also need care so a stale
seed =3Dy value does not trigger a false conflicting-choice error.

> +		/*
> +		 * Only positive requests move to the front. This preserves the
> +		 * fallback order and puts any previous selection at the head.
> +		 */
> +		if (choice && sym->def[S_DEF_USER].tri =3D=3D yes) {
> +			struct symbol *first =3D list_first_entry(&choice->choice_members,
> +								struct symbol, choice_link);
> +
> +			if ((first->flags & SYMBOL_FRAGMENT) && first->def[S_DEF_USER].tri =
=3D=3D yes) {
> +				fprintf(stderr, "conflicting choice: %s and %s\n",
> +					first->name, name);
> +				goto fail;
> +			}
> +			list_move(&sym->choice_link, &choice->choice_members);
> +		}
> +		sym->flags |=3D SYMBOL_FRAGMENT;

[Severity: Medium]
Can disabling the currently selected choice member in a fragment fail when
run against a full .config?

conf_write() emits every visible choice member in menu order, e.g.
CONFIG_FIRST=3Dy followed by "# CONFIG_SECOND is not set".  conf_read_simpl=
e()
moves each member to the head of choice->choice_members, leaving FIRST at
the tail.

Because conf_read_fragment() skips list_move() for =3Dn requests, FIRST sta=
ys
at the tail.  sym_calc_choice() then scans choice_members in reverse to pick
a fallback and re-selects FIRST=3Dy, causing fragment_check() to fail even
though SECOND is available.

[ ... ]

> +	sym_calc_value(modules_sym);
> +	sym_clear_all_valid();
> +	list_for_each_entry(e, &entries, link) {
> +		sym_calc_value(e->sym);
> +		failed |=3D !fragment_check(e);
> +	}

[Severity: Medium]
Does evaluating only fragment symbols here cause KCONFIG_WERROR=3D1 to miss
unmet select dependencies on non-fragment symbols?

Without KCONFIG_FRAGMENT, conf_read() evaluates every symbol via
for_all_symbols(), populating sym_warnings before main() checks
sym_dep_errors().

With a fragment, read_defconfig() bypasses conf_read() and only fragment
symbols are evaluated before sym_dep_errors().  Unmet direct dependencies on
selected non-fragment symbols are then warned about only during conf_write()
and conf still exits 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-kconfig-fr=
agments-rfc-v5-v1-0-80e5089793c3@gmail.com?part=3D2
