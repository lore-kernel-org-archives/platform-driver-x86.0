Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045600;
	b=L2pOEXBt6paiY8RBDuKC4F6WKjhDjH+cEfWcAwiHVv7O57sLvK02ze5RCcnEYmy2KKPT
	 152VHLPi71fTEuHoCgsf22eDac8s5fNVBdra3/fWJFc2sxo10+H4nAPYCgRapWdbw3OMB
	 U2i5yZGB3pqu4Iy3FJM30TW4KXVw25mVL2JIHDzw2qNXNyUpodGs+b8402lizAG3fRGIL
	 8N/40I+iLCLUCNGQV5SWgGThJ4o8CcAxVyB6oRZsSAnw/VTYoIIJhnCyfz9v2rjIwiMQF
	 BWbchNm+ijWXlIomtdpiV654pNsfIIi2LUg81L5zG4RnVNNWqcbXW3rShAPDigDfqcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045600;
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
	bh=+VIcg4wmqzSHgmPihIGWNefdQ7z5600ZMsldsFwPpko=;
	b=kerOIiy8LpE7UsfIginglC8QMNuO2fvwcneqFj5o+oPXCfFrbTqkMr0spMIxTFu11i6o
	 mAZxFGmyIssngu4Ps2liFSYIJhSXvcTqw1dyoRJ1kA9dekYaH7n4NJYPdlvZ336C9gfPo
	 Lg5FKLRIxMHSnBS3yq7vFU47cEONR7gtKWHxOn77+SkISqw1HH7QWjcFSZZ4o0t+7ss7o
	 ZXjZB/zg08ajSm3pCihe44poMNydfNsCgfQzmZbfmgZkrnkKIOkaU69vwn9g5wF4eLYcP
	 vjSgGJV4SmtOsZhSD+CKFgVZxOl6nxu+wnf4LIkS+tyqBDKEGirKTgcOGcVAFTHZ2/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zZw52GaM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE8606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zZw52GaM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/S0eyGE1rsQdG+M6uWzLcD2sqi6djiOHWImNCwsM/+z9Nh8iQqmFuKmsi32vuQjDyaFiscNeU0+wh8fZNZ4Jvf2GqwvRnh9lboFNR2yV/zeZR2xozup1aBwphc5+wokjmT5MCeKwsrKvKmBNNTPIpWnzX3FakqPuQcS1ylqiIqEeiRZ5WlSuKspwe369gzobPSr+mtscAzAytpPRjl5fO/BD0HoHVJ0rPQa1Vlvvqj3vM8U3YpSIqntNzYwonzZwfLF/2tRXbQEsjxqIIQz+jXDTr0WfPDH4kelBiO+paHGEeWccVaE2KpMG6kQ1xgXm9cFUDZA0EZHQqxi+v0nBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+VIcg4wmqzSHgmPihIGWNefdQ7z5600ZMsldsFwPpko=;
 b=m83mPR7JuupD67F8YMyi4L/QH8N5Ifm4ypgXvlCkOSxg46TDFl0sINvN7Eu3nK7Hug4UJ5zI4whL0PB8N7gSFAmdGFKnae7eOAE6zaJ01/zmnanTPaBtycU/Z5Bkyx0VjNNsyIlA3Kij+QZpCWEtQL7LoMN7Pek2avuvuUr7FiSTu/DBFAbGMOZRPhc/llvzGzyDDTjKpq16SMZ23qDnmEq7WfYtQOb7cf4CCscd8B/nWJT2q/f/JDFdaGydo7YuxdM1xEcNhEfm9FqJGgigYzTnKNeQG6S8iBRWvAQ61cyN+SM2gVN2U1abj+JCW7n6yLZo8i+l9I5cCkxdrc5pCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+VIcg4wmqzSHgmPihIGWNefdQ7z5600ZMsldsFwPpko=;
 b=zZw52GaM/wl0e8238zBWuuxhnT1V2XplB6TQU5jxWAmtW91YYXl24JL/Z5NxFvBOGY7Creb4eodH1/iaA9o8d2YDvI+JY6XJuQ5EuuYDUGVUspJbZ9jrrg0dmJ5RqhID73NOte4NbMTszqRrt2DaaIJhUGPqy6InsCQcWE5Mp8A=
Received: from PH8PR05CA0017.namprd05.prod.outlook.com (2603:10b6:510:2cc::29)
 by CY0PR12MB154213.namprd12.prod.outlook.com (2603:10b6:930:130::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:37 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::98) by PH8PR05CA0017.outlook.office365.com
 (2603:10b6:510:2cc::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.2 via Frontend Transport; Wed, 23
 Dec 2026 17:06:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:37 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:35 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>, Erwan Velu <e.velu@criteo.com>
Subject: [PATCH v2 03/12] platform/x86/amd/hsmp: Move sysfs attribute visibility helper to sysfs.c
Date: Wed, 23 Dec 2026 17:05:50 +0000
Message-ID: <58ca17f3db63adc6bd58020355bac82c37c5a6e7.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|CY0PR12MB154213:EE_
X-MS-Office365-Filtering-Correlation-Id: ecdde0e7-c4fa-4ade-69cc-08df61171b0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	byzk5Wg4AdOXPUNUS0iNZ61wQsisc5SUorEn6EWIT9JtVxtesX5Sl+/ulFoJUz8MENY+ah6wC3ghxR3WJuWE19m7uPirLBuH8bKf7ZnC9Q6pLlAkYT8h6eQEwgjaLzLh+IJQIdgS6F+U6GcH6uj37Iztc/KHa2dONItBr4fa31hhYOtTxPuLWKUqgA2tbUXiyxksD5FDl88N9/Yjv2C9H03uYrv0wyoWD8Eq7HrVJ3ZQuY6NGfe/MvtA1DzbL0KkowffGeae5EYVqD6bR+ecyVaOkEP6ct+7K1956SgIs/C44rKfF1D/HG/0Y2E+yGA6gqB78oEpIBnlDT5KRnC9au6oerqB94512Zf7GSGm319bP3SAk6D5ZTAB9DdOOc5SD/7aOEwYPDxW01gGm+x5Z48ZVk7dhOWfjT3oubZ5Ck/S8OF8hVse3YKnHJE7o+f9ov7VeUIsiPef9k2goWM/WGpk/cRgAFB2XoUQmsnsDaQKEsPJWDKftMXo+1svU9H+CDUXSmln1sGcbhfIU4WpSIhG0FQTreQX3VkzBRvaPzdd8l22lovSwIp7Is+HKcGN4Nov75DLAoA6/jq5HyncSNAnzhbh/70Sr3983Cp/Dgdhs+siFcZ78b2c3r3D8QghlszBYKoEqzAYyoCpNkt9fZ5I43uk4Fdb9xaOzlaf89SdkuPv4Zylta5xQ+mGYcs8rr7tZZ//LM0Yi5mZ6p55HA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tTAisH9M6kIguGs2P6bCKPBXNP30G4G/T5g0/ZgFf3WzTTZNTbrKLmLJlP01aokL/h7SwMLssxtHom+0y9W2fZNGL8b2RCWatrNXcFWVCCqbtv4lNOhULqATE5AJ831QIQ7d0hao6h7w2VT6rfu4AUrbbYQplqO1ESBV2gXzeiXVRHW1hBmSwDzXVzA/hO9pBPs4hzAdiYiCzwkl+/7zHI78bvXiOkwpkomDlFk6HKhPn/Ih2mBaZmfbD2AUSKvXqWz41me5HsjpYjmoedVVKeRhBCA79G6EF6gJqgrImuY4Mr0u9p784Z6lAz7KYtzVpUoAZoG64KyycBzrqJskMbwBzaRZR5fZyqEsIAbPvTBLJyqNqkgH0GLbCvh82wbdFZ0YKTVGmTHpuK9BTAhd5wCSTxo4V9zr/vDce4yaGxPHELFYbQliY3Emi8ZukanX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:37.4708
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecdde0e7-c4fa-4ade-69cc-08df61171b0a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB154213

From: Suma Hegde <Suma.Hegde@amd.com>

Extract the per-socket sysfs attribute visibility logic from acpi.c into
a shared hsmp_sysfs_attr_mode() helper in sysfs.c so the platform driver
can reuse it when adding its per-socket sysfs telemetry files.

The code is also rearranged while moving it: the client platform check
compares the message ID instead of the attribute address, and the
read-only, write-only and read-write cases are folded into one check per
direction. The resulting modes are the same for the existing attributes.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Co-developed-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Erwan Velu <e.velu@criteo.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1:
- New patch. v1 kept a copy of the visibility logic in acpi.c and
  another one in plat.c (v1 4/8). Move it into one hsmp_sysfs_attr_mode()
  helper in sysfs.c that both drivers call.
- Compare the message ID, not the attribute address, to find the
  client platform attributes that stay visible, and fold the read-only,
  write-only and read-write cases into one check per direction.

 drivers/platform/x86/amd/hsmp/acpi.c  | 49 ++-------------------------
 drivers/platform/x86/amd/hsmp/sysfs.c | 27 +++++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h |  2 ++
 3 files changed, 31 insertions(+), 47 deletions(-)

diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index 52a4b62968b2f..1c63e08959c53 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -315,61 +315,16 @@ static umode_t hsmp_is_sock_attr_visible(struct kobject *kobj,
 	return 0;
 }
 
-/* Defined below by HSMP_DEV_ATTR() */
-static struct hsmp_sys_attr hattr_smu_fw_version;
-static struct hsmp_sys_attr hattr_protocol_version;
-
 static umode_t hsmp_is_sock_dev_attr_visible(struct kobject *kobj,
 					     struct attribute *attr, int id)
 {
 	struct device_attribute *dattr = container_of(attr, struct device_attribute, attr);
-	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(dattr);
-	struct device *dev = kobj_to_dev(kobj);
-	umode_t mode = attr->mode;
-	umode_t mode_updated = 0;
-	struct hsmp_socket *sock;
-	bool readable, writable;
+	struct hsmp_socket *sock = dev_get_drvdata(kobj_to_dev(kobj));
 
-	/* Hide every attribute except smu_fw_version and protocol_version on client platforms */
-	if (is_client_platform()) {
-		if (attr == &hattr_smu_fw_version.dattr.attr ||
-		    attr == &hattr_protocol_version.dattr.attr)
-			return mode;
-		return 0;
-	}
-
-	sock = dev_get_drvdata(dev);
 	if (!sock)
 		return 0;
 
-	readable = !!(mode & 0444);
-	writable = !!(mode & 0200);
-
-	/*
-	 * File is both readable and writeable. Some platforms support only set/write operation.
-	 * Some platforms support only get/read operation. Update the file mode accordingly.
-	 */
-	if (readable && writable) {
-		if (is_read_msg_enabled(sock, hattr->msg_id))
-			mode_updated |= mode & 0444;
-		if (is_write_msg_enabled(sock, hattr->msg_id))
-			mode_updated |= 0200;
-		return mode_updated;
-	}
-
-	/* Read-only attribute */
-	if (readable) {
-		if (is_read_msg_enabled(sock, hattr->msg_id))
-			return mode;
-	}
-
-	/* Write-only attribute */
-	if (writable) {
-		if (is_write_msg_enabled(sock, hattr->msg_id))
-			return mode;
-	}
-
-	return 0;
+	return hsmp_sysfs_attr_mode(sock, to_hsmp_sys_attr(dattr));
 }
 
 /*
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index 2e31ffbc83ff2..ebe4412d39615 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -231,3 +231,30 @@ ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute
 	return len;
 }
 EXPORT_SYMBOL_NS_GPL(hsmp_freq_limit_source_show, "AMD_HSMP");
+
+/**
+ * hsmp_sysfs_attr_mode() - Mode of a per-socket attribute on this platform
+ * @sock: Socket the attribute belongs to
+ * @hattr: The attribute
+ *
+ * Return: the attribute mode without the directions the platform does not
+ * enable, or 0 to hide the file.
+ */
+umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hattr)
+{
+	umode_t mode = hattr->dattr.attr.mode;
+	umode_t enabled = 0;
+
+	/* Client platforms have no message bitmaps and report only the versions. */
+	if (is_client_platform())
+		return (hattr->msg_id == HSMP_GET_SMU_VER ||
+			hattr->msg_id == HSMP_GET_PROTO_VER) ? mode : 0;
+
+	if ((mode & 0444) && is_read_msg_enabled(sock, hattr->msg_id))
+		enabled |= mode & 0444;
+	if ((mode & 0200) && is_write_msg_enabled(sock, hattr->msg_id))
+		enabled |= mode & 0200;
+
+	return enabled;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_attr_mode, "AMD_HSMP");
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index 52fffebdcb763..fb11247e4f151 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -54,4 +54,6 @@ ssize_t hsmp_freq_limit_show(struct device *dev, struct device_attribute *attr,
 ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute *attr,
 				    char *buf);
 
+umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hattr);
+
 #endif /* HSMP_SYSFS_H */
-- 
2.34.1

