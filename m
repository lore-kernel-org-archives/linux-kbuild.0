Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715905;
	b=00ZuY0HgXV2iMmw9zt4dHDm4lTj5gFfPHHd6D9XXjbWmJfUuWcPD3bW0vJLwMha0gdZE
	 K+40tpG1trNVqi/bvAegH6S/KE6JsCvLfrKjzhBQdyTWOnHfHTVIEclJcr9AXKqfeds+F
	 Li7Pmhg6+GazZQSP+NcPtvaerMpyH3/VdNKBlQvrQfh75hHrLi85eD8/n5zADmSX/m5ki
	 Vxw7w8/gFlwF5vfTVfdWyBOOxfM8Co2uTgf4txPQlKue1YfXsIzJV+EMswJ9WdFvoFDI2
	 PTF9giiKD67bBL362nI+xTspQbWuAQbAgtFRFh5vDvUIwBo2+J7HxCrKF+WgG/hvNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715905;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-purgate:X-purgate:
	 X-pfmilter;
	bh=3txLEIQ6nv7Aq0W4jZANNeCikNK9u0m7S/slw5AM+RU=;
	b=Gy7zYggvJew5TMN+LEk7ezXzZOesTlkE5h4wMJSt2XwJo8OYE6AaoyhnikFY7F6Zhz1I
	 RJSYr2NPZ3oWC3aEPPdeKiWFtgL5cya1K3NY+88ixGXTL4E9V+ezaI3dTkrG2L9WNBSTJ
	 5EMe3eOLRdmxMpz9i2sfMs3D5mjnRfoiOVy4AePl6GEo/Bc9GA5aeHPzE89xIXMO4TOXn
	 +QvelYy6Z+4HQT3GnodgtD+tvq5w9gMo3zTlSZxlru3dM7B9L1kPjyvsdwCUtd8R8Bw7W
	 4Xq+6vq8xlyUoh9K0E7OVOYcopoASgqlVVBLGmHkPyngIIQPgOx7zFzpX1HKMttn4Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=oHwSDQHd;
	arc=none smtp.remote-ip=212.42.244.120
Received: from mail.avm.de (mail.avm.de [212.42.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E1C606A31D
	for <linux-kbuild@vger.kernel.org>; Tue,  8 Dec 2026 07:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=oHwSDQHd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796715895; bh=Sl/sn9QWmKsOLubILcA3UsF+0dGhKOwqKai/T2m40uQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oHwSDQHdsgwFVxv0ogI9alH902kRW9CBWuuzazpu0NOnJJcZUgyq1j7DenSdcKm4s
	 z6OvlsQBzYf2nBniWN/0TMi2EBVqEWx71cF0tc7YeUHTls58aiadqGWMk4UlsvV48a
	 bfO0xNjQFwBZVQiJdtl0+jSXr+BtNlYzIXUj94n3exs81cdS3RSrOhFjog8u3AfHxv
	 M6fC9aejkZu46zDi8VXFzhxAWdgZt5+1oPN3EmixA9puxTlGYk77oJ6CkWPacEd0E9
	 V/oXNhLZn9XP0J0YzlzC8h/R6Vk6P2QAHxbgdHiaeW2ylDroDoQ553bxv411NetVy7
	 RLOIFAQOJ6jcg==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b17b577-045d-7f0000032729-7f000001d268-1
	for <multiple-recipients>; Tue, 08 Dec 2026 08:44:55 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 08:44:55 +0100 (CET)
Date: Tue, 8 Dec 2026 08:44:54 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: Giuseppe Piscitelli <ooonea@gmail.com>
Cc: linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] kbuild: honor DEPMOD=true before checking System.map
Message-ID: <20261208-puzzling-armadillo-from-camelot-eb5dec@l-nschier-aarch64>
References: <CACmoRBa4ZR_nuHPEiRNhfziAY1dVx7kmP7rQBkjV54N4pz+Enw@mail.gmail.com>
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
In-Reply-To: <CACmoRBa4ZR_nuHPEiRNhfziAY1dVx7kmP7rQBkjV54N4pz+Enw@mail.gmail.com>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796715895-E1DF8971-FD29FAD5/0/0
X-purgate-type: clean
X-purgate-size: 1622
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-01  mail-id: B8ACBA0167  external: no

Hi Giuseppe,

On Thu, Nov 19, 2026 at 10:13:09PM +0100, Giuseppe Piscitelli wrote:
> From: ooonea <35407790+ooonea@users.noreply.github.com>
> 
> The RPM packaging already uses DEPMOD=true to skip generating module
> indexes during modules_install. If the build tree lacks System.map,
> the wrapper warns before reaching the no-op.
> 
> Return early for the existing DEPMOD=true convention. Verify that the
> ordinary call still receives the same arguments and still warns for a
> missing System.map.
> 
> OpenAI Codex (GPT-6) assisted with the patch and validation.
> Signed-off-by: ooonea <35407790+ooonea@users.noreply.github.com>

thanks for your patch submission!

The name in the Signed-off-by trailer (and the author) have to be proper 
human names, as by adding the SoB you certify the Developer's 
Certificate of Origin (cp. Documentation/process/submitting-patches.rst).
Thus, can you please resend with a non-nick name as Author and in the 
SoB trailer?

Please send a v2 to linux-kbuild and to kbuild maintainers + reviewers, 
try scripts/get_maintainer.pl or see MAINTAINERS.

Please note that your patch mail is syntactically incorrect as some 
common lines are missing.  Sending via 'git send-email' or 'b4' creates 
proper patch mails that are applicable with common tooling.

Please ask, if you need help.

> ---
> --- a/scripts/depmod.sh
> +++ b/scripts/depmod.sh
> @@ -11,6 +11,10 @@
>  KERNELRELEASE=$1
> 
>  : ${DEPMOD:=depmod}
> +
> +if test "$DEPMOD" = true; then
> +       exit 0
> +fi

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

-- 
Nicolas
