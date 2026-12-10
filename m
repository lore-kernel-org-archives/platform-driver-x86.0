Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864089;
	b=ROkYyYP7O8YO0j6CeHHb9QUUMWo628PSEwIXiWzBGGWZOLYn4wA0KDTAzyE3mhCgWgyD
	 twkejZjn1vDibNczeIcNVSQPFkgfW1WoKOQiP5HtCf8DkSV5XLdIeMQ7PEswQyrBULj7z
	 o4IJxxSBPWLV45qyciGNRr96SaJ42YPbkkYh5s4IkqDiIUFxiVrWLnzbmGAzclP/j8J7o
	 0eXrhAJhBeZBoNDsuGNgDr2y9z316ESCbed10BL3ry58TkK/YU7Zl+tAcA7OX5hbUzGeg
	 WjePp/+AtiaKlxKUMwg55WBKAN2UIUQ20vjde4+MeaNyJQv4fqgRQOleVw3rw3v/tcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864089;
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
	b=y46sv1QM82iClKoy0Db1/ftXQAWCfctmoSsEqTsWolWJ/xtAPHvTEoZIsu7uqPNOWEcC
	 nBUDapONbUdAKeedhHCWQP4ZsMPF4uN/+hee4Kr+oswWZD/5bK1pOJ9V+dxKg1i5/UfnO
	 RNOffueAfgCWDmVeD9eyktILF4nMCDjadRBsp8F20n7SU7HgA73mMQ3CROVQ0TatXLRZ+
	 CUO9WADG/nd9WHga5g2KpiK0jZC9593Bwl0Hart2iMPu03l9uH+Z9+xCqyUvKVgKzoegu
	 eeDGDsl9vECP6wvZFDcJt47njjdrfyTdblQJGsofIwii3K/ZUN52HOi/BXiWUIIPhbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=DYZ81b3H;
	arc=none smtp.remote-ip=170.10.133.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.133.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC22606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 00:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=DYZ81b3H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796864088;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VSxk7fdBsnJKMiIz450ftFQ83JWOxNfZJsc0id+owEI=;
	b=DYZ81b3Hy89PESqXa3pyu8j398DGvcBRbU6ETsFXunH/PkuuY9TB5eQpj4G+2ucvUpXee7
	NhRsHFG5pVdpYJy983Sqfd4ZD5ZXGY4H5nAHRYfC2/g585hNIt9DM7jxY/K7FswT98L1Bd
	+gEGhTdmQtBINcO9AHKnzSTJI3zVLCK08DVqp5dplw6OiGWib37c1d1pQphYizMsIZPZwh
	mIqtxVMhXdY8/UgVZbhOxrPHz8MgJC0hO7ESrbJRGCNO/Tv6xys4nFcvqYwQRzxEGW55cH
	tctr1FpYBoq/6R3o3YgixtSbYC9L8yCU2apbWK+wuvwqR0XJGztKWsSmng7Wsw==
X-MC-Rep: binary re single
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010065.outbound.protection.outlook.com [52.101.56.65])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-486-XB8sBYJBM6yI4K3IRqgSZA-1; Thu,
 10 Dec 2026 00:54:45 +0000
X-MC-Unique: XB8sBYJBM6yI4K3IRqgSZA-1
X-Mimecast-MFC-AGG-ID: XB8sBYJBM6yI4K3IRqgSZA_1796864083
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by CH3PR84MB3521.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1ce::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:54:41 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:54:41 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
Subject: [PATCH v2 3/3] MAINTAINERS: Update hp-bioscfg maintainers
Thread-Topic: [PATCH v2 3/3] MAINTAINERS: Update hp-bioscfg maintainers
Thread-Index: Ad2IQQl+Wln5YVnASqyyfTvlYUqPqQ==
Date: Thu, 10 Dec 2026 00:54:41 +0000
Message-ID: <LV3PR84MB34777874C82F583099F9135EF1542@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|CH3PR84MB3521:EE_
x-ms-office365-filtering-correlation-id: 47d8c6c9-2b2e-4570-168b-08df56582cc4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|56012099006|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|38070700021
x-microsoft-antispam-message-info: zZ2KM0EUpJChtgPH0GIXgudyKoNenXctsNrIe6izAtk+iSQITzZdWrbIII6bHsHclaDNxSSI9QvTTURvVYYQ3Nd2W+FDYwraxtzMKUEpjR+GZdtVAXpNfvyeRpQ2H39C52jJrDACYyn+cqe2YLU2Wi1NFdDOGsFDR4O3sJiwgasaLiZnxXYlRw4PibdeIVed2hsmPdaivOZ9/2uevDcduoL6QIyGKMqVmcOGeIgq6z820DGSgrtypUSAEVNFGYaXJRy8E2nRCZJ1dN1GBmbmvY0TdAy5CEWPpNdBhCWnxdl9zMXxOkayBcgJweCuMy12LsVtRt1pmriNppDkvsgI2IA5wLzvBJYvWBQ9ynCiXNlyoJ2yN1lIEhw+pwZekfh5ohmFxpHXfNRKpYAAGR6o6CEu4N3zw7Iy5d+oIRhgDSNxc6IuR0X0M+MLLF1FEpSExVO+Kz/ZH9J1n0uGNC7+dzHWfNrEUgHq3Gcl6QogZgwM6q+W9kQRoBPDiWiccUYhpV130vu+GjrXXK/2CicfE8wC6WF0uMJuD/WGcKoO+1LrXktnYRe1ALK0tRfufvTpJ5YnyrKK3RGwr4A4GB3H79Kw0ES6pQ6YjHbfWscM7M8Ni2mMK+7nuKYJzDJWb4GhND+UV7FWmPlFw/cYofG4uSV2cFj+NK7HlcR+tJlbFsdjzrJHpCiOWWig4aCeLiC/giDqWcpLY51Ts04j9KpegBbJWrbIFvfgY9xMjPiIjww=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(56012099006)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4/zY/gbJ6XiW6SbwUHPtXfjpyL+1HX6wSxfu7XilSGPVh9ptFSAQBYOvKsN3?=
 =?us-ascii?Q?5KzApOaUTCK9wQ6L4jd7fIatoX122z1HXQnI+5paQq64MDUzgySS4ZttbWiF?=
 =?us-ascii?Q?PyE2miDBR3w3AHP3rTH80+l/YsjNFpeqVYTlaRt5Ly1Xb+yiPYAy05F4tcDq?=
 =?us-ascii?Q?aUqJWavsU05olHm9AXaezPaqypvnHaf79b6QyJw/9iuZNa6Kt5G8Iibcfu9R?=
 =?us-ascii?Q?/Q8hEMCGsg4Oee//+1O3lGsyvs3i6YxiTrss0D3nmJGfXzK22qb8apyxpDyg?=
 =?us-ascii?Q?/wvjbVQWGWl/sfiQbuIafJW3ixkdUfUwYiYSgID0MX877fzBAoieTlIjqc4f?=
 =?us-ascii?Q?mgzS998Gq8Egq9u89vY5UEKp5x1QEG2DcM/LX2I0t3sa2vm1AJm+whKDHlPs?=
 =?us-ascii?Q?6aLEW8nRUhxmbGr2f3XqBpHVaC246pD7K8yfd0QVF4WETI+7+DfStHxh5Qrc?=
 =?us-ascii?Q?7KQv8Udp1iHw5+cQ5GnE/0/NdlasSu9g4uX3kb6SQ3xTBQAPR55M0ekRkhgq?=
 =?us-ascii?Q?wR3xjAiHkVjgjXIHQqQNsKKyBbeHOEVCc3PVeLHW1TJkvi6eeUh8VFqKetOZ?=
 =?us-ascii?Q?lz9Fi44zt8S7gaQS5CIxkLTzJP3fIUFLkt9o7k4mmv9uW6nJ6ZSY9wnW1a6F?=
 =?us-ascii?Q?fQwmxZ9c0ySI+90+n1iVHyEbPHDCHqcerbH7bWsO3lGPSuNsAiF3EuAd/egf?=
 =?us-ascii?Q?jic7CoIDWrkwMI8ldrMRPcXwABgeW9Td6DYA0HnSQG0nAYVhMJKH4qt++TIw?=
 =?us-ascii?Q?/2/ebHFSm4JnCRh7OPUrXe47ErB7Q+WOBJOiraser1w2wdYdnk8iP8twYVPM?=
 =?us-ascii?Q?N6SHXpN7Lon5sMC954T7X0AwAsrtCRW9QsandkzjbXVFHwYQJj5fu9cU5d/0?=
 =?us-ascii?Q?9rIDvUURuRnLgVc97WEy28sLYUZkPkccsq2giTbPEHnbIzXb2yXgFbLxMUb0?=
 =?us-ascii?Q?RRTNVR0Ad87SAUN3JEyC+0mq1XMWJnUllhZn2EZUynjlb0M/9eVoI+yQY7Uh?=
 =?us-ascii?Q?lsN49c9TcdeymRBmLWqNM31FJRV7VRYxIZUBoz93frIOlDPfyC6qzwGjkfyf?=
 =?us-ascii?Q?KcoaXQl/JA72ZiZ+isvBf6614qckBu8m4frBYIvCGY+Bp6tsgqFsjNO4HlCC?=
 =?us-ascii?Q?qalDkDV3wUapNBV2tVLKBZcWLLVyNNVTgxYxqEckH6+HVl7O+fTjpw2GTVku?=
 =?us-ascii?Q?URn43Q1bLeJed1dCki8DKWZiY4MFZ9pXGKp7vgfltZT8XfV1tWCvpJsU/qCS?=
 =?us-ascii?Q?RpthT7Jio39+N6sNlaXbtFNH9nBcbnMWGYr2auDy9RM7RR2YG2b/LT0PN1Y5?=
 =?us-ascii?Q?RuRQY7f1OV96NkmcneS7Nw1QMrcDsOgorURIpGdWR8Lota10P0PZ8T+HcE6w?=
 =?us-ascii?Q?OWSKAHwrEtONSJOBATYNvfAGtx1v+yV2hQK+9jjW/ZtRg3VGvwdxlMm13PF6?=
 =?us-ascii?Q?mtmNPVL+zyNBr+8tOCBsSbSQlRVjK766/krN8HaLrVvqYkh+KCjuSpwtUzdC?=
 =?us-ascii?Q?yPGWlIh8o7NV9FtPTTfy3bJHqqm8Rlzn/JmF1sktEfRzRLsHM0VoP1CmxNDG?=
 =?us-ascii?Q?f3ThOh9OrZTS5BRl5t+PmI+HNtVc6E/6yBI6Iti0pZQR4iZmH3zokXRxI4U4?=
 =?us-ascii?Q?eVx1WBPJS9d8wNA8Gsu95cF0TlELzfg5CjZaIBqHq+pp6lZqDFJGY6yMYVyu?=
 =?us-ascii?Q?FQawAZLI9UubeJcRWCMWPRGSZe3/X3yUd0qZlOGMg54bB/6VQexhla+yIcLw?=
 =?us-ascii?Q?bXpcS5CAtg=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PMe5oYOwbV6sb37K/7QQY1qqTLrdkfYoU/2mLI3V3VmijkyKxZaOYIkePWRoBRHfbxwZl2Wcnv2TsoVADHTme/z3o+MnSzlX7QMsZSb+Xut5PHoON13rtdDlh/ptSmP895m2OkkKSWTbYTgjKDGMgLVGJf90WjU8ApyMMj9Jq8JWx+Zc9ijRauXxhzP+7Tj/vxyhgdWR65XZgXfT7YQOwHyU4oArP88KKsfgbB+QKeJeBEQyrVhXO5cB+uqbKtJR7OgFZD1kYqYZqY2yxrNcn7zYxG3P6MCjHMsKTzjlUidbkgxxD0IGgMsqYNDhXSEaN+4Kt4TTqmDd7p9nPqS5fA==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 47d8c6c9-2b2e-4570-168b-08df56582cc4
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:54:41.7653
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kvFVsUFVGXGdFWKMBPsbgS5JopOTjpf8BSG0nTw0laSvrtTU60zdvF5+w6D0y8yjBWqlroI+3bQ37VqkDANgqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR84MB3521
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2-WZfDaGs1Aq9MVukZFEUlp8b-7Hv-uJ01QqG0KlzWQ_1796864083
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
