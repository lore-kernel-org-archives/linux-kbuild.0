Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797319536;
	b=oH9LQOvRGKytQznEGHe3cXdHXykDZemHlwqpNsZaTfdTwQa6koM6hAOcrUNQPRnIyWDe
	 CozBWWkY1x9szuq3F+Ry8vnHDkAfvkGWg5w2QLZ5gxmqH3kOBrB/tyXXu4GGYm73/6T7t
	 qbgzoOlYStUEI4y3i4S1jU2+ukrYTnnfdPWbNTZGy+o4qFpgEV2SO25UQU6sdezXvOSx2
	 U0xNYc+kHMVuh4TrsP67I1vu7bSFmcjzojVUtXsgKVDOO29IFwznU9bs74TQGHUq0qHVJ
	 WsDSE+/OWfGlTeHb92lr36OU5MmVCJe+tNLrliqIs2kXgADaKq3rcSu/iXAA+4I6S6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319536;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wSsW2E9KgC3kjQooxQcxwzvuXiudr9I8lt1xkaBGB20=;
	b=K6PySV00U3GFn9aRi6BoBtyGGoPQNJ7NiLAxl2f2C1vGhp7+D/NL1pI39kj8eCF7ubw3
	 bpt+qt8DBWjufHwFBLHeao98FULMI/KH8NLaA2zd1mYtkeDkhzqteMAdx7h8MruaqpJH8
	 8KTjcKO+P96Xv4KMUUf4KqsL49NFe2JcoPFo/V2jSMkTN2gZBn9O/dHRDID1mBSNtoHJr
	 /iYgXHGUMWR0pIexy3lZYHDp/IlaY+GBCldTHOWPLgA0NrL83WoWBlnIT/tOk8lUxp220
	 9oZ36NJ7lNrTO+/IEpJw4J/W9uaWeq81YEQY6TIEuILCj1Lh6yFo+tmyWX7jr0oCpfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=g4fLQpTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012001.outbound.protection.outlook.com [52.101.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29102606A31D
	for <linux-kbuild@vger.kernel.org>; Tue, 15 Dec 2026 07:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29102606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=g4fLQpTb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xN1s8OtZmMUIF8YguLYDVgmkZk1NaY0EA3sVYpa2TAgxLvH57QfYcOoPAy0nXDcxrPOeW6hNM/gXxYpBKvpIn2IXrqVaOeEG6us/SlzuDD/+GL6ApKbFKsLXttYaQE5zjzoeF2OASekp+GOH4bGYnvnqJPeC+dn8kuaIgrUgELmYfioTediALEDrTmOpKIhKeSYA/YDcOGScf58q3iVvSV8N0mic2xE7mfLTfOwN7c8L07+Nvyow+NZI2cAxaePyCBIwLLWRUG/OJy8Aj8W5NN+UMvQ90kKrjjLdiH1ekclix1SNP7IE3dIP37pY3E249OmzHMIsyPn4a8zBA5VzvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wSsW2E9KgC3kjQooxQcxwzvuXiudr9I8lt1xkaBGB20=;
 b=BbyW6T9UEybQNIZd2OkRhsSfiOnnq8aA70wjsvSnB/6LtZLGD+3eUudV7FaKOO8oJDfvKVYlo7J8MfIkZUDNEFCnN6xwtke+EPMedZTDcFlQy7qdrR8scwAwsdVksYmSLiHsuzaR+jZm0ASP3nZKN557qy0Lr6bftlfZWZlpBAkgKGPxjmsi23lDW5IR/Ba6xM81d/oDr8JiEM7YaQgej9TKqPIW6Y6l+uBEhSNvO9BHxqSBGWqjRP9YGBqL5c85zfDnMNVxn4/+TK/PCpsMG5G4rDJcp41spjrO/ztP5xUnwnXXlg/EUbJeihfw8SoLymb4y+26Gnw4tqGRcc0vng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wSsW2E9KgC3kjQooxQcxwzvuXiudr9I8lt1xkaBGB20=;
 b=g4fLQpTbsJXRwH1XKKWrsMnZsmBxUP46c3zVyDLy6WC1JwYxy67cAG165SBIlLaP64xaXmo5kbjYFpTqy/WvdrUO405Lsq5jgHHEBs+PQCUaFqn3eNpUp1BNqiRdi6u/XFhqdkVhcsbdx3btJnWDYeqpt81lvw5iT8eIg7kCb5jFNmjamQikouyPr5dMxnFr7HkK3PurQrx1uknQENW6etcvzhzMLvGaV84hfyr89g/Hj2hGk939ZierPS+CoFpsPz9cdO1D7y+TuW6zEkMm6T6z2yiJNDsQsa/hZxKbpVlmiVwia6jjPD3NHAJiDlPj08Gln+DsKhZAVUiqkdFRSQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AM8PR10MB3988.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec
 2026 07:25:32 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 07:25:32 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "nathan@kernel.org" <nathan@kernel.org>
CC: "mailhol@kernel.org" <mailhol@kernel.org>, "linux-kbuild@vger.kernel.org"
	<linux-kbuild@vger.kernel.org>, "nsc@kernel.org" <nsc@kernel.org>
Subject: Re: [PATCH] kbuild: build scripts/mod from prepare again
Thread-Topic: [PATCH] kbuild: build scripts/mod from prepare again
Thread-Index: AQHdi9nAkgUZddD8mUWLi6JwdVwv7bdc73mAgADDwYA=
Date: Tue, 15 Dec 2026 07:25:32 +0000
Message-ID: <c46a8d490f4b5b89633f18b8a40b5512f4dcbb11.camel@siemens.com>
References: <20261214144455.4035934-1-alexander.sverdlin@siemens.com>
	 <20261214194453.GB3736858@ax162>
In-Reply-To: <20261214194453.GB3736858@ax162>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AM8PR10MB3988:EE_
x-ms-publictraffictype: Email
client-request-id: 75df9215-0ece-4db9-aec3-0770cc654619
request-id: d4e0d67f-7abf-4a37-a62b-08df5a7c9aa7
x-ms-office365-filtering-correlation-id: d4e0d67f-7abf-4a37-a62b-08df5a7c9aa7
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|3023799007|38070700021|55112099003|18002099003|22082099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 8PN3iN7JdpwlUydAWjf4TXAHxMbfcQtyuEoAeOBaaBV+zI3MAGMRekBCnL4i6mlTLL3v6ddMSyYkqdElZUmb4Mj/sDy+CzEvLPnlNELMMKYq896wsD8crYhi2v1Fwgxsr4Z7aaIBln4wPYgaMBjqF3Rf+QGtcablbPH7w3cYPjQH2KJPF0V4ea5M/4HqjmEihEGHFk0kWMoU7nnrnKYxJW7gR9nvZFLZNJ7rdTD6dKr1qsDK9W0AQ/RJkKRltE8fBwhXEOggL6NKH3A04RrIDCfFJctbp3JINEUBOpA5Hz529EeZxrCBE6stGa1zqREvZeJDi582WxETvXLbrXzSKnNdK+zBXsjTjWQ6EGZFnYt6qfSz9rwlQXyAN0orFgjgI3ECagVFkN/aES5j05Whw3YlkUb4uBsvu/pyF/cUAvf0O2g0TXNIxxqVpEnYA6Wq2ZSiwOs2UN4JenmCI5mdX+WK4x7uo3m0TlxezMqs+Zo7NoUlW3R2ZZ2/t4tDA9nGL+ey0mXooGMii++gDr/7MR9cNEiFtZk264Bd2dBwIIuTEjIDVbzYTWtzjnjpuOjInyd7+dqk8aJNMAuB2CMFcWdHrhUp9PzklEKxeAYZG+9yxFg5rjX700sPlw4rzoycCJM3wu+8fzYwQXD3fVR6H/J4QkrOJs3wDHHndJZh9g0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(38070700021)(55112099003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a1EwbnVxWTdtbHZsTjY5OThja0lCUm5sYitKVU5BWGM1N2MvanZ4SEhXSnhX?=
 =?utf-8?B?OWhVL3U0VGJERkdEUU4xa01YVm5ETnY4VUgyNHpta1U4Q09hMlBnZ3VXVnlu?=
 =?utf-8?B?YUNlZzVPNlBjUzdXd3g5MUZzYWpzWktEVFdaMUF6VU1PVUxwaUxOcWozWlJW?=
 =?utf-8?B?RVBZZURvWWVkVVRsY0ltNWtBTys3U1VWMHRCMjRrQ2xDN3ZweTBnVm4zR3dn?=
 =?utf-8?B?UGxocmxVdHJwZndubERaNW9NZWV0aGJtYlJLcTBLU0FTbFhad3k4dnQwZUNX?=
 =?utf-8?B?U2hlQVR0Umk1ZUx1MjNJQ3dLemxKdkFDRFo0d2VEOWJJM29mQ1hNaUdSekVI?=
 =?utf-8?B?TlhoUlhzVHlqOVI2WTVZNkQwYUtocnpLRmdBTEFxdUF2ZHozWk5qN2FkQTBn?=
 =?utf-8?B?VUhyM2laTDBpSEpPK2Z4RGp6NWh6SHc1RTRucUNhYWN1S2dVTmRzbHVoeVJu?=
 =?utf-8?B?a1N1djdCaWpiZUI4ekdGSVJubUJhYkhEMDN3TkU4enh6SWtoWFFGbG9acXFa?=
 =?utf-8?B?dWVDcURvN2hyb3hzK2YrQ0lEMlJFS3hydW40OGFoWmQ0WlFvU2FXT3hsRVF4?=
 =?utf-8?B?TUxsbVhwdnNrdVdGdXIzaEwvTHJGWjNaZDVrQ0R1MmlLaTg5c1AwVFV0SHR1?=
 =?utf-8?B?M1k0dHRYY3RrT0p1TDhMWXRTOFNXYURBbGFFZWNWdGcrdXpFTklZSWVhRTIw?=
 =?utf-8?B?eUVLa2oyY0hTNEtuUHRoc202NnZQeWREQ0V2NHJTYjhldS9icTVRakNpUDBa?=
 =?utf-8?B?OEx5VEVaRGk2Q3VvMGEyeXhiY0QxRXBpaXVqTXAxU1czTlhGYnRySGhNUjdP?=
 =?utf-8?B?cHJNbTlyMjE1QWx0OVF5N2Vvd2FtMGM2Y0pjZXdEbmlPektsVXFwZ3NVWGFX?=
 =?utf-8?B?S0M0aXJYSXBObHdsTUpGL3kveFp0MkQxanpnWmkreExyMHJZcjRkclkxekpi?=
 =?utf-8?B?cTdHWUVYUHdwMkVXYXJONlNxYUhiNzRETUNlamRXZVlBTkJJZE5FSzUyWGpx?=
 =?utf-8?B?dEgrWWxHMnkvbHVrbXA3L2pqSFBVRmRPdHQwWW9FdXVvMHJDSkM5QUV1S3du?=
 =?utf-8?B?Rlo1SHRoN0hseEsrd0M2Y1lqTy94Uk5JYnBaWkZnTmpqN3loazhsd1RTZFhK?=
 =?utf-8?B?ZlkvMjIxZGp5anlZREFjNU1GbzNsTWVLdjRoYU5TWmZxWmNxMVF4SXQvbk8v?=
 =?utf-8?B?UTdjRE1LalhWVTE0cHVJR0NjbVNwWmpXNnpFYVovR1FZcTJuZjNYNmJmSDlv?=
 =?utf-8?B?bWlma1BZRFhBNTBGT2xRRCt4QVduQVBYWEtFQk9hbldBdEt0WlVLa0RJRmV5?=
 =?utf-8?B?a1ZadDdHbjRzZUk3d2NDNEVXb1JsUlVpdGlRTTNKc3JzazVXb29JVEpOMFJm?=
 =?utf-8?B?Vk9EOVlkZmkwMmJ5b1lmMWh1NE9ZZFJDeEltRGcrUVZCZk4xbU91SzRWYzky?=
 =?utf-8?B?RDN4TUN0QmJHa1RFbG1QK3VGN2orZW5CaGhHM1JDTy9rblFIamo2Y1VwSFlH?=
 =?utf-8?B?UzlDalpaUUF0bHpZUXJwOGVSQVlSbjlnNUJmdUNuU1M0UVJPVnpUV0dLakZv?=
 =?utf-8?B?eDJ4K0FGK1g3SDUvekVEajZCblNsbFd4c2thakVkR1hmL0ZqTURIaVA1eUFk?=
 =?utf-8?B?NUtlUG12RWYrUnlaWU1ydzQydTJPTVdlSEhzZnA4YSswbEtaRlowUFY5M09s?=
 =?utf-8?B?czBtbWdDNVV5dDljYk9IejJQVnAxNk5iOFlQMjVwVzV0cmk4cm4rbmNBbzdZ?=
 =?utf-8?B?OSt2WVBNV1hERThwS3IxNmxsd3k3c2U5b25WV3JjaWJybURQdTNqQnFXUkZ4?=
 =?utf-8?B?QTMrbCtyemY0WG5YY09sT3pSTzBQOURGS2Y5bzRUSUlMc1BaTjBWMzZiellq?=
 =?utf-8?B?S211eHpVUDQ4MVRQYTJVYmVZNmkxNWk1dG80b1VpdlhmRk1na0hicElaSldI?=
 =?utf-8?B?UVRsd0F0bkVMNlgzeGtUdUZoako5MWxaR3Q1c0NGdGM5ZXl4dnZBZXAwMGg4?=
 =?utf-8?B?ZmN6YWtUajVzSXM2c0hkRk1Tc2VOcFE4REM2S2ZnVVB6TmwzeDZ0NWRETGNP?=
 =?utf-8?B?Q2NnMHQ5S1VYMDlZdkhldHVEdHNEZmV0SFBLcGp4UlM3VHhaMG1GeFlLRzh0?=
 =?utf-8?B?aUY2VGhOZlM1a1krUVErNDlrdW5ROEdzL1UzLzROVUoyaS92eGZKZVhDdEtR?=
 =?utf-8?B?aXV5djNGTzdRazB2N0ZtT244a3kyUUlSWG9MUE4zTGtGbEkrNVJiaGVkemRJ?=
 =?utf-8?B?NXFuU3pMejVoTHl1Q05jTEZpOW1oQjVrVnBQOXoyVE5WcjEyMWRtQTVNTklu?=
 =?utf-8?B?UXNnOTY2RFR2a0s2Sml2dEtPVW9ycTJXeGQ2SWp1UDhLN29BazV1YjJxcEhh?=
 =?utf-8?Q?MjfgjNEVwitbOIqA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3D89537FDF09AB40A7EAB33FB6861F17@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d4e0d67f-7abf-4a37-a62b-08df5a7c9aa7
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 07:25:32.6212
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ndkdt+zGqu91BgKERem5l97RUosFo8RrpGXXJspKFrJQsJeGhah3MIHHO/aGfGbrRPdYv947jeVbqQeC740oLX/ABKrRNdI3els035KQYZM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR10MB3988

SGkgTmF0aGFuIQ0KDQpUaGFua3MgZm9yIHRoZSBxdWljayBmZWVkYmFjayENCg0KT24gTW9uLCAy
MDI2LTEyLTE0IGF0IDEyOjQ0IC0wNzAwLCBOYXRoYW4gQ2hhbmNlbGxvciB3cm90ZToNCj4gPiBD
b21taXQgMWI5Mjc5YTU2N2QwICgia2J1aWxkOiBtb3ZlIHNjcmlwdHMvbW9kIHRhcmdldCBvdXQg
b2Ygc2luZ2xlLWJ1aWxkIikNCj4gPiBtb3ZlZCB0aGUgYnVpbGQgb2Ygc2NyaXB0cy9tb2QgZnJv
bSBwcmVwYXJlMCBpbnRvIHRoZSBuZXcgbW9kcG9zdF9wcmVwYXJlDQo+ID4gdGFyZ2V0LCB3aGlj
aCBvbmx5IG1vZHVsZXNfcHJlcGFyZSBhbmQgbW9kcG9zdCBkZXBlbmQgb24uIFNpbmNlIHRoZW4s
DQo+ID4gIm1ha2UgcHJlcGFyZSBzY3JpcHRzIiBubyBsb25nZXIgcHJvZHVjZXMgc2NyaXB0cy9t
b2QvbW9kcG9zdC4NCj4gPiANCj4gPiBCdWlsZCBzeXN0ZW1zIHRoYXQgcHJlcGFyZSBhIHNlcGFy
YXRlIGtlcm5lbCBvdXRwdXQgZGlyZWN0b3J5IGZvciBleHRlcm5hbA0KPiA+IG1vZHVsZXMgdGhp
cyB3YXksIHN1Y2ggYXMgdGhlIG1ha2UtbW9kLXNjcmlwdHMgcmVjaXBlIG9mIE9wZW5FbWJlZGRl
ZCwgYXJlDQo+ID4gbGVmdCB3aXRob3V0IG1vZHBvc3QsIGFuZCBldmVyeSBleHRlcm5hbCBtb2R1
bGUgYnVpbGQgYWdhaW5zdCB0aGF0DQo+ID4gZGlyZWN0b3J5IGZhaWxzIHdpdGg6DQo+ID4gDQo+
ID4gwqDCoCBObyBydWxlIHRvIG1ha2UgdGFyZ2V0ICcuLi4vc2NyaXB0cy9tb2QvbW9kcG9zdCcs
DQo+ID4gwqDCoCBuZWVkZWQgYnkgJ01vZHVsZS5zeW12ZXJzJy7CoCBTdG9wLg0KPiANCj4gSG1t
bSwgaXNuJ3QgdGhlIGJ1ZyBoZXJlIHRoYXQgdGhpcyBidWlsZCByZWNpcGUgaXMgbm90IHVzaW5n
IHRoZQ0KPiBkb2N1bWVudGVkIG1vZHVsZXNfcHJlcGFyZSB0YXJnZXQgdG8gcHJlcGFyZSBhIHNl
cGFyYXRlIGtlcm5lbCBvdXRwdXQNCg0KSXQgaXMsIHlvdSBhcmUgcmlnaHQhIFsxXQ0KDQo+IGRp
cmVjdG9yeSBmb3IgZXh0ZXJuYWwgbW9kdWxlcz8gSWYgaXQgd2VyZSwgdGhpcyBpc3N1ZSBjb3Vs
ZCBub3QgaGF2ZQ0KPiBiZWVuIGhpdC4NCj4gDQo+ID4gTGV0IHByZXBhcmUgZGVwZW5kIG9uIG1v
ZHBvc3RfcHJlcGFyZSBhZ2FpbiwgZXhjZXB0IGZvciBzaW5nbGUgdGFyZ2V0DQo+ID4gYnVpbGRz
LCBzbyB0aGF0IHRoZSBvcHRpbWl6YXRpb24gb2YgdGhlIGFib3ZlIGNvbW1pdCBpcyBrZXB0LiBN
YWtlDQo+ID4gbW9kcG9zdF9wcmVwYXJlIGRlcGVuZCBvbiBwcmVwYXJlMCwgd2hpY2ggaXMgd2hh
dCBzY3JpcHRzL21vZCB3YXMgYnVpbHQNCj4gPiBhZnRlciBiZWZvcmUsIHRvIGF2b2lkIGEgY2ly
Y3VsYXIgZGVwZW5kZW5jeSwgYW5kIGxldCBtb2R1bGVzX3ByZXBhcmUNCj4gPiBkZXBlbmQgb24g
cHJlcGFyZSBleHBsaWNpdGx5Lg0KPiA+IA0KPiA+IEZpeGVzOiAxYjkyNzlhNTY3ZDAgKCJrYnVp
bGQ6IG1vdmUgc2NyaXB0cy9tb2QgdGFyZ2V0IG91dCBvZiBzaW5nbGUtYnVpbGQiKQ0KPiA+IFNp
Z25lZC1vZmYtYnk6IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQHNpZW1l
bnMuY29tPg0KPiA+IC0tLQ0KPiA+IMKgIE1ha2VmaWxlIHwgNiArKystLS0NCj4gPiDCoCAxIGZp
bGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiA+IA0KPiA+IGRp
ZmYgLS1naXQgYS9NYWtlZmlsZSBiL01ha2VmaWxlDQo+ID4gaW5kZXggMGY3NDMxYWZkNmY3Mi4u
MzU3YjBlMmM1N2RkNiAxMDA2NDQNCj4gPiAtLS0gYS9NYWtlZmlsZQ0KPiA+ICsrKyBiL01ha2Vm
aWxlDQo+ID4gQEAgLTE0MTAsMTEgKzE0MTAsMTEgQEAgYXJjaHByZXBhcmU6IG91dHB1dG1ha2Vm
aWxlIGFyY2hoZWFkZXJzIGFyY2hzY3JpcHRzIHNjcmlwdHMgaW5jbHVkZS9jb25maWcva2VybmUN
Cj4gPiDCoCBwcmVwYXJlMDogYXJjaHByZXBhcmUNCj4gPiDCoMKgCSQoUSkkKE1BS0UpICQoYnVp
bGQpPS4gcHJlcGFyZSAkKGlmICQoc2luZ2xlLWJ1aWxkKSwscHJlcGFyZV9jaGVja3MpDQo+ID4g
wqAgDQo+ID4gLW1vZHBvc3RfcHJlcGFyZTogcHJlcGFyZQ0KPiA+ICttb2Rwb3N0X3ByZXBhcmU6
IHByZXBhcmUwDQo+IA0KPiBUaGlzIG9yZGVyaW5nIHdhcyBkb25lIGRlbGliZXJhdGVseSB0byBh
ZGRyZXNzIHRoZSBmb2xsb3dpbmcgU2FzaGlrbw0KPiByZXBvcnQsIHdoaWNoIHdlIGhhZCBraW5k
IG9mIGFncmVlZCB3YXMgYSBsb3cgcHJpb3JpdHkgaXNzdWUuDQo+IA0KPiDCoCBodHRwczovL2xv
cmUua2VybmVsLm9yZy9zYXNoaWtvLW91dGJveC0yMTEyMThAa2VybmVsLm9yZy8NCj4gDQo+IEJ1
dCBJIGFtIG5vdCBzdXJlIHRoaXMgcGF0Y2ggc2hvdWxkIGJlIHRha2VuIGdpdmVuIGl0IHdvcmtz
IGFyb3VuZA0KPiBpbXByb3BlciB1c2Ugb2YgS2J1aWxkIHRhcmdldHMgdG8gZ2VuZXJhdGUgYW4g
ZXh0ZXJuYWwgbW9kdWxlIGJ1aWxkDQo+IGRpcmVjdG9yeS4NCg0KSSBkaWRuJ3Qga25vdyB0aGUg
Y2hvaWNlIHdhcyBkZWxpYmVyYXRlLCB0aGFua3MgZm9yIHRoZSBleHBsYW5hdGlvbiENCldoaWxl
IGl0J3Mgc3RpbGwgcG9zc2libGUgdG8gcmV2ZXJ0IHRoZSBiYWNrd2FyZHMtY29tcGF0aWJsZSBi
ZWhhdmlvdXINCndoaWxlIGF2b2lkaW5nIHNwdXJpb3VzIHJlYnVpbGRzIGZsYWdnZWQgYnkgU2hh
c2hpa28sIHlvdSBhcmUgcmlnaHQNCnRoaXMgaXMgb25seSBhYm91dCBleHBsb2l0aW5nIHVuZG9j
dW1lbnRlZCBzaWRlLWVmZmVjdHMuDQoNCnB3LWJvdDogcmVqZWN0ZWQNCg0KPiA+IMKgwqAJJChR
KSQoTUFLRSkgJChidWlsZCk9c2NyaXB0cy9tb2QNCj4gPiDCoCANCj4gPiDCoCAjIEFsbCB0aGUg
cHJlcGFyaW5nLi4NCj4gPiAtcHJlcGFyZTogcHJlcGFyZTANCj4gPiArcHJlcGFyZTogcHJlcGFy
ZTAgJChpZiAkKHNpbmdsZS1idWlsZCksLG1vZHBvc3RfcHJlcGFyZSkNCj4gPiDCoCBpZmRlZiBD
T05GSUdfUlVTVA0KPiA+IMKgwqAJKyQoUSkkKENPTkZJR19TSEVMTCkgJChzcmN0cmVlKS9zY3Jp
cHRzL3J1c3RfaXNfYXZhaWxhYmxlLnNoDQo+ID4gwqDCoAkkKFEpJChNQUtFKSAkKGJ1aWxkKT1y
dXN0DQo+ID4gQEAgLTE3NTAsNyArMTc1MCw3IEBAIGVuZGlmDQo+ID4gwqAgbW9kdWxlczogbW9k
dWxlc19wcmVwYXJlDQo+ID4gwqAgDQo+ID4gwqAgIyBUYXJnZXQgdG8gcHJlcGFyZSBidWlsZGlu
ZyBleHRlcm5hbCBtb2R1bGVzDQo+ID4gLW1vZHVsZXNfcHJlcGFyZTogbW9kcG9zdF9wcmVwYXJl
DQo+ID4gK21vZHVsZXNfcHJlcGFyZTogcHJlcGFyZSBtb2Rwb3N0X3ByZXBhcmUNCj4gPiDCoMKg
CSQoUSkkKE1BS0UpICQoYnVpbGQpPXNjcmlwdHMgc2NyaXB0cy9tb2R1bGUubGRzDQo+ID4gwqAg
DQo+ID4gwqAgZW5kaWYgIyBDT05GSUdfTU9EVUxFUw0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvYWxsLzZiMjAxMTBhLmYwYjAxMWJiLjFlYmNjNC45NjBlQG14Lmdvb2dsZS5jb20vDQoN
Ci0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
