Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045621;
	b=VBqDGyYdHoG6fU6/n/HNAMXcL/Bu3dKiLkCwg5z1ylq7BvVAJIKckE32soJ6dac0Tnym
	 qXS9CIXuf4FhJZNi20Xas8JwPDZq2fwrUSxgKdXylAVqdkuCChU3wt0RQeeXUlWDRtyCO
	 QkCGRnd2LOW1I1JZE3PXq3fP24BoyTmWp7RtfhBwFZ+p/Z1yhsQgaLEN2gMl0yL8u8477
	 /u6quJtt3jF+pEq9e/c84v9d/nmD8t878IpL7PH5R2M7QkngwpxwyD53Id3ia015XlNhS
	 Ld0sTYYuJNR8R/VCxV8wcuo0YVNL6vJC+N2cf01RUS2h/bDLxnbVH0XzdDCY2RaEmqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045621;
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
	bh=N4MnssFbBmEt+AzM189Lj6A7Hn1RVrCmu7WY6C0VdxU=;
	b=ag4MnAztAasjJjF8MnWLfDnGmTlh99pg6fW24YpDUAZJh8ynSlSBND1+EM8BwHbRP6k/
	 xJCUL4RRMx8t4dIP70flD1uWBXkTKKyi6Sa1ddZXGJ+x7wb06HGoKS6b6rhzh6KTfPN7i
	 bCegtctSLj4LPPk1gUPK00zUeS6A8IWdYpcH2YZG/EdLuYTKtTwBGKdSfCBOdCv9amksj
	 rGte+ZzbHTrv1209KZy7tHqiaTE9ahC9dIo+3cacDkyJFo6RsA/2gdy1NIgp1rUsdt+lS
	 hQFbjS/kV7TCfMi89EvUrSZR1o4wr6fI8FmW7BLiFiskq2pbgWu5PRJJnBfXT76Qp6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kxh34tam;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6DA606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kxh34tam
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kyVMnCUP++tdIKp9tDMF4mq3WLnmQFL+5z0w6978KliU+fkykq8i4ghCLEdGC7ZDo8OPSh7SpG5TbCRC1oMtb+9aVg5qNOTv/trZgitVVnjWt9GMPD6jIWifivVJO9aySIoanOaHoHqrheA+toxi96FjmXT0Rh5Z0e34I3aFYwMje0tJsCGpvs5EbpRl3S8XvqsKnJa9jp+Gbv89Ev2+vueMtesw/hFbyddERJ3XwRx8gyzUASXIhdTzD6blAm+RS9l0qrQ+wNaE2uDb8kdJUmMtZ11trQUHqsQeL/zROk8adit3WvSfbFzm7FbmwZMrsNRfdGASS8ewI72WWfFXZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N4MnssFbBmEt+AzM189Lj6A7Hn1RVrCmu7WY6C0VdxU=;
 b=zQ1hBeLd5uQIPSS39muXTH8uFKteWF7j/xCuS7qAUUtYLgrlIbitb1V/m+8BnQL8shWDR4E1Lob5Epe9F0m0KEQRoKu8iZ6c95+X878u5/SfHbApErdVtXjJNGUFkMLy4ObiTCE4vWflLH7agE+nqdPkRHoTN+tKkSi7wkdMEbLGg1NxLjyY01F1zoeQYuoSAjsz+VEX+WSTNldIyuQgye1SS5CMpHufM+BfKU6DxdIrVP5rgBTK4yiDr4S/q5vg36DuZGr39mJRTOg+ZZXeuZt7N9FO2guWTAS84+/drohajd16yg0LY+V4DD5YncfpjY/R2hqpnClt94n0GWgHhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N4MnssFbBmEt+AzM189Lj6A7Hn1RVrCmu7WY6C0VdxU=;
 b=Kxh34tamwkX70GdOIqm2IYTjQYaMzSHecBvxYKWlGNGxu1cl5YYevjf1xqD4MWan5yNoklxFxeaBuFsBP9LmpAuKRgGK9hfPAYjQk7LBn6k7IcXbx+3GL+40vEfZmBx3ZavF+UJdrsiqY61+vsf37hXze6fLImTwYAQo1IMiXCA=
Received: from PH8P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::9)
 by CH3PR12MB9196.namprd12.prod.outlook.com (2603:10b6:610:197::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:06:52 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::49) by PH8P220CA0025.outlook.office365.com
 (2603:10b6:510:348::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:48 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:46 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>, Erwan Velu <e.velu@criteo.com>
Subject: [PATCH v2 08/12] platform/x86/amd/hsmp: plat: Add sysfs files to display HSMP telemetry
Date: Wed, 23 Dec 2026 17:05:55 +0000
Message-ID: <d1b520e219561e66f9c078fdd3875f8d82435975.1798010065.git.Suma.Hegde@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1798010065.git.Suma.Hegde@amd.com>
References: <cover.1798010065.git.Suma.Hegde@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|CH3PR12MB9196:EE_
X-MS-Office365-Filtering-Correlation-Id: bb824ad8-6f74-46f2-2ccc-08df611721b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|11063799006|56012099006|3023799007|18002099003|22082099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	f8G95gTw2jSe6NNonhGuzz4JeTDcAsZcrrdIofPDnEiG3Au26xy8daQ5jI8DGZtXjohqIrQIGjPdqCybZJJL0QUb2f5+l+yrOmGj6xFDxCFDvEjjmbZlLO8oUqbR6/n3EgP4B1nxJZgEzQZ0S+msEicseJ3rEvJf/cbt0liVL1C4j6V0cn6OJhmV3P9L3hW40hMCiGhxjPs3P7MgGOEkmS3N9sRF8Ktbgbh76zwf1LvCyfb6OGbr++NXi/6OTQEdogf7EYpwq29Yt+x0CTU+94kp2n2afpRmq5hlTF6bSBkKE/whs6Ts9N8ST+6UYwALDsmgZi7QvVudRxpUcowuqI33ak6YSYdSuhLlR3gGIVpT6rfbl5FSloY81QdUV1S2Uc0x1+nw26WrhMEJEcz9CHTGX7mVvbqk1JmG9McPjJaZc4nsPnmj/mKLe82pwds1kkxohtUiYI5ZxNKPD99tft9Fu8wKhKLjvwiLwOdAcaKNVYkRg/cUV1jGpuMVFKY1zubDl/LWZXn4KcsTD1fGEjxGE/cLUI9oH8p/jw/DllMERDyQ2S+tfiRmDBzKjGUigp1ZVp4dblJDuieOCugkjzxV44aBOq9/d7S7nfPPOKBuNWNWA1p3EtzOa018w3NIWVHHERSU2ySX27aCaSTjcmnwbOS9cTYXS9t4kXwJf+cxCHmJICEpcNiXhOTk05sBJEsMM3ZoWy9Jml0G6WGjcg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	v4E9KmqDyKe+NanGG1dp9tHgQA/w9J4++xQM3Y7WqpqcVzM+wgd8Wl+GxZq22Q+JI33iSgnFLV4MrJO1kpcWurY/NzwS8ioOGpcnANuAXylI2WL2PMXIHZzsTUUT8oNPn9j9r5pCw7y1DPWswnMn1z/v7YbtJezgmymw0mFqEXg8k1vJhMyES3C9E/n7MSFsZM+0DmpU4d1Cs09BAT572QPxzcyfAD+D3a6nzK7VxD1FMJseFJgGjlLzQiMOX86a5m+u86ZH8R2ZDmBPiaotUDReRPpKcazBpBT440nqENT+9YjQ/sdJ31YBqtif7qZFkc8csfPacloa40QxsKWX1hjENmhsfAbXMCXr4xkFytkWe6EOOFyojyCUYyb+lPuqGP0c4PPxDagYFvrq0ALsD+egObGC33ojRlWdCw5ZYkCuk1V8XEOx1Rgf8yRrjDsX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:48.6514
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb824ad8-6f74-46f2-2ccc-08df611721b4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9196

From: Suma Hegde <Suma.Hegde@amd.com>

Add per-socket device attribute groups to the platform driver
(plat.c), reusing the common sysfs show handlers in sysfs.c, mirroring
the existing ACPI driver functionality.

Update documentation to reflect sysfs file availability for both
ACPI and platform device based drivers.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Co-developed-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 4/8):
- Drop the second copy of the show handlers, GENMASK masks,
  freqlimit_srcnames and the new sysfs.h. They are in sysfs.c/sysfs.h
  from the earlier patches, so this patch only adds the per-socket
  attribute groups to plat.c.
- Use hsmp_sysfs_attr_mode() for the file modes instead of a copy of the
  visibility logic.
- Add the amd_hsmp.rst text saying that a file exists only when the
  platform enables its message and that client platforms have only
  smu_fw_version and protocol_version.
- Add Co-developed-by/Signed-off-by for Erwan Velu.

 Documentation/arch/x86/amd_hsmp.rst  |   4 +
 drivers/platform/x86/amd/hsmp/plat.c | 106 ++++++++++++++++++++++++---
 2 files changed, 101 insertions(+), 9 deletions(-)

diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index 65b83f121c656..3a3a5094c2fb9 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -98,6 +98,10 @@ The ACPI driver keeps the files on the AMDI0097:0X device; socketN under
 amd_hsmp/socket/ is a symlink to that device.
 
 The platform driver creates socketN as a directory under amd_hsmp/socket/.
+Both drivers use the path /sys/devices/platform/amd_hsmp/socket/socketN/.
+The files found there depend on the platform. A file is created only when
+the platform enables its HSMP message, and client platforms have only
+smu_fw_version and protocol_version.
 
 * c0_residency_input: Percentage of cores in C0 state.
 * prochot_status: Reports 1 if the processor is at thermal threshold value,
diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index d6ea125fa2e39..c2b4d31cd91ec 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -14,6 +14,7 @@
 #include <linux/acpi.h>
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
+#include <linux/container_of.h>
 #include <linux/device.h>
 #include <linux/dev_printk.h>
 #include <linux/kconfig.h>
@@ -89,6 +90,23 @@ static umode_t hsmp_is_sock_attr_visible(struct kobject *kobj,
 	return 0;
 }
 
+static umode_t hsmp_is_sock_dev_attr_visible(struct kobject *kobj,
+					     struct attribute *attr, int id)
+{
+	struct device_attribute *dattr = container_of(attr, struct device_attribute, attr);
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(dattr);
+
+	/*
+	 * Always bounds-check sock_ind. SYSFS_GROUP_INVISIBLE is only
+	 * meaningful for id == 0 (group visibility); for later attributes
+	 * just hide the file.
+	 */
+	if (hattr->sock_ind >= hsmp_pdev->num_sockets)
+		return id == 0 ? SYSFS_GROUP_INVISIBLE : 0;
+
+	return hsmp_sysfs_attr_mode(&hsmp_pdev->sock[hattr->sock_ind], hattr);
+}
+
 /*
  * AMD supports maximum of 8 sockets in a system.
  * Static array of 8 + 1(for NULL) elements is created below
@@ -121,21 +139,91 @@ HSMP_BIN_ATTR(5, *sock5_attr_list);
 HSMP_BIN_ATTR(6, *sock6_attr_list);
 HSMP_BIN_ATTR(7, *sock7_attr_list);
 
-#define HSMP_ATTR_GRP(index, _list, _name)			\
+#define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, _sock_ind)	\
+static struct hsmp_sys_attr hattr_##_name##_sock_ind = {	\
+	.dattr = __ATTR(_name, _mode, _show, NULL),		\
+	.sock_ind = _sock_ind,					\
+	.msg_id = _msg_id,					\
+}
+
+#define HSMP_DEV_ATTR_X8(_name, _msg_id, _show, _mode) \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 0); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 1); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 2); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 3); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 4); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 5); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 6); \
+HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 7)
+
+HSMP_DEV_ATTR_X8(c0_residency_input, HSMP_GET_C0_PERCENT,
+		 hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_X8(smu_fw_version, HSMP_GET_SMU_VER, hsmp_msg_fw_ver_show, 0444);
+HSMP_DEV_ATTR_X8(protocol_version, HSMP_GET_PROTO_VER,
+		 hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_X8(prochot_status, HSMP_GET_PROC_HOT, hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_X8(ddr_max_bw, HSMP_GET_DDR_BANDWIDTH,
+		 hsmp_ddr_max_bw_show, 0444);
+HSMP_DEV_ATTR_X8(ddr_utilised_bw_input, HSMP_GET_DDR_BANDWIDTH,
+		 hsmp_ddr_util_bw_show, 0444);
+HSMP_DEV_ATTR_X8(ddr_utilised_bw_perc_input, HSMP_GET_DDR_BANDWIDTH,
+		 hsmp_ddr_util_bw_perc_show, 0444);
+HSMP_DEV_ATTR_X8(cclk_freq_limit_input, HSMP_GET_CCLK_THROTTLE_LIMIT,
+		 hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_X8(fclk_input, HSMP_GET_FCLK_MCLK, hsmp_fclk_show, 0444);
+HSMP_DEV_ATTR_X8(mclk_input, HSMP_GET_FCLK_MCLK, hsmp_mclk_show, 0444);
+HSMP_DEV_ATTR_X8(clk_fmax, HSMP_GET_SOCKET_FMAX_FMIN, hsmp_clk_fmax_show, 0444);
+HSMP_DEV_ATTR_X8(clk_fmin, HSMP_GET_SOCKET_FMAX_FMIN, hsmp_clk_fmin_show, 0444);
+HSMP_DEV_ATTR_X8(pwr_current_active_freq_limit, HSMP_GET_SOCKET_FREQ_LIMIT,
+		 hsmp_freq_limit_show, 0444);
+HSMP_DEV_ATTR_X8(pwr_current_active_freq_limit_source, HSMP_GET_SOCKET_FREQ_LIMIT,
+		 hsmp_freq_limit_source_show, 0444);
+
+#define HSMP_DEV_ATTR_LIST(_name, _sock_ind)				       \
+static struct attribute _name[] = {					       \
+	&hattr_c0_residency_input##_sock_ind.dattr.attr,		       \
+	&hattr_prochot_status##_sock_ind.dattr.attr,			       \
+	&hattr_smu_fw_version##_sock_ind.dattr.attr,			       \
+	&hattr_protocol_version##_sock_ind.dattr.attr,			       \
+	&hattr_cclk_freq_limit_input##_sock_ind.dattr.attr,		       \
+	&hattr_ddr_max_bw##_sock_ind.dattr.attr,			       \
+	&hattr_ddr_utilised_bw_input##_sock_ind.dattr.attr,		       \
+	&hattr_ddr_utilised_bw_perc_input##_sock_ind.dattr.attr,	       \
+	&hattr_fclk_input##_sock_ind.dattr.attr,			       \
+	&hattr_mclk_input##_sock_ind.dattr.attr,			       \
+	&hattr_clk_fmax##_sock_ind.dattr.attr,				       \
+	&hattr_clk_fmin##_sock_ind.dattr.attr,				       \
+	&hattr_pwr_current_active_freq_limit##_sock_ind.dattr.attr,	       \
+	&hattr_pwr_current_active_freq_limit_source##_sock_ind.dattr.attr,   \
+	NULL								       \
+}
+
+HSMP_DEV_ATTR_LIST(*sock0_dev_attr_list, 0);
+HSMP_DEV_ATTR_LIST(*sock1_dev_attr_list, 1);
+HSMP_DEV_ATTR_LIST(*sock2_dev_attr_list, 2);
+HSMP_DEV_ATTR_LIST(*sock3_dev_attr_list, 3);
+HSMP_DEV_ATTR_LIST(*sock4_dev_attr_list, 4);
+HSMP_DEV_ATTR_LIST(*sock5_dev_attr_list, 5);
+HSMP_DEV_ATTR_LIST(*sock6_dev_attr_list, 6);
+HSMP_DEV_ATTR_LIST(*sock7_dev_attr_list, 7);
+
+#define HSMP_ATTR_GRP(index, _list, _name, _dlist)		\
 static const struct attribute_group sock##index##_attr_grp = {	\
 	.bin_attrs = _list,					\
+	.attrs = _dlist,					\
 	.is_bin_visible = hsmp_is_sock_attr_visible,		\
+	.is_visible = hsmp_is_sock_dev_attr_visible,		\
 	.name = #_name,						\
 }
 
-HSMP_ATTR_GRP(0, sock0_attr_list, socket0);
-HSMP_ATTR_GRP(1, sock1_attr_list, socket1);
-HSMP_ATTR_GRP(2, sock2_attr_list, socket2);
-HSMP_ATTR_GRP(3, sock3_attr_list, socket3);
-HSMP_ATTR_GRP(4, sock4_attr_list, socket4);
-HSMP_ATTR_GRP(5, sock5_attr_list, socket5);
-HSMP_ATTR_GRP(6, sock6_attr_list, socket6);
-HSMP_ATTR_GRP(7, sock7_attr_list, socket7);
+HSMP_ATTR_GRP(0, sock0_attr_list, socket0, sock0_dev_attr_list);
+HSMP_ATTR_GRP(1, sock1_attr_list, socket1, sock1_dev_attr_list);
+HSMP_ATTR_GRP(2, sock2_attr_list, socket2, sock2_dev_attr_list);
+HSMP_ATTR_GRP(3, sock3_attr_list, socket3, sock3_dev_attr_list);
+HSMP_ATTR_GRP(4, sock4_attr_list, socket4, sock4_dev_attr_list);
+HSMP_ATTR_GRP(5, sock5_attr_list, socket5, sock5_dev_attr_list);
+HSMP_ATTR_GRP(6, sock6_attr_list, socket6, sock6_dev_attr_list);
+HSMP_ATTR_GRP(7, sock7_attr_list, socket7, sock7_dev_attr_list);
 
 static const struct attribute_group *hsmp_groups[] = {
 	&sock0_attr_grp,
-- 
2.34.1

