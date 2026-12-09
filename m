Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774919;
	b=Zp3BjIDoh3aymKAfPm7Jwg1jGxQzvytnUOI6V/UJ2HeeNX4TXOUQrTM0N5RnND4FBzga
	 Z5tU8jzou+m5vic6pf/ZGWXUduihASHGpTeNWRD+lh9JgffpMyj3/CG1ZaaDsImsk1wKM
	 dZM355aSXSrxyRUQBBoZD82oLTaRGSI1iZSdcxwObCa8BNLe66ZMi/pI7iG/5MQZJ2B7S
	 f9coe/RozvphzOOHNBsrunSt/j3f7TUmnGFs2VvFIHrvPevRSnoHulGyx8gRyv7TcZDUG
	 vYsPVKvtbyD+4+EPJkXw/RrdPQqW9f4A5cnUxXZGbB2kGv8bE2E4KX3/MZWQccjAM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774919;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=VSxk7fdBsnJKMiIz450ftFQ83JWOxNfZJsc0id+owEI=;
	b=qikHtMsdrevMrjqtLhfgZWuX0vTMdAJz3JU07hcEhiLZSN5ixt69VNIHRZ5XwwkfLkQf
	 3liMuWoqsrSlvXctGXMn9OKLzTEEy5Os+J7twiP8El3xodCXM7lWBNaVSAh+O4Yf6Wd3k
	 q/OLFrkUBN1cT4rQL/rsRT6gQDD+RyMopTGsKMfEroz8UAik+MFj0eL+7Xpv7vjt3ovHq
	 ag18pXsJ0YHdZpBEPFyPZU8SeiZqHgyHl5/4IPBSaxwQ+baJplm9UvPllILLb+GSk0yFr
	 oK3e0AuWc7BpwBlmQDjviNQaj0CI/HmkFfLNvyD6XtnXkBLRrI3MSr1fyCLg0saBuQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=TLI5WtoQ;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2D3606A33B
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 00:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=TLI5WtoQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796774917;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VSxk7fdBsnJKMiIz450ftFQ83JWOxNfZJsc0id+owEI=;
	b=TLI5WtoQNXhXJTCTEnm8oWFrHwm2Gdh1/2gFzxBxIG30vvTXrI4xhE8ydZfMhclYFZcK2E
	ye092jdcr2Rtu/5ocxQB4ext9/xcV0cboBkyzHSjrKXZbN+OZ7lYfZKmY86VFmuGc4/wYv
	X2V18dBssdjn3igGNWkz2HzD25/7taiHkBFehJ+hJ78Xh/DU0bjdh+qvIXAoBD7m0di8rQ
	fFruxWDxwg9eSmT5uVeefGeh4Aob9S7dEdX/nTy162UXGNfZ36wQ+2n7NTkkWrTzrMEhBZ
	hkpSaPhlwOKmSkFF9Gwenp+Y210RsK9PIgTsGyLdqv4W+YN74cSGzXESByz/OQ==
X-MC-Rep: binary re single
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012059.outbound.protection.outlook.com [40.107.209.59])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-133-9MLqnO_nPiqDSVca2GtcqQ-3; Wed,
 9 Dec 2026 00:08:35 +0000
X-MC-Unique: 9MLqnO_nPiqDSVca2GtcqQ-3
X-Mimecast-MFC-AGG-ID: 9MLqnO_nPiqDSVca2GtcqQ_1796774914
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by DS2PR84MB4069.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:2b9::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:08:30 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:08:30 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 3/3] MAINTAINERS: Update hp-bioscfg maintainers
Thread-Topic: [PATCH 3/3] MAINTAINERS: Update hp-bioscfg maintainers
Thread-Index: Ad2HcWj4QIpkUEK+TiGrxLi1SGJJ4w==
Date: Wed, 9 Dec 2026 00:08:30 +0000
Message-ID: <LV3PR84MB3477117709A9A484AF428E89F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|DS2PR84MB4069:EE_
x-ms-office365-filtering-correlation-id: d934914e-42db-43ce-e200-08df55888ebb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003
x-microsoft-antispam-message-info: C7TWLCvziJ7qLOArjGnQQcErPUmD7P1SHaPSWgz4znIyQGOW0c2NvLJiSWVtPSF43GH4MoPE7O51siZEZ2zFuaZScnn+RbbIG8Z1bVMBwV3SufZ2hwfmCpBX6OT3nBVFv9R3pTPa/3xxCkD0Mv+Knyjw0VbfgcP6E1uxdW/84Nhy/5rHisNFFJEUptZGrkZwQMsmvsl3vgB9Pa6ecuTJqkb8jFUnSQuAnClyd4I9fGW64u16VAJwF7xwAojadZd8hI0M3vZ8H84GS1rBLOGAwQ+pveZX0dpQt7xC09epBq80W3VLFJO4ABYKq01nk9pw0NBj6X/zUG67oixp8Y0ZWvzaz+lNTvKpWxzLPrlB6b5TtqTfVIuC6/+YckPahH7yyQV/OlyeaFal31VpxAKozxFmZ6gxks5TLy2rtUB+/pxGtgl6Kl+2jJvHYGwhkIg1F+9G32rD90ere/GP8d/kAQpdi/Uh35+UPYtuJzJBYW7jfIK0Q0H9oPw7HKe4CVYQ0j4eXsGsaeRC+wvnsRtN/gZQtgyjJVQQ63BDZl11wzgEhflx40HQhqox/L2cGHaKeB4+bCb2tHpxq3PcA2zNzO2MjxDIOmvSm8XMECACPB6hmJpg8OWOrPSdX5s2TKiKHEzKI52XSWbI0o+53XTsgZwj90ZHLAtgZzf9WvcJzit++YOVicVs61Gf3ivw+Z39NIi2lsjK/D7IX/e0DK6KCniMhJXvTBBapIbsbhxzuVw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?961GX9UiWecgtUIxyO69J77nnHXu52CsqwhwtCyYk05/fk7D+FioKDJf/kLH?=
 =?us-ascii?Q?DwQKZZ5CEOrkmU/5L5zudv/hMqSUOWUeP6JNyKrJH52vLZHLnDDPalDnwH5O?=
 =?us-ascii?Q?P8CPycqQQ8QESfzz0VEwyggumkwGekTZyBpjv4dEkLXy91HeNSqO+ETC/eV2?=
 =?us-ascii?Q?SjSZr924PFA9fDc6+xblbRmfOZkfzpKJti54+luEJZgj6PYr5JyYI71I3nII?=
 =?us-ascii?Q?nyQo8t1tgl7Z7N/CJYTbRfxaTouTyDoIYbUHepb+5pYPTRBMygisaeOzik7T?=
 =?us-ascii?Q?aNWGAdG8rta3a8/vhzxwKhlWkM12XPbr9vAkFXcUq4LZtQy5/71c/TFMwYRr?=
 =?us-ascii?Q?ZacjIAI89cJLNEw1ED0njU0ung8PvJOYAtqgEt8+5R7bhgEjt2/TdCBHJ5do?=
 =?us-ascii?Q?VrotMdnm2/dxAvZvuh7RmuDVKIYAVsU45WQrtXFvq8axcvYLs962bsxvXQHj?=
 =?us-ascii?Q?n85knoxof+JGFCyEcPMKNx1s5laFwUkNKaxlxlrjNYQCMKjvV0uTUV/G1BIk?=
 =?us-ascii?Q?iS3f1r/SOXGyYPoib71hPGNB7iJu5x34ls1E0asiSSrtb3BHgPylBOcgoFm1?=
 =?us-ascii?Q?WfEUV+WABUHuPQEWcv0WTu6+gc+kyGmqhULy8the2nkPscXnMRvsRz34iNF6?=
 =?us-ascii?Q?5f7NIkL32DKbvuIMXK8cV1nmjMKM0CUeeRN1jq6t+faAkHwzXDAV6/D70NZA?=
 =?us-ascii?Q?UmMOQeZuRcAn5Xr+RvWW7PRYdqlm+WX/vKnNnejsXgCrB+tALJfTRt4TnSAZ?=
 =?us-ascii?Q?I2fNRyCABLYhKWdDtVK9oSh/novN22pdaGq1SOwhsVL3waCp9JFwStwv7vje?=
 =?us-ascii?Q?LFSQJEDug3piQgH9YF7PxyN6SY1MptFHCa+vRKVPzZB/DFVDzTa1lK3kxn7F?=
 =?us-ascii?Q?UhgzEz5w8mrmgWrjTz2Nk3pP651Vjqwx2w5gDCGaSqoMtlkuO/Q3n+Ce4D/P?=
 =?us-ascii?Q?FC9bPfwpCN2mPM4htAbZDNhV9P9Q6sI2ghexQPcbSTien6DxKElSTN598UGj?=
 =?us-ascii?Q?wdc+3anI31+bpIm9XWQ7PBp6KFAhbo2LusLj3SDVk4xw0DB0me9OjrRAqT7v?=
 =?us-ascii?Q?YnXkPhbUFZl8VPpQ6t7ulJghZqt23omxAYCAJV3ps3GZrtAFGiutZweIcpWm?=
 =?us-ascii?Q?lw8Ax6XTTktcEHD2CVeIorTHqG6L98QFLxktxvDcW8fstI71cWO3ZNbwEU4c?=
 =?us-ascii?Q?EHOTgag30TnCh2ND/NmmHUDzpdyxk8j19enz/x8vvd3i2OlViQibD6vHqSu1?=
 =?us-ascii?Q?teUwstnnczkLRHpEOiDD8LMAeNz80KqMO5LIMc/tGUiDtV169Ib4BewggIPe?=
 =?us-ascii?Q?E2XEUMr0mzqn7Iwzwh73wQ4/SZU8m1t6ERslgzKQmIrAxYmnQQ4zACz9FzKx?=
 =?us-ascii?Q?Ig6WBVL0MLXVmsY7lJdBcq8XQHJiXQDYJ9y9N/pnfeAxtrbgL7iR9DiEBlMr?=
 =?us-ascii?Q?bPonzWhvmJLvxfC2NSHhlVGbt6nJ9i/5fUVbW4ZO1LXafu121adO86zKggEo?=
 =?us-ascii?Q?bgECw2hJtaY2zOFeWYIVwxaaLexnn4zPnLYfhVXtrZkEK0qZzlegJQ8D6FaE?=
 =?us-ascii?Q?ayrvPvnOJ37Y/86rpMGNOgsC2+woUiEiOQQOlaYpswqmgeE4lJq35FlupwNW?=
 =?us-ascii?Q?yUkb8iU8us737TiS5kZ0JkKcIKI2ENRT+0wSGyIip7pnebQ+USv3J7W57zuD?=
 =?us-ascii?Q?fXKjdviwTkJHw5CZDllSz9PYUW8MpVn4xv7AJt+Cm6m+Eovjz/q3X1RabPEo?=
 =?us-ascii?Q?c6hIoA9PPA=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: II2t4kW7Bxqzg7fqb3iDgI3p/Dhxu9eJrhyntwktxpLYStd8jvMH/B8EZnAh0Jl13ZLwN3jfIsJY1x6Yn/xBpb2glPsQsdZEcM+u307SyQbXRFjg38vb+QuiylmjAU0kL8Kh202SaGxk+aoxG0JekFG7q9WpkqqJkFESHjRDYzddc0oGjYLKUvrbnOiREDVC01on7VUSuHRJk3YZLXPSQDpj7F4mqrhdv6ZoCoEKQtOVlHqUp8yY2vKiYpFogyYU/ZDrTbGtPxVXIcQ7P9EKpHj4mNQeN9cx+PomtGWlON8UdjweRIAoU+UVNjFhmhF8u2s7MK+9LuOMog65A8Gy0Q==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d934914e-42db-43ce-e200-08df55888ebb
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 00:08:30.8247
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DVvY6QGkwApoptHDovaMEzl3Q6lS/uKm0hvs2xgFTxRPyjXtTlIa5Lp8Gt6O2cLndnpPT9O3CYmfxrKL6Yce+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR84MB4069
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Z0DjlVQhXNT2qrGiltNHCu0bIlIG1NpQy6rMUsMCeqQ_1796774914
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

From: Endrigo Pinheiro <endrigo.pinheiro@hp.com>

Jorge Lopez is no longer with HP. Endrigo Pinheiro and Filipe
Rodrigues take over maintenance of the HP BIOSCFG driver.

Signed-off-by: Endrigo Pinheiro <endrigo.pinheiro@hp.com>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba7650cb8..f881c32b4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12249,7 +12249,8 @@ F:=09Documentation/hwmon/honor-fmi.rst
 F:=09drivers/hwmon/honor-fmi.c
=20
 HP BIOSCFG DRIVER
-M:=09Jorge Lopez <jorge.lopez2@hp.com>
+M:=09Endrigo Pinheiro <endrigo.pinheiro@hp.com>
+M:=09Filipe Rodrigues <filipe.rodrigues@hp.com>
 L:=09platform-driver-x86@vger.kernel.org
 S:=09Maintained
 F:=09drivers/platform/x86/hp/hp-bioscfg/
