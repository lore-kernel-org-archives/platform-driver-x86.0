Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864075;
	b=03ZE1bY2oQyvIE39bMazpEQsMX/b7Vd8SScBgvbtfb+mye6pzNVjQi5poZJuD8yhm94G
	 GRyoqDNFaXz/AMdr0QFO98aaISHNVIVoxoMUnspXTUcqQmn3yzaD8iCcVXlq7fCxkkFcT
	 4s925UmZ+UuuZjwagOm7z1zs72JLPZ2F3nAh58ZXMzI8EOM4RVQimQa1xZ3s1Qk1dfbOi
	 5ABHR8dlMXydSo/6oTAMhcBMoMdnj+lfyuqfEqyeCr00Q5n0XdPffzq9IUbLFDNIqMdYM
	 EybiFx/NScQSePvqTW6QkE5E8Oy9OQWOJprI+dUZXZ4aFzYqZYQWnKKkhblv7y7XSJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864075;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=wprOl0iB/UACWM+UQfJN5dKAlqS+L5MwI3MuaCyoZJY=;
	b=koVJgX7e4Jkp2B88yp5cWpjQKY0+i8vvdI4BMQW35cEJW7RPRnRfRSKw9bnfgqCasBvW
	 /s/DNX/zsyn/vNyQRJyzt8rYdIcULbqDUE+90joIFds7AWjM5Y67U20a/lmbN5sM3AVhc
	 zot8bT9vO3KbLmW+FLVGY3Vin3Md6d/8VyTGSYCkL58sK2PsZW4acw5jtYe8xiyfznRGt
	 PnYdYfw3XjBzUEEZTAkq07+3gacl3Xyf1LjKKCazCf0eGC1fVjcsI0EzGVw0fCtsL9ix9
	 G4lh3wI7S66BGM3kxe2bgwhAnTYeeALL41576+y1ckrlAIo0yKzpZiE7YUXaHK+f+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=LUDK2Ysb;
	arc=none smtp.remote-ip=170.10.133.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.133.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C14606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 00:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=LUDK2Ysb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796864072;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wprOl0iB/UACWM+UQfJN5dKAlqS+L5MwI3MuaCyoZJY=;
	b=LUDK2YsbWW4BPWW6++lEfO0n5saHIPQI/SglV8r4DvHw21gH4DicKxKUAcFUGNSkJh4+sA
	2CwzaTTJQ33lhuxwOuUAw9+UZ9qv1PUW9KF8e0zFVgnABrVoQdEFw+nwShEChvDpjeZrRf
	IBSqtCHaUV3cenWO63X1PCo1+n3cYlE8ZsYL6YwnJ1i7NAbMWDJFrt8dD79uYbjxb+a7xU
	m6jw9cwluVPrDBWTF/vTJ+P9yn5YL90eFe54VmadIwhK+K+Xfb7jWjTzpmdepn9utvOav4
	ydMh7j5m3OlJo3RxzdnsB1TFVIqmdkJuYCghDuwMGzbE2WkcKf2e/gagA7pGtw==
X-MC-Rep: binary re single
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010031.outbound.protection.outlook.com
 [40.93.198.31]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-252-0wzuDKYzOFupIE-lUxZwOw-1; Thu, 10 Dec 2026 00:54:30 +0000
X-MC-Unique: 0wzuDKYzOFupIE-lUxZwOw-1
X-Mimecast-MFC-AGG-ID: 0wzuDKYzOFupIE-lUxZwOw_1796864068
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by CH3PR84MB3521.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1ce::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:54:25 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:54:25 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Pinheiro, Endrigo"
	<endrigo.pinheiro@hp.com>, "prasanth.ksr@dell.com" <prasanth.ksr@dell.com>,
	"mpearson-lenovo@squebb.ca" <mpearson-lenovo@squebb.ca>,
	"Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>
Subject: [PATCH v2 0/3] platform/x86: hp-bioscfg: Long string values and EpSC
 evidence
Thread-Topic: [PATCH v2 0/3] platform/x86: hp-bioscfg: Long string values and
 EpSC evidence
Thread-Index: AQHdiEEAMtw8QvMUgEOiDXgZHqH9wA==
Date: Thu, 10 Dec 2026 00:54:25 +0000
Message-ID: <LV3PR84MB347732F448204FCCF19ADA13F1542@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
References: <LV3PR84MB347704C89E80AE1561C3DEE7F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
 <3288d6bc-0177-8e04-db5a-2541afe87fa3@linux.intel.com>
In-Reply-To: <3288d6bc-0177-8e04-db5a-2541afe87fa3@linux.intel.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|CH3PR84MB3521:EE_
x-ms-office365-filtering-correlation-id: 6257e2e6-767c-4664-59c6-08df565822f2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|56012099006|4143699003|6133799003|18002099003|22082099003|10067099003|261028144727099003|261026135527099003|261026130827099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261009223027099003|261022113327099003|261022075727099003|261021121427099003|261021130227099003|261102123227099003|261021123027099003|261021135927099003|261021133027099003|38070700021
x-microsoft-antispam-message-info: HaoPzjM3dnLAByfyWtITCBceNwi5iiWDDp5+wnpNh7s7vVl6BWkyUwMaoAhGeIZNW2jfpEg/YkiNB8cA4fKBtRWIwv7GLdIPjmEuw7tJcSjMf2v4WjnITaiLwseUn6cHJoofQFBEPFp1RhAI1llZkHugu7wW45XdCfvTzifhbDYZy151iFU3Vb+7RDOjYUq1rO9vGy98kxnHcAB4ER964OoQJnr5DspcPJtnBZ5KQp/ug/6y2NDDmmPDxkc2iC8E+wLJ7KjlBqeSV5vujquBI3uJOswZM/dm+Q3eiWESVM6tisbvQgclCeoGPy2pLxczMvdpIfSGbumQgTSHQ5cxdPrmSOBDh7v8+tO5vtXbXL8CCfsQeIw0IffMBbjSCZIYi9heigrAZvOtJsX2jCgM0SsbcKTAkZfXQ0TKTlfax1tnWLAyNXbjxzsbGPu5ZYRDZnByxCjY+qp7mzlpmZ9WZ2iOvJ0tTb/9yKo5olWqGCd8xRAl/KAreGQT/5V/BXvi8sW3ftaQ8KPnVYHhQrPQaXiZdEUtivXaNEKVED5XmrJG8s91lslUW5tFyh+0RKKBXzrLvmgqol2STkHMb8L0PKkCDpBZRxX6X+LDwOWGsQ3Vye1LiLKclKRmmLJ3JVkLy/frJzmMxGcPQIs7oDKEcAe7nEy+A7ao/bvIavvR5Hk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261009223027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021130227099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021133027099003)(38070700021);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?IRwFpPXkW7bXFZWz3hFBxisBbZSq47E5JC647x5aL63TIXf//eX0Q2tHu4Gz?=
 =?us-ascii?Q?R0cym5ZYkeKyDNBP8inLzZPbYCUqi8nFJNvAG42pyYuy5bEFGfSFstP4Psdh?=
 =?us-ascii?Q?7NX8oGoHETfm+tzDLOZFGrebPFe0gLllurtmfluD7zwa3PCVm6Kg+SvX9gtc?=
 =?us-ascii?Q?HuWBIq85854AkCTnNyPcI/jy8oX+NyvSssfNBHxRH3X0ovyYCFFNNkO5Skpz?=
 =?us-ascii?Q?I0whhyaJTbdwMbdZff5/5rE0NOq4hCbvvQszA2OX+wpMtGzlgLH3kwZbl97D?=
 =?us-ascii?Q?a864FCKocE6F70QN/yGONshC54g/3tbzqPKCtRhij9gTsqyw0xaJLxQAji+M?=
 =?us-ascii?Q?aw35xo8L3ViADgdnj0IO4U06SmGQHNKCyr/sV0hULhiFWP6wyyVHkm75nZLh?=
 =?us-ascii?Q?KuQ1mda/KtXQEQkoZApAZZjabXVValtVYGOYrJ8zHe8qdrHRacoqbMkt618U?=
 =?us-ascii?Q?0rX1iAQNsJanA17V+aqfQcS+eSVWmK1KWuiMx5OZS6b2yI5P8WfQ17JpyPDQ?=
 =?us-ascii?Q?/YVGw34u/E7LH2ojyAuXai7qEgI/yO755RNWtVYRkDQV9bf7cjEpSgoZMBEV?=
 =?us-ascii?Q?2AW57Iq/h4TKjPJSMeR7HBqqdnZ+KqP+2Olt+KGxyVDPbSjuEoCigBBzRE20?=
 =?us-ascii?Q?G/4s8sn7vOl60jZ7piwj7jIu+8ove4/392GV7JxJBnjFXD2gHt9fP2ywVjEQ?=
 =?us-ascii?Q?4Z2IB3ewarJPm1scuviY8ZHh6scaiysRa0t4MCLb0qMeGheQnb1MyJDsiqcL?=
 =?us-ascii?Q?Z91Os8WtKz3o9J+3FnqhcQ+ETy4W1tJPMTvbiPU3Gk4RMg497ZJv5+OdsPfw?=
 =?us-ascii?Q?Wwq2UlCcfxX2SAtIZ372k8ZfmCLkbW7veUOyvkvOj1IPqTbwai0fkKwWb29x?=
 =?us-ascii?Q?M1dZs1NSpurg6V5tEWBW/M3PjE8eZaC8DBCSLydAHBRlPRus91Dg/feL2XU1?=
 =?us-ascii?Q?BV+uAKmgHI/ZvOor7fUrwczFx/9Mr239N56VyyavwFnjXeyb+pGxsBBFRcRv?=
 =?us-ascii?Q?9XqATtVp4ltZ2l+SIScMN9fk43rfnTIxlO3A5sDlpXNgoNHrA45kevEdayDo?=
 =?us-ascii?Q?DEtvHy/og4leA2uOnhX5+oF88c7C78ovXHIe80gPihyUkXajbPnXz/9dTzL+?=
 =?us-ascii?Q?XjtlpTdnYqafAcx6cO41xjpH6Pe54haX8/deXSy4xnsfPVhQkD/pELULus1f?=
 =?us-ascii?Q?8278S6LCQtXj3xYYs1lMAHD2xA5hs13C/xfJLzVteeMJRIjs8zGWVQ+CnppM?=
 =?us-ascii?Q?ppoRg+uVT6cArUePc/mLlCmYeImIXBfLwizwLo8HCkr3sW5qcdkKB+Rcjg3H?=
 =?us-ascii?Q?EUqe0tJ2jqDHuLLNTQuljhl4DliuX0hBfA/540RsJva4eWVcKn/WqTGMZdvc?=
 =?us-ascii?Q?AeZ18exaF9lg4xpNaPE1vkrC8LDVTie1ACc2JAjbDbx7h4riz7f3afeXCMVq?=
 =?us-ascii?Q?QrNiqL/84feksCYJMtGkVPAj8Eap201NfiBDAMr7Uf7tE7AI9eNyH7nVoU0z?=
 =?us-ascii?Q?vAl+LyAaAGKZEfYsWvxe3q5rbG6f9kWgOC946aqGor3Jgs/VLtgwOTFiNk4V?=
 =?us-ascii?Q?ywZnWxOzb2A42UzD0eiT/9aHRSFB7mVnb+fECLMws5YhKSgb7rGbjjvtEotw?=
 =?us-ascii?Q?bCg/J9OIoH47m2mfqvWHliEjek+4s38LjtHj2/Og3eyd6OSr4xoaV2h8ienN?=
 =?us-ascii?Q?KiF6i5XyFdkowKs1oqjUB6yDrtYSBkdhOJqFZUuqg1XnfvwBtV2NOJiOYHWw?=
 =?us-ascii?Q?p1eALAaTXw=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JxhCuPmJq0P7b2wv7douSCTj63GC9LJcJ3ZCcwYkPt2TcPGgQCApor6FVEOy3nvX5aQQ6Iim1e2BYP8Kzx8TGA4ceaUZ96jPa7oYycz2V8SNO2ID1PkFmNz1OsuLy9zP816VE1ygJdjMm431mba5P6L+s3Dw6pWCve7UYGX0KTZDnUBe8qCvjnyiEx1Cd6woHYXPbTCr5zoRf7PwQ7Ax6ANW4BDde58fKXc8jytCVz+dj185fRCANVpawixyOoJykC9TV2I6LTzE3I7xcD11HvyJpxYGmHRcQoXnk0bA2So3zRBXY5n8uZ7zIHBMkJcpappov6VR2XqznfMuX1Z28Q==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6257e2e6-767c-4664-59c6-08df565822f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:54:25.2951
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dF2YvXHPrggPBfyvXonViVxE35KvbOKQHIVb3spuKwTM0hhuvJYBtPJ7rBRS88q47KT8YJq0FJSwdwpW6hKKYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR84MB3521
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: P5W36D2hGaEYelBIKLU2Jf_-KVS5T2Aw01TyvgfBFFg_1796864068
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Hi,

This is v2 of the series. It addresses Ilpo's review of patch 2. Patches
1 and 3 are unchanged.

String attributes are limited to 511 characters (MAX_BUFF_SIZE 512), so
the "HP EpSC Device ID Certificate" setting (825 bytes) is truncated and
cannot be parsed. The EpSC bootlog evidence (BIOS WMI query 0x20018 with
a 32-byte nonce) has no Linux interface, although Windows reaches it
through WMI. The evidence format is described in the HP document at
https://h20195.www2.hp.com/v2/GetDocument.aspx?docname=3D4AA8-5831ENW

Patch 1 stores string values up to 4096 bytes. Patch 2 adds a root-only
epsc_evidence binary attribute: write a 32-byte nonce, then read back the
645-byte evidence structure. Patch 3 updates the MAINTAINERS entry for
the HP BIOSCFG driver.

Tested on an HP ZBook Ultra G1a.

Changes in v2:
- Patch 2: include the headers the file uses, use SZ_1K, move the static
  state into a private struct with a documented lock, and use
  guard(mutex) and __free(kfree) with early error returns.
- Patches 1 and 3: no changes.

Endrigo Pinheiro (2):
  platform/x86: hp-bioscfg: Add EpSC bootlog evidence interface
  MAINTAINERS: Update hp-bioscfg maintainers

Filipe Rodrigues (1):
  platform/x86: hp-bioscfg: Don't truncate string values at 511
    characters

 .../testing/sysfs-class-firmware-attributes   |  15 +++
 MAINTAINERS                                   |   3 +-
 drivers/platform/x86/hp/hp-bioscfg/Makefile   |   1 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  13 ++-
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   9 +-
 .../x86/hp/hp-bioscfg/epsc-evidence.c         | 103 ++++++++++++++++++
 6 files changed, 139 insertions(+), 5 deletions(-)
 create mode 100644 drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c

