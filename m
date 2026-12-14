Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269539;
	b=jyjui+mPCUFuHs3m097xtK+cVECeV/xGRqXmmV7h6XQ+MndO5mFpPPObk88dzDkMxHFM
	 b6xen1Z+UvXrdnIC+oAj8pt+kWtIbQYlliA1Qj5SM+SsQCjhB7RVyMgB4CJaJwJS0ISWu
	 40FqYD5RrX78mk83c2rBDtHH3w/C7miFe+vlrJmnHpiX1RTlNMxOglQlBHDEMi/pZvrDP
	 5pR9fXwXibor76n5k2SF5GeiVV7SHdBLey+y9gOeIjQoVBTWfhsg9/zahkbyKxFldLZ7C
	 n8OwtuAukjnj2eAqdgKlCzLzvCjBwcBMhrAEEyhh0BuzfHCb5I7JC4AaPVxDcBLNNHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=m2Sn0/XQEFYfQdu/uXw06yKaDCNu2xmOTHih8AGcuQ0=;
	b=oLqvx/Aq5SWpS7A64NdNG+lOcqIwO0Jsf4fAJjw3WDZgzjleWoqMMZfMowKdU0s9gokd
	 WTcse8sUTpbwQuIuulJDv3nta5lcK6BgP6BdNJ47gRNmJ5aQPxlu2y/zU/pw3hWBG6jQw
	 Rgj8VRWx+Z970Hh+IwDAl9tddvMV7ZWGjC66+8Gd1KSrMxFr02OAq0263E7c/LSiK++4D
	 T2sKzK9Yn159B1I4PprdB9bQP5xUhDxYZem+jD0qfK8+Tr/69lPEUKbSaVWshrtIfzFl1
	 reY7RuOVPkt6ea9NrmuuCL4N1+reXZHRLC1xm3+zoWOJ3VO96oCkORjt2ykVbPnFidA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yk5kUztt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.45
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7C5606A336
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 17:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yk5kUztt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=haUlGEj3OuaKhnw/l+icLB4XpO45UQdVOSUum+cfk1waeyygfNPPac2VOKpBZEv6LZq3Xka3vDNw6h6e1N/J+R9RZYtnNWKpM/yZ/p1YdtzaQs2EsG406xdMwIr8Nssbp/kWlGZhYGV5cmw8d69SnyXFZYY+urnstozc/oHQ8VZbDp5tf46VrJVAdpsvooeUb+eeM8RE6JEPJk1H9Li6NtgrWJwJcmWOX34mOJJZgKU+qAxPBvg/JQsv6ucy55DrNRuoO5E9SXSsXYjYHFOpr1nftOk4qu6+Zy9cKryzxFiYWvh0X1OkuDNn3/1WSKSF2NJmlZ3IA0YufrFEslMKBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m2Sn0/XQEFYfQdu/uXw06yKaDCNu2xmOTHih8AGcuQ0=;
 b=I0JhKKPKJA+MuTiCOInM7EmJccaHMy1xmYt/Z0DOaaTEh5X8VlTl73EIkOrlmh3tKDsr5Unelw0nURF0+V6JCThIdzOWg/2QoW4QY18FAXg5sZj31Fb56W9K0/VH2ZvGd3tn1ldjq/d6LiO2MNewdGkC/rFPzaxovVoc5Xiu7ta422IGtHljNp+I+6GgcKfXP+HjdqhN/1tYSkCnDgMi8U9d9XLthR4snOb/XrkyOOqj5O5KLK+5n/ONSUmxYjirx802YzUNGF33/H2GnPHvERY0prDJKuNpv+KF0HG3o2zU4gFwUiQOrlBfUkCAObzyUQuXHhKQ/ujthS5qgYh73Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m2Sn0/XQEFYfQdu/uXw06yKaDCNu2xmOTHih8AGcuQ0=;
 b=Yk5kUzttvsQlmvFZf8xfMFpVxKiH8BuBisCK8w3zGejtKPqqwYW97WK3zIFn5CngOEp4CuP9fygN4gQWh3hHfPLGByL9CTaTBKj/ScuMviIR/T0ezCRymZSlbD+mZ0ntdAiSkZKIPQCEcm/EybSGfH9zCu5DWyHFccY+wUr+wOA=
Received: from BL3PEPF0000021C.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::639) by CH3PR12MB8187.namprd12.prod.outlook.com
 (2603:10b6:610:125::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:32:14 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1a4) by BL3PEPF0000021C.outlook.office365.com
 (2603:10b6:20f:fc04::639) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:32:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000042.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:32:11 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:32:08 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <W_Armin@gmx.de>
CC: <platform-driver-x86@vger.kernel.org>, <mario.limonciello@amd.com>,
	<mpearson-lenovo@squebb.ca>, <prasanth.ksr@dell.com>,
	<Dell.Client.Kernel@dell.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v3 1/5] Documentation/ABI: sysfs-class-firmware-attributes: Allow write-only current_value
Date: Mon, 14 Dec 2026 23:01:40 +0530
Message-ID: <20261214173144.1762957-2-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
References: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|CH3PR12MB8187:EE_
X-MS-Office365-Filtering-Correlation-Id: 16dd9359-9897-4bb4-5cdd-08df5a082faa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	/r0UT58uZd2Bkz8Uv3OlfywMXEwxyf0wMOdRxVKN/pWBA/ehbg7w1D2TAK/IXNbuFKEaGjXFqer+tXVkTYDbfGTR+3Lwaj4iy5r8znUeoQqExlGNDNVHi9WzW6+k//9uU/8sjKDXeHtAE1CiUvzdUxsZC6qklhI7Vl0HTdfwEqyotkW/cXVmbAm7Te9FGT8ZMJhhnrrnHogXajpeBH1eggn1ssDaf2enOTg+DzsSwvDzfyH8dH8sMBPGoGNbuQudgQ/FfmMB6SntOjvEHE9HWTv9tcIqrp5wkZrySxI5yaKMv5jst2QwIiIsJjHgo3mEOU56r1xpLuCfZqB5/Os8D/jKnOwMBN+1UIls2IP6hVndgjtleGbzrnfK/jkdm0X5UmJJXGlBxsEDESyyRTOhYuFwV2GAQ+9Ub90ztp4BMRNix+W2DnMnjCEaKsmKBsQNvjNoYwxWhHitMBz7qcbbpJj2TFT0mj5IubXxgUIq7NqUxxYeP3XSoIRFkGCM1mAz8/UzGkFAvX6ERD2JvcqRtxxb9679lIB9V0T5Dh0PSmcPvtRKakuoI3VR1mSp/OM1ZFy+YXM6t5NTAyBV1yGYwZF00xu253LxFupnDdKoElHlb1JVJ7Mpoc7Y5ITilN032Qm4yO4OGh3Stb0YqvqAzrJjorcxBx+aopaffIS0WgMgBD0UpuRyCWT9napQow48l8jss9TGX8blp5zH2wrnEg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Mvg2Axa5a6iRe1UE/F6jYc/Of+UUexObYe9opyQLA9KRglmiTE94lTUF7KioWfQP/QkQaRbh97YTcCmik1FkGJTzP+W/Jd3XSDNm96Cl/qk4TNqaWhhMxrUQrZuoJQv9umXg+9+nHGDOTJ71gDnapSPTEcrmCdC3p6OLNDq/ieJWB2NTa9Jdr84VHuT8mWdo6poM7A2M6G6FUaDahGwd2PKvUd4x5Y+jjHzHCG9Ml1vDxZ93UX5Mojb7OkBxqEeFuKPueZYI4i2GEJ2UuADQPI3GsB1yrKo1yW+jwb7NyBINFWdVLgofCgq+k1xUcDp6mUKhudOZ2IVwpg2nYfXWczk2wdAYtSSSb6/HJCPkJjLvZ7fc5na0telE74NEugKZ1BB8hQLnVWQtu0gkjcqat6X96o9ZDdhSqASHTLygPcAk3XJ4ld4NhHc8V0lR1Pe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:11.5475
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16dd9359-9897-4bb4-5cdd-08df5a082faa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8187

Some firmware stores a new value for a setting but does not report the
active value back. For such attributes, current_value cannot be read.

Document that current_value can be write-only in this case. The AMD
Overclocking (AOD) WMI driver added later in this series needs this for
the PPT, TDC and EDC limits.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 Documentation/ABI/testing/sysfs-class-firmware-attributes | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Documentation/ABI/testing/sysfs-class-firmware-attributes
index 40e35fe97a7d..eb7838f26bd6 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
+++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
@@ -36,6 +36,9 @@ Description:
 				This file can also be written to in order to update the value of a
 				<attr>
 
+				If the firmware does not report the active value of an <attr>,
+				this file can be write-only.
+
 				This attribute is mandatory.
 
 		default_value:
-- 
2.34.1

