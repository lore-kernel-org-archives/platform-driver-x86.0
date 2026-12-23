Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045602;
	b=nOcXmELXqrogR0GlYZEr0kH04kMjohFjfOJa2UNj8rDwvY9DhvR0Ldb6SJnF+RkGcQil
	 kf/WnwVCelYRGZzLvuqSQF1KcQWF1l2O5VgPBtlNTzxAFgX+8GZlFti6diOnzakWv5h1A
	 9nDRN15HuazCrooatehl5O4qcLcxjyPX4+OUwwSl+V3UnkpqsySiSty2Z9e65uapLd2iD
	 6ZO37RAZu3OYuE+FzTPkFCNKTOZL8K/V4eh90epdf0cC+Pty9aLGHrGPaslmJSyq0L1qj
	 f7F/pBr+Du0rOSuRX3S1ARgb18/F1q46RAY8EzTA4DYacJn88+eLSpyt4qLucwHF+Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045602;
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
	bh=pvzUzqYilUknB8j2rbjZ9LAloQaO28xJRwjhtRT1Uis=;
	b=ObzW+k4XVlED4Y37SH0powfEeRQQYICVIcxiGEuDBxHhG3DAxXZ1fE+4dn5qIZmKvBCW
	 lqpNIXVGUpUQEajCZHF0dxZ85mXjOwp50KmL77jFwLoUIWPm40bbp5EaI/Uea6p++4yQO
	 3afqQoy49SrEJfSWdyla/Ow9LxsTDp6wlaVNhYPUkrtB7fw9AuNFNLUph+e4v2v6VYe5e
	 sKQQVdZB8txLX65cxmo3UpZMr8EkqO+NfcI+6TqbE5JZUmTzeKFZXQItD9WO+TRlrnfEK
	 Re25sTJCoeO4CRnTOAJpzKqZkmUi1oTEXfq6WCoAJNhvqwvyCojvd8oKHyx35LERyJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=joIiCDk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.41
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011041.outbound.protection.outlook.com [52.101.62.41])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EAE606A33B
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EAE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=joIiCDk1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cn5tnn5/NOISN3Kzifqg9YQXPj7BpbjhO15NWvq/eJ1KnkK4uiBCk57lOdprDO12w+Jy8SNJuMNvyNvymMeadckn1ofAxRCFxHYwt9+KhQTIL/TURwDaM6/mRqDNGHdclNy60SUig9OBUziZ90zMDLzk3sFTMh0Zam2wiQF3RSub4DYYpKCTejRppcj2OTQGvGnJot1MQo+KkwSPnNA3Oijjz6BxWmddW6ddWbh055zOnlaWAArIwV8DXfWd7hRiJLq5U1YcEaNjMQY372CN6n3Gx25dQ9HI1aYcVulUDyx+bMvPnyl6ksUO4kBrFFh+23jmXPI+TPw9F5M7GbYO4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pvzUzqYilUknB8j2rbjZ9LAloQaO28xJRwjhtRT1Uis=;
 b=rS7gAU5F1k7R+QP2dbhZOK3U4Vbi+4qs7RIYwf6mGP6oKIx6lELBlaiwiu0IKh+RoUoVc6cX8XndTTSb4AWRmHibTV9zpnKYoZl2jZfoyyEl+l1cxUr7sfKmuJCYugrbutIZIAaZeneGrKw42tpwWqGloK2CGz3uxRX/DugBXMQrxPe/3M9o5kXWCvNNO2UJNYWWrWzSRv5pY+6qYRqTQiXbbCqtk2JJlVGQPLS7mMlbVW5ovhq1iM3RZJStR+earHQpx3MxYWwTDlvugfI+63bimMRNuHeXd03E8OzXWBoSbZElcjIeAnTPzcHwuIJ/ZRKHaP/9EXn8cK2GVAM0Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pvzUzqYilUknB8j2rbjZ9LAloQaO28xJRwjhtRT1Uis=;
 b=joIiCDk1fP5P9LW7NdqezBzk0AaJ6oNSzB/NbVcK1KoePvHI80gUPoZJtgdnLu9d09CM8tuZwpN6RbnOr86HSGUJsjZeolg824+wOZzAbpBCo2lFCQhWnH0uXSl74QxofGudsysUT25Emn6A6L8+Y1ug4QCknFzdbOfXV/5YEC4=
Received: from PH8PR05CA0002.namprd05.prod.outlook.com (2603:10b6:510:2cc::20)
 by PH8PR12MB7109.namprd12.prod.outlook.com (2603:10b6:510:22f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:06:35 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::4a) by PH8PR05CA0002.outlook.office365.com
 (2603:10b6:510:2cc::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.3 via Frontend Transport; Wed, 23
 Dec 2026 17:06:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:34 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:32 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>, Erwan Velu <e.velu@criteo.com>
Subject: [PATCH v2 02/12] platform/x86/amd/hsmp: Add sock_ind to hsmp_sys_attr for socket selection
Date: Wed, 23 Dec 2026 17:05:49 +0000
Message-ID: <90ed6f7b0731a4997739a88b66bef505f7bfa389.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|PH8PR12MB7109:EE_
X-MS-Office365-Filtering-Correlation-Id: 44fe1507-f3cd-44b1-aacc-08df6117198c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261102130727099003|261021121427099003|261028144727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	o26fiHgRc1q8gRm233H7EBLqaLhufsS58bs2V9Mna9p4rzmunMCFwwmbzWhO347s2bnidPvJn44p+X/CTrdLTmTezN0eWIHNdCwylBtB/9tmzovIfJnH758tmSxl8T8mrgJb917bZGy/7OtTaPsmNmGp1G4+ldZQKSKDp5yUrww2+U+PFRcfy0HMLl/5ouDRe8BzsiFbdCgsI8IMY4DO6d7/DtUBFWkQkZqldxuv5dAbsuJi0np0YG0qaLjplRbyBecDoKYe388MUlVRmgHWhjZg4Egm0iivQXmRvKgNomrBaXwR5A4KK9bu5BVQGLCAzQPjhy36mJKn8FlBZeOBJxJqWum1xT3n9XmwqeRi6308tTds51NnAZgFVAgpypSPTrvF020jCEi5BiuOrmhi3XVvE1jxWsiVdmdK5BVp/OjbSOWl/fcM3BLGSucDiM8RtRTDRUWJzETws5cP6bftwEM6XeJZ//vTROvZemiLoAwR39U/3jl/g1GCi1iy/8AjbCOtMQU0Cm5SsxA09RR2WuDaiNWqhT/8cq3QrDltu6/kkG0oiJQEMamLZU/HedmNniyM1h3YOI895CzI0IzQGFQ08Ojkg0XKB/iPuX+w8MfKMQRSHadUKZsyE3fMO7ktzyR6miCI9M4OyC+UOpQSXHBYi0FsPikBHxsww9Gd9Hd0WUCQTGRYXwrxi1yo+LF3AQnx6hSKPkoKNxgnpXb10A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261102130727099003)(261021121427099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9o0/0T85j7ozSEQ7P3bBc3QS98SmzkUamDcQeNOkWjhOk1hIGoWoAkdzzPHHgyfTme/OafF+NhPqq6hPJ/EfUF7lMwYEPMj1tiCLvNEKl8yclJrFNR3K4JT+CTk8cvRWm/ZPSj32mUFJnYAmYB/UzHUGyHiMUCGREh0WxS/tMQoTOxqsmfydtYbZ7CpBdKnIPeYaP++GduKpdDWJ2HnZ2Q5Wf6fpFwdPzSLwfX9iqpqMNae+PnJyoD4v9iLml1mA6+JJF+3h6ERmIUJ94/JQs6fDUAGTsr9cdcv3YRuNM7PGvn6YjoJx9bWV6JxOF8CdCQdPvt8LoDPt7tRMiRf+C7YSwwXlf4OG/xKIlEMGwBnc0/bLBB332NzO5iOmbgQJ0J4SUCQiT/UeKXa/5CmW2f81WQVR0CpUCLX7G+hUEY1y886j6q9ki2bAYZnT63Qi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:34.9664
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44fe1507-f3cd-44b1-aacc-08df6117198c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7109

From: Suma Hegde <Suma.Hegde@amd.com>

The common sysfs show handlers always derive the socket from the
device's driver data. That does not work for the platform driver, whose
per-socket attributes are not backed by a per-socket device.

Add a sock_ind field to struct hsmp_sys_attr and a hsmp_sysfs_sock_ind()
helper that the handlers use to pick the socket:
- sock_ind == U16_MAX: derive the socket index from dev_get_drvdata()
- otherwise: use the per-attribute sock_ind directly

Set sock_ind to U16_MAX in HSMP_DEV_ATTR() so the ACPI driver keeps
using the driver data and its behaviour is unchanged.

Share the attribute initializer as HSMP_SYS_ATTR in sysfs.h, and build the
ACPI HSMP_DEV_ATTR() on it with sock_ind U16_MAX.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Co-developed-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 5/8):
- New patch, split out of the v1 patchset.
- Introduce hsmp_sysfs_sock_ind() and the sock_ind field of struct hsmp_sys_attr
  here, together with the shared HSMP_SYS_ATTR() initializer that v1
  added in 7/8.
- Convert the ACPI HSMP_DEV_ATTR() to HSMP_SYS_ATTR() with
  sock_ind = U16_MAX so its behaviour does not change.
- Add Signed-off by Erwan Velu

 drivers/platform/x86/amd/hsmp/acpi.c  |  6 ++--
 drivers/platform/x86/amd/hsmp/sysfs.c | 46 ++++++++++++++-------------
 drivers/platform/x86/amd/hsmp/sysfs.h |  9 ++++++
 3 files changed, 35 insertions(+), 26 deletions(-)

diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index fbe9f5e82d59f..52a4b62968b2f 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -19,6 +19,7 @@
 #include <linux/ioport.h>
 #include <linux/kref.h>
 #include <linux/kstrtox.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -468,10 +469,7 @@ static const struct bin_attribute *hsmp_attr_list[] = {
 };
 
 #define HSMP_DEV_ATTR(_name, _msg_id, _show, _mode)	\
-static struct hsmp_sys_attr hattr_##_name = {		\
-	.dattr = __ATTR(_name, _mode, _show, NULL),	\
-	.msg_id = _msg_id,				\
-}
+	HSMP_SYS_ATTR(_name, _name, _mode, _show, NULL, U16_MAX, _msg_id)
 
 HSMP_DEV_ATTR(c0_residency_input, HSMP_GET_C0_PERCENT, hsmp_msg_resp32_show, 0444);
 HSMP_DEV_ATTR(prochot_status, HSMP_GET_PROC_HOT, hsmp_msg_resp32_show, 0444);
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index 5bb0486a48f71..2e31ffbc83ff2 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -12,6 +12,7 @@
 #include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/export.h>
+#include <linux/limits.h>
 #include <linux/sysfs.h>
 
 #include "hsmp.h"
@@ -39,15 +40,26 @@ static const char * const freqlimit_srcnames[] = {
 	"HSMP Agent",
 };
 
+static u16 hsmp_sysfs_sock_ind(struct device *dev, const struct hsmp_sys_attr *hattr)
+{
+	struct hsmp_socket *sock;
+
+	if (hattr->sock_ind != U16_MAX)
+		return hattr->sock_ind;
+
+	sock = dev_get_drvdata(dev);
+
+	return sock->sock_ind;
+}
+
 ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
 			     char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -59,11 +71,10 @@ ssize_t hsmp_ddr_max_bw_show(struct device *dev, struct device_attribute *attr,
 			     char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -75,11 +86,10 @@ ssize_t hsmp_ddr_util_bw_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -91,11 +101,10 @@ ssize_t hsmp_ddr_util_bw_perc_show(struct device *dev, struct device_attribute *
 				   char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -107,11 +116,10 @@ ssize_t hsmp_msg_fw_ver_show(struct device *dev, struct device_attribute *attr,
 			     char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -126,11 +134,10 @@ ssize_t hsmp_fclk_show(struct device *dev, struct device_attribute *attr,
 		       char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data[2];
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, data, 2);
 	if (ret)
 		return ret;
 
@@ -142,11 +149,10 @@ ssize_t hsmp_mclk_show(struct device *dev, struct device_attribute *attr,
 		       char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data[2];
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, data, 2);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, data, 2);
 	if (ret)
 		return ret;
 
@@ -158,11 +164,10 @@ ssize_t hsmp_clk_fmax_show(struct device *dev, struct device_attribute *attr,
 			   char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -174,11 +179,10 @@ ssize_t hsmp_clk_fmin_show(struct device *dev, struct device_attribute *attr,
 			   char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -190,11 +194,10 @@ ssize_t hsmp_freq_limit_show(struct device *dev, struct device_attribute *attr,
 			     char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
@@ -206,14 +209,13 @@ ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute
 				    char *buf)
 {
 	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
-	struct hsmp_socket *sock = dev_get_drvdata(dev);
 	unsigned int index;
 	int len = 0;
 	u16 src_ind;
 	u32 data;
 	int ret;
 
-	ret = hsmp_msg_get_nargs(sock->sock_ind, hattr->msg_id, &data, 1);
+	ret = hsmp_msg_get_nargs(hsmp_sysfs_sock_ind(dev, hattr), hattr->msg_id, &data, 1);
 	if (ret)
 		return ret;
 
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index 6fdc221daa400..52fffebdcb763 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -16,12 +16,21 @@
 
 struct hsmp_sys_attr {
 	struct device_attribute dattr;
+	u16 sock_ind;
 	u32 msg_id;
 };
 
 #define to_hsmp_sys_attr(_dev_attr) \
 	container_of(_dev_attr, struct hsmp_sys_attr, dattr)
 
+/* Build one hsmp_sys_attr. Callers pick the C symbol (_var) and socket index. */
+#define HSMP_SYS_ATTR(_var, _name, _mode, _show, _store, _sock_ind, _msg_id)	\
+static struct hsmp_sys_attr hattr_##_var = {					\
+	.dattr = __ATTR(_name, _mode, _show, _store),				\
+	.sock_ind = _sock_ind,							\
+	.msg_id = _msg_id,							\
+}
+
 ssize_t hsmp_msg_resp32_show(struct device *dev, struct device_attribute *attr,
 			     char *buf);
 ssize_t hsmp_ddr_max_bw_show(struct device *dev, struct device_attribute *attr,
-- 
2.34.1

