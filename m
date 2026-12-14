Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290850;
	b=1/7j7JQw7aThrx2eKBfs5CN8vAGtDRWvOFGLGr6h43gfpLdcB2fHBpWtdTmRPim/yd4+
	 tbdbpxZ0VHS0HC8CC5i4J2Zu7rwPUae7wRGHUpuiCsd4ZJV/AHUZS569S0Rn7X0HwKUm7
	 jKzH6djvx0OS4aPyXPzD2zoJKUV2sCb9LJ1XzDj1j0fIjn4OSAyHqDu/SS2GyAUIg9T+e
	 RsjaHZ801dGyTN6OwdR5PAhIZ+sbRJDmCFIJ8S7HuJ3a0eqp2B5ekAupbXiiRYU9hmvbL
	 U4EkpBuH7BtryuIHnfYAchuflyENEZ4HvkllahtNUk0CuR1zZskUpbHf23cFCuBFFJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CnLAqbetH3ve7TE1pMNgZmSt3U1oXHFto6GW26c/420=;
	b=eHTno/E61GDaI29hac9XRsYJH/ZPfPelr0+VLzdq/IrEm503sd0lviZSNGnK271qfwHE
	 Gq+zGTYFuBta98wcyihwGMzpYBXPvAo9L4BGo3CXjPiLEQYQcoWlF5wL+DAgRScaeDuTx
	 YM22bRhsGnhWtKSCW6xQWJA96C6QKoyRbUc4F/ndW4oq81PtW1CxdN0uKFffse3lyOfof
	 dX3WZDcdZ5nbqYLSNe5X55GWhU1tJC3+sHILImnrOJ0XcKUvDm/2IDOiy4A7l1R3i95n3
	 TGMQL93vigAif6a7Fdhmv7kQpKhvGphRzkjD+E9lll5Jy3hmsFVAxsyhNC2QgUuGHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaE1Memp;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA0E606A31D
	for <linux-kbuild@vger.kernel.org>; Mon, 14 Dec 2026 23:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaE1Memp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797290850; x=1828826850;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version:content-transfer-encoding;
  bh=CnLAqbetH3ve7TE1pMNgZmSt3U1oXHFto6GW26c/420=;
  b=NaE1Mempnq7OthDtG1yIZ2ErY7JtLB5xcB47t3N96jWUgFMQYE3bnH6p
   gLpWgfN2/HK2wyUzA0+QZd5uhf1CqdaejEfJEWJrAV7t9y+BpyXh236/G
   oCfOXjPy40Uo2M0mKE3GfVGwTZkvs+xv7Fo0SXtpH/Lr+TwK62vfuNQiM
   zJza76c+9ypAfPDCeCgkD/eIKK9PklYCvZ09Y+eE2jJ5ccPKkZVwmykRJ
   4hIR/LMwOhT9woWL3obGCj7PXX8eND2KXylmFTi/dUxt4+1oY8W05+pRe
   UiRGPl0u8M0xhYhxrcpnoEkt1YbaWUV+NttHsLVYNjvBTKPzjd/HBrwYF
   A==;
X-CSE-ConnectionGUID: CmFL231jSq+4SjSXYl9psQ==
X-CSE-MsgGUID: enzqPHdlQPOO+jp8SCWzJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345657"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6345657"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:27:29 -0800
X-CSE-ConnectionGUID: wziHmk0+Qjyh+6TQcWqARg==
X-CSE-MsgGUID: 3a0cB5VQSFal74qjklscfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18788691"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:27:28 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: linux-kbuild@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Subject: Re: [PATCH] kbuild: use -Werror unconditionally in the headercheck
 static analyzer target
In-Reply-To: <869cf6ae-83aa-4889-ba9b-4d20b5a345eb@message-id.t-8ch.de>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261214191450.1456655-1-jani.nikula@intel.com>
 <869cf6ae-83aa-4889-ba9b-4d20b5a345eb@message-id.t-8ch.de>
Date: Tue, 15 Dec 2026 01:27:25 +0200
Message-ID: <92a35f499d2f479164233198925548d84b85659a@intel.com>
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
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026, Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:
> On 2026-12-14 21:14:50+0200, Jani Nikula wrote:
>> Don't let the dependency tracking hide warnings for repeated runs in the
>> headercheck target. Use -Werror unconditionally for both the compiler
>> and kernel-doc to not generate the .header-check file if there are
>> warnings. Otherwise, you'd have to modify the header or remove the
>> .header-check file to reproduce the warnings on repeated runs. This is a
>> static analyzer target, not part of the build.
>
> Maybe mention that the kbuild-integrated UAPI header tests also use
> -Werror unconditionally.

Ack.

>
>> Fixes: 26d665bef44f ("kbuild: add header check facility as a manually ru=
n static analyzer")
>> Cc: Nathan Chancellor <nathan@kernel.org>
>> Cc: Nicolas Schier <nsc@kernel.org>
>> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>
> Reviewed-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Thank you!

>
>> ---
>>  scripts/Makefile.build | 8 +++++---
>>  1 file changed, 5 insertions(+), 3 deletions(-)
>>=20
>> diff --git a/scripts/Makefile.build b/scripts/Makefile.build
>> index 6127feb970c6..6526b60b8d78 100644
>> --- a/scripts/Makefile.build
>> +++ b/scripts/Makefile.build
>> @@ -314,14 +314,16 @@ $(obj)/%.lst: $(obj)/%.c FORCE
>>  # This is for 'make HEADER_CHECK=3D(headers|dirs) headercheck'. Not to =
be confused
>>  # with CONFIG_UAPI_HEADER_TEST.
>>  #
>> +# Use -Werror unconditionally to keep producing warnings for repeated r=
uns. This
>> +# is a static analyzer step, not part of the build.
>> +#
>
> I don't think this comment is necessary.

Fair enough, dropped in v2.

>
>>  # Please do *not* plug %.header-check into any configurable targets, un=
less you
>>  # also figure out a way to completely hide the %.header-check artefacts.
>>=20=20
>>  quiet_cmd_header_check =3D HDRCHK  $(patsubst %.header-check,%.h,$@)
>>        cmd_header_check =3D \
>> -		$(CC) $(c_flags) -fsyntax-only -x c /dev/null -include $< -include $<=
; \
>> -		PYTHONDONTWRITEBYTECODE=3D1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS=
) \
>> -			$(if $(findstring e, $(KBUILD_EXTRA_WARN))$(CONFIG_WERROR),-Werror) =
$<; \
>> +		$(CC) $(c_flags) -Werror -fsyntax-only -x c /dev/null -include $< -in=
clude $<; \
>> +		PYTHONDONTWRITEBYTECODE=3D1 $(PYTHON3) $(KERNELDOC) -none $(KDOCFLAGS=
) -Werror $<; \
>
> PYTHONDONTWRITEBYTECODE should really be set globally in the toplevel Mak=
efile.

Agreed, but I'm not going to chase that rabbit hole at this time! ;)


BR,
Jani.

>
>>  		touch $@
>>=20=20
>>  $(obj)/%.header-check: $(obj)/%.h FORCE

--=20
Jani Nikula, Intel
