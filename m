Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864083;
	b=sxbujixMideWcnEvc56fByn6/vsG1n2zxlVStP6HmgYv10E7eAPMQMDAuBpFnfbekdoW
	 08F3AzVeqqiYoJK0YBhBerhq8enCSwRz32nmqhdY6/zDKO2gZ9iejDJb8uPkBZYZ3Sr1K
	 nvnJmc0zT5MiU3nel+jTYHeP8ZYqxZZs0Br0GNvr7Io6StgvjPq7Hl3TjODclGvQz/cjR
	 3DpdUZMrONtgvdh66Gvxo4bACSY6G2Va1F/5AtGGScY+VtHjiGjOMOcCmVQELiZJFqPWQ
	 iCz+0s8aBtTudWwFwl8K7h6lOjdSLyS0bagdpIlESrM0MUeCUUs/Cyv3PiUnqvjwlwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864083;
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
	bh=MKQIusd1YYjv2YVkV99p/s22kpUftL+WtzNDIqJTBv0=;
	b=s9NC7Wd28UUEqKlEk6YKAb4UDkeSVPhYKh/JpYJPMylaOSsuMTPJOt6XAOVKSIhmjCDd
	 nxzqCLqkm+pMaTGkjeUGQ0sX5V/sSG1zHfmL8PG55YfRxn9iQb3kWrPxUAbBN3WbYsFk/
	 qN3N2kUM2r2mb1B2RdgiTSIkYvgxGRFgJaoyCIWcLU4CuCNxvbdZwIpXwikuxVC7gkF9e
	 0J5TXteytRIsj4aR934DrfezPKlAEXy4pBmyHsVn9zF5jjfRUpwi/MNamtKIfpi6jn1lK
	 RJ9DIrMI4AicHCFmtSXF+5HCcdLQG8xeCJWXdBDflDTStIS6ydozZ9LJk75/0Oj5X5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=GSYerEHa;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA1E606A323
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 00:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA1E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=GSYerEHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796864081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MKQIusd1YYjv2YVkV99p/s22kpUftL+WtzNDIqJTBv0=;
	b=GSYerEHauHHSPUrxuc9+0xbopbqCqqLKmc5hoJ60i3AqB1136vCf0btkzXCFD6Am75CAfb
	QLMsxqajPK6DvU1EXLe6CBtN/l5klfDGnqwmujayBnuQBYCeBl17RusSlIA+Hao8gINXPD
	EqF8Um+dpcxQMG3mbiyRC4qEpunDbaqfRtlMAp5JKBAFSbIvM60KSMwdmRFmWTokC/cdxY
	8tDDBfciZCJ5Gj8ONNeQITrPvzREfKI7C1hgPtgloNeCFnjqB16TGVsLil6qCA6BcRCvWG
	J7iu9LQeOOXe58wSDFt2ttJjf1NiSPrgDx5dcCnwSh2M/jQ2E58tNWT5nz6GEw==
X-MC-Rep: binary re single
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-103-5ldEj-qiPI2LCMzUNFCF3Q-1; Thu,
 10 Dec 2026 00:54:38 +0000
X-MC-Unique: 5ldEj-qiPI2LCMzUNFCF3Q-1
X-Mimecast-MFC-AGG-ID: 5ldEj-qiPI2LCMzUNFCF3Q_1796864078
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by CH3PR84MB3521.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1ce::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:54:36 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 00:54:36 +0000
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
Subject: [PATCH v2 2/3] platform/x86: hp-bioscfg: Add EpSC bootlog evidence
 interface
Thread-Topic: [PATCH v2 2/3] platform/x86: hp-bioscfg: Add EpSC bootlog
 evidence interface
Thread-Index: Ad2IQQYDajphxF1ATM+0TnZKmrNnEQ==
Date: Thu, 10 Dec 2026 00:54:36 +0000
Message-ID: <LV3PR84MB3477B298D28ADE63A07025A6F1542@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|CH3PR84MB3521:EE_
x-ms-office365-filtering-correlation-id: 2da54929-7a28-49d7-5409-08df56582970
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|5023799004|56012099006|6133799003|18002099003|10067099003|261028144727099003|261026135527099003|261026130827099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261009223027099003|261022113327099003|261022075727099003|261021121427099003|261021130227099003|261102123227099003|261021123027099003|261021135927099003|261021133027099003|38070700021
x-microsoft-antispam-message-info: Grvw4MB9C6xqa00EAhdgoOKK09zWVlKpC0y/RViGFd8G2DROb9N05ICJ0Ee+VybNS/5cuF0hLmHSVA1c+nSwNhnuF/Wd/KC+o4Jv7GhvD8Ol5qiQIGA2nh/rqkC8qcgE1PLFk5GdZbI19STZbgSNHpnpiPJDabneQs+qA2WqUafPV24bpvI02+UB/crvE1bZEZ7SCEJWGesMu/gTBMvyiALm9bROgH69aHJaibD+QOOW6P727tIoTFUtrpZV8AaaBqJy0okOVVJF190Oroo2GVa0WrK58tQOlGYNUhrJ4pmX5ReE3nLY1oSARItowFUPETGPdy01/xMmq5gDuyFDEGvsOPmyFs/wuaFuBCKLzbzFwRe3/bW7ehXkhfagDTYnWHBPRhg0DlBs9GmehIq79wdWNVvKMIpxSRdNg4AWFmNT961XLqXpWb5k3Jp1hbeLqWFVTgfb7fafPVgW2Sj6UthjpF2EKeRHAlvFzsv2bRZyzcNCWlek5Uhm7/IaL6rBcoJsJMXv4P7rOMDr1lpHGR/e6W5WO0AKzEBphjTgbRJzIQOAJnu1WgiSMYFShPC+yENxgg6iJaSmiC2QjudPl89wDAJeRJtHuqo8CuywwiRS+n9qlBGqn3oq2tgAeKy7MOeXx9IUkYiRUqf7kNWEQOAJHHeUYvi0HG9wt09h5DQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(5023799004)(56012099006)(6133799003)(18002099003)(10067099003)(261028144727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261009223027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021130227099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021133027099003)(38070700021);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Qsi9cJcFuH5XUX7JZDgAwa1HZRyts2TS0fMDuMLDUQGq+ExAZ/molekan/cS?=
 =?us-ascii?Q?tTkYzIhhG+CsT/u/Y+6CNgm/iSVVIQvyIun+LYcKCR0cA+CJMC2MRNov9o0N?=
 =?us-ascii?Q?WPscItFUhYl+TKQF/n5lTlHUQ1AlkU26+BkP8Y+OPLTQLWhiXGRJb36pPnVs?=
 =?us-ascii?Q?1WuWrfWIMLGFJC90xoHjkgZntQMX/VwSiQLRj+FSBD0/zThASR3sTNhQJ4c4?=
 =?us-ascii?Q?ACSQDExZvcFp0aq9ZXflq3KszS3lBlxu6aEUVCf1Q3tm6Zb5F5Zd4kvunmuo?=
 =?us-ascii?Q?DOPE7e6lPb7p22jOt/dkLoEwEXbV3h7w6Zi78gt11bDLRvGyIZNqRXHcGriz?=
 =?us-ascii?Q?BIQv3RAXBGhlf++M72HXJZzXfYbOBM6HQhsxgAuDA8jSsftaE3MwySi2Acy3?=
 =?us-ascii?Q?E8hpbzPXufUwT4F2JxH3LDuabr7eVESc6TUhSCN4JIbF/jIUSKJ2M5Wc5VjX?=
 =?us-ascii?Q?cVTwYQeQp1VwaNCua5E+QFHONx5g4sV3ZKYW3TGRZ07dJ1niDkyYM1yWc/rN?=
 =?us-ascii?Q?hUB6XBHh85m+aF5jF3krJ7daR7oajS+T66RrF8BL4b9tt9oyVYwnE6pNBozm?=
 =?us-ascii?Q?V/e4vH0UmHh9PJgxX1nYzTuG/Fqg7Xfe5gq1bstz7jwzKmbXy1r8FIRXKaRF?=
 =?us-ascii?Q?CXouiHhmvQGzOM9xf4Lb+p/vilKVguaydIxQo4roG7mKG8FHsFmStcSDMZcA?=
 =?us-ascii?Q?OG99M7SVUTnMfwRHKbDNlA7LmuIhxu5zJoqIsjul9X05PODff7TNt4Oj6QBU?=
 =?us-ascii?Q?hq0zYpD18teJMAcKpWOL1x+zKAxg5F5/xA7DWpYrfZeZLynTg/z99jDFrX6a?=
 =?us-ascii?Q?AAQ41u7KlV0iGiPqJHwizMRk6FBhbCLQZYB0l6Gi/u2/4Romj5wcW2vCSKPd?=
 =?us-ascii?Q?8c77T6JffSIb4bT9smIYXndw4+GJICnrrRYonzcItyb+fBVK2InxoqupNgA+?=
 =?us-ascii?Q?wBaSknyvZMmW2COc0PWYDd/z1kGasLzHFO9j2yifbgmbp+9LlOTvWKxVBIN9?=
 =?us-ascii?Q?0GB9O2nqvGpFzFywQakoVoG28d+Mjm+whWWFG+07sBZMicMBDFG3bVCjluC+?=
 =?us-ascii?Q?9BzmGtbggIKo9YN4oBpeYcMTDRcpV7FVVBfWp4TwMbCDtvvHd5sKQFo6u8TO?=
 =?us-ascii?Q?dP+n+YHE/+DDhuiqsz5n9sF43BZcOtUeS7anX/ZYWLA8Q8cR+Tz0v9ep7GxH?=
 =?us-ascii?Q?lVVpf902YOnoDF/tkcvAsVTqQgBoBpHbhu+i6o6EEc6rI47S7qdL16wIcxSK?=
 =?us-ascii?Q?GNi9Jr4HVfTfnd8hQwwBQ3y+cvvs9B7olKSPwI7Lnq2m4SVN/GbB/2XP+CK9?=
 =?us-ascii?Q?ufrwBbIou8r+lRTzM3uk/72dEoIsqX0EK2/OVqiQpbOERBiLBWsYTp+jpagY?=
 =?us-ascii?Q?gZ7Xjyv8ksDuHsIvih0Kcjt6fW9dglRSRYae21/EnamHP2o0T9S6OikUpp+N?=
 =?us-ascii?Q?TpmrDlQkb+Aqm58bD0vktlx32TBtvEGFV4T84i51/iUpDMMbGuNSw7y+PXi4?=
 =?us-ascii?Q?XVCgJ43nOfNcccPhxrBun3Eq5ulnririljP34kyodbKWHvPYV9Gs/2AVsOko?=
 =?us-ascii?Q?4y9aqLWYQD4p1aA3BP+VLEm3Sz+XcNTSIqV92z419CwqPgAZ+WxLpt6c4ola?=
 =?us-ascii?Q?eEv7ubVXbxJyTBDGqO6EbM58AHK2WTOxJ6t2fDH/DcbBXDcUlB6i7BZ93Z1+?=
 =?us-ascii?Q?xtnbgl5R0WvtIirxYzSRrBYBXn4j4m2LkDSbxfeVYXY7x08xg29i8jWwirPB?=
 =?us-ascii?Q?GjGYwP5kfg=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BZleCiZiYKJrj2b2YG2kyNmhdKcWT3M8Gptnj+79KXLxOFRfsjLBvMwfES+MwWXCo25WF/E5hzeyxwb9NaWFm9jwXjA02kDa8g2AWwuh81A6rOFlMFMLdsH+ELSLcq4VtnRNoEQUa4BxSEDtTRJxQxlZOk/BZnWeeLy2EzUu/tccs3GmUU/7MmNid6hrLc4DKoYyXISgNqcmVauoHJdck5vkcSJNFKtrF4OJo1gjphJajtwWnkbdeCfSVEIZEBgVfNKtdwnDq9c8+EhXxjk4ChfvxuuNN8Wm+AhztqW3minxKoXfMA5BqBX3xz0aOdq9O+RQBhbKpHt2thv+LbWhBQ==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2da54929-7a28-49d7-5409-08df56582970
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:54:36.1773
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5ZFPksdmI1HcG7iQmMcTsDviSpoTebkVz1AfRkLBYe2ygbMUCqE9pewB3k61SDyxbNHyfDphsy1TYs1d1TYDYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR84MB3521
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: v36wWo1H-YxRHkldQ15S-9mMyL3yeFxEzZsXylsUlNY_1796864078
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

From: Endrigo Pinheiro <endrigo.pinheiro@hp.com>

HP EpSC bootlog evidence is served through the BIOS WMI method that the
driver already uses for its queries (command 0x20018 with a 32-byte
nonce), but nothing exposes it to userspace on Linux, while Windows
reaches it through WMI.

Add a root-only epsc_evidence binary attribute to the firmware-attributes
device. Writing a 32-byte nonce and reading the file back returns the
evidence the EpSC produced for that nonce. Document the new file in the
firmware-attributes ABI.

Tested on an HP ZBook Ultra G1a.

Link: https://h20195.www2.hp.com/v2/GetDocument.aspx?docname=3D4AA8-5831ENW
Signed-off-by: Endrigo Pinheiro <endrigo.pinheiro@hp.com>
---
Changes in v2:
- Include the headers the file uses instead of relying on bioscfg.h
- Use SZ_1K for the query buffer size
- Move the static state into a private struct and document its lock
- Use guard(mutex) and __free(kfree) and return early on errors

 .../testing/sysfs-class-firmware-attributes   |  15 +++
 drivers/platform/x86/hp/hp-bioscfg/Makefile   |   1 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |   4 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +
 .../x86/hp/hp-bioscfg/epsc-evidence.c         | 103 ++++++++++++++++++
 5 files changed, 127 insertions(+)
 create mode 100644 drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c

diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Do=
cumentation/ABI/testing/sysfs-class-firmware-attributes
index 40e35fe97..e5474467a 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
+++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
@@ -495,3 +495,18 @@ Description:
 =09=09log entry size identifies audit log size for the current BIOS versio=
n.
 =09=09The current size is 16 bytes but it can be up to 128 bytes long in f=
uture BIOS
 =09=09versions.
+
+What:=09=09/sys/class/firmware-attributes/*/epsc_evidence
+Date:=09=09December 2026
+KernelVersion:=097.5
+Contact:=09"Endrigo Pinheiro" <endrigo.pinheiro@hp.com>
+Description:
+=09=09'epsc_evidence' is a root-only binary file that returns the bootlog
+=09=09evidence produced by the HP Endpoint Security Controller (EpSC).
+
+=09=09Write a 32-byte nonce to the file, then seek to offset 0 and read it
+=09=09back. The read returns the 645-byte evidence structure that the EpSC
+=09=09generated for that nonce. Writes of any other size fail with
+=09=09-EINVAL and reading before a nonce was written fails with -ENODATA.
+=09=09If the BIOS does not support the query, the read fails with -EOPNOTS=
UPP;
+=09=09other BIOS errors are returned as -EINVAL, -EACCES or -EIO.
diff --git a/drivers/platform/x86/hp/hp-bioscfg/Makefile b/drivers/platform=
/x86/hp/hp-bioscfg/Makefile
index 7d23649b3..7111a7272 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/Makefile
+++ b/drivers/platform/x86/hp/hp-bioscfg/Makefile
@@ -8,4 +8,5 @@ hp-bioscfg-y :=3D bioscfg.o=09\
 =09passwdobj-attributes.o=09\
 =09spmobj-attributes.o=09\
 =09string-attributes.o=09\
+=09epsc-evidence.o=09=09\
 =09surestart-attributes.o
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platfor=
m/x86/hp/hp-bioscfg/bioscfg.c
index 1ef0388b6..c09cf1bb6 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -1123,6 +1123,10 @@ static int __init hp_init(void)
 =09if (ret)
 =09=09pr_debug("Failed to populate sure start object type attribute\n");
=20
+=09ret =3D hp_populate_epsc_evidence();
+=09if (ret)
+=09=09pr_warn("Failed to create EpSC evidence file\n");
+
 =09return 0;
=20
 err_release_attributes_data:
diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platfor=
m/x86/hp/hp-bioscfg/bioscfg.h
index 43bd1fc2e..f4c9a80a8 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -85,6 +85,7 @@ enum hp_wmi_command {
 =09HPWMI_SURESTART=09=09=3D 0x20006,
 =09HPWMI_GM=09=09=3D 0x20008,
 =09HPWMI_SECUREPLATFORM=09=3D 0x20010,
+=09HPWMI_GET_DEVICE_IDENTITY =3D 0x20018,
 };
=20
 struct bios_return {
@@ -467,6 +468,9 @@ int hp_wmi_set_bios_setting(u16 *input_buffer, u32 inpu=
t_size);
 int hp_wmi_perform_query(int query, enum hp_wmi_command command,
 =09=09=09 void *buffer, u32 insize, u32 outsize);
=20
+/* EpSC evidence */
+int hp_populate_epsc_evidence(void);
+
 /* Sure Start attributes */
 void hp_exit_sure_start_attributes(void);
 int hp_populate_sure_start_data(struct kobject *attr_name_kobj);
diff --git a/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c b/drivers/p=
latform/x86/hp/hp-bioscfg/epsc-evidence.c
new file mode 100644
index 000000000..db1167880
--- /dev/null
+++ b/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * EpSC bootlog evidence interface for use with hp-bioscfg driver.
+ *
+ * Writing a 32-byte nonce to epsc_evidence and reading the file back retu=
rns
+ * the evidence the HP Endpoint Security Controller produced for that nonc=
e.
+ *
+ * Copyright (c) 2026 HP Development Company, L.P.
+ */
+
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/minmax.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
+#include <linux/sizes.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+
+#include "bioscfg.h"
+
+#define EPSC_NONCE_SIZE=09=0932
+#define EPSC_INPUT_PREFIX=090x01
+#define EPSC_EVIDENCE_MAX=09645
+#define EPSC_QUERY_OUT_SIZE=09SZ_1K
+
+struct epsc_data {
+=09/* Protects all the fields below */
+=09struct mutex lock;
+=09u8 nonce[EPSC_NONCE_SIZE];
+=09bool nonce_set;
+=09u8 evidence[EPSC_EVIDENCE_MAX];
+=09size_t evidence_len;
+};
+
+static struct epsc_data epsc_data =3D {
+=09.lock =3D __MUTEX_INITIALIZER(epsc_data.lock),
+};
+
+static ssize_t epsc_evidence_write(struct file *filp, struct kobject *kobj=
,
+=09=09=09=09   const struct bin_attribute *attr, char *buf,
+=09=09=09=09   loff_t off, size_t count)
+{
+=09if (off || count !=3D EPSC_NONCE_SIZE)
+=09=09return -EINVAL;
+
+=09guard(mutex)(&epsc_data.lock);
+
+=09memcpy(epsc_data.nonce, buf, EPSC_NONCE_SIZE);
+=09epsc_data.nonce_set =3D true;
+=09epsc_data.evidence_len =3D 0;
+
+=09return count;
+}
+
+static ssize_t epsc_evidence_read(struct file *filp, struct kobject *kobj,
+=09=09=09=09  const struct bin_attribute *attr, char *buf,
+=09=09=09=09  loff_t off, size_t count)
+{
+=09int ret;
+
+=09guard(mutex)(&epsc_data.lock);
+
+=09if (!epsc_data.nonce_set)
+=09=09return -ENODATA;
+
+=09/* The query runs once per nonce so that paged reads stay consistent. *=
/
+=09if (!epsc_data.evidence_len) {
+=09=09u8 *query __free(kfree) =3D kzalloc(EPSC_QUERY_OUT_SIZE, GFP_KERNEL)=
;
+=09=09if (!query)
+=09=09=09return -ENOMEM;
+
+=09=09query[0] =3D EPSC_INPUT_PREFIX;
+=09=09memcpy(query + 1, epsc_data.nonce, EPSC_NONCE_SIZE);
+=09=09ret =3D hp_wmi_perform_query(0, HPWMI_GET_DEVICE_IDENTITY, query,
+=09=09=09=09=09   1 + EPSC_NONCE_SIZE,
+=09=09=09=09=09   EPSC_QUERY_OUT_SIZE);
+=09=09if (ret)
+=09=09=09return ret < 0 ? ret : -EIO;
+
+=09=09memcpy(epsc_data.evidence, query, EPSC_EVIDENCE_MAX);
+=09=09epsc_data.evidence_len =3D EPSC_EVIDENCE_MAX;
+=09}
+
+=09if (off >=3D epsc_data.evidence_len)
+=09=09return 0;
+
+=09count =3D min_t(size_t, count, epsc_data.evidence_len - off);
+=09memcpy(buf, epsc_data.evidence + off, count);
+
+=09return count;
+}
+
+static const struct bin_attribute epsc_evidence_attr =3D
+=09__BIN_ATTR(epsc_evidence, 0600, epsc_evidence_read, epsc_evidence_write=
,
+=09=09   EPSC_EVIDENCE_MAX);
+
+int hp_populate_epsc_evidence(void)
+{
+=09return device_create_bin_file(bioscfg_drv.class_dev, &epsc_evidence_att=
r);
+}
