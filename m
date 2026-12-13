Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797189952;
	b=GzAplyMZ6+7RvJ4iAv7NEplAKIP15f7VwBMOMrGbxP7Y6x/eSgld5J0446wf274cmDCz
	 0fTrwVXv1UqDw8Wvy+VgKh1lrY2UiaiOsn0Y5p8vW9/gMTKlrILfCwOfBxYGy4/LIH7WP
	 rhYljcLU+69RjDHYneH4Hd/7ccKh/FpF8MnEn/FVL2m/9hzTy3kDu8gAkih7LBodnSHK+
	 U+3NqUdT7hWHtNkuMlh6RwSrAtaBntPEtmYKU3oumh5XHA4lfLdVsqJ3Mmf7HZQVn7vVz
	 OAFm+mw/qjUQVolWGtnZYpVAjbIFuYQa1zvkFuTMJugmSR8rDMEZ/TIYNnM+3rqC3YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189952;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bKfjnwnogSSLm2ex7I6cGKQYg3W0lq4jlQvKFUvHdWg=;
	b=20b0ngwPUWe/Sq/QVMEAIT5qfLhbnF57wBU6oyK5xdy3J4yQZ9ivCfj9Nh2fk1nYQbnQ
	 CgsLAqB2P/SyM3NLI4r+qpxWBc9rDt7B38j3aIB9/YVh/O1F0giUKwZviMzyI8sX5P4+K
	 ypm0WpDIQUecE2rMMceNtDLnSeSofk3HEAKSXVLRaL3/up29a8mBbVTAjrNqp7+Bv+z+b
	 m9bpPbGVOEFavtt4FqGGIAAU2tOWULKfaheLf9TZEM89ZPu/QNcVcfgbcBpqky355jHSR
	 WPGyy6d78yKnOfZG9BTs35qGXWnuXS7NVKSa1W+BnLez4yXHoFyWHU46euwss+eECRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=wdmvy7+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.86
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020086.outbound.protection.outlook.com [52.101.196.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F85606A329;
	Sun, 13 Dec 2026 19:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=wdmvy7+O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e7fDOQT/jRj1KLM//80qAjRMcU/fM+tsIeug98is5nADPPCm7IOwAmcGKRxe1lmy50lU4fVH1kxN/9G2cHzJp533kgZYRNf3p3EyoGyYCd8AONNBtcbZV+TnoNRgDDRnGuHhy/0f8G8jIKixgVLiiqKj/Ktq+fhQEz8UXN8UZ0to4LZjPTmBKvNX/QoJcMktFRQ8i5yXC/mynQiFsqbrBJ6AC1YCGpeVNzlOiG1PBpmNEa0qjA0J0hSrbjij6fx+FoxT0yTS5QDnCpNj5jZACXfLexn4rTkFr8gSdJw2UA2hBnB3nXQ0i/kvXjBuH5j40tOOMO8l/IuvSrEDvH/SFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bKfjnwnogSSLm2ex7I6cGKQYg3W0lq4jlQvKFUvHdWg=;
 b=Gp4n+XXY+butmy+W6rxM9fobSoLZmv0MBQTrgrpO7SnyM6P/oGLzWCAPL6e3kbkaSzm6YioVVn4Dc/BMa4dH15TcaL729giXtkWOgDGR7xdSrBl5UxnDDKuLIcPRLE1ZMuNUZi1W1XK3wfRACZzz22a7Omud52KNiZ6NDiUqBlPsUorwuRFL0ihTpwlv5JcUW2nRCVfSepZPcpxhQo0GG6k5IcxXh0rvYZFGowEu7pduQiAeZUSXUbzo91640AOqJtNyyXHsWbZ1Gnt4RG50O46R1C/KkVs4+mieNDFiXFuaUSiKZU2nlt71ECoBCZJG4y+oAMrmW5kxuTHRSHpALQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bKfjnwnogSSLm2ex7I6cGKQYg3W0lq4jlQvKFUvHdWg=;
 b=wdmvy7+OnRwMSUUbLHXX3n+7+GaNxt7UwKpw8eow3S1EDDOieP1lkRnRYLQ69QOo/PFPnYJz3iFKtAunIOtiNdjIy/L6kVuri7+/cjLPjLGrXLYLNBwGb77QmLe9ZzcUBMZ2oKLx+Gvu3yFAPHIHB22an532crxUJkW1vKqaGhY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB8668.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:27e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 19:25:47 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 19:25:47 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 19:25:45 +0000
Message-Id: <DNJUNZEPZQD5.2F6T0H6OO9F56@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <ardb@kernel.org>, <arnd@arndb.de>, <bjorn3_gh@protonmail.com>,
 <boqun@kernel.org>, <chrisi.schrefl@gmail.com>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <guptarud@gmail.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux@armlinux.org.uk>,
 <lossin@kernel.org>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>,
 <nathan@kernel.org>, <nsc@kernel.org>, <julianbraha@gmail.com>,
 <linux-kbuild@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v3] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261213020849.311013-1-tomo@flapping.org>
In-Reply-To: <20261213020849.311013-1-tomo@flapping.org>
X-ClientProxiedBy: LO3P123CA0018.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:ba::23) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB8668:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ae54116-5bfe-451c-1539-08df594ee369
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|10067099003|261102130727099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021135927099003|261026121527099003|261026140227099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	MLUEkuiWfkzmBn/rYRW8O+h5CQDo9s9TZER9vs0BCIj4YnShkGOh5BIsSHB73+aHFlDO9GSZlECGez5aZwX8A+jCnVFBeWQk3dhmfpiDmNRDZe6m7RExeD6rAkZGlLGxzfdYXKH0UK1W6pD1v8k7r2IgtxuTUU7+2fnpkEyjKSJoWHQZCd/Y2vOH+KXQb0a2t4jj4OmO0J4+U98U4k77BHGCXexgLrcw2Jveac4GnSRLm2cePtWHoR7uXcos4bdOcBvLoqaO4TywVIRlIVZifiomSLFQ2dqHBl4h2h4olgy+nobZ/i8hpdXj9bYWg8E2d/u+UydaaJOOHR1GwdKRgGre0XC3cz6STzUylPd8jZcKVv8Igp+78ZPqbwI6J4WFO1vVR0PAsZzlTuIRtSQNhD/FYqYYukL0iBRN+YlcHXdax9mUTcDiejyMUMWlhCFa8pPFkaMa9yMypDgIHuZd4cBgU3JTZZdtlwimsXthvEqWg726D2cpXGRRvyX781F4vTbXNFMlPZArAR5bGfwbg4RHB96KhC0pc0uNaAUL2CkrLcPmVrRjpcKs7ScIXgmjEFOEv6mTMET2e4wTiNlvysRPY5oKMtghhc0TUfCbDYQtZzDa77nWssr1PE7U/Q06
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(10067099003)(261102130727099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261026121527099003)(261026140227099003)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NjREUDZPSkZ4MG4zazhFNXgwT2JUOHR2L2ZlSTVXdDU0a3NoSlk0b2d6dDMw?=
 =?utf-8?B?R2pHYkN4b2tBTHlzOGJQY3pKNDRpKzBGVTdzbU1MRVBaVTEyYTh2THd0NDFt?=
 =?utf-8?B?YzhLOUtKam1mSVljODJRN2xwcHFEalE2dElVMk9pdmFFZ3Q5VzJ5MERiTzFm?=
 =?utf-8?B?UUorcVZiTk9QNzJZL1pwWGVoZDIzdW5FRTNxRW84V3lwekZwekZDRW5qd3RI?=
 =?utf-8?B?RmdabldqelB6S1Rmejl3MXcxRWg4dkQrRDFqNVNsRXR2UU1RY0RnVXVLKy91?=
 =?utf-8?B?NDdBaFlDRjViUjR0NS9HcU1JWDA5MEw2QU1jaUNEZWVjRjV4dFB0VCtFQUo4?=
 =?utf-8?B?ekhkVzgvRVNtRmJTNXg2VzBiODQ2WEd2VHdZNEswTkhKNmZ3NjU4UHpGMEdB?=
 =?utf-8?B?c0EzRklRc1V3R3UxQjdJMVdtdFN3Z1ZJbUpZTDVXK1IyOFU5OGl4Q2t3c2JW?=
 =?utf-8?B?M1BiL2VQMVBFcituWDU3MmtGcllTSnh6UXRhamJubnByRlJYYTVHSGg4NmVY?=
 =?utf-8?B?NzVMSEVOZjdWME9jK3MxRmxmeCtoTytNcTB2SlBudVorRDlsYmxmT3A0dHdR?=
 =?utf-8?B?bFBVZkVnUytJT0h3ellGcE5CQUtYQk1DZWdaT2tKcHNtQlZ3VzZORGI2WlEw?=
 =?utf-8?B?Nnk5ZzlyaVR1M05QczBKNXlGLzN5VC9lN1c3OGo5b0xsclorQ0MwMms3Z0lq?=
 =?utf-8?B?TTF0MnhCODJFUlcyMVE2Z3ZPTUx4a3A0QUdodG43Ri9BOTJJa1dwdFBLNnBB?=
 =?utf-8?B?TFFPOEFNMmVUcUMyUHJCSnJvL01UZ3BPVUxaK3hnVGdHVFlnR3NCUzBFWUQx?=
 =?utf-8?B?OEhLWDlwS3lCTW5zbzc4NkRIRjFNRlg1S01IcnNtN0NDUmVpUVZYdHh2VkVm?=
 =?utf-8?B?eVhtc0I0NHVZYnhzcHRnb1lSOUhkWFIvNXRpU2lBOHJyLzI5bkF4S1ZXZDhX?=
 =?utf-8?B?OW0reFJBblJZblRKRU1DTXdhSHpTWjZOUU93ZVBBOWsvR291Rnd2SFExNEJM?=
 =?utf-8?B?bC9DZzcxRytPZXhiYlM1VUJHU0d4Q0xoOG5hS3hZVVE2VTNsMnhDV2UzWm04?=
 =?utf-8?B?ZVNxSkJkQXpqOEhiU3ZVQk1xYjJ3Q2wzYlN4NUYxTlBFUHh0dFJhZVZjK2o0?=
 =?utf-8?B?aUtRMWRTSUJBWWFkRU5TT09waVIyTXVqUXE5SG1oMnVMaWZ4OU9KRmdsNHZj?=
 =?utf-8?B?TmIxY2o5WXRzSEJTSDFwUTFRckJsTEV6aGRLekJsUk1xSlpON3E1SlpqVnNm?=
 =?utf-8?B?RzVkdlV6MWZRNXlnNkYyZGhkbVZ2ZkR5UDlzZWU5cSs4RWdXR1dtS0w0cERG?=
 =?utf-8?B?UXh5M3Z0S3FtTlFiRnZwb0R6djNGRmRiNjVnMzJ6dm5tdWY5STZLVlNhay9X?=
 =?utf-8?B?UHo3cjV1WWhjelRoWkZVYm5Bc1M5TVBqeWIzdFpVTGgzNjR5dlFqSGpjYzQr?=
 =?utf-8?B?MmdjVFVaZ3IrMUEvb1BmUTJJZDVuOE9UWGNpSWIzM0lIRGlkaU1IeXNoNnE2?=
 =?utf-8?B?aDNGKzB4ZXRVaTI3cUVkM1htN2R2aUtBUG9ybGhOYzMyTzRRbVVrL0lGdGlN?=
 =?utf-8?B?L0MvbnFWNS92V3pmNGUwTjdvbTB5VFRvQTVtaUtsWDljM2JKTEV0aEQ1eStO?=
 =?utf-8?B?VmZWZjh2L0pqSk5WOWFWWHRrZURVMU5KSTNzcVc5cFhSbVZ3Z2FXR3ZYbWpY?=
 =?utf-8?B?Q05XYjN3YjVscE1rTFF1MmdXczFPU2ErMHFYdi8zYTlsd1FTM2J2aGpZQTY0?=
 =?utf-8?B?Vlc5b3UxOW1hSWo4K3dzRWo0S0dORFZlTVVtTWI4SGYyb204OTVHakUxN3Nj?=
 =?utf-8?B?ZGRtNVRIRGI5bGJLalBYcVJEK2FONzVmbXg5TEZjeHczT05DME1jMjgxVndT?=
 =?utf-8?B?dFpIbEhLTG44dUZNVy9TdXIxZHE4K1VScmRpbGlhaG9qSUtxZmxLeEVnZDNT?=
 =?utf-8?B?emhuKzZQZG5Hek9IbWlFYWUwNDRPMEVaU3hhcGlGQ2ZVNkxuaTNPK0dRL25P?=
 =?utf-8?B?ZUFlTzY4WTdsS05jSXhZQkRYNVJZQjRIdVRUa0lzWWpoZVYwb3BXOGk4U3hK?=
 =?utf-8?B?dTNURlltVUhMMWhLdjNHUmt6S2lMZGdsSjV1UWMzdGxhMmlNdG40dWNLa2oz?=
 =?utf-8?B?K041emhldG9HNG45ZngycmZzeUMxN0IyMEwyZUFIaUZpdGRGYy81b0h6Mkpn?=
 =?utf-8?B?YWFWS2dNRE0rNEsrb3U4Y0NRNzJLbmV5QUYvc1FLeVZtVnhtQ0tQU2Z3WUxC?=
 =?utf-8?B?YTA4SHJPQnlnQmRCWHE3TEFFU043dDZGWkI4SGdFRm56LzdlTkRkSS81UnFv?=
 =?utf-8?B?RE4xekpLdW9zSmZWV2Y4eHRJRXNPQVpOeDFpZmcwMlJFbkxaUVphZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ae54116-5bfe-451c-1539-08df594ee369
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 19:25:46.8830
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cErHmOsJ6vzvJQDl2jPHJ76wmQTFA7wxiGUIOkn54Woku+weZwIFr3MiDgbC4J71RDWkV6W57qweiS7uRk7fZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB8668

On Sun Dec 13, 2026 at 2:08 AM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
> that panics. As a result, printing a u64 value of 1000 or more, such
> as pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
>
> Naked functions were stabilized in Rust 1.88, and the attribute changed
> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
> attribute.
>
> Add two KUnit tests on ARM. One formats a u64 value. The other calls
> __rust__aeabi_uldivmod() directly and checks the quotient, the
> remainder and that r4 is restored. The assembly has no branches, so two
> cases are enough. In the two cases, the high and the low halves of each
> register pair are all non-zero at least once.
>
> Any 32-bit architecture has the same problem. Besides ARM, the only
> 32-bit architecture that supports Rust is PPC32, where core calls
> __udivdi3(). It is not fixed here.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
> v3:
> - Do not build test_aeabi_uldivmod() for rusttest. With an ARM config,
>   it failed to compile on a non-ARM host (sashiko)
> v2: https://lore.kernel.org/rust-for-linux/20261211120006.199386-1-tomo@f=
lapping.org/
> - Use a naked function instead of global_asm!, and use sym for
>   div64_u64_rem() (Gary)
> - Add a test that calls __rust__aeabi_uldivmod() directly (Miguel)
> - Say in the commit message that any 32-bit architecture has the
>   problem (Arnd)
> v1: https://lore.kernel.org/rust-for-linux/20261210115726.68522-1-tomo@fl=
apping.org/
>
>  rust/core_builtins.rs     | 64 ++++++++++++++++++++++++++++++--
>  rust/kernel/fmt.rs        | 77 +++++++++++++++++++++++++++++++++++++++
>  scripts/Kconfig.toolchain |  3 ++
>  3 files changed, 141 insertions(+), 3 deletions(-)
>
> diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
> index 5eaabff87601..2867228e6436 100644
> --- a/rust/core_builtins.rs
> +++ b/rust/core_builtins.rs
> @@ -9,6 +9,10 @@
>  //! runtime for simplicity to catch mistakes, instead of performing surg=
ery
>  //! on `core.o`.
>  //!
> +//! Some builtins need to be implemented instead of panicking. For insta=
nce,
> +//! on ARM, `core` uses `u64` division to format integers, so
> +//! `__aeabi_uldivmod` is implemented here.
> +//!
>  //! The stubs are here and not in `compiler_builtins`, because the compi=
ler
>  //! would otherwise decide to convert calls to [`panic!`] into
>  //! `core::intrinsics::abort`, i.e. a trap that would print no message -=
- please
> @@ -21,6 +25,9 @@
>  //! not do this check for weak functions.
> =20
>  #![no_std]
> +//
> +// Stable since Rust 1.88.0.
> +#![feature(naked_functions)]
> =20
>  macro_rules! define_panicking_intrinsics(
>      ($reason: tt, { $($ident: ident, )* }) =3D> {
> @@ -88,10 +95,61 @@ extern "C" fn $ident() {
>      __aeabi_dcmpun,
>  });
> =20
> +// `core` uses `u64` division, for example to format integers, and the k=
ernel
> +// does not provide `__aeabi_uldivmod`. Only calls from `core` are redir=
ected
> +// here (see `redirect-intrinsics` in `rust/Makefile`), so other code th=
at uses
> +// `u64` division still fails to link.
> +//
> +// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in=
 r2:r3.
> +// A normal `extern "C"` function cannot return a value this way, so it =
is a
> +// naked function written in assembly. It calls `div64_u64_rem()`.
> +//
> +// The `extern "C"` signature does not describe the real arguments and r=
eturn
> +// values. It is there because a naked function cannot use the Rust ABI.=
 This
> +// function is not meant to be called from Rust.
> +//
> +// TODO: Use `extern "custom"` once the minimum Rust version supports it=
.
>  #[cfg(target_arch =3D "arm")]
> -define_panicking_intrinsics!("`u64` division/modulo should not be used",=
 {
> -    __aeabi_uldivmod,
> -});
> +#[cfg_attr(CONFIG_RUSTC_HAS_UNSAFE_NAKED, unsafe(naked))]
> +#[cfg_attr(not(CONFIG_RUSTC_HAS_UNSAFE_NAKED), naked)]
> +#[export_name =3D "__rust__aeabi_uldivmod"]
> +// `naked_asm!` needs an `unsafe` block before Rust 1.88.
> +#[allow(unused_unsafe)]
> +extern "C" fn __aeabi_uldivmod() {

unsafe extern "C" fn __aeabi_uldivmod()

with this fixed:

Reviewed-by: Gary Guo <gary@garyguo.net>

> +    extern "C" {
> +        fn div64_u64_rem(dividend: u64, divisor: u64, remainder: *mut u6=
4) -> u64;
> +    }
> +
> +    // SAFETY:
> +    // - The assembly follows the calling convention of `__aeabi_uldivmo=
d`:
> +    //   the arguments are in r0-r3, and the quotient and the remainder =
are
> +    //   returned in r0:r1 and r2:r3.
> +    // - It only clobbers caller-saved registers. It saves and restores =
r4 and
> +    //   lr, and keeps sp 8-byte aligned.
> +    // - `div64_u64_rem()` gets a pointer to a valid stack slot for the
> +    //   remainder.
> +    unsafe {
> +        core::arch::naked_asm!(
> +            ".fnstart",
> +            ".save {{r4, lr}}",
> +            "push {{r4, lr}}",
> +            ".pad #16",
> +            // div64_u64_rem() takes the pointer to the remainder as the=
 third
> +            // argument. r0-r3 hold the two u64 arguments, so it is pass=
ed on the
> +            // stack at [sp]. The remainder is stored at [sp, #8].
> +            "sub sp, sp, #16",
> +            "add r4, sp, #8",
> +            "str r4, [sp]",
> +            "bl {div64_u64_rem}",
> +            "ldr r2, [sp, #8]",
> +            "ldr r3, [sp, #12]",
> +            "add sp, sp, #16",
> +            "pop {{r4, pc}}",
> +            ".fnend",
> +            div64_u64_rem =3D sym div64_u64_rem,
> +        )
> +    }
> +}
> =20
>  #[cfg(target_arch =3D "powerpc")]
>  define_panicking_intrinsics!("`u64` division/modulo should not be used",=
 {

