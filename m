Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269566;
	b=LKKW6HCTEmg0wsOKNvLBsP5lcClc0kfNCQ7sq28MDhiJQ9eXFrfYR1oOq7KZr018tVO1
	 bNEDxWenOF7rVp1SBy6b+Nzd25Sw66ukCkHf50g5wCiQHPr8QeYV1gc7mwdn6AE8qrkl0
	 e9fmVG8IcGPWNuBgJlIlRqheBTNcvRboASoeicEZahp1sfFanFj4J15sI6DNW86K7WTyv
	 SOUNYD3wBON6/McS443Szm0egm4GIp9q5CFLN4Ry0qUvg25oeqpV9G3Gr2zDjj+YMqhmi
	 S1cqvv00lC2HHGtqzkt6bpY5gIQxxAsg2CYd8uTsCqvyi11jUWmkbDtSEGarD8f77GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269566;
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
	bh=AmL/Edu98oExtlljBia6DFp+8YJAmJAK+1izQrf6mHE=;
	b=RwqWWcXYthzva/YtAEDlY+iEvYxks68yzVRRuC64MZFD0/tNu8szceEb1ODUArViG6E+
	 o1wbnwaRrWmR9rcqkkT9O231QW5CT5w59fLH1K5oPpZF1cgDSLwz793IKcPKGfiHNZmU9
	 p2dSlMdLxfJcPn/yVHDb1hCfD/eqt+Heuf6rRrn/Dk+KHbR9sZuoLcNCz+lJso3n0Mp0w
	 6jKkB9HAxn4DKXyVNDOtBrwn0EB9lLeciTO0eE4UPRMnHh3xN4SWBpo+3fNatBhrQWaDr
	 2TyFcHXc94BkLC/3iLqHolvMpQRdiy8VdH2UUfI01P81l0xLp23N01vyShDxYdSqL4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1neeRiwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.18
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB58F606A6A2
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 17:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB58F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1neeRiwu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJs3QZzeeijycZTSTwtXD6tIIcNjTTgL6blKH5tjGMEviKG27ww3ZQohUTHKChSCdCJVRkCP92dY9x0HX8SGv0UEtEcIDEk2kf+5ePtWsgZsCE8Q4ey/WqMEgeK1Ufs6m4qEdlHnM8iBe3EPkAyPTl+9tHGhpyhr4mWR48G27ZmZUi2sC1nvsGBjW8IypREMlQvQVkuIpZK6oWPqrL9w4Ch9eTmFlqO2JWPv5zjldBYsRHXkrac6zQGig1VN2qaj1pP0ax60OgaJdocW/ObQs7kht0VssfN8M0zYn49WTlMKFKeiHdbRAOniNO7pfs1q6HND3f4YDqVC1Cv+oST6OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AmL/Edu98oExtlljBia6DFp+8YJAmJAK+1izQrf6mHE=;
 b=NvIJ8ckNH3OdHM+djD874Owa5eWSMNqnYcJ1tXTP7Cz9tFHLVL7vbBshd8t6Yv19cx3RyhOhZCjZpTvT9KV47+JquWiBy4LeNXkjX88Hz3Qku2dv4iGhHbq8QawkbU1+FN34B+bJNgFvCOfnHvPPWQC5OGpSXDc1ln6XNPTrLu2DCgZ5QfuPgvpSgS89WyBko9800G3u5Go25NEt5GhT9kLl33j1cdys0L6gurEAPlSxV1Bg+JJi5YAqQGO0Lll8yarOiS0CruhvgPYQUmd+Ku11/JMnovp4cihbjEdxFUeNo+UFbZl85xfRxnbW8SICjxQVLVClzg+chJSe+eurig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AmL/Edu98oExtlljBia6DFp+8YJAmJAK+1izQrf6mHE=;
 b=1neeRiwu1KofwTTQG3ilYC0nldmHYJz4b7RtoKTf2pG+K/65yk9K7xODSEs2jc2lccTPJobSloNBoInqqSsE2nyl3ZW0e3nNSZbawmsbQlj7Y43Ijkxwua77U33wb942sphxDagMKPET9TtanwHJopGQjGg6Mx8+Gq4sTNFgwb4=
Received: from BLAP220CA0018.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::23)
 by DS0PR12MB8041.namprd12.prod.outlook.com (2603:10b6:8:147::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 17:32:18 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::22) by BLAP220CA0018.outlook.office365.com
 (2603:10b6:208:32c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 17:32:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000043.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:32:17 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:32:14 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <W_Armin@gmx.de>
CC: <platform-driver-x86@vger.kernel.org>, <mario.limonciello@amd.com>,
	<mpearson-lenovo@squebb.ca>, <prasanth.ksr@dell.com>,
	<Dell.Client.Kernel@dell.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v3 3/5] platform/x86/amd/wmi: aod: Add read-only debugfs interface
Date: Mon, 14 Dec 2026 23:01:42 +0530
Message-ID: <20261214173144.1762957-4-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|DS0PR12MB8041:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c624c4f-e283-467e-eca6-08df5a083357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dxtHEUbVcFjRZXqJA+mxJ62KcfGLVkKZpUr0ApFHICkVWHEjZm7ValTzMZeU/HUyg3f/NzWw5B1QsIcsP0aKvNwugyE43k8V2Z9rYDLJdBLGqu5P6R/1Z0IuFgUDPekEMdSX6Iqy7Fj9GVEXdwDUs7XtZknZIe52HDzSGl5pYkBeXvEc2qn9MlJXLyBUVP8LsGQFqNAR/qPMmg5tHlvVysaVOetlsjZ7EB1OoGGwqFEYiKs7r/FZ+FqeUn2SHVhGoxk9wcee+Wkm7gplsXe0jSTrEk6jEGqNzV6jivvtV2KAhGfhlG3N1nFjyBhuXg+kgP4tXyDVfPBf/1CWiHtqBhL6G1Xj2Xs9cxBiCDGSvlwAoVNPGH4P767dhrslwOVSsVJR7V8DjaOjCrafxzNp9cGinIaQAZv5UK/Vo0Ceii0lumc0AY00gpqAlYPHjqxL6tMh8QOxXfD0jk4MfU773ZwgRgOgIJWJW/CnyYxPaIFrt/0XUdySP143rOavcIe36MQ6asFT1hw+pFOj2FXQvpvEmdWztGmCGVE+HoEVYVCfk+/08uMSkwrGsNzVxNNqQfOO1IdH81PZbr6Y4syVACq1La4SVRRhwf6KTFTnOeV8Wl4Oqq9LdfeXAvt1d1gSGrg3RdlZLMfnQNOAPsB9ddvBDZDDrSmSPQx5wB9ds9In6Vbl0ub1FGyWuqTxElyBEA3r3CEcmCvn6eEEAn3lng==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RZrkDwAsRGfQ+DRNpPYIuni0LGNSNR9jJUZS4J0Mptyts6M/y5zWK1Z04AKVb/Fyp+7qUTrLkhThLsPeOKm2g5Z/6e8FKfbyW8fvtNgIoiSbnVEI1vNwA1k9RMEWazm3oUnJSyrbqco03D4hoh4Hzn7fnz4SwxmOtZ6+e+VVkQ93q0kVdk8BAWBkukvSJEyxNgOXIdBISzrVA/JwxZRtvsKOnelK3rXO1MbcRKcdDUpHIXbENFD7PaHEF4PYzDR5g/I/kei9DgnXkq16IezJj1/zGhmFHBVLhge6V3n1gzrBQRXQHUAmJz2ru2Ke/f63tuoUKNIYQh3/TplUJ0AwdyS+SFLhI8aMuO9PDH6sc29OYmMD7dNE5lUn5AJS2Q/HskQEhPcGOd4qPvYmWI/NufY7aIGCREOIId0uI3VCu+LIAw1K3xgSdkMSoatuSOtF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:17.7183
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c624c4f-e283-467e-eca6-08df5a083357
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8041

The AOD firmware supports many more commands than the ones exposed as
firmware attributes, and the set of commands differs between platforms.
For debugging and platform bring-up it is useful to see what the
firmware reports for all of them.

Add debugfs files to read the interface version and the lists of
supported commands, in text and in binary form. For each listed command,
add a directory cmds/<command id>/ with the range (minmax) or the
discrete values (dvalues) reported by the firmware, depending on the
property flag of the command.

All files are read-only, so they can also be read when the kernel is
locked down. This interface is not a stable ABI.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/wmi/aod.c | 224 +++++++++++++++++++++++++++++
 1 file changed, 224 insertions(+)

diff --git a/drivers/platform/x86/amd/wmi/aod.c b/drivers/platform/x86/amd/wmi/aod.c
index 251896bb7429..280e5f50677e 100644
--- a/drivers/platform/x86/amd/wmi/aod.c
+++ b/drivers/platform/x86/amd/wmi/aod.c
@@ -12,12 +12,14 @@
 #include <linux/cleanup.h>
 #include <linux/compiler_attributes.h>
 #include <linux/container_of.h>
+#include <linux/debugfs.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
 #include <linux/device/devres.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/firmware_attributes.h>
+#include <linux/fs.h>
 #include <linux/gfp_types.h>
 #include <linux/kdev_t.h>
 #include <linux/kobject.h>
@@ -25,7 +27,10 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/seq_file.h>
+#include <linux/sizes.h>
 #include <linux/slab.h>
+#include <linux/sprintf.h>
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -137,6 +142,12 @@ struct amd_aod_data {
 	struct amd_aod_fw_setting *fw_settings[AOD_SETTING_MAX];
 };
 
+/* One command in debugfs, cmds/<command id>/ */
+struct amd_aod_dbg_cmd {
+	struct amd_aod_data *data;
+	u32 cmd_id;
+};
+
 /* A setting exposed as a firmware attribute */
 struct amd_aod_fw_setting {
 	struct kobject kobj;
@@ -623,6 +634,217 @@ static const struct kobj_type amd_aod_fw_setting_ktype = {
 	.default_groups = amd_aod_fw_setting_groups,
 };
 
+static int amd_aod_version_show(struct seq_file *s, void *unused)
+{
+	struct amd_aod_data *data = s->private;
+
+	seq_printf(s, "%u\n", data->version);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(amd_aod_version);
+
+static void amd_aod_oid_print(struct seq_file *s, const struct amd_aod_oid_package *pkg,
+			      bool raw)
+{
+	u32 i;
+
+	if (raw) {
+		seq_write(s, pkg, sizeof(*pkg));
+		return;
+	}
+
+	seq_printf(s, "Length: %u\n\n", pkg->length);
+	for (i = 0; i < pkg->length; i++)
+		seq_printf(s, "[%2u] ID=%-8u property=%u  \"%s\"\n",
+			   i, pkg->id[i], pkg->property[i], pkg->id_string[i]);
+}
+
+static int amd_aod_oid_show(struct seq_file *s, u32 method_id, bool raw)
+{
+	struct amd_aod_data *data = s->private;
+	struct amd_aod_oid_package *pkg;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	pkg = kzalloc_obj(*pkg);
+	if (!pkg)
+		return -ENOMEM;
+
+	ret = amd_aod_get_object_id(data, method_id, pkg);
+	if (!ret)
+		amd_aod_oid_print(s, pkg, raw);
+
+	kfree(pkg);
+
+	return ret;
+}
+
+/*
+ * The command lists do not fit into the default seq_file buffer, use a
+ * larger one so that the firmware is only called once per read.
+ */
+#define AOD_OID_SHOW_SIZE	SZ_8K
+
+#define AMD_AOD_OID_ATTRIBUTE(__name)						\
+static int __name##_open(struct inode *inode, struct file *file)		\
+{										\
+	return single_open_size(file, __name##_show, inode->i_private,		\
+				AOD_OID_SHOW_SIZE);				\
+}										\
+										\
+static const struct file_operations __name##_fops = {				\
+	.owner		= THIS_MODULE,						\
+	.open		= __name##_open,					\
+	.read		= seq_read,						\
+	.llseek		= seq_lseek,						\
+	.release	= single_release,					\
+}
+
+static int amd_aod_object_id_show(struct seq_file *s, void *unused)
+{
+	return amd_aod_oid_show(s, AOD_GET_OBJECT_ID, false);
+}
+AMD_AOD_OID_ATTRIBUTE(amd_aod_object_id);
+
+static int amd_aod_object_id2_show(struct seq_file *s, void *unused)
+{
+	return amd_aod_oid_show(s, AOD_GET_OBJECT_ID2, false);
+}
+AMD_AOD_OID_ATTRIBUTE(amd_aod_object_id2);
+
+static int amd_aod_object_id_raw_show(struct seq_file *s, void *unused)
+{
+	return amd_aod_oid_show(s, AOD_GET_OBJECT_ID, true);
+}
+AMD_AOD_OID_ATTRIBUTE(amd_aod_object_id_raw);
+
+static int amd_aod_object_id2_raw_show(struct seq_file *s, void *unused)
+{
+	return amd_aod_oid_show(s, AOD_GET_OBJECT_ID2, true);
+}
+AMD_AOD_OID_ATTRIBUTE(amd_aod_object_id2_raw);
+
+static int amd_aod_cmd_dvalues_show(struct seq_file *s, void *unused)
+{
+	const struct amd_aod_dbg_cmd *cmd = s->private;
+	struct amd_aod_data *data = cmd->data;
+	const struct amd_aod_dvalues_result *res = &data->dvalues;
+	u32 i, count;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = amd_aod_get_dvalues(data, cmd->cmd_id);
+	if (ret)
+		return ret;
+
+	count = le32_to_cpu(res->length);
+	seq_printf(s, "id: %u\n", le32_to_cpu(res->id));
+	seq_printf(s, "current_value: %u\n", le32_to_cpu(res->current_value));
+	seq_printf(s, "length: %u\n", count);
+	seq_puts(s, "dvalues:");
+	for (i = 0; i < min(count, AOD_DVALUES_COUNT); i++)
+		seq_printf(s, " %u", le32_to_cpu(res->dvalues[i]));
+	seq_putc(s, '\n');
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(amd_aod_cmd_dvalues);
+
+static int amd_aod_cmd_minmax_show(struct seq_file *s, void *unused)
+{
+	const struct amd_aod_dbg_cmd *cmd = s->private;
+	struct amd_aod_data *data = cmd->data;
+	const struct amd_aod_minmax_result *res = &data->minmax;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = amd_aod_get_minmax_stepping(data, cmd->cmd_id);
+	if (ret)
+		return ret;
+
+	seq_printf(s, "value: %u\ncurrent_value: %u\nmin: %u\nmax: %u\nstepping: %u\n",
+		   le32_to_cpu(res->id), le32_to_cpu(res->current_value),
+		   le32_to_cpu(res->min), le32_to_cpu(res->max), le32_to_cpu(res->stepping));
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(amd_aod_cmd_minmax);
+
+/*
+ * One read-only directory per listed command, so that the range or the
+ * discrete values can be read without writing the command ID first.
+ */
+static void amd_aod_debugfs_add_cmds(struct amd_aod_data *data, struct dentry *cmds,
+				     const struct amd_aod_oid_package *pkg)
+{
+	struct device *dev = &data->wdev->dev;
+	struct amd_aod_dbg_cmd *cmd;
+	struct dentry *dir;
+	char name[16];
+	u32 i;
+
+	for (i = 0; i < pkg->length; i++) {
+		if (!pkg->id[i])
+			continue;
+
+		cmd = devm_kzalloc(dev, sizeof(*cmd), GFP_KERNEL);
+		if (!cmd)
+			return;
+
+		cmd->data = data;
+		cmd->cmd_id = pkg->id[i];
+
+		scnprintf(name, sizeof(name), "0x%08x", cmd->cmd_id);
+		dir = debugfs_create_dir(name, cmds);
+
+		if (pkg->property[i] == AOD_PROPERTY_LINEAR)
+			debugfs_create_file("minmax", 0400, dir, cmd, &amd_aod_cmd_minmax_fops);
+		else
+			debugfs_create_file("dvalues", 0400, dir, cmd, &amd_aod_cmd_dvalues_fops);
+	}
+}
+
+static void amd_aod_debugfs_remove(void *dir)
+{
+	debugfs_remove(dir);
+}
+
+static void amd_aod_debugfs_init(struct amd_aod_data *data)
+{
+	struct amd_aod_oid_package *pkg __free(kfree) = kzalloc_obj(*pkg);
+	struct device *dev = &data->wdev->dev;
+	struct dentry *dir, *cmds;
+	char name[64];
+
+	scnprintf(name, sizeof(name), "%s-%s", DRIVER_NAME, dev_name(dev));
+	dir = debugfs_create_dir(name, NULL);
+
+	debugfs_create_file("query_version", 0400, dir, data, &amd_aod_version_fops);
+	debugfs_create_file("get_object_id", 0400, dir, data, &amd_aod_object_id_fops);
+	debugfs_create_file("get_object_id2", 0400, dir, data, &amd_aod_object_id2_fops);
+	debugfs_create_file("get_object_id_raw", 0400, dir, data, &amd_aod_object_id_raw_fops);
+	debugfs_create_file("get_object_id2_raw", 0400, dir, data, &amd_aod_object_id2_raw_fops);
+
+	devm_add_action_or_reset(dev, amd_aod_debugfs_remove, dir);
+
+	if (!pkg)
+		return;
+
+	cmds = debugfs_create_dir("cmds", dir);
+
+	guard(mutex)(&data->lock);
+
+	if (!amd_aod_get_object_id(data, AOD_GET_OBJECT_ID, pkg))
+		amd_aod_debugfs_add_cmds(data, cmds, pkg);
+
+	if (!amd_aod_get_object_id(data, AOD_GET_OBJECT_ID2, pkg))
+		amd_aod_debugfs_add_cmds(data, cmds, pkg);
+}
+
 static void amd_aod_fw_attr_remove(void *_data)
 {
 	struct amd_aod_data *data = _data;
@@ -769,6 +991,8 @@ static int amd_aod_probe(struct wmi_device *wdev, const void *context)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to create the firmware attributes\n");
 
+	amd_aod_debugfs_init(data);
+
 	return 0;
 }
 
-- 
2.34.1

