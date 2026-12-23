Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045616;
	b=UZZk9e3az4muf85Fpota7+yUrdjxJaWRg8uQBh0B+oSb9sVmAJ7lr2UumGlBB1m48yqC
	 Cf1vOM0m5EHVNaBqW6qC+URP0ReuNaHnUXwAMWE7Oyyb5F/XFMpNTbB9WclKJZ1+5s/XO
	 wwap/9t/hLENWh7XUTlVRHPJNv/GqoaQ1/m+pxLsv50bo5/a8kTWkLvNz6t+lxbfjbWog
	 5mknAc/niYQMSbTaIhEe8RCHp9RU1x74y3VJyloSq3ioDgH+rhpAxI1HT2/i53fFqd/mN
	 1fLIHDGOm+z1jwUaFpejJCmTyqpmG8IUBfd927Q4hYbI4vo79ohHWH39rCdbdfhrgrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045616;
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
	bh=QuTGd57trg2G+Jrl9muAg6+DGXXkVw/Urux4AFRIHtQ=;
	b=xPRbmS+N1wyAc6ur2olIWYiFGAkOeeaVfV2FWav/u35UIEBTSKK9bNrgoCiu8cTSDTbS
	 ODYJeXkScd0wfv4tcjuFsgz6AdAht5ZhmiaFfoBGyEwcDhJcuZzebwLew4I50j2rMD6ks
	 OEGuYfVuKJDxMqNTbW1+ZizaHaysLaF+tBmGUp2h7Ou+x1fy70SWwVLRFtFAtYKSJfwAb
	 tyqpSnwVyWEw4mkJQVwOB/WJxHHbg3SFCXGGGtuPDrKlcVHEYURpmWikaJbir9lSGliAk
	 eVxSV6EmCBBFoj8tlj3v/n6v6VaNjw7ngawkWw77ANOxi3YGJRfQocGVpIJJgaJolAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FGXmVQ4e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.0
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011000.outbound.protection.outlook.com [52.101.52.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A8C606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FGXmVQ4e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibOMSowH0gflDNZBaK49fZsk6wnmFXu8bMWd0SPsdTWD50hf5IUaSe2TjlmKfQKRJkW1Sbe43fqmQOvgTew83PVCfAnJKD1p6ONaZRlZjVa+JbdUan1KTcmkgre8BBv8hE5X/0sUmhXMUTBYj577IasIGoR5G0NtleWZ4RWWRge78xuec0iHhonnENXAQh9WKZV2GMoCjCuYWtX6ltAnnSTExdLmtlDaKr1NdS4PhOTMIxWNTp915O5ORPS/rT++QRxEVPt1ABkBA6+PcHI/3uaFlNvj040GL0agasRXPHQ/dNHOd/uq7Drdwm+F/jz5LOOqhUZ/4hjFLH+V6z2Phw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QuTGd57trg2G+Jrl9muAg6+DGXXkVw/Urux4AFRIHtQ=;
 b=wNBo0Oto7k8BiCJqLaO4sJ3qYasiwL/pgBDs5z2h+J+mMXlMoH7WJY2plVXN4LoMrIJ1nKN5RhFVVzlu4bLTT0o7vnqTy/gkgkKhGQB6ZLPal1EKbWOrc2UN5aBirhkz5MX3LI/VXrUJ4UCnHoH1fKwSLzfGLX9jHk5RH7hh5nDUOOMyE8oQ2RTJYYUut/vyugQOmSG7wjVHGbY9UMBfGWI50LL6TU+/84H7j+cGHX+cEK0VIhvU3B/YSLEvUix+9QJEXQLaC5SkEL86hWMXgruzsZV0BkiCPk4LR/NOhsDXMTQk4PoaA4jfFIvQXKSBAAsLGnNgDDOaPZSd7nZXvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QuTGd57trg2G+Jrl9muAg6+DGXXkVw/Urux4AFRIHtQ=;
 b=FGXmVQ4eBynEU1SBrAqCuDNMNPORtT/PdwZQxHdR97HTp2Io+f8jz2uRJbOXg6W41USvDKBMhjbgrMqUJDTTMvcENlmtoMH0Tf3s7bGnzoEnJdycTnA2YJ6IxehfS453EpTgl0+C1NQUiaZH8AwGPIMOq3QlMSQIJytXx5fu93g=
Received: from PH8P220CA0031.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::14)
 by PH7PR12MB9221.namprd12.prod.outlook.com (2603:10b6:510:2e8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:42 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::7b) by PH8P220CA0031.outlook.office365.com
 (2603:10b6:510:348::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:41 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:39 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 05/12] platform/x86/amd/hsmp: Add amd_hsmp/socket sysfs links for ACPI devices
Date: Wed, 23 Dec 2026 17:05:52 +0000
Message-ID: <2c892d44393e1fa20f5e7c7b2a4a5e16960ec2e6.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|PH7PR12MB9221:EE_
X-MS-Office365-Filtering-Correlation-Id: e7aa5196-e38b-4850-d079-08df61171da9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tld0kuq0iwlxHxRAVKTFRLaVDGItXfcfMB+CTkMlqXf6jMplC0asLbetThMftWGGSYbC1CwGv5abmtVbFp3CJV05YhltAitOHUP7RLCyaeNauiEtb9S18C5qrrb8pSZ2pH8ccMLicZD1IZiUyMMpv1fB14lbnA254J6Cav0nhGj0yePO95ta2yx2agJJliO4K2wCiFqOyzvNItvBosLUTvNc1CecuPYa+ffu1/YPzNSJGic809ppYb2f2VNfeYuhgoN/ZIzXqIo6iYZeVFtBP10CmZCtPtyEh4/GMZH4LGe6isw5Obyc2RSOvp/buMCz2TnnDnn5/se+Ef3MEd32gLXHqarxOlhEA3bvDuB7ne+jF+GbiciN99lAWBj52or40rk/jblNaXp/Pzw4RHgukZglMVllJ0jA8QomxiXzMeUH4KP9rCdAOP82W7y76e8nWgmjvteqDi19eRx+WLn1i9g2wmml1KEUzEhKgFdddIP/ermx/MuInebE4LNJXYiaVh4db7buXdL7sEbM1m7Fp5k6IImKLMmSmoVVJj9bvQeEGif/F8CH4A1t3AqCgtJB37oCQiXinxFp/HlB27ejPyGt3825SZ++GkcqzYyTPvQf/aRCVszEsuG0I0zja9PaTo/xSXpaUP6V8ru9ac8FE1ZfRkjIoZvPykyAg4afqLanYk1lEFN18uOTGOklhHAHvgiw7wfPQBXu51QSTy/2tA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rgddAdZU1Ru3nOOjWQTc51gC4MR1Er175LoMh+GsMJf6F6HWPZD+1t5HEa/l4ls7C0cs3W+VYHUs36toDaQbd4ujXJbnsRuEBlnnW/2CQJM/E85W+TgP+4c7DAxOdFaULZUbgCM2wROOsIo+kjKYXNPY4XnuIKe9NanoKTjzy5MYp5vb4nCQylbWQKtcuEPzbtwWJ5p1z76pgln8DiLzzlrBN5JclJUzQg4LZruXPG+g6w2xY2nBWGLmEh87TNukAl24Ft1ocawuGf9fBL9SxVhw060PxJZ+J6kdO8urxHTx3eqHZBP7wgKNgmzpD8FbPsqaqB4Ee/IHhnZonpgju2CeijEQDLsy3D/KbSWActKDLL1FfEx73PkD39mDjYELBkhtcj2MckJXx9QDFO8qeyAbzwlwqcGu2J9Gq5OGnVWx8n6jYJ5zAJEz1k1Nppm9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:41.8692
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7aa5196-e38b-4850-d079-08df61171da9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9221

From: Suma Hegde <Suma.Hegde@amd.com>

The platform driver now exposes per-socket attributes at
/sys/devices/platform/amd_hsmp/socket/socketN/, while the ACPI driver
registers each socket as AMDI0097:0X under /sys/devices/platform/.
Userspace still has to know which driver probed to find the attributes.

Create /sys/devices/platform/amd_hsmp/socket/ in the ACPI driver and,
for each socket, add a socketN symlink to the corresponding
AMDI0097:0X device so both drivers share the same amd_hsmp/socket/
path.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 2/8):
- Create amd_hsmp/ and amd_hsmp/socket/ as device-backed directories
  with hsmp_sysfs_dir_create(), not as kobjects.
- Fail the first probe, and drop its kref, if the directories cannot be
  created. v1 only printed a warning and went on.
- Reject a second device with the same _UID with -EBUSY, since it would
  share and later tear down the first device's socket.
- Describe the ACPI symlinks in amd_hsmp.rst.

 Documentation/arch/x86/amd_hsmp.rst  |  3 ++
 drivers/platform/x86/amd/hsmp/acpi.c | 61 +++++++++++++++++++++++++++-
 2 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index f446ba38e5561..65b83f121c656 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -94,6 +94,9 @@ The same is defined in the amd_hsmp.h header.
 
 Following sysfs files are available at /sys/devices/platform/AMDI0097:0X/.
 
+The ACPI driver keeps the files on the AMDI0097:0X device; socketN under
+amd_hsmp/socket/ is a symlink to that device.
+
 The platform driver creates socketN as a directory under amd_hsmp/socket/.
 
 * c0_residency_input: Percentage of cores in C0 state.
diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index 1c63e08959c53..119f2d51d1edb 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -44,6 +44,9 @@
 
 static struct hsmp_plat_device *hsmp_pdev;
 
+static struct device *amd_hsmp_dev;
+static struct device *hsmp_sock_dev;
+
 /*
  * Tracks the ACPI socket platform devices that share the socket array and the
  * /dev/hsmp misc device. The first probe initializes it, each further probe
@@ -348,6 +351,12 @@ static int init_acpi(struct device *dev)
 	if (sock_ind >= hsmp_pdev->num_sockets)
 		return -EINVAL;
 
+	/* Two devices with the same _UID would share, and tear down, one socket. */
+	if (hsmp_pdev->sock[sock_ind].dev) {
+		dev_err(dev, "Socket %u is already bound\n", sock_ind);
+		return -EBUSY;
+	}
+
 	ret = hsmp_parse_acpi_table(dev, sock_ind);
 	if (ret) {
 		dev_err(dev, "Failed to parse ACPI table\n");
@@ -407,11 +416,42 @@ static int init_acpi(struct device *dev)
 			dev_info(dev, "Failed to register HSMP sensors with hwmon\n");
 	}
 
+	if (hsmp_sock_dev) {
+		snprintf(sock->name, sizeof(sock->name), "socket%u", sock->sock_ind);
+		ret = sysfs_create_link(&hsmp_sock_dev->kobj, &dev->kobj,
+					sock->name);
+		if (ret)
+			dev_warn(dev,
+				 "Failed to create symlink for %s\n", sock->name);
+	}
+
 	dev_set_drvdata(dev, sock);
 
 	return 0;
 }
 
+static int hsmp_create_sysfs_dirs(struct device *dev)
+{
+	int ret;
+
+	/* amd_hsmp/ under /sys/devices/platform/ holds socket/ with the links */
+	amd_hsmp_dev = hsmp_sysfs_dir_create(&platform_bus, "amd_hsmp", NULL);
+	if (IS_ERR(amd_hsmp_dev)) {
+		ret = PTR_ERR(amd_hsmp_dev);
+		amd_hsmp_dev = NULL;
+		return dev_err_probe(dev, ret, "Failed to create amd_hsmp sysfs directory\n");
+	}
+
+	hsmp_sock_dev = hsmp_sysfs_dir_create(amd_hsmp_dev, "socket", NULL);
+	if (IS_ERR(hsmp_sock_dev)) {
+		ret = PTR_ERR(hsmp_sock_dev);
+		hsmp_sock_dev = NULL;
+		return dev_err_probe(dev, ret, "Failed to create socket sysfs directory\n");
+	}
+
+	return 0;
+}
+
 static const struct bin_attribute  hsmp_metric_tbl_attr = {
 	.attr = { .name = HSMP_METRICS_TABLE_NAME, .mode = 0444},
 	.read = hsmp_metric_tbl_acpi_read,
@@ -497,6 +537,10 @@ static void hsmp_acpi_sock_release(struct kref *kref)
 		hsmp_misc_deregister();
 	hsmp_unmap_metric_tbls(hsmp_pdev);
 	hsmp_destroy_metric_read_locks(hsmp_pdev);
+	hsmp_sysfs_dir_destroy(hsmp_sock_dev);
+	hsmp_sock_dev = NULL;
+	hsmp_sysfs_dir_destroy(amd_hsmp_dev);
+	amd_hsmp_dev = NULL;
 	kfree(hsmp_pdev->sock);
 	hsmp_pdev->sock = NULL;
 	hsmp_pdev->num_sockets = 0;
@@ -526,9 +570,14 @@ static void hsmp_acpi_probe_failure_cleanup(struct device *dev)
 
 	lockdep_assert_held_write(&hsmp_sock_rwsem);
 
-	if (sock)
+	if (sock) {
 		sock->dev = NULL;
 
+		/* Remove per-socket symlink from amd_hsmp/socket/ */
+		if (hsmp_sock_dev)
+			sysfs_remove_link(&hsmp_sock_dev->kobj, sock->name);
+	}
+
 	kref_put(&hsmp_acpi_sock_kref, hsmp_acpi_sock_release);
 }
 
@@ -563,6 +612,12 @@ static int hsmp_acpi_probe(struct platform_device *pdev)
 
 		hsmp_init_metric_read_locks(hsmp_pdev);
 		kref_init(&hsmp_acpi_sock_kref);
+
+		ret = hsmp_create_sysfs_dirs(&pdev->dev);
+		if (ret) {
+			kref_put(&hsmp_acpi_sock_kref, hsmp_acpi_sock_release);
+			return ret;
+		}
 	} else {
 		kref_get(&hsmp_acpi_sock_kref);
 	}
@@ -620,6 +675,10 @@ static void hsmp_acpi_remove(struct platform_device *pdev)
 	 */
 	sock->dev = NULL;
 
+	/* Remove per-socket symlink from amd_hsmp/socket/ */
+	if (hsmp_sock_dev)
+		sysfs_remove_link(&hsmp_sock_dev->kobj, sock->name);
+
 	kref_put(&hsmp_acpi_sock_kref, hsmp_acpi_sock_release);
 }
 
-- 
2.34.1

