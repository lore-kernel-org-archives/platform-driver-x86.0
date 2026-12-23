Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045604;
	b=aCYuI9/Tmz/Odh8PmGj4LnkH5CRMXQmq+eTM+9QeTLMaYlloz4laMNBoCVEidXI2Eepb
	 9xgJnm53w7DWsjE8s+25j1jr55sTSP9m2S2arGILjqHahCzQH5XhdGOrzi2I8l5nR1Sxs
	 Dp+/T1odcWN1+CWyiRpnaImr83KUwcuTTsECSHRm4qL2tAnbcckNaVWYwd7OoNkXwu7ne
	 LsVivmDckNm4hxkL9hOhkaKRdlSt+3B/V6MmVXzGcfe7iWOBCuFbMIdxUPgmrHEMc8g0o
	 +aFJIpH/UHlI1uYswhSdGP1RFtFAbzR+VR+nxYdGXEv6zuNUm0abMFntrmtr49n8kWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045604;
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
	bh=HIxu2pdcdGfQjYiPZENAnmNyACilYuW/Q7VkYJRagpg=;
	b=ewnsiwotsCA6F930EobA0yNoayML7f4/09OOI7NreiYWBadoct8m49WtC0FmQdMBZuSY
	 HGpd/nXcPekULD+9SxPq++NveEVIIp1xM1Bss/yo7YbfSEqSeMUR3BEfGeTZHnpYF5Ege
	 z2p/52DXeNk5lXgYUdY5zrg5bsgBlS9ymESrTy9y3dj4CjgxL56FJU6+sl9Y4YoIZOBY6
	 q8OO2l5Q8bXNB/DRw9S6DgfRt/YIsMrZh/X+rQ9byszGDp15kvwA4/JAAJ/sxTBfiZnwg
	 yqFqJvcFemY+u6vA11EPpjUCQFRYYLarJ4Ubop/dN1Mfw6j1VKnm0vEOSHmp7AShFtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ryg4eOTM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011027.outbound.protection.outlook.com [52.101.62.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A20606A33B
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A20606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ryg4eOTM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YnyfH+PyYsl4ynwOx6A4K5OwBOuJvSBv0b24vCyiDaeBRwsARkPNUnLC1XrfpLnwbUjzVnsWEr9EJH/41L4qcDaO3nO8cuxGNeREhvYAlEWA10JgcJlCqqle1RGoU1VczE8HRFsEf2EPFKOaq+9uj1SaMWkYFYW8gXITPeZfdPEZZ3VZ2oBRxktfuktmn8GhGlEMqsvayoPj20dJAmor2TyERVDTopUErXEejeEVdM0eBzM5v57U0ld301p8d/Y6vGTWLrRrTUNrgAbYfGCVCtaqvQ5Kql1LUH8XNsDtQZ6J+DfENSyjGiclYX+mZ4jaYkrVdpVwX9cYmXAd1xTf8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIxu2pdcdGfQjYiPZENAnmNyACilYuW/Q7VkYJRagpg=;
 b=ZRcrbq0WPAB0KWsJ/+/6BzsoFEUWa49MiWUwbkWx7xHB2xehPQTzfIBjUJ+lCCuFDAUXWGhSnaktfxDSb4AgdkqTREmvdrnyeNq2SjS6AL+KdQ55J4wGbRuTawjH3DSt109kWyGWFWWZS9fZt22YBMhB3MaH6AbcFV2lw8VBiCQrCQ8KyFobE25N/JmAJKVesFbiH9bMT0xcMNz7mBMGjLj5tzRLyG1nhyKSSDP/O/TvWS2VFj+wzjfl6TQwHdePiY/B1lkVgq02iyU7qcgfU0Z2it32UOBqrYd+stvJv/4TDdkM98led0jfQ0Y2kwv1h/iEvFukSZ19osHNjl75rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIxu2pdcdGfQjYiPZENAnmNyACilYuW/Q7VkYJRagpg=;
 b=ryg4eOTMj6nYzPt7zrs8nTjQcO2qqPLDzaKuErmvbufa4EaGtg2N1EczDU4GgBGj2HSCFzKu08AUeDOoPlowhktqNG9L5O5DrCumhRd0It/Ww3UIYfmaV2T17iv2YWdnvBKV417fziM9Y1M2M0ft9Q/C8QROgw9gFFEQOLOc9n0=
Received: from PH8PR05CA0011.namprd05.prod.outlook.com (2603:10b6:510:2cc::28)
 by DS0PR12MB8219.namprd12.prod.outlook.com (2603:10b6:8:de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 17:06:33 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::56) by PH8PR05CA0011.outlook.office365.com
 (2603:10b6:510:2cc::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.3 via Frontend Transport; Wed, 23
 Dec 2026 17:06:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:32 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:29 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>, Erwan Velu <e.velu@criteo.com>
Subject: [PATCH v2 01/12] platform/x86/amd/hsmp: acpi: Move sysfs show handlers to common sysfs.c
Date: Wed, 23 Dec 2026 17:05:48 +0000
Message-ID: <447f386ba8d3d4e78fa641ecef94d61cebd1b545.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|DS0PR12MB8219:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ddebb56-69da-4927-9696-08df6117181d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|261021123027099003|261009223027099003|10067099003|261021121427099003|56012099006|261102123227099003|261022105027099003|261102130727099003|261028144727099003|261026121527099003|261026140227099003|11063799006|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	hIB/Q3uyUyIUZkfJ/c00t2ueaAOrZv2dBH9xsEqdi3nRyvXk5xiKC3Xwxao8jXC/S7pNBpO5Tk9y5TU1rPM++Pb8AEip4Bko8bht0vfQNNo/NbnmAtlXu2BtrIAIrwCINQhZq4YE3vBL9NSAPKsYHjcDLA0PfZAdoG3i7db3G08voV1pkAQYBSoXylg34R8+Bp1CjRQQL0cyTXG/MeghkcxbI+QEK7PXRymCSLGu+0LD3zxU34aWwRx6pkBzU9sE1hDw1rvu5/KyY6uzPTBxOj29LfXo8GjNX+QQKXukGS41+W6crzZNvJwq9tsUwVqmEhVpSFwZtOcpAIITkLDYHK96xJDI6fy4jdjoIbVtDuNiiRHX/fmS2OUfczpF4IIwpveqlfUD7Iv638Nyqc1UgRN5vdpXLcFK5kGWmb8rt2XuV/iclc839Z5i97segh/FniV5yWKqwRIUnGPJf1Nvz0Md676UJwjvrDX0PGdcIb+/jtaX2GOV7Fmi8eqfLyJmJjfnD8oA/XviZdpttQZH2RyBgo/o+A91nMRC3ljIY6EwDMRBN2CTf0z/w6NyJ40pfsiI9++f3kpq7rmdzTNs1TDwq1jV3yIkL80A6T7mJ2QbB6DaWaYgeCJE8TmzXs9SKMQEymTy4Ur4w/jUuqu8pXvkAFylOrGE0zsekEBhsEm6RMyUkp4zGOMTQ8fUmdv9jPjA58nA5Fc+ySeC1VFgcA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(261021123027099003)(261009223027099003)(10067099003)(261021121427099003)(56012099006)(261102123227099003)(261022105027099003)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(22082099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	l8jL5Lc/cgL6tMtzlv5rD8w3t/FGd6d9rl0HfXHzwhZLOx9LMU8gDNqmvJHqD44pDhs4YVrJJojryQ8O48M019ZLZ+UlOcfqeCu6ITZUy0k2BGT8fz33AgHK3+tVAJoSgH4hya/98TnukC9vJYAeY2NEJktmwzznOHjHDAvpmWRkjNNNLhWjYra0I96RtWIcKLJwbZ1Ujui6vKs/MwjeYGaUXXv3ZefouVQqpXN3jJfE3kz7l5307PsdJvfETKOKeEdCYCZRp6LqfZiP+0GnTgpzB6/VmkRSR6ZpB1M66XX0sy8v1C9kmOHCTvKpiu32wA+E7xJnJge6jKJJc8zEExym8QRxTnCnMV+4jqdQFhrqvSW5KvLJqzdUbBgbhkhKwO+SIYxmgjVbzctBoJOmiSBYFhp19rH3t+0asIlB9dNlmZ5Cohp7Gb32Hyn5o73v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:32.5332
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ddebb56-69da-4927-9696-08df6117181d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8219

From: Suma Hegde <Suma.Hegde@amd.com>

The telemetry sysfs show handlers (DDR BW, firmware version, FCLK/MCLK,
freq limits, etc.) are currently implemented in acpi.c. They are also
needed by the platform HSMP driver.

Move these handlers into a new common sysfs.c and expose their
declarations via sysfs.h, along with struct hsmp_sys_attr, the GENMASK
masks and the to_hsmp_sys_attr() macro, so that both the ACPI and
platform drivers can share them.

No functional change intended.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Co-developed-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 5/8 and part of 4/8):
- This is a new patch created in this series by splitting content from
  other patches.
- Move the show handlers to the new sysfs.c/sysfs.h as a preparation to
  upcoming patches.
- Build sysfs.o into hsmp_common and export the handlers in the AMD_HSMP
  namespace, instead of linking sysfs.o into both amd_hsmp and hsmp_acpi.
- Keep the GENMASK masks in sysfs.c instead of defining them in sysfs.h.
- Make this a pure move. The sock_ind selection is split out into the
  next patch.
- Add Co-developed-by/Signed-off-by for Erwan Velu.

 drivers/platform/x86/amd/hsmp/Makefile |   2 +-
 drivers/platform/x86/amd/hsmp/acpi.c   | 212 +----------------------
 drivers/platform/x86/amd/hsmp/sysfs.c  | 231 +++++++++++++++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h  |  48 +++++
 4 files changed, 281 insertions(+), 212 deletions(-)
 create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
 create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.h

diff --git a/drivers/platform/x86/amd/hsmp/Makefile b/drivers/platform/x86/amd/hsmp/Makefile
index ce8342e71f50d..21fc1d1855504 100644
--- a/drivers/platform/x86/amd/hsmp/Makefile
+++ b/drivers/platform/x86/amd/hsmp/Makefile
@@ -5,7 +5,7 @@
 #
 
 obj-$(CONFIG_AMD_HSMP)			+= hsmp_common.o
-hsmp_common-y				:= hsmp.o
+hsmp_common-y				:= hsmp.o sysfs.o
 hsmp_common-$(CONFIG_HWMON)		+= hwmon.o
 obj-$(CONFIG_AMD_HSMP_PLAT)		+= amd_hsmp.o
 amd_hsmp-y				:= plat.o
diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index 52e77c8bda58b..fbe9f5e82d59f 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -12,9 +12,6 @@
 #include <asm/amd/hsmp.h>
 
 #include <linux/acpi.h>
-#include <linux/array_size.h>
-#include <linux/bits.h>
-#include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/container_of.h>
 #include <linux/device.h>
@@ -35,6 +32,7 @@
 #include <uapi/asm-generic/errno-base.h>
 
 #include "hsmp.h"
+#include "sysfs.h"
 
 #define DRIVER_NAME		"hsmp_acpi"
 
@@ -56,11 +54,6 @@ static struct hsmp_plat_device *hsmp_pdev;
  */
 static struct kref hsmp_acpi_sock_kref;
 
-struct hsmp_sys_attr {
-	struct device_attribute dattr;
-	u32 msg_id;
-};
-
 static int amd_hsmp_acpi_rdwr(struct hsmp_socket *sock, u32 offset,
 			      u32 *value, bool write)
 {
@@ -293,8 +286,6 @@ static ssize_t hsmp_metric_tbl_acpi_read(struct file *filp, struct kobject *kobj
 	return hsmp_metric_tbl_read(sock, buf, count);
 }
 
-#define to_hsmp_sys_attr(_attr) container_of(_attr, struct hsmp_sys_attr, dattr)
-
 static umode_t hsmp_is_sock_attr_visible(struct kobject *kobj,
 					 const struct bin_attribute *battr, int id)
 {
@@ -380,207 +371,6 @@ static umode_t hsmp_is_sock_dev_attr_visible(struct kobject *kobj,
 	return 0;
 }
 
-static ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
-				    char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%u\n", data);
-}
-
-#define DDR_MAX_BW_MASK		GENMASK(31, 20)
-#define DDR_UTIL_BW_MASK	GENMASK(19, 8)
-#define DDR_UTIL_BW_PERC_MASK	GENMASK(7, 0)
-#define FW_VER_MAJOR_MASK	GENMASK(23, 16)
-#define FW_VER_MINOR_MASK	GENMASK(15, 8)
-#define FW_VER_DEBUG_MASK	GENMASK(7, 0)
-#define FMAX_MASK		GENMASK(31, 16)
-#define FMIN_MASK		GENMASK(15, 0)
-#define FREQ_LIMIT_MASK		GENMASK(31, 16)
-#define FREQ_SRC_IND_MASK	GENMASK(15, 0)
-
-static ssize_t hsmp_ddr_max_bw_show(struct device *dev, struct device_attribute *attr,
-				    char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_MAX_BW_MASK, data));
-}
-
-static ssize_t hsmp_ddr_util_bw_show(struct device *dev, struct device_attribute *attr,
-				     char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_UTIL_BW_MASK, data));
-}
-
-static ssize_t hsmp_ddr_util_bw_perc_show(struct device *dev, struct device_attribute *attr,
-					  char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_UTIL_BW_PERC_MASK, data));
-}
-
-static ssize_t hsmp_msg_fw_ver_show(struct device *dev, struct device_attribute *attr,
-				    char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu.%lu.%lu\n",
-			  FIELD_GET(FW_VER_MAJOR_MASK, data),
-			  FIELD_GET(FW_VER_MINOR_MASK, data),
-			  FIELD_GET(FW_VER_DEBUG_MASK, data));
-}
-
-static ssize_t hsmp_fclk_show(struct device *dev, struct device_attribute *attr,
-			      char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data[2];
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%u\n", data[0]);
-}
-
-static ssize_t hsmp_mclk_show(struct device *dev, struct device_attribute *attr,
-			      char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data[2];
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%u\n", data[1]);
-}
-
-static ssize_t hsmp_clk_fmax_show(struct device *dev, struct device_attribute *attr,
-				  char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(FMAX_MASK, data));
-}
-
-static ssize_t hsmp_clk_fmin_show(struct device *dev, struct device_attribute *attr,
-				  char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(FMIN_MASK, data));
-}
-
-static ssize_t hsmp_freq_limit_show(struct device *dev, struct device_attribute *attr,
-				    char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	return sysfs_emit(buf, "%lu\n", FIELD_GET(FREQ_LIMIT_MASK, data));
-}
-
-static const char * const freqlimit_srcnames[] = {
-	"cHTC-Active",
-	"PROCHOT",
-	"TDC limit",
-	"PPT Limit",
-	"OPN Max",
-	"Reliability Limit",
-	"APML Agent",
-	"HSMP Agent",
-};
-
-static ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute *attr,
-					   char *buf)
-{
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
-	unsigned int index;
-	int len = 0;
-	u16 src_ind;
-	u32 data;
-	int ret;
-
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
-	if (ret)
-		return ret;
-
-	src_ind = FIELD_GET(FREQ_SRC_IND_MASK, data);
-	for (index = 0; index < ARRAY_SIZE(freqlimit_srcnames); index++) {
-		if (!src_ind)
-			break;
-		if (src_ind & 1)
-			len += sysfs_emit_at(buf, len, "%s\n", freqlimit_srcnames[index]);
-		src_ind >>= 1;
-	}
-	return len;
-}
-
 /*
  * Bring up one ACPI HSMP socket: parse its ACPI table, run the mailbox
  * handshake and register its sysfs/hwmon interfaces.
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
new file mode 100644
index 0000000000000..5bb0486a48f71
--- /dev/null
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * AMD HSMP Platform Driver
+ * Copyright (c) 2026, AMD.
+ * All Rights Reserved.
+ *
+ * Common sysfs helpers shared by ACPI and platform HSMP drivers.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/export.h>
+#include <linux/sysfs.h>
+
+#include "hsmp.h"
+#include "sysfs.h"
+
+#define DDR_MAX_BW_MASK		GENMASK(31, 20)
+#define DDR_UTIL_BW_MASK	GENMASK(19, 8)
+#define DDR_UTIL_BW_PERC_MASK	GENMASK(7, 0)
+#define FW_VER_MAJOR_MASK	GENMASK(23, 16)
+#define FW_VER_MINOR_MASK	GENMASK(15, 8)
+#define FW_VER_DEBUG_MASK	GENMASK(7, 0)
+#define FMAX_MASK		GENMASK(31, 16)
+#define FMIN_MASK		GENMASK(15, 0)
+#define FREQ_LIMIT_MASK		GENMASK(31, 16)
+#define FREQ_SRC_IND_MASK	GENMASK(15, 0)
+
+static const char * const freqlimit_srcnames[] = {
+	"cHTC-Active",
+	"PROCHOT",
+	"TDC limit",
+	"PPT Limit",
+	"OPN Max",
+	"Reliability Limit",
+	"APML Agent",
+	"HSMP Agent",
+};
+
+ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", data);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_msg_resp32_show, "AMD_HSMP");
+
+ssize_t hsmp_ddr_max_bw_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_MAX_BW_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_ddr_max_bw_show, "AMD_HSMP");
+
+ssize_t hsmp_ddr_util_bw_show(struct device *dev, struct device_attribute *attr,
+			      char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_UTIL_BW_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_ddr_util_bw_show, "AMD_HSMP");
+
+ssize_t hsmp_ddr_util_bw_perc_show(struct device *dev, struct device_attribute *attr,
+				   char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(DDR_UTIL_BW_PERC_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_ddr_util_bw_perc_show, "AMD_HSMP");
+
+ssize_t hsmp_msg_fw_ver_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu.%lu.%lu\n",
+			  FIELD_GET(FW_VER_MAJOR_MASK, data),
+			  FIELD_GET(FW_VER_MINOR_MASK, data),
+			  FIELD_GET(FW_VER_DEBUG_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_msg_fw_ver_show, "AMD_HSMP");
+
+ssize_t hsmp_fclk_show(struct device *dev, struct device_attribute *attr,
+		       char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data[2];
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", data[0]);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_fclk_show, "AMD_HSMP");
+
+ssize_t hsmp_mclk_show(struct device *dev, struct device_attribute *attr,
+		       char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data[2];
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", data[1]);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_mclk_show, "AMD_HSMP");
+
+ssize_t hsmp_clk_fmax_show(struct device *dev, struct device_attribute *attr,
+			   char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(FMAX_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_clk_fmax_show, "AMD_HSMP");
+
+ssize_t hsmp_clk_fmin_show(struct device *dev, struct device_attribute *attr,
+			   char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(FMIN_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_clk_fmin_show, "AMD_HSMP");
+
+ssize_t hsmp_freq_limit_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%lu\n", FIELD_GET(FREQ_LIMIT_MASK, data));
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_freq_limit_show, "AMD_HSMP");
+
+ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute *attr,
+				    char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_socket *sock = dev_get_drvdata(dev);
+	unsigned int index;
+	int len = 0;
+	u16 src_ind;
+	u32 data;
+	int ret;
+
+	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	if (ret)
+		return ret;
+
+	src_ind = FIELD_GET(FREQ_SRC_IND_MASK, data);
+	for (index = 0; index < ARRAY_SIZE(freqlimit_srcnames); index++) {
+		if (!src_ind)
+			break;
+		if (src_ind & 1)
+			len += sysfs_emit_at(buf, len, "%s\n", freqlimit_srcnames[index]);
+		src_ind >>= 1;
+	}
+
+	return len;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_freq_limit_source_show, "AMD_HSMP");
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
new file mode 100644
index 0000000000000..6fdc221daa400
--- /dev/null
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -0,0 +1,48 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * AMD HSMP Platform Driver
+ * Copyright (c) 2025, AMD.
+ * All Rights Reserved.
+ *
+ * Header file for HSMP sysfs interface
+ */
+
+#ifndef HSMP_SYSFS_H
+#define HSMP_SYSFS_H
+
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/types.h>
+
+struct hsmp_sys_attr {
+	struct device_attribute dattr;
+	u32 msg_id;
+};
+
+#define to_hsmp_sys_attr(_dev_attr) \
+	container_of(_dev_attr, struct hsmp_sys_attr, dattr)
+
+ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
+			     char *buf);
+ssize_t hsmp_ddr_max_bw_show(struct device *dev, struct device_attribute *attr,
+			     char *buf);
+ssize_t hsmp_ddr_util_bw_show(struct device *dev, struct device_attribute *attr,
+			      char *buf);
+ssize_t hsmp_ddr_util_bw_perc_show(struct device *dev, struct device_attribute *attr,
+				   char *buf);
+ssize_t hsmp_msg_fw_ver_show(struct device *dev, struct device_attribute *attr,
+			     char *buf);
+ssize_t hsmp_fclk_show(struct device *dev, struct device_attribute *attr,
+		       char *buf);
+ssize_t hsmp_mclk_show(struct device *dev, struct device_attribute *attr,
+		       char *buf);
+ssize_t hsmp_clk_fmax_show(struct device *dev, struct device_attribute *attr,
+			   char *buf);
+ssize_t hsmp_clk_fmin_show(struct device *dev, struct device_attribute *attr,
+			   char *buf);
+ssize_t hsmp_freq_limit_show(struct device *dev, struct device_attribute *attr,
+			     char *buf);
+ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute *attr,
+				    char *buf);
+
+#endif /* HSMP_SYSFS_H */
-- 
2.34.1

