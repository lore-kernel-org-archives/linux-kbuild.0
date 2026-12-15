Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335319;
	b=0QqGx9CHMrJi0LIWsHPGs+Vm75m5/gHMl6rri+QwR4VROOz2enVVoB2s42W+f/Iw6bxF
	 nbcSTzsuCTKo1QEmG2qnBB7OfbBxD0kyWwrR0DMlR1si6r4s9Y3IL9iBP4N37aAi7QKvb
	 T4CxXyoBPef6XbZ0D137H/RJTCsZhb5PihzPHoVYFjbWaUJKRVgtnyWbXY0fDMBGtkVAf
	 i3djROZkSBF7HiGlEJmjkPxos6UfYTQBkSutLXfPj6FdYgDkP0qEOHuT/Cx9/YC8QYWzJ
	 WilVUTZ9e2lMVqFL3v41lLwDvV18HEeQlk+rOe+z58PAYEhYQk3XLX/brtfInZsxPIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335319;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=RLmEEnV89ZOc9Jy2ogvdQsAL7Q2YNSSWAQwu3c1zRHY=;
	b=cNtUfaq5/FGvRFTq8y2r5RRMv/p5xJTmx5h2cxS2MKe5mqvwhzveyRmfBfSgQfBkU9B7
	 3yOZu7sWgr5k/MJO+CPBfe1kJl2p/qoz4BZ6pa9khRZvzvWYugJmKeZg7TCyWuyhYA6jQ
	 yAQ2EC9tpO44CtuC7220bG4GZTyXyBSnaDFZmABaXF07eWwZfRGioJ+omqVvoh0X/CTd8
	 M14Q0Fc2wASxuRQpNCUGr3CTmtSvluFBVn+oNDwCZIOHLcH2V0ubWAmO3Y4IQArDqP7eF
	 BoK/BzWXS5LAukRhXLbPn3tznoUhpcGUd3wiBCelGcnP9os3DEk9fLH0PuQbdIkq4yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=KTkvogq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.80
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020080.outbound.protection.outlook.com [52.101.196.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93372606A33E;
	Tue, 15 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93372606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=KTkvogq3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TfNgo/sa0UwqejZJsRWJ+btcODRt+L1jh8JKzPYKuu4/QLZQYIfYnBoONwhP6IxSkbHsGVBidVhynJySQ5QW39QAGbbKOgHwWtEJ5JfK/F+Py6Dw/uMjUzSgqYPH4JuoIeKnKf1/xndy+D13TuBOfPyZI6VMF3vZbiCvNp4PpWXnp/ljB6/BF9rvJIc5FwyJNEFp1ipExcbgDprsp5O9A4nQ4ZQhY4CuG8KplN9J+JAsAu1vVEjWQZyQeQyxPGGDZ2D5I6zluweYAJvULOf7u+Ur/O2DiTOniq3u1Vm9gRk9yt4NRWEioNnoO1aDWb57nt8VO7bxFw/x/mvAztUAhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLmEEnV89ZOc9Jy2ogvdQsAL7Q2YNSSWAQwu3c1zRHY=;
 b=j9U/96b6jcEq9c1UcIP/YSYcdIfUIfMyXdsHTuv0rtr8+SQj+/4IDkYt0XiLcJITXHPSSppSdatqgtzrfMHkIWVJNkKOlcFcHwHOzUApAwV9RCVcab//9ly8qkZu/J4u0N96tI/GHp86+9zMvj7+h8PBA8MJavD7jUmXrZcnCRTr2ESuM2cLABt7JPs626OBxmV0f58wAUSl/HBw37/m0ulqapRVLkcQfiAWdyBxdishDW3Jj1WhCnmu3uDHMaJ10UMB1Y82XTOIVHc2LS1XevUAEeZ1RgZ32d2tnCuMSC3vh8nYphL6hw3MIJGEYbR8gZPfbZz9VCZy21Km1W8tgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLmEEnV89ZOc9Jy2ogvdQsAL7Q2YNSSWAQwu3c1zRHY=;
 b=KTkvogq3u/u4QrImZdxwMR33+fT74MOqbI9zTSLFMiAFgCsWQvu9rjtGOz3kxNbZ6gOAXhgOuF6tvNL2xbrkdBvRkpPrJZem1Yp66S97n7vUOarcoCXmlh1vX0b0gvhjsVZfqEct4Uw+NYEMZXMTVMHkGccaIUThBL/Bmq/qGxA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB3672.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:fa::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 11:48:34 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:48:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 11:48:33 +0000
Message-Id: <DNLA707G6RXH.2BKU4QQ7JFFDG@garyguo.net>
Cc: <ojeda@kernel.org>, <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <aliceryhl@google.com>, <arnd@arndb.de>, <bjorn3_gh@protonmail.com>,
 <boqun@kernel.org>, <dakr@kernel.org>, <daniel.almeida@collabora.com>,
 <gary@garyguo.net>, <guptarud@gmail.com>, <julianbraha@gmail.com>,
 <lossin@kernel.org>, <nathan@kernel.org>, <nsc@kernel.org>,
 <tamird@kernel.org>, <tmgross@umich.edu>, <work@onurozkan.dev>,
 <linux-kbuild@vger.kernel.org>, <rust-for-linux@vger.kernel.org>, "FUJITA
 Tomonori" <fujita.tomonori@gmail.com>, "Linux ARM"
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "FUJITA Tomonori"
 <tomo@flapping.org>, "Russell King" <linux@armlinux.org.uk>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Christian Schrefl"
 <chrisi.schrefl@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261214021223.716905-1-tomo@flapping.org>
 <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
In-Reply-To: <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
X-ClientProxiedBy: LO6P123CA0004.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB3672:EE_
X-MS-Office365-Filtering-Correlation-Id: fa3b5c12-85ba-4f97-5383-08df5aa15942
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261021135927099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Me0JJZ1DQMVCgvEtkU3ZWBm0sVq6OuyYvB5JkgiFrmABBAiIst7/AlllvddbhpwFUYbJ4zR5fzwlWnbimcvxtdkP54OxQ4/f8qrNObfyl2SdWmMwbLhiHeydalBZNwSP312uPxja6p4AjfXPXw3qSrext0p6IlfBIzAa2O4HGT8FU/0pS8PdyPj6OMAMpZhsT0jj7Nxu+90u6N9mz0Z5Tb+GDv4b+YLWZLh8rbu2jAAyxx+j6l9EuwV3eDbOUrsINaaz6oBtuJYCBGAwPO6ERF6ubV8S/etC5JORrFQMRO2LRCfoBXuLLCgo+uLtAlu3mHXnV0mHS2lPbcaq3gxXPW9ddimOyC3Jfl5SMAmdH8XzjU0dBfmWgw1NLuz1eu0ZP1wTSjIA4pOohdVHXZRdGtbgrpva2BKpEUujqJY6X4CH9ZL/coEwGgZSI1yNF01KeS2UqhqxZK5oPdOSTdCT1NvHiHwgh36HjrSvaRzHhv0bHops57UiHcrlf2AAFyzxqrXND6y1ZlU7i6mSHftWKcAkI4430PrztQqVbyNAWl/4cDe03jdQFiAr1ofPjgoWZciliHJ1QZLkIWT783ELIRrE4YTylBhTUcJ9zbw1Ay481bV9VL2vcjfQ/PZlCE+AEYhzVwTs84mbNoJWVN9Mr0TbTKhlJhEU0kNRol1OuoY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021135927099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVVEMnFrdG1HSTJmQ1NhNTZyc2Yrb2N1dGZIQktsYVV0Vmk4T0RoMDVCTzFB?=
 =?utf-8?B?dTE5ekRjVzJUSVh2UHdnMFhnY0pLV1U0TmVXbi9oQWM5SkhONTgxT1dGQXQ1?=
 =?utf-8?B?VEx4U0J5T2N0S3h4NGt3UVlYK2dlM0ZUMmd0VnJmOU4zVEwzY2FjcTEwVGt4?=
 =?utf-8?B?cThGdkpJQWNjblRGVWhDeVNGRGYxVE56RklBTnRseWs3aUpMVjdoYU1wQVc0?=
 =?utf-8?B?U2RUN20zRzZjbVhWN0p6OHd5ellOMzhqN3pTVTUwN0o3TmdhMTdCZy95c0VH?=
 =?utf-8?B?dENsb0UxdW9FQUc0dHRqbTNwTGh6L1RhVUt6c25xZHRXZ1VMd0JhUXdxOVAz?=
 =?utf-8?B?enVlQjBWcGphSzQzMEhocHpubWlwWU9DN1czOVBPTGhDb25sNGVCZncySExs?=
 =?utf-8?B?Y1gzTDhMZ3R2d0dzbTRBbG94SmlVUWNyZEV0aTc4d0NNb0daNkNaQ041RU5F?=
 =?utf-8?B?a21xZnNCUU5oZDNTaUJRM25VMTdVdW5NdEVYc2xYL3pyZVNxQlRXMjdMR1Bz?=
 =?utf-8?B?cUtlSndlMC9NeWRQUDIrYUdiNHh2OHErTFVLaElJU1VxanNCOGl6TVhJc2Rk?=
 =?utf-8?B?VjIzZmtVS0JTOCs5UlRJbWFteUFsbkVmWWE3NjdXZWFuMDc3dngyTkZKVHcz?=
 =?utf-8?B?NGZBMG42eTVEeFNWT1BhWUhXa1dYODJReUdJYnEwWTZWRnd0KzlHOEFQZ2hQ?=
 =?utf-8?B?Sm9qczV0TTM2eU5yanhvZzYzZlVxbTJFeWJFQnVkaVlZc2tmck5CcTBJR21C?=
 =?utf-8?B?SHFIamc4dytmVFNYeUtoSWViVkdOR21PZXZCK0t6c2FraWV5aDhkYjNFRWxO?=
 =?utf-8?B?M2QvTEltTDQyWE5seVFqOGlNZWVod3lYVXlMNmlzYUpvYnd1dUtkcGVpaVdy?=
 =?utf-8?B?UXlxM0FvZ1RhZXByTnBXam5QSTVpUjkwRjV4dTVRQnNXYksyQXJUZWxxb1Zp?=
 =?utf-8?B?eWt3eVd1b2Q3S2xzNkF4OFZhS3RVUVZnaWoveGFGd0hCUXhjWW1aV3Z6SmV0?=
 =?utf-8?B?aGZ3UDhQd0FHMTBDUGRYUnBxVEJNOVZVWGZuLytjMDd0TEZyUy9iVHVsM2lP?=
 =?utf-8?B?RExLbTBXaTJwT2FWYUdWSDlvVFVFMjFQQXhxazZDcmRiQ0poZEo3WjZ4SVdQ?=
 =?utf-8?B?UzhTbUhCUmNSeHZUM2kvN1RkK2hMVksweld2YXpXVUwvYy9qeXFFMU1qNVNV?=
 =?utf-8?B?bWFNVEZIY3k5QXAvcTJpM3pOREc5QVFyYW8zd0I1alZTdHZZRTBCYWJsS0Rw?=
 =?utf-8?B?V05xRVAwYm92QkFXN01zRGoxdElha1pIalp2cUVwSERyOHVuOFh6ZDFXZE5t?=
 =?utf-8?B?ODRTS2dheFdhR01IbnQ2RG54UG1ZZkI5WEdQQnFqeDRYNm53eFRudUVjTHly?=
 =?utf-8?B?M2lkdDU0eW9yQmZXV05ha3RqaERlMy9NWUx4RmJjOEk5eEk2V21CNHRsREt5?=
 =?utf-8?B?ZTdaZUR5djA5SDFnOG9KRmNka3Y2Nm5YaTdMaTFTSEVtUTU5M05EdXREWHZq?=
 =?utf-8?B?MHM5eFlIb1d4VDNoVnNEd0h1L0tiRlBIaWhTOWRXOWE3UmxiVVMxbll6SURs?=
 =?utf-8?B?T292NEk0emJSOHZZYzdWMVhGT0NjWHdNRFZCT0xYZy9Zcm5aQmFaV3Y0QVUw?=
 =?utf-8?B?Sm83THNmWjRuNWJkc2o2R2pDQVBKdmZXbUtLVm83SXQ1WVhwUHFmdkdna3B3?=
 =?utf-8?B?NHVITURlN0JwMnFyQmRPS2d3SXJwVllJWTIyUlpEdUhmUTVsS0ZuNFpnZDM0?=
 =?utf-8?B?UGdrLzNFdUhMK0Q1UUFlMjNRVkJGWFQxSVZUQ00xdmVpZWpZTTFnTDk3eUV3?=
 =?utf-8?B?YUdGUlBUMzRaN2srQytMbERueEowUlRSV215L1owUmdCa3Zra1NIbEw0SEVs?=
 =?utf-8?B?MStaM29uUlhFMG1VYlI3YVVvcnNIN0hJR2xoaUV6K2ozNndWL3drZU5QYTRP?=
 =?utf-8?B?T3RnVXhsbmV6M1ZHWEtDL1RZZWkreW5aRTMvdHlkbHdUWS94V3o1bXJlaFdY?=
 =?utf-8?B?WGdvTlc1N01jbU90MTNiZDRjK29zUnVzNXc2dGhFTjQwaCsyalk4SGFTOGRX?=
 =?utf-8?B?WW44YlJUK000cGUyK0tQMXRJUGp2anRsVlViQ1YyRnNLTFM0TngrdUxYN2Rw?=
 =?utf-8?B?RWVydmpuUDdDV0FmcWFvS3JaUElvRGhIYkE1bjd4UWlPUTVVbTI4SWlzTjBT?=
 =?utf-8?B?UjZoUUY4TkNKMEJRbFhTSUdGcGpTMjBwQzB2TEZBdGNUY0g2MFRDVklwMnZx?=
 =?utf-8?B?TjY1T09qcnNySldJb3lJMnZCNVI2SUxVQU04RWtaMTNYSitLV1dYQytBQmhE?=
 =?utf-8?B?L0ZFZzg3R1RnT3ZnRGx4WUlFb2xLbXp3ODMvazk0N2szZ3EzWDNpZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: fa3b5c12-85ba-4f97-5383-08df5aa15942
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:48:34.5449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AAjbKtLV9EdExIlPyO2A+eB3cGtgrYQn9IAG/pHKynYGBHE5IDc9KOrm6Mtkeftspw+r137hUdkZqu36Z+Wl/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB3672

On Mon Dec 14, 2026 at 1:23 PM GMT, Miguel Ojeda wrote:
> On Mon, Dec 14, 2026 at 3:12=E2=80=AFAM FUJITA Tomonori <tomo@flapping.or=
g> wrote:
>>
>> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>>
>> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
>> example to format integers. The kernel does not provide it, so the
>> calls from core are redirected to __rust__aeabi_uldivmod(), a stub
>> that panics. As a result, printing a u64 value of 1000 or more, such
>> as pr_info!("{}", 1000u64), crashes the kernel:
>>
>>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>>   ------------[ cut here ]------------
>>   kernel BUG at rust/helpers/bug.c:7!
>>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>>
>> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
>> from core are redirected, so u64 division in kernel code still fails
>> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
>> and the remainder in {r2, r3}. A normal Rust function cannot return
>> values this way, so the function is a naked function written in
>> assembly.
>>
>> Naked functions were stabilized in Rust 1.88, and the attribute changed
>> from #[naked] to #[unsafe(naked)] at that time. The minimum Rust
>> version is 1.85, so add CONFIG_RUSTC_HAS_UNSAFE_NAKED to select the
>> attribute.
>>
>> Add two KUnit tests on ARM. One formats a u64 value. The other calls
>> __rust__aeabi_uldivmod() directly and checks the quotient, the
>> remainder and that r4 is restored. The assembly has no branches, so two
>> cases are enough. In the two cases, the high and the low halves of each
>> register pair are all non-zero at least once.
>>
>> Any 32-bit architecture has the same problem. Besides ARM, the only
>> 32-bit architecture that supports Rust is PPC32, where core calls
>> __udivdi3(). It is not fixed here.
>>
>> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
>> Acked-by: Arnd Bergmann <arnd@arndb.de>
>> Reviewed-by: Gary Guo <gary@garyguo.net>
>> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
>> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Applied to `rust-next` -- thanks everyone!
>
> I have added Cc: stable since we would normally backport a thing like
> this, but it doesn't apply cleanly of course, and I am not sure how
> many "real users" we have for arm32 in LTS -- up to the arch
> maintainers and interested parties (Russell, Ard, Christian...)
> whether they would want such a backport.
>
> By the way, with recent Rust versions (e.g. 1.100.1),
> `test_u64_formatting` passes even with the old panicking way. `{:.3e}`
> seems to work.

Likely due to improved LLVM optimization which gets rid of constant divisio=
n
https://github.com/llvm/llvm-project/pull/154968

Best,
Gary
