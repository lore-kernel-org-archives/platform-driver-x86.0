Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269546;
	b=U7zlVbN587Fe5nJBIWRFUzZNk2QDZphn9YA6Q/iJfI8P85PjCrYK84+LHlWl7xKvpmwf
	 SaaiEFp3ivMaaP9TCTQUGLeX1Wds0B325nqAJa7XAXC0icglg/KNoRZkUTNbzvkyDGINo
	 W9uz7P+VYQKDjWBrem3Z7gIe2yCnEeCOzNJ6rZm2k8q+zEtGrc7dV4/EzbeE8ZcVxSFii
	 ELa94nM5N2T4atHmkn7nunDwL46ATH4/9pDfgCkN6EtNxOlrTiEfjIssZecF09uuqUT9J
	 G8ObrT10cUk/2yurywkXEJjMhqx4yWzK1gBT1s23wjOrOhRg6jRfWYhtlr5B6Q2PkKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269546;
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
	bh=Oz/vbo9N9xpLZjjkEfrjOXyeow6hpJRRuggvKcTznEg=;
	b=wdtsGUyGp03ZCSiGkC+H85PQGbkERcDSQznjXmrDeVu92aGNBiXx6wIu3N1SLtoRIAE4
	 kkfoRnvfsJ0Te8NJIkP3jZ6XmJO4jE7zVk6+IPj10cWA87sl7vOvVZpf8oFzSdh5FzyyT
	 0sTyqh3N0MeBQLRNZ30+rOFvngJK+KLQ9jxZirnN9jtjONdadTJDJI371Au/RtyU40Jh4
	 bunKo8xasF7qUdpfBm5I9HzRItUEaS64H7CQsSwVgP3lCCDhQV4iTLrI7uL9/wZk97+3J
	 6HAY0utFRXpS55pQLWtmUuXLNZvKepa2sk46t+PMJHAqNU0QtXzKCSrMrTK9mxWQIqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EdFE+uBe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B923B606A680
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 17:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B923B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EdFE+uBe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=laYj7BAUMx7VIGyfbqR32syY9Hp7bv0ZUjehwX8EVBoG54LLwuOVkWjr4okmZcazbsatfoglbUFYRZr2bLRdFtWM4dCWYORUZ5F4dzpj61f/m09VQJlMUO52wlnCLY4EAvyV1/jMYohxCdRBJS2vbcHxP0xvyg1UJ88aNHye5f88dm4PyHnchZriRQVuHaTOzwM7jqfkHpsVsm0Cyx0V89Ux08ibjN5m1kK/UnxT6APtzNRGwOW/Om45r/kwPKaaFAMpDcXdQwIbVfXKQyOX/GipWvqmKHedYG5RZ/eXwAvgsF0+8bKlheEwWeROEjB5+Iou0ktzd4ZMzDsTJs9pNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oz/vbo9N9xpLZjjkEfrjOXyeow6hpJRRuggvKcTznEg=;
 b=wpBZVQWUsH4wMkBYHBwnn+1B1l2SKzEOlo95GcmBoDdawxpzJYm8lCNm9f+/t4t5R+DmPtGzmU0qh+YRkjHkzd7GZO1DGXEQbkDwufEiip+WwpdPGUOYUTThjBPhNbaz7bvRPCBdc4bNTT88kera+Xn/+y/x092HhPAt2kSuGPXWNzek62xrEv/7GEyM6+a/1Hy8LKUxI5CN8KXMbLc/qMVW87eo841x6D39RyWMlYjvnrvju2D0tjcySG3TwVo5mNOp4YSGMM+akHoV/aS4S5F7XHB09IzzhKgZUjXxfdA+QzW++wVVma7vjd44NQ0K9TuZRlw0SclKk4s3VxPqWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oz/vbo9N9xpLZjjkEfrjOXyeow6hpJRRuggvKcTznEg=;
 b=EdFE+uBeVy+Cdyu6lTcGSxSZG/O0V+h7sJdBhu6ySH4SZwDmk/plByC7uhcf1eUyqMhVulwx2FYUEIkOhcwBy6Ol/mKxo8zo0sAsEq1NAo5oOB/SsKOJpX5jr5gfarn23qBf7yqWubmBrZ6n7AG4gg8U6Q+m4oV0NyckFmVRY5I=
Received: from BN9PR03CA0673.namprd03.prod.outlook.com (2603:10b6:408:10e::18)
 by IA1PR12MB6332.namprd12.prod.outlook.com (2603:10b6:208:3e2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:32:21 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:408:10e:cafe::65) by BN9PR03CA0673.outlook.office365.com
 (2603:10b6:408:10e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:32:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:32:20 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:32:17 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>, <W_Armin@gmx.de>
CC: <platform-driver-x86@vger.kernel.org>, <mario.limonciello@amd.com>,
	<mpearson-lenovo@squebb.ca>, <prasanth.ksr@dell.com>,
	<Dell.Client.Kernel@dell.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v3 4/5] platform/x86/amd/wmi: aod: Add debug_cmd for raw AOD commands
Date: Mon, 14 Dec 2026 23:01:43 +0530
Message-ID: <20261214173144.1762957-5-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|IA1PR12MB6332:EE_
X-MS-Office365-Filtering-Correlation-Id: 69dbd9fa-4a0a-46a3-9630-08df5a083507
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|22082099003|18002099003|261028144727099003|10067099003|261009223027099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026140227099003|261102124527099003|261026121527099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ubX1Tj4323/H+RWahN6+2Jk2thVzq9BHTqUdF7Qu8IIaiCAw1OIM7XYISfZKhfXOmYpDE0QE1bOJV7JR4TOS9tNBI8j/HR4d0jnGH9ULnoQRmQJKTQ1kBgxkEz4Zp5QkArD1GTLQRMbMDCzKt/Vpxj31atg0iUMmjYRqPH2PEpSSuUBuhH82Lr/ykVq5kJPl1DWvAc1r5t0Uyg7Fz023Whi7uDbkTJJR5h83amRo5cw2f8LcuTmjGAQ2M1W5V7T9bz262qNWCnofb33jSUvNq7eXBBRRhG1NXTFUxbqXmg3573e4KDaxlqtHidDdgmjdQGU98MAZl4aOotAkX+BbSAxxmL1AGL1e3dL2J8Bnqyex4g8rQEnvlAT4V719I4GsoOCkroMkoFa/RMAI8S49cNbcIaUdS/NdYPwgh9SrJ0n08jIojFo4CzH6eX52IunspcjR0H6ZuFBX9bOhM+KdBrM/OsaWHNtC3eaHHcjxQ+BvgFsFaGZHw8wB7yaa9o51k7/T6AG2qnJLWXNdsroxwkE/VV0X54HlQ+mLS5sdpBEC9cqFixqOIAR+4J1QOolhw5GsK5jXsvVxnTg/awN+njdzu5ILqBy3PGRbcFHg2Upz73KOee9mEnSKOWOSQtx6NNVYU0fQ7io3pIUnbZvKpCTVJVE0MSkfF/AqoSG3/NbvjDrtZCUEkUJ934AZzV0BxqFpTAwO4WtBCVkoy5VIfA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(22082099003)(18002099003)(261028144727099003)(10067099003)(261009223027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261102124527099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lJUkKQPFWjvOaSWj2VNouRcQNm/UZ46dN0PO2kbQZVChNZG8IHTPAs375DxggEKSut6hfaKhTqLOgwrA0O3wxaxFbep2WJDHEOjbqnUUs+AMBLChrcgsXRnMaLhkf9G87/n+Z5GJm6AjMKJ44Zh8t6NIB06xGUezQ0QL8eNi7HCNN0N/LeI5Gy7JJO/lyfCpWmJfzX8iNAUW96dcj668w74V2kFm5q7BvwRUE21exdh5Kd3rW21vXgoMhdEKl/+mMk9sRTQMX7kErqHcrUrN9guR24BDvYD1Lg1RDW6BsDikW2cudLDlFkYDhOnvvd4t6+ORv4z/T0/SYlBKM78lW9jOOwlD8CAuRF0cBQXx9NqDzrool2DlbieB6/YP9OWQe5VAiVPiAjw6e1y4cN19u8IEY/yjNy1J13WMiq8He1ceELobq+ZNBrP3kWy1vXr7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:20.5385
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 69dbd9fa-4a0a-46a3-9630-08df5a083507
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6332

Only a few of the commands supported by the firmware are exposed as
firmware attributes. For debugging, platform bring-up and tools that need
other commands, there needs to be a way to apply any command.

Add the debug_cmd firmware attribute, which takes "<command id> <value>"
and applies the command. As the command ID and the value are not checked,
the attribute is only created when the driver is loaded with the
debug_support module parameter, and using it taints the kernel. The
status reported by the firmware for the last command can be read from
run_command_status in debugfs.

As this is the first driver where debug_cmd taints the kernel, mention in
the class ABI that this depends on the driver.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 .../testing/sysfs-class-firmware-attributes   |  2 +
 drivers/platform/x86/amd/wmi/aod.c            | 71 +++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Documentation/ABI/testing/sysfs-class-firmware-attributes
index eb7838f26bd6..6ce996b69466 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
+++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
@@ -431,6 +431,8 @@ Description:
 
 		Note that any changes to this attribute requires a reboot for changes to take effect.
 
+		Depending on the driver, using this attribute may taint the kernel.
+
 
 		HP specific class extensions - Secure Platform Manager (SPM)
 		--------------------------------
diff --git a/drivers/platform/x86/amd/wmi/aod.c b/drivers/platform/x86/amd/wmi/aod.c
index 280e5f50677e..be5e1553903a 100644
--- a/drivers/platform/x86/amd/wmi/aod.c
+++ b/drivers/platform/x86/amd/wmi/aod.c
@@ -27,6 +27,7 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
 #include <linux/seq_file.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
@@ -65,6 +66,10 @@
 /* WMI strings are aligned on a 2-byte boundary inside WMI buffers */
 #define AOD_WMI_STRING_ALIGN		2
 
+static bool debug_support;
+module_param(debug_support, bool, 0444);
+MODULE_PARM_DESC(debug_support, "Enable the debug_cmd firmware attribute for raw AOD commands");
+
 /*
  * GetObjectID/GetObjectID2 result: the length, followed by the ID and the
  * property arrays, followed by AOD_MAX_OID_COUNT WMI strings.
@@ -137,6 +142,8 @@ struct amd_aod_data {
 	struct amd_aod_minmax_result minmax;
 	bool supported[AOD_SETTING_MAX];
 	bool linear[AOD_SETTING_MAX];
+	u32 run_command_status;
+	bool run_command_status_valid;
 	struct device *class_dev;
 	struct kset *attr_kset;
 	struct amd_aod_fw_setting *fw_settings[AOD_SETTING_MAX];
@@ -808,6 +815,21 @@ static void amd_aod_debugfs_add_cmds(struct amd_aod_data *data, struct dentry *c
 	}
 }
 
+static int amd_aod_run_command_status_show(struct seq_file *s, void *unused)
+{
+	struct amd_aod_data *data = s->private;
+
+	guard(mutex)(&data->lock);
+
+	if (!data->run_command_status_valid)
+		return -ENODATA;
+
+	seq_printf(s, "0x%08x\n", data->run_command_status);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(amd_aod_run_command_status);
+
 static void amd_aod_debugfs_remove(void *dir)
 {
 	debugfs_remove(dir);
@@ -828,6 +850,8 @@ static void amd_aod_debugfs_init(struct amd_aod_data *data)
 	debugfs_create_file("get_object_id2", 0400, dir, data, &amd_aod_object_id2_fops);
 	debugfs_create_file("get_object_id_raw", 0400, dir, data, &amd_aod_object_id_raw_fops);
 	debugfs_create_file("get_object_id2_raw", 0400, dir, data, &amd_aod_object_id2_raw_fops);
+	debugfs_create_file("run_command_status", 0400, dir, data,
+			    &amd_aod_run_command_status_fops);
 
 	devm_add_action_or_reset(dev, amd_aod_debugfs_remove, dir);
 
@@ -845,6 +869,42 @@ static void amd_aod_debugfs_init(struct amd_aod_data *data)
 		amd_aod_debugfs_add_cmds(data, cmds, pkg);
 }
 
+/*
+ * Raw AOD command, "<command id> <value>". Unlike current_value, the
+ * command and the value are not checked, so this is only available with
+ * the debug_support module parameter.
+ */
+static ssize_t debug_cmd_store(struct kobject *kobj, struct kobj_attribute *attr,
+			       const char *buf, size_t count)
+{
+	struct amd_aod_data *data = dev_get_drvdata(kobj_to_dev(kobj->parent));
+	int cmd_id, value, ret;
+	u32 status;
+
+	/* Both values may be given in decimal or hexadecimal notation */
+	if (sscanf(buf, "%i %i", &cmd_id, &value) != 2)
+		return -EINVAL;
+
+	dev_warn_once(&data->wdev->dev, "Raw AOD command used, tainting kernel\n");
+	add_taint(TAINT_CPU_OUT_OF_SPEC, LOCKDEP_STILL_OK);
+
+	guard(mutex)(&data->lock);
+
+	data->run_command_status_valid = false;
+
+	ret = amd_aod_run_command(data, cmd_id, value, &status);
+	if (ret)
+		return ret;
+
+	/* The firmware status is reported in debugfs, see run_command_status */
+	data->run_command_status = status;
+	data->run_command_status_valid = true;
+
+	return count;
+}
+
+static struct kobj_attribute amd_aod_attr_debug_cmd = __ATTR_WO(debug_cmd);
+
 static void amd_aod_fw_attr_remove(void *_data)
 {
 	struct amd_aod_data *data = _data;
@@ -855,6 +915,8 @@ static void amd_aod_fw_attr_remove(void *_data)
 			kobject_put(&data->fw_settings[i]->kobj);
 	}
 
+	if (debug_support)
+		sysfs_remove_file(&data->attr_kset->kobj, &amd_aod_attr_debug_cmd.attr);
 	kset_unregister(data->attr_kset);
 	device_unregister(data->class_dev);
 }
@@ -909,6 +971,15 @@ static int amd_aod_fw_attr_init(struct amd_aod_data *data)
 		return -ENOMEM;
 	}
 
+	if (debug_support) {
+		ret = sysfs_create_file(&data->attr_kset->kobj, &amd_aod_attr_debug_cmd.attr);
+		if (ret) {
+			kset_unregister(data->attr_kset);
+			device_unregister(data->class_dev);
+			return ret;
+		}
+	}
+
 	ret = devm_add_action_or_reset(dev, amd_aod_fw_attr_remove, data);
 	if (ret)
 		return ret;
-- 
2.34.1

