Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045621;
	b=XOgl/JHQeTheg4ZH3xMQT1Wq5Lp8fMJUOg0wF6cPGX5JncAoOlP5SNs3HmyxYpa76hou
	 Nv+mYYk1s+re6e9UhFafP2bKOmjOhnRyBU+Ugu3SjkJTMMQMTppj5f5Ez+aofSJgvNLP2
	 Zi4cwtQbGjjYy+mWZmS3QnqGupYx5cE6OD2xycFIjJCudk6y9ET7s1K2b37Ci0+0QVt0D
	 aPAkBl51wGdhBzWLTyvZ0BzkJixGyHaDrqCaTxSlAJTOQdNoXRIcw7ufMcIUeJt0ddcB9
	 Z5Iyoo9ESTK32S5RbIV5rCclg50iXojE0f5nwLlF3KulTuo9woPN20DRegWiAi/XMow==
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
	bh=2FS6Oe87dh5N7S/gd8NVWXSX1eHfcJOYwPE8YUvJbO0=;
	b=GUkcJcVQ1s4v/1t9I4mn0fWbf5ba1UZTlZMoXionFxUG7DKIJdE919iiwDhBj9a3VYpm
	 MISVrfiS8zlus1vSta+wUID3k+Tz2Ps4PMPZWRX/5JijshgYMWJWmOmntevTA1aEPT6G0
	 xy2MPUzkDhUpS6TXZ/coSTkjBIe7V6YrHew9rFUvlI8G6Mtj9Ie2OVuETVS5M3jPsUn+A
	 kBIXlDt2rcTmbrA83W38DNdG5hilm3Qtq4YcnxdYBYN3fljnbXBY6+RWLPUEO5n2lusEl
	 cTslIrlCXh8Se9EdukmT/6aG8taTPcqgnGA+6dxYXdghWUrKtcqpDVwqrDfZW205XZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rpLrYj8d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.63
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012063.outbound.protection.outlook.com [40.107.200.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17112606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17112606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rpLrYj8d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n4HEhF4WVfbQ5Kg7/14Faiuel2pwEVs9+j+uJ+a3jVpAVaUplkXoTeupBzcYleYoviSz//yORrd/tjFfEpksHIRjrLRZxbXvGFTTzaGNH+GeIlCiw3VXIOWwQFlqAXAoXVQGiHxUFCaVm8bgp0ivzzNAcpP3auTq8npsr/4aHH7KALRM0UvmEP9H64LsgDr7AnQ5FfWv8A5OTHygoP1EvCLma2zau9WL/R8wRFTOxP9WiQTziaG8CJiawgTRHZqPFtLggQ6Box3QedAemanInKtl4x8Egyz6rHcEoxFcUo+PVGn0K3W/dL2VqrhFWmEuPCHC+C8OFI3gZBW2nTjP4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2FS6Oe87dh5N7S/gd8NVWXSX1eHfcJOYwPE8YUvJbO0=;
 b=DrR46PTI6hkpoi/oOuhFVgIR3QgPvgSdf8tyiSg87Nf3ugVvzNKrR1ryr5zYcYtb6xARjsYk7ZS+dOpUvn3h6O/Q0EoYL/9tDnAFXLOEmFekvlQBHKhY45/6A+G7geIyBNQ0Ry2UzIz+ub4Ezu21S2DQ66E7UFj5Y45ibV9L/b+1YS5AmuirTTw+c326Bc97TwL2HQ2NJjVqJDKKQFejCSF5HoJ8zIMxi/dw8nK4k3tmFSCFZ1BryUHPOmiZKyorT29XV4p72GMiFxAq0UWIQpF3OnYj8N1S2xZ/eb1FVvOICIc4wMjeVZuy3lFHtGcrduaGnQw69ZiN9KG+7iDzKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2FS6Oe87dh5N7S/gd8NVWXSX1eHfcJOYwPE8YUvJbO0=;
 b=rpLrYj8dNL7TOnzKg46kReHyUswQ5fff56tr43sGIhXzQCYgAtNDmDuuG8cmICcquidfu8Qw4nKLC9jdqR+fDnmeUp+WXbNVc0sgl8tQM2W2lEj6M9UvMUMZXvp7WMf/jmSLNQmwXj+PYXsPz2580UKKCQZvsQ/3CagHzZI5qnA=
Received: from PH8P221CA0054.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::24)
 by MN6PR12MB8491.namprd12.prod.outlook.com (2603:10b6:208:46f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:06:56 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::a5) by PH8P221CA0054.outlook.office365.com
 (2603:10b6:510:346::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:53 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:51 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 10/12] platform/x86/amd/hsmp: Add wr_msg_id for sysfs attribute visibility
Date: Wed, 23 Dec 2026 17:05:57 +0000
Message-ID: <46adea5dc56d705ca65e0ce72383a3f5ed88bc24.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|MN6PR12MB8491:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ebff062-e584-407a-af4f-08df6117248f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|56012099006|11063799006|22082099003|18002099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wZjf371UKL36prJ3gLwhDW7uycQyV1vAu3YsqX+V7mSGlhtNbnKvH3fSQL86yxyJX8QTcHFjNNJ+Sr6U1a8wdRBdcJsgZ6FH1kTWd61rY7w4ozfJTkivLj1JWWuqna9IAr59SRC6PXJogdbT1SWEjqV9kIVe1fIOKg4jrjIQ7oQeMoTcWSAh8oVD/CDRXNWJRiPMu20lDKDMVxJT2ON3feg0TBKgX0B/CieIiZOMJJAS36Qr9JsOIPp0KwmQxnnAXIn6hhvNSLpryd2PIQbGSd9w9JJUoIhITE/BSm7iBjsLEMESuVY59bEAZ9L6UdsMcd2e0es849ypKjjqGHuH1fAU1shGTvJlhufMebOwet3ZoA+ft076YMs6YtCKRsx6gfsc98UHeLWlVRP5hrCnw6e9GCvGDt4Wb1RiMOLs08NI/Ngt8ed6YUmz2q3XIrPViSRbDXgC7LSl/IUDjHCTC7eYheiVyuMR1bDjXvdWKpqd676djGyYLY35k7id9taQV/FltSNMPq48hdNedagQLt51ylrFfUVShCyot0wg5phQDIURwO7PCGs3QUVRKJ3LbCS7bqa5gQVXgI0Xr6mom5sWnYc00gGhDjKLfcoItP8qMn/EEV4yQPBlkeMcJUfYcfkQjbmIk6q6RYg63Ffxm76jO/G9/B8IVLLPpdTShUf43s6sTSWScrpPoiCNc6QKKS04t6cxbbaOfNJJS6ntTg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FEcGLNTrUFf1pLevAa166b1yYIecbMgH4g5gLSe0j6zx4EIl24TK6rOcC9BHftkUzEuyTIjmmynb0V521Ql3Ri6a14LO9NuLStQ0x+p9kxvu7tioparLhMSMJI74EoZzouVltS1Y3aDufzgNWqrYi5GdTvbhRQe35EZLX4QeAtDYZCempP66ykYDkbpjV5MFGVUfgY6dc8Tu5bS164rMqdzSnESo19OeBWae6GcgqDIJMlnoiDVXPF3dR2L3laGt2bxsknYgcBMYyvtp7BnGvHlhLWzo6S4p944Sy4aVZ388GlQ6DzOqPkCMUTsxhk88lkPyLB1n/RPVqdqN7LsfJSYMzHil1UbFyGxyEllU0Y/fIYeSui3wfGzSotx1yPb3Y24Yb9uHd0RdbD0GH+0D8bDrZ9RCinqn8RWqH50LRUba2Pxi1dsPlwLfmksCwmf3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:53.4417
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ebff062-e584-407a-af4f-08df6117248f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8491

From: Suma Hegde <Suma.Hegde@amd.com>

RW sysfs attributes may use different GET and SET message IDs. Add
wr_msg_id to hsmp_sys_attr and consult it from the ACPI and platform
is_visible helpers when deciding write mode. Add HSMP_DEV_ATTR_W for
write-only attributes that only have a store handler.

Extend HSMP_SYS_ATTR in sysfs.h with the write message ID. The ACPI
and platform wrappers still differ in symbol name and socket index.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 7/8):
- The visibility helper is shared now, so only sysfs.c checks
  wr_msg_id. v1 had to change the ACPI and platform is_visible helpers
  separately.
- HSMP_SYS_ATTR() and the sock_ind field are added earlier in the
  series, so this patch only extends HSMP_SYS_ATTR() with the write
  message ID.

 drivers/platform/x86/amd/hsmp/acpi.c  | 13 ++++++++--
 drivers/platform/x86/amd/hsmp/plat.c  | 37 ++++++++++++++++++++++-----
 drivers/platform/x86/amd/hsmp/sysfs.c |  2 +-
 drivers/platform/x86/amd/hsmp/sysfs.h | 20 ++++++++++-----
 4 files changed, 56 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index b2396b12bf007..fe1f742d8c802 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -463,8 +463,17 @@ static const struct bin_attribute *hsmp_attr_list[] = {
 	NULL
 };
 
-#define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode)	\
-	HSMP_SYS_ATTR(_name, _name, _mode, _show, NULL, U16_MAX, _msg_id)
+#define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode)			\
+	HSMP_SYS_ATTR(_name, _name, _mode, _show, NULL, U16_MAX,	\
+		      _msg_id, _msg_id)
+
+#define HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode) \
+	HSMP_SYS_ATTR(_name, _name, _mode, _show, _store, U16_MAX,	\
+		      _rd_msg_id, _wr_msg_id)
+
+#define HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode)			\
+	HSMP_SYS_ATTR(_name, _name, _mode, NULL, _store, U16_MAX,	\
+		      _msg_id, _msg_id)
 
 HSMP_DEV_ATTR(c0_residency_input, HSMP_GET_C0_PERCENT, hsmp_msg_resp32_show, 0444);
 HSMP_DEV_ATTR(prochot_status, HSMP_GET_PROC_HOT, hsmp_msg_resp32_show, 0444);
diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index ba9cf782a9c53..d0ca22d11c4ca 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -140,12 +140,37 @@ HSMP_BIN_ATTR(5, *sock5_attr_list);
 HSMP_BIN_ATTR(6, *sock6_attr_list);
 HSMP_BIN_ATTR(7, *sock7_attr_list);
 
-#define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, _sock_ind)	\
-static struct hsmp_sys_attr hattr_##_name##_sock_ind = {	\
-	.dattr = __ATTR(_name, _mode, _show, NULL),		\
-	.sock_ind = _sock_ind,					\
-	.msg_id = _msg_id,					\
-}
+#define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, _sock_ind)		\
+	HSMP_SYS_ATTR(_name##_sock_ind, _name, _mode, _show, NULL,	\
+		      _sock_ind, _msg_id, _msg_id)
+
+#define HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, _sock_ind) \
+	HSMP_SYS_ATTR(_name##_sock_ind, _name, _mode, _show, _store,	\
+		      _sock_ind, _rd_msg_id, _wr_msg_id)
+
+#define HSMP_DEV_ATTR_RW_X8(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode) \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 0); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 1); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 2); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 3); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 4); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 5); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 6); \
+HSMP_DEV_ATTR_RW(_name, _rd_msg_id, _wr_msg_id, _show, _store, _mode, 7)
+
+#define HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, _sock_ind)	\
+	HSMP_SYS_ATTR(_name##_sock_ind, _name, _mode, NULL, _store,	\
+		      _sock_ind, _msg_id, _msg_id)
+
+#define HSMP_DEV_ATTR_W_X8(_name, _msg_id, _store, _mode) \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 0); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 1); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 2); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 3); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 4); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 5); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 6); \
+HSMP_DEV_ATTR_W(_name, _msg_id, _store, _mode, 7)
 
 #define HSMP_DEV_ATTR_X8(_name, _msg_id, _show, _mode) \
 HSMP_DEV_ATTR(_name, _msg_id, _show, _mode, 0); \
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index 1f3ad159f6ad3..9ea1a154939b0 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -262,7 +262,7 @@ umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hat
 
 	if ((mode & 0444) && is_read_msg_enabled(sock, hattr->msg_id))
 		enabled |= mode & 0444;
-	if ((mode & 0200) && is_write_msg_enabled(sock, hattr->msg_id))
+	if ((mode & 0200) && is_write_msg_enabled(sock, hattr->wr_msg_id))
 		enabled |= mode & 0200;
 
 	return enabled;
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index 27cbe98cc8d66..c4e4c98b36054 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -19,18 +19,24 @@ struct hsmp_socket;
 struct hsmp_sys_attr {
 	struct device_attribute dattr;
 	u16 sock_ind;
-	u32 msg_id;
+	u32 msg_id;	/* message ID used for read / GET enable checks */
+	u32 wr_msg_id;	/* message ID used for write / SET enable checks */
 };
 
 #define to_hsmp_sys_attr(_dev_attr) \
 	container_of(_dev_attr, struct hsmp_sys_attr, dattr)
 
-/* Build one hsmp_sys_attr. Callers pick the C symbol (_var) and socket index. */
-#define HSMP_SYS_ATTR(_var, _name, _mode, _show, _store, _sock_ind, _msg_id)	\
-static struct hsmp_sys_attr hattr_##_var = {					\
-	.dattr = __ATTR(_name, _mode, _show, _store),				\
-	.sock_ind = _sock_ind,							\
-	.msg_id = _msg_id,							\
+/*
+ * Build one hsmp_sys_attr. Callers pick the C symbol (_var) and socket
+ * index; msg_id is the GET/read id and wr_msg_id is the SET/write id.
+ */
+#define HSMP_SYS_ATTR(_var, _name, _mode, _show, _store, _sock_ind,	\
+		      _rd_msg_id, _wr_msg_id)				\
+static struct hsmp_sys_attr hattr_##_var = {				\
+	.dattr = __ATTR(_name, _mode, _show, _store),			\
+	.sock_ind = _sock_ind,						\
+	.msg_id = _rd_msg_id,						\
+	.wr_msg_id = _wr_msg_id,					\
 }
 
 ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
-- 
2.34.1

