Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774918;
	b=FSIl2CaA/DI82viaD2hJUeIUhRSJt2+JkkbxYgHxtZJbkZzPHc3kc32bzb3I7bup9yI9
	 NVvMkCM1Rn+TMAFsfypEGfxJ7y5fz35D1GSxFCLUp/TEfVGw7iIhBiH+wk6Nl6QKW0c6a
	 Uc2YpEX7t0neyswn64mWkJMQzN1Wxal31eIQ4UdvLr29+Ab6OKHGj4rCfZF1ljvkHEHZh
	 XGR0ovj1jK40k6vONpbLxf8M/4VXowcECPqIugFejtE2csw50ivl0445pl/gn+T/7KlnV
	 Lbwx71+l6hcKVoxxNhS+M0BQwA8YSjPZr2sW1FHWalXAnJNFok3eWfSNVKY/0G5mJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774918;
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
	bh=n0aBfJF9y7NWBk3mYI4JxSqSGP17mf9+k/Loe7Dk1VY=;
	b=HUE5JcBlQCpAJltBQB2VDPPguzgm2bNbNv9rfXbhHSG2Eg4y07PEWb/8WWFaf/A56GhV
	 TziqGn6GVxBOXcPF7cxmBjyb1uFPUgli6cDMZe+Gl5Gr+DHC7T517P7FF5zV1Qu14FI9B
	 ispGwYfZuJOpH5aL9H6t1JDSlBGTqtNxWQFzhIvhEwML9ZAUoesCbh+AmEZnaOlbtej+5
	 ex7ym8HtpR68uMyV8luH013+F6SpIFkuvCrNDufAYVsDZt4aC7gM0Sul71UQlzQd8fscb
	 JY8/KCPdB2twsa/4KPBV3XRmaSoVIKfqUzbUThifDx9qmhFofg6tH6ALiUZfyuXA/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=Jv4q7ywD;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E8A606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 00:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=Jv4q7ywD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1796774916;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n0aBfJF9y7NWBk3mYI4JxSqSGP17mf9+k/Loe7Dk1VY=;
	b=Jv4q7ywDRmkTM0fcqaxpdDpvccgIGhgyWf6P91jbrpE/KTEfOe+Yv2mBXAv0LiOywwKYk2
	ljxVxKv2JyRNU4bVD1KcEWTDH41XPI026JxQmpmZxi4h8HrIEb/VwOS83Yw8JBsOs8GjWn
	brW0FNXzcfJYooe25C7LvyCpRVJKQoBbnlBZaPwh9bYkyxzKP0jEeYXmS2AhUImprqbHVk
	0B4++9sOJZ6zFPbVNmisiKYJGOWDbV8K9f3dt6kkjRtSP3MTaiP+iS5K7cIcHdTEYPLFlV
	qf/ECBX2Fy8thyyad4MId+IYDfm2BzU+ooqhtaxE1K22R1lkehMlTgosd0M92g==
X-MC-Rep: binary re single
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012059.outbound.protection.outlook.com [40.107.209.59])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-133-wqibzoOFNre4guzTCjDpaQ-2; Wed,
 9 Dec 2026 00:08:33 +0000
X-MC-Unique: wqibzoOFNre4guzTCjDpaQ-2
X-Mimecast-MFC-AGG-ID: wqibzoOFNre4guzTCjDpaQ_1796774911
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:21c::11)
 by DS2PR84MB4069.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:2b9::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:08:29 +0000
Received: from LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01]) by LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::7f78:4444:3882:1d01%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:08:29 +0000
From: "Pinheiro, Endrigo" <endrigo.pinheiro@hp.com>
To: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>, "ilpo.jarvinen@linux.intel.com"
	<ilpo.jarvinen@linux.intel.com>
CC: "hansg@kernel.org" <hansg@kernel.org>, "Rodrigues, Filipe"
	<filipe.rodrigues@hp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "prasanth.ksr@dell.com"
	<prasanth.ksr@dell.com>, "mpearson-lenovo@squebb.ca"
	<mpearson-lenovo@squebb.ca>, "Dell.Client.Kernel@dell.com"
	<Dell.Client.Kernel@dell.com>
Subject: [PATCH 2/3] platform/x86: hp-bioscfg: Add EpSC bootlog evidence
 interface
Thread-Topic: [PATCH 2/3] platform/x86: hp-bioscfg: Add EpSC bootlog evidence
 interface
Thread-Index: Ad2HcWV6ZRX53eTkR66E6/j8LeGGjA==
Date: Wed, 9 Dec 2026 00:08:29 +0000
Message-ID: <LV3PR84MB347704C89E80AE1561C3DEE7F1552@LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR84MB3477:EE_|DS2PR84MB4069:EE_
x-ms-office365-filtering-correlation-id: 8dd9b193-8feb-44a9-3aca-08df55888dfa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026130827099003|261026121527099003|261022113327099003|261026135527099003|261026140227099003|261022115727099003|261028144727099003|261022105027099003|261022075727099003|261021130227099003|261021123027099003|261021133027099003|261021135927099003|261021121427099003|261009223027099003|5023799004|6133799003
x-microsoft-antispam-message-info: ufjBUxNhOmha4NXhqWqqJzRqOz+Z7nSJnV2wJdKiGkgZAMyS8TOCL9SRzIfiBbRW1UTHEzpAbTF3J+3pmoAtzykNEkpPXF/MRSTqkEibeGcD+mIfqznFN09USKGFOhwPyTzXDPYJ4Mr6g0XCnR0NEcniUwm7wnmlxWawIMOBowgYC0877ceHQffCi4tuCtgqPrAQ5FFFuMd8if1QMVwrCzgBqIdVSFK6e4rYj5NfEx6C+9BKZ+zrqTcblTXHSpp6ZJywBafDs4TuRT09n3ormNLxbqCKODQ0TZl9NSGCIVa25N2K4MNbFZaDdnU/7KHLk1AGlAM9ShHTgSVjomFwtx4yxG33hsVCsmxzVVjKw/qKY4OPQoz0cfYjSBkj+rNsy9Zc6k/X6DwMURPCPofGYdIjDLFT2G0Ggwv9ECa07tWIYP1SBWRLaVDpCHOz36wBQLmlwMDChjUvV5JP2mkieAmIfiUDbr6KRU1DBf6JrBn3aMD/e2t6FiVYblExxZSvQfp+mxp+EkMuX1VCBXxSOzdOImc91SnbxCf3NHAI990AmZSrzqKyXCL7RVZ6x9NSKoa2rWC9yG3YRHodZ616D3aCOwdYHO79Xh0Q2E/3Ziv8CMEmWmTqQxxStUfMkThqLOJPqrakx9GYFhsWi4tT77dh2xTi7CIOsJ38jfhGLKw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026130827099003)(261026121527099003)(261022113327099003)(261026135527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021135927099003)(261021121427099003)(261009223027099003)(5023799004)(6133799003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?O+3WGJ2fERn4qIg1c1WH3kP7Id4+MDLiOx5vgU3hy3i/R4D8HJBZ1ZTQS8/N?=
 =?us-ascii?Q?cqZIOdB+bRsE+zSrS48BFUdOqWPZACBgorcfSvGVBhZaDrRySzwuLjEg6i1F?=
 =?us-ascii?Q?StKWTTICglMhUO7EW0R76KkLXD51LthcVqGLJU1pK8c+DpRsRL7ZCYXdljjM?=
 =?us-ascii?Q?KL6BLiMPLG99lMUGjpMNONX+tizXnHgpKLTY6KMZOGc+WN1rUVFP6y6Hw416?=
 =?us-ascii?Q?tHlxDydk/usKrGIDYTwHU4sqAaxT+C9Sr4Dmiyb8j5HZo4Do5hM1JlycdSHe?=
 =?us-ascii?Q?dUxY6mNCzcnSIAN7V5Wtd6v0ghAqis0VCGWZxEU0ITZgi1vckpjrKBJjSQYI?=
 =?us-ascii?Q?hPh1fqV5SRYR34v+WFsfzXUuahF5WcxiyYZCvYfgUECYe7zUK1oAzwVnWepy?=
 =?us-ascii?Q?nIr2oD9GkgIEkMlwuRqTPVeDK8GOJ9lBZosqRtw6SXklQVBX/az+9FYa0c+i?=
 =?us-ascii?Q?nQMo6oQf24AdkD4YTzN+GE6xsrZOPtzq+iNjcPZqrwQ4zJ3DlZ9vgq8/8k8k?=
 =?us-ascii?Q?nfYhVOce0QSzYIQwnBelLuA3Z1tUnMMtrP9hk/Df8zWPlH4rTXVSxT//2CY8?=
 =?us-ascii?Q?f8q9BfjUpmQnnyzcu3u+7mtQ+r6hKV0dg5ITikvFMrF/KfMcySkYtcH0bUpF?=
 =?us-ascii?Q?v332evLOGtNyeUtNEZjEnHhEi8yfGmkP1vKWDKjvZIREfsX+GmILi97Av/fs?=
 =?us-ascii?Q?iU0dOy5Enbq5YlrkMbWc5K8znIaZcSPdmrifg5exhCtojG2EWfBc+EPfO9R3?=
 =?us-ascii?Q?C95cnI3iQDrjMO4deiIEPcg+gro1tarJJRMrB1ZH9wwPLZ2qQMrtKwWscQ4g?=
 =?us-ascii?Q?OHc5UagukVQ96e+G+HXTFWTYml0YrYzxchhN2QswneC6A+acNmbZgLCnCIIH?=
 =?us-ascii?Q?foJm9GlypFfgU0sH+p7MD8/jHPVeXgW3aCjr7/yFVCGW8ny9EeUF6lloqzAS?=
 =?us-ascii?Q?vFI31hZWOYl0YZMlal+chuqqukiMJkgPNDuAvP4+YHWrRKJlhX8viBz96gm4?=
 =?us-ascii?Q?xYWwVCeT320RQo05HPsWaI+xi+u4OvyHxwG/X+53sHELvwNcAgKEkvoGX3oH?=
 =?us-ascii?Q?pv9s6I3LPCtrxd3kbFylKoygJxB+Pe0Z9xxuSdRJ8oBg1pnRLcjRHh/pa2CN?=
 =?us-ascii?Q?jUPxaxi4XWDWSObPSMirm2VvEpcTgd7zZFN3O6lc2Mdvf99u6YKH74riL9Ix?=
 =?us-ascii?Q?UqvyshWoSMBbH8N8OWNT2rOgf2iLN1q/qMcNqVL48GUX57jqmIg5OKPCzr1y?=
 =?us-ascii?Q?qBWG6QQZmgtIAV+CPVPh3/N7Rxl5X/UT6u9aNrxWU2bf1cEAlrNeIL38GBFi?=
 =?us-ascii?Q?lNg6NEd5dmWeQkUWzqXtD/2tyPRV5LTviCFtBzqcLZ2XBXhLd7QetGhY60us?=
 =?us-ascii?Q?Xd1gq3NYtCf3q9RQtMdWbMzwYGgkPRnQzZarV9lC5NgNIXUYIwEoxMuuxDQ0?=
 =?us-ascii?Q?pnHOaw+s2HPD4hsqjfA3muZYESegIN+yBbarUaYbjteIaJvQPcjdifPhlsg/?=
 =?us-ascii?Q?gGXWhIlTxwwaWJzIUxqdE2t5pIlYuJtkQIsQsdPvaVHMPPb6VINY7ugzEwwf?=
 =?us-ascii?Q?ibOzu0phaHXLEu3B5tTuwzz2R4InKBxi4NqyFNf6dDtssvN0m6liAp10e5yW?=
 =?us-ascii?Q?vES31EuUcfIr3WIlAEFnhOM5z859PTNjzUp6NBPYOrEW3yqrjo4br3mssxoC?=
 =?us-ascii?Q?Tn1vqfPtAC8XXhGWy6R4ShPPh9jcmu1X99X+DMimbRgvJU54oEklvSeuvhqb?=
 =?us-ascii?Q?H1PoQ6u5Ug=3D=3D?=
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JMfLNGPXlr2YIGCPPDjhORG5QgqoCCpfEvcEGUK7gIoy8DhZcmWYkDnpAYIOlbfQ9XRpd4raf8FpEsboklbYaTnhevnZBfCn2EK4v4LH0qsJN7atRl3G5K8lvPmg7PQOmZiq47hyz9Lgepm6f6GdjVIaP2BTxOgsB4N+xTQIiJ2qt2gTU9FchpxeLvuVcq/F7l1T+D74X7ZwaYypPH9k/0/eKD6UNSSAzlSLAXLVjX5GvPXmTZ4dsqAa6cpWJjFrH5hVdkD9vUXtdFuzD7BFPxkx0PMA57FQuYIFGLYVaFlC0kSFcx1ZB6OAsohNwal6sL+j8DeseDUaABlU9Afyww==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR84MB3477.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd9b193-8feb-44a9-3aca-08df55888dfa
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 00:08:29.5459
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PIJkMxsgkBDBr5DRhLFfCPGuVmQ3zlabE04Y4CXwp1VUVYzrCjMUplbs2roGgkklv1FFxR7HZDjnJSOURyuoTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR84MB4069
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ItaY6bGp7YC7-lZKrjPFTb0pgbdvscTapbbRfTnFSQY_1796774911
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
 .../testing/sysfs-class-firmware-attributes   | 15 +++
 drivers/platform/x86/hp/hp-bioscfg/Makefile   |  1 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  4 +
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  4 +
 .../x86/hp/hp-bioscfg/epsc-evidence.c         | 97 +++++++++++++++++++
 5 files changed, 121 insertions(+)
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
index 000000000..7b64cc9cf
--- /dev/null
+++ b/drivers/platform/x86/hp/hp-bioscfg/epsc-evidence.c
@@ -0,0 +1,97 @@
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
+#include "bioscfg.h"
+
+#define EPSC_NONCE_SIZE=09=0932
+#define EPSC_INPUT_PREFIX=090x01
+#define EPSC_EVIDENCE_MAX=09645
+#define EPSC_QUERY_OUT_SIZE=091024
+
+static DEFINE_MUTEX(epsc_mutex);
+static u8 epsc_nonce[EPSC_NONCE_SIZE];
+static bool epsc_nonce_set;
+static u8 epsc_evidence[EPSC_EVIDENCE_MAX];
+static size_t epsc_evidence_len;
+
+static ssize_t epsc_evidence_write(struct file *filp, struct kobject *kobj=
,
+=09=09=09=09   const struct bin_attribute *attr, char *buf,
+=09=09=09=09   loff_t off, size_t count)
+{
+=09if (off || count !=3D EPSC_NONCE_SIZE)
+=09=09return -EINVAL;
+
+=09mutex_lock(&epsc_mutex);
+=09memcpy(epsc_nonce, buf, EPSC_NONCE_SIZE);
+=09epsc_nonce_set =3D true;
+=09epsc_evidence_len =3D 0;
+=09mutex_unlock(&epsc_mutex);
+
+=09return count;
+}
+
+static ssize_t epsc_evidence_read(struct file *filp, struct kobject *kobj,
+=09=09=09=09  const struct bin_attribute *attr, char *buf,
+=09=09=09=09  loff_t off, size_t count)
+{
+=09u8 *query;
+=09ssize_t ret;
+
+=09mutex_lock(&epsc_mutex);
+
+=09if (!epsc_nonce_set) {
+=09=09ret =3D -ENODATA;
+=09=09goto out;
+=09}
+
+=09/* The query runs once per nonce so that paged reads stay consistent. *=
/
+=09if (!epsc_evidence_len) {
+=09=09query =3D kzalloc(EPSC_QUERY_OUT_SIZE, GFP_KERNEL);
+=09=09if (!query) {
+=09=09=09ret =3D -ENOMEM;
+=09=09=09goto out;
+=09=09}
+
+=09=09query[0] =3D EPSC_INPUT_PREFIX;
+=09=09memcpy(query + 1, epsc_nonce, EPSC_NONCE_SIZE);
+=09=09ret =3D hp_wmi_perform_query(0, HPWMI_GET_DEVICE_IDENTITY, query,
+=09=09=09=09=09   1 + EPSC_NONCE_SIZE,
+=09=09=09=09=09   EPSC_QUERY_OUT_SIZE);
+=09=09if (!ret) {
+=09=09=09memcpy(epsc_evidence, query, EPSC_EVIDENCE_MAX);
+=09=09=09epsc_evidence_len =3D EPSC_EVIDENCE_MAX;
+=09=09}
+=09=09kfree(query);
+=09=09if (ret) {
+=09=09=09ret =3D ret < 0 ? ret : -EIO;
+=09=09=09goto out;
+=09=09}
+=09}
+
+=09if (off >=3D epsc_evidence_len) {
+=09=09ret =3D 0;
+=09=09goto out;
+=09}
+
+=09ret =3D min_t(size_t, count, epsc_evidence_len - off);
+=09memcpy(buf, epsc_evidence + off, ret);
+out:
+=09mutex_unlock(&epsc_mutex);
+=09return ret;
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
