Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045622;
	b=h7CiGGXOJW4fDXa2SEzSS+dp1eIfdFx/1nLgTjEb5ibacTgQWsdODekDdHC8KM2mwHXu
	 gTOIDO3cOij6mYFSLD5BDYyiIbZE7ALw+TtZQIfSL3t3C6XP3GZmPVrUG0CCprdzhIy2z
	 o9R4EleZPprdmFOm7Np0AVXftl6uF6jEeDJPpn6F+NtlwSXtunDsVwmQqgBFNLUOPTfrg
	 7nmyVOvUR8QrouD4KgcQufvkNRXBlam4cY7fEytx9NhbjyZ+L453Bh4nUV1Lfg66Qw48z
	 W2JVaAe6rFMNadFAa+n2G1/dppMtNxQmjCyVk17kCf0FqM9E/SwXvKAJ7qEvn7IbI9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045622;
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
	bh=64SVAD4KHwan5dm65CVX7ONfcvHc0jqX3dqaNbbusCs=;
	b=GJcMc8PYRH+tS/uLly13NPl61qw8I84V1BtlPNRd0rDzaSCJZHfTGJyTqOOLxNbYBO9b
	 XhZPUaMdZH/E/r1XNCuU5YgPDsYk7W2TUymOBtR/6soOxrk1SLzOBmvigcqVUOS3SZJtV
	 3YmelVtLC1uJpO1tW3amdv0RZ6ZAStnACZyDFt8x6Ozf4q0zieAjEx3ud6P7ZXOcgMCP+
	 l5wawyqGj4Bo9CxabuVqfeGdPpJjofvlw6XhrPuuiBrFBXBpcsHGZP3Mjv/OcRDe07VhG
	 J+7GP8CiO0AANDewt6RWOamBO6WbTD3GYMn4Gaj2mWypnygrU5sADgkzt4a3MNyRFDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HsZKOZH7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.52
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3432A606A333
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3432A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HsZKOZH7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0hcfdyetya6F5+lDNbaunbmG4bA80WNaR1MSP2ZC/QaeUi6kdfK8oSw9bTf5dSlBTLLhvHeUizsgdlR0yzbR2KXJFhINrVVyt15T9fxfXTPr+sbvdoFitcykHkCgRVrBPWvZFmyDPDoHFmyQB0Nb6hJ9BDfsYiif+VHdhhEEw5ZHi4j5UigLW29juWT7SdYM0AqiqEovFbmLbAW9seE0cymANgp/bGP2/2GlhNKYNIbaLwVXLkUjglBM/qmzFz8Wt8qwfglt3HzfQuff6Sc7V/MWpN0BJfuKUbT7qYf7GUgSHn2G8ISqiKU7aer8h0n+nwRH94ZzHy/PswWb+1jtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=64SVAD4KHwan5dm65CVX7ONfcvHc0jqX3dqaNbbusCs=;
 b=iMjLbENAFpWyGdCN2TzIvmaIcQUfO86POzTh0xgTb7t2HAPGr7Qw+b+YOJ2gN9zn5p00R/8LIRO/m8+3KX05qfJv2fhfAsgPzuVoQsELk/juc/1+wmA5y0Me/fqh3yjQNIKsKTMjcxfgn+TaAINZPkBS3hvZMiWEX0/xMi6YPMsG9+Gvf9CIF8+/ihsDr/K2beY1e4wRjxhIOnjTXbQSi5U16Kv4kAYzGvpPnFNb+OxMVQCjSPkhsWfygsSoiQGEJzmgUVXP7mhX0u8cgRYIkUrYVodPlGp6slpMH0Pw/Q51g/z4vicTtwrR/9uNZoggIYQJE1Cvn1LlbYa+d3gltg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=64SVAD4KHwan5dm65CVX7ONfcvHc0jqX3dqaNbbusCs=;
 b=HsZKOZH7pjKDEcjTmiq+wwbjAIhnI5gqJN4eaLI174yJgkN3lsp9LJjdxkE+Ul+qA53hx0lQPj3ZILz5EUUroru5ThNluAtgqOH80Ac0DoTP3zyzl/zYxOwluKPpJLGHbKb+ApUXoaGt36/agL+YJ4cBM4iSEOXDMA9eAnbEgkQ=
Received: from PH8P221CA0033.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::10)
 by PHXPR12MB999234.namprd12.prod.outlook.com (2603:10b6:510:3ce::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:58 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::5a) by PH8P221CA0033.outlook.office365.com
 (2603:10b6:510:346::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:57 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:55 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 12/12] platform/x86/amd/hsmp: Add sysfs support for new HSMP messages
Date: Wed, 23 Dec 2026 17:05:59 +0000
Message-ID: <92babfc357bb631b0e87b0f32f4471897ef61873.1798010065.git.Suma.Hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|PHXPR12MB999234:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cbcd2aa-d02a-451b-d661-08df6117272c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|261022105027099003|261102130727099003|10067099003|260925022911599003|260925021311599003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fE18azb1bVMOknn7z2aFniMjtN7FGawgd8p73E07DUuzHdq5gMibOw9I5T3s5hY2WOa+L5/Jqnxb2VnrjMfThR/KT4D4IYjOwroWI/lrXUQB6NnXONGYwVtkY+aIR4mQ3mf0+eGQjZ8bqadGyq0AI9yjNY4PYVTMxEQp3ZCEVoQCbRuNS+NA7AJAODdYXQZBKMgzYsCecMQggrpybc9kog/jFluthbJX35REVo5+mGNde2l0mu+y6kR7/gcD4kb17ps4uSKyEogWSy+iDDBxf5uLdm4GypChGlbJM6jDzS+AzHVFvMGITYtkSJg/tx7HS1FpsabIwBJkQWUy5WAYxEbVie6wtoW/YmGFRN3dTDn02XM7k4w+OpyeVHwfcW+l87Yf7w1CBtbRAFxjnQyEhS0A1bF3s3keymmjwFQ1geiNxiFfFYjU2FZ3G2vFtPXJs1bIt+7+ZUs2HnbAwlOXj8x5R2XP5eXWT6meWw2Sr853fozFecLX3ckbHh3/eE4MlPDWKoRgy5F02dcp4+QAJ2cI7a/JEGXJAOHJAr+eQh/QAaRGPLHlhjJ1EijOVpeX4lcYqoo4d0It4MoNkeG9xVPw+eMFqlYw5fuU2CxS/GAoq+gzv6EaTRnI/R/oeBL5CZTH/VWstVQE09sKL7elJYz9FwqFH4ceJYNPZmsiuEuFirBwmhRucIhP2lGSdIMVMZIWAqs7HNBrAXsY+jJNUw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(261022105027099003)(261102130727099003)(10067099003)(260925022911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ezS+K9vhD53MY4KzFVYn8R+PZoqh3uiYFSQckVxBKGgZXCplsGOzahxri75px+jzz17tzcF8VEmlFAhbAFJgOSVLTa1+NCxgUkYkdcmLK+t23spSh78oYaNah6xtJwg4n9azwTRTsIS4qeFNfFgk1sQ6/p0/7eKT+KbH2q2Wrv4OzkkK3F2Zv66tM4oX/IFD+agqj/glB6irw63XvjZBJZQ29a/RYcypYKMKFhmSW/hF8HSn3ocawel/bqYsxmbozeTwCrCtD2a+UAvM6mZJJi8DegrecFE5EuDm0bQbV06WlKdsQFa6pncx4qBtEZ8U5uJcbebhLrAlutB9XKKIFu8FAVJ/I1o5GDmU+vF+ds58jKaPiLecr5ywrWKtNsVsgHA9TzNS3RBYQP8ZzlMtL0/OqLxpubD+Ag3ILy11+cGjW+FX5hLudAdY+szm1tmU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:57.8288
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cbcd2aa-d02a-451b-d661-08df6117272c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR12MB999234

From: Suma Hegde <Suma.Hegde@amd.com>

Add sysfs attributes and handlers for additional HSMP controls and
telemetry, including DFC/PC6/CC6 enable, rail isolation policy, APB
disable, socket power limit, socket power, and tdelta.

dfc_enable, pc6_enable, cc6_enable and rail_iso_freq_policy share
hsmp_bool_show() and hsmp_bool_store(), which take the message ID from
hsmp_sys_attr. apb_disable reads "0" when APB is automatic and
"1 <pstate>" when it is disabled with a locked DF P-state. Writing "0"
sends HSMP_SET_AUTO_DF_PSTATE and writing "1 <pstate>" sends
HSMP_SET_DF_PSTATE, so the file is writable only when
HSMP_SET_AUTO_DF_PSTATE is enabled as well. Written values are parsed
with kstrtobool(), kstrtou16() or kstrtou32(), and firmware clamps them
to the platform range.

Expose cclk_boost_limit as a write-only file that sets
HSMP_SET_BOOST_LIMIT_SOCKET through HSMP_DEV_ATTR_W.

Document the shared socket path and the new sysfs files in
Documentation/ABI/testing and amd_hsmp.rst.

Co-developed-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1 (v1 8/8):
- Replace the separate dfc_enable, pc6_enable, cc6_enable and
  rail_iso_freq_policy handlers with common hsmp_bool_show() and
  hsmp_bool_store(), which take the message ID from hsmp_sys_attr.
- Parse boolean writes with kstrtobool() and use kstrtou16() for
  cclk_boost_limit and kstrtou32() for socket_power_limit. Let firmware
  clamp the value to the platform range, so the driver no longer checks
  the 100-10000 MHz and 1000-1000000 mW ranges itself.
- Make apb_disable read "0" when APB is automatic and "1 <pstate>" when
  it is disabled with a locked DF P-state. A write takes "0", which
  sends HSMP_SET_AUTO_DF_PSTATE, or "1 <pstate>", which sends
  HSMP_SET_DF_PSTATE. Hide the write when HSMP_SET_AUTO_DF_PSTATE is
  not enabled.
- Move the ABI description into
  Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp, including
  how socket_power_limit relates to the hwmon power1_cap file.

 .../testing/sysfs-devices-platform-amd-hsmp   |  53 +++++
 Documentation/arch/x86/amd_hsmp.rst           |  29 +++
 drivers/platform/x86/amd/hsmp/acpi.c          |  29 +++
 drivers/platform/x86/amd/hsmp/plat.c          |  34 ++-
 drivers/platform/x86/amd/hsmp/sysfs.c         | 225 ++++++++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h         |  16 ++
 6 files changed, 385 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp b/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
index 5a66f64ba1056..30595740fb9e6 100644
--- a/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
+++ b/Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
@@ -64,3 +64,56 @@ KernelVersion:  7.4
 Contact:        platform-driver-x86@vger.kernel.org
 Description:    (RO) Current active frequency limit of the socket in MHz, and the source
                 of that limit.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/socket_power
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/socket_power_limit_max
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Average package power and maximum socket power limit, in milliwatts.
+                The hwmon files power1_input and power1_cap_max report the same
+                values in microwatts.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/socket_power_limit
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RW) Socket power limit in milliwatts. A write is a 32-bit value.
+                Firmware clamps it to the platform range. The hwmon file power1_cap
+                sets the same limit in microwatts.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/tdelta
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RO) Raw 32-bit value of the HSMP_READ_TDELTA message as an unsigned
+                decimal number. The driver does not decode it. Firmware reports 0
+                when the thermal solution behaves normally and any other value
+                when it is outside the expected range.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/cclk_boost_limit
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (WO) Socket boost limit in MHz. A write is a 16-bit value. Firmware clamps
+                it to the platform range.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/apb_disable
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RW) A read returns "0" when APB is automatic or "1 <pstate>" when APB is
+                disabled with that DF P-state locked. Write "0" to enable APB, or
+                "1 <pstate>" to disable it and lock the DF P-state. The file is
+                writable only when the platform enables both HSMP_SET_DF_PSTATE and
+                HSMP_SET_AUTO_DF_PSTATE.
+
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/dfc_enable
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/pc6_enable
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/cc6_enable
+What:           /sys/devices/platform/amd_hsmp/socket/socket<N>/rail_iso_freq_policy
+Date:           November 2026
+KernelVersion:  7.4
+Contact:        platform-driver-x86@vger.kernel.org
+Description:    (RW) Boolean controls: DF C-state enable, PC6 enable, CC6 enable for all
+                cores, and CPU rail isolation frequency policy. 1 enables, 0 disables.
diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index 6e0187be1b8a1..37aeed98c326b 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -103,6 +103,9 @@ The files found there depend on the platform. A file is created only when
 the platform enables its HSMP message, and client platforms have only
 smu_fw_version and protocol_version.
 
+A file that is normally readable and writable is created read-only or
+write-only when the platform enables only that direction of the message.
+
 * c0_residency_input: Percentage of cores in C0 state.
 * prochot_status: Reports 1 if the processor is at thermal threshold value,
   0 otherwise.
@@ -120,6 +123,32 @@ smu_fw_version and protocol_version.
   in MHz.
 * pwr_current_active_freq_limit_source: Source of current active frequency
   limit.
+* socket_power: Average package power in mWatts (read only).
+* socket_power_limit: Current socket power limit in mWatts. A write is a
+  32-bit value; firmware clamps it to the platform range.
+* socket_power_limit_max: Maximum socket power limit in mWatts (read only).
+* cclk_boost_limit: Socket boost limit in MHz (write only). A write is a
+  16-bit value; firmware clamps it to the platform range.
+* tdelta: Raw 32-bit value of the HSMP_READ_TDELTA message, shown as an
+  unsigned decimal number (read only). The driver does not decode it.
+  Firmware reports 0 when the thermal solution behaves normally and any
+  other value when it is outside the expected range.
+* apb_disable: Read/write. A read returns "0" when APB is automatic or
+  "1 <pstate>" when APB is disabled with that DF P-state locked. Write "0"
+  to enable APB, or "1 <pstate>" to disable it and lock the DF P-state.
+  The file is writable only when the platform enables both
+  HSMP_SET_DF_PSTATE and HSMP_SET_AUTO_DF_PSTATE.
+* dfc_enable: Read/write DF C-state enable. 1 enables, 0 disables.
+* pc6_enable: Read/write PC6 enable. 1 enables, 0 disables.
+* cc6_enable: Read/write CC6 enable for all cores. 1 enables, 0 disables.
+* rail_iso_freq_policy: Read/write CPU rail isolation frequency policy.
+  1 enables independent control, 0 disables it.
+
+socket_power, socket_power_limit and socket_power_limit_max carry the same
+values as the hwmon files power1_input, power1_cap and power1_cap_max
+described below. The files here are in milliwatts, the hwmon files are in
+microwatts, and the files here also exist when the kernel is built without
+CONFIG_HWMON. socket_power_limit and power1_cap set the same limit.
 
 3. Per-CPU sysfs files
 
diff --git a/drivers/platform/x86/amd/hsmp/acpi.c b/drivers/platform/x86/amd/hsmp/acpi.c
index fe1f742d8c802..ee7d12e05407a 100644
--- a/drivers/platform/x86/amd/hsmp/acpi.c
+++ b/drivers/platform/x86/amd/hsmp/acpi.c
@@ -491,6 +491,25 @@ HSMP_DEV_ATTR(pwr_current_active_freq_limit, HSMP_GET_SOCKET_FREQ_LIMIT,
 	      hsmp_freq_limit_show, 0444);
 HSMP_DEV_ATTR(pwr_current_active_freq_limit_source, HSMP_GET_SOCKET_FREQ_LIMIT,
 	      hsmp_freq_limit_source_show, 0444);
+HSMP_DEV_ATTR(socket_power, HSMP_GET_SOCKET_POWER, hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR(socket_power_limit_max, HSMP_GET_SOCKET_POWER_LIMIT_MAX, hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR(tdelta, HSMP_READ_TDELTA, hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_RW(socket_power_limit, HSMP_GET_SOCKET_POWER_LIMIT,
+		 HSMP_SET_SOCKET_POWER_LIMIT,
+		 hsmp_socket_power_limit_show, hsmp_socket_power_limit_store, 0644);
+HSMP_DEV_ATTR_W(cclk_boost_limit, HSMP_SET_BOOST_LIMIT_SOCKET,
+		hsmp_cclk_boost_limit_store, 0200);
+HSMP_DEV_ATTR_RW(apb_disable, HSMP_SET_DF_PSTATE, HSMP_SET_DF_PSTATE,
+		 hsmp_apb_disable_show, hsmp_apb_disable_store, 0644);
+HSMP_DEV_ATTR_RW(dfc_enable, HSMP_DFC_ENABLE_CTRL, HSMP_DFC_ENABLE_CTRL,
+		 hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW(pc6_enable, HSMP_PC6_ENABLE, HSMP_PC6_ENABLE,
+		 hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW(cc6_enable, HSMP_CC6_ENABLE, HSMP_CC6_ENABLE,
+		 hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW(rail_iso_freq_policy, HSMP_CPU_RAIL_ISO_FREQ_POLICY,
+		 HSMP_CPU_RAIL_ISO_FREQ_POLICY,
+		 hsmp_bool_show, hsmp_bool_store, 0644);
 
 static struct attribute *hsmp_dev_attr_list[] = {
 	&hattr_c0_residency_input.dattr.attr,
@@ -507,6 +526,16 @@ static struct attribute *hsmp_dev_attr_list[] = {
 	&hattr_clk_fmin.dattr.attr,
 	&hattr_pwr_current_active_freq_limit.dattr.attr,
 	&hattr_pwr_current_active_freq_limit_source.dattr.attr,
+	&hattr_socket_power_limit_max.dattr.attr,
+	&hattr_socket_power_limit.dattr.attr,
+	&hattr_socket_power.dattr.attr,
+	&hattr_cclk_boost_limit.dattr.attr,
+	&hattr_tdelta.dattr.attr,
+	&hattr_apb_disable.dattr.attr,
+	&hattr_cc6_enable.dattr.attr,
+	&hattr_rail_iso_freq_policy.dattr.attr,
+	&hattr_pc6_enable.dattr.attr,
+	&hattr_dfc_enable.dattr.attr,
 	NULL
 };
 
diff --git a/drivers/platform/x86/amd/hsmp/plat.c b/drivers/platform/x86/amd/hsmp/plat.c
index d0ca22d11c4ca..6da3900ad99fd 100644
--- a/drivers/platform/x86/amd/hsmp/plat.c
+++ b/drivers/platform/x86/amd/hsmp/plat.c
@@ -204,6 +204,28 @@ HSMP_DEV_ATTR_X8(pwr_current_active_freq_limit, HSMP_GET_SOCKET_FREQ_LIMIT,
 		 hsmp_freq_limit_show, 0444);
 HSMP_DEV_ATTR_X8(pwr_current_active_freq_limit_source, HSMP_GET_SOCKET_FREQ_LIMIT,
 		 hsmp_freq_limit_source_show, 0444);
+HSMP_DEV_ATTR_X8(socket_power_limit_max, HSMP_GET_SOCKET_POWER_LIMIT_MAX,
+		 hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_RW_X8(socket_power_limit, HSMP_GET_SOCKET_POWER_LIMIT,
+		    HSMP_SET_SOCKET_POWER_LIMIT,
+		    hsmp_socket_power_limit_show,
+		    hsmp_socket_power_limit_store, 0644);
+HSMP_DEV_ATTR_X8(socket_power, HSMP_GET_SOCKET_POWER, hsmp_msg_resp32_show,
+		 0444);
+HSMP_DEV_ATTR_W_X8(cclk_boost_limit, HSMP_SET_BOOST_LIMIT_SOCKET,
+		   hsmp_cclk_boost_limit_store, 0200);
+HSMP_DEV_ATTR_X8(tdelta, HSMP_READ_TDELTA, hsmp_msg_resp32_show, 0444);
+HSMP_DEV_ATTR_RW_X8(apb_disable, HSMP_SET_DF_PSTATE, HSMP_SET_DF_PSTATE,
+		    hsmp_apb_disable_show, hsmp_apb_disable_store, 0644);
+HSMP_DEV_ATTR_RW_X8(dfc_enable, HSMP_DFC_ENABLE_CTRL, HSMP_DFC_ENABLE_CTRL,
+		    hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW_X8(pc6_enable, HSMP_PC6_ENABLE, HSMP_PC6_ENABLE,
+		    hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW_X8(cc6_enable, HSMP_CC6_ENABLE, HSMP_CC6_ENABLE,
+		    hsmp_bool_show, hsmp_bool_store, 0644);
+HSMP_DEV_ATTR_RW_X8(rail_iso_freq_policy, HSMP_CPU_RAIL_ISO_FREQ_POLICY,
+		    HSMP_CPU_RAIL_ISO_FREQ_POLICY,
+		    hsmp_bool_show, hsmp_bool_store, 0644);
 
 #define HSMP_DEV_ATTR_LIST(_name, _sock_ind)				       \
 static struct attribute _name[] = {					       \
@@ -220,7 +242,17 @@ static struct attribute _name[] = {					       \
 	&hattr_clk_fmax##_sock_ind.dattr.attr,				       \
 	&hattr_clk_fmin##_sock_ind.dattr.attr,				       \
 	&hattr_pwr_current_active_freq_limit##_sock_ind.dattr.attr,	       \
-	&hattr_pwr_current_active_freq_limit_source##_sock_ind.dattr.attr,   \
+	&hattr_pwr_current_active_freq_limit_source##_sock_ind.dattr.attr,     \
+	&hattr_socket_power_limit_max##_sock_ind.dattr.attr,		       \
+	&hattr_socket_power_limit##_sock_ind.dattr.attr,		       \
+	&hattr_socket_power##_sock_ind.dattr.attr,			       \
+	&hattr_cclk_boost_limit##_sock_ind.dattr.attr,		       \
+	&hattr_tdelta##_sock_ind.dattr.attr,				       \
+	&hattr_apb_disable##_sock_ind.dattr.attr,			       \
+	&hattr_cc6_enable##_sock_ind.dattr.attr,			       \
+	&hattr_rail_iso_freq_policy##_sock_ind.dattr.attr,		       \
+	&hattr_pc6_enable##_sock_ind.dattr.attr,			       \
+	&hattr_dfc_enable##_sock_ind.dattr.attr,			       \
 	NULL								       \
 }
 
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.c b/drivers/platform/x86/amd/hsmp/sysfs.c
index 9ea1a154939b0..79f2f1f366613 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.c
+++ b/drivers/platform/x86/amd/hsmp/sysfs.c
@@ -22,6 +22,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/smp.h>
+#include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/topology.h>
 
@@ -265,10 +266,234 @@ umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hat
 	if ((mode & 0200) && is_write_msg_enabled(sock, hattr->wr_msg_id))
 		enabled |= mode & 0200;
 
+	/* Writing "0" to apb_disable sends HSMP_SET_AUTO_DF_PSTATE. */
+	if (hattr->wr_msg_id == HSMP_SET_DF_PSTATE &&
+	    !is_write_msg_enabled(sock, HSMP_SET_AUTO_DF_PSTATE))
+		enabled &= ~0200;
+
 	return enabled;
 }
 EXPORT_SYMBOL_NS_GPL(hsmp_sysfs_attr_mode, "AMD_HSMP");
 
+/* Read a boolean control; bit 31 selects GET on these set/get messages. */
+ssize_t hsmp_bool_show(struct device *dev, struct device_attribute *attr,
+		       char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	int ret;
+
+	msg.msg_id = hattr->msg_id;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = BIT(31);
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", msg.args[0] & 0x1);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_bool_show, "AMD_HSMP");
+
+/* Write a boolean control; bit 0 carries the value. */
+ssize_t hsmp_bool_store(struct device *dev, struct device_attribute *attr,
+			const char *buf, size_t count)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	bool val;
+	int ret;
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	msg.msg_id = hattr->wr_msg_id;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = val;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_bool_store, "AMD_HSMP");
+
+ssize_t hsmp_cclk_boost_limit_store(struct device *dev,
+				    struct device_attribute *attr,
+				    const char *buf, size_t count)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	u16 val;
+	int ret;
+
+	ret = kstrtou16(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	/* Set socket boost limit using HSMP_SET_BOOST_LIMIT_SOCKET */
+	msg.msg_id = HSMP_SET_BOOST_LIMIT_SOCKET;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 1;
+	msg.response_sz = 0;
+	msg.args[0] = val;  /* boost limit value in MHz */
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_cclk_boost_limit_store, "AMD_HSMP");
+
+/* APB disable show function: "0" when APB is automatic, "1 <pstate>" when locked */
+ssize_t hsmp_apb_disable_show(struct device *dev,
+			      struct device_attribute *attr,
+			      char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	int ret;
+
+	/* Set bit 31 to indicate GET operation for HSMP_SET_GET type messages */
+	msg.msg_id = HSMP_SET_DF_PSTATE;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 1;
+	msg.response_sz = 1;
+	msg.args[0] = BIT(31); /* GET operation */
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	/* APB state[8]: 1 = disabled with DF P-state[7:0] locked, 0 = enabled. */
+	if (!(msg.args[0] & BIT(8)))
+		return sysfs_emit(buf, "0\n");
+
+	return sysfs_emit(buf, "1 %u\n", msg.args[0] & 0xFF);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_apb_disable_show, "AMD_HSMP");
+
+/* Parse "0" or "<disable> <pstate>"; returns the number of values or a negative errno. */
+static int hsmp_apb_parse(const char *buf, u32 *vals)
+{
+	char tmp[32], *p, *tok;
+	int n = 0, ret;
+
+	if (strscpy(tmp, buf, sizeof(tmp)) < 0)
+		return -EINVAL;
+
+	p = tmp;
+	while ((tok = strsep(&p, " \t\n")) != NULL) {
+		if (!*tok)
+			continue;
+		if (n == 2)
+			return -EINVAL;
+		ret = kstrtou32(tok, 10, &vals[n]);
+		if (ret)
+			return ret;
+		n++;
+	}
+
+	return n;
+}
+
+/* APB disable store function: "0" enables APB, "1 <pstate>" disables it and locks the DF P-state */
+ssize_t hsmp_apb_disable_store(struct device *dev,
+			       struct device_attribute *attr,
+			       const char *buf, size_t count)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	u32 vals[2] = {};
+	int ret, n;
+
+	n = hsmp_apb_parse(buf, vals);
+	if (n < 0)
+		return n;
+
+	if (vals[0] > 1 || vals[0] != n - 1)
+		return -EINVAL;
+
+	/* The P-state is an 8-bit field. Firmware rejects unsupported P-states. */
+	if (n == 2 && vals[1] > 0xFF)
+		return -EINVAL;
+
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	if (vals[0]) {
+		/* Disable APB and lock the DF P-state; bit 31 clear selects SET. */
+		msg.msg_id = HSMP_SET_DF_PSTATE;
+		msg.num_args = 1;
+		msg.args[0] = vals[1];
+	} else {
+		msg.msg_id = HSMP_SET_AUTO_DF_PSTATE;
+	}
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_apb_disable_store, "AMD_HSMP");
+
+ssize_t hsmp_socket_power_limit_show(struct device *dev,
+				     struct device_attribute *attr,
+				     char *buf)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	int ret;
+
+	/* Use HSMP_GET_SOCKET_POWER_LIMIT to read current power limit */
+	msg.msg_id = HSMP_GET_SOCKET_POWER_LIMIT;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 0;
+	msg.response_sz = 1;
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	/* Return power limit in mWatts */
+	return sysfs_emit(buf, "%u\n", msg.args[0]);
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_socket_power_limit_show, "AMD_HSMP");
+
+ssize_t hsmp_socket_power_limit_store(struct device *dev,
+				      struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	struct hsmp_sys_attr *hattr = to_hsmp_sys_attr(attr);
+	struct hsmp_message msg = {};
+	u32 val;
+	int ret;
+
+	ret = kstrtou32(buf, 10, &val);
+	if (ret)
+		return ret;
+
+	/* Set socket power limit using HSMP_SET_SOCKET_POWER_LIMIT */
+	msg.msg_id = HSMP_SET_SOCKET_POWER_LIMIT;
+	msg.sock_ind = hsmp_sysfs_sock_ind(dev, hattr);
+	msg.num_args = 1;
+	msg.response_sz = 0;
+	msg.args[0] = val;  /* power limit value in mWatts */
+
+	ret = hsmp_send_message(&msg);
+	if (ret)
+		return ret;
+
+	return count;
+}
+EXPORT_SYMBOL_NS_GPL(hsmp_socket_power_limit_store, "AMD_HSMP");
+
 /*
  * Per-CPU attributes live in an amd_hsmp group on each online CPU device:
  * /sys/devices/system/cpu/cpuN/amd_hsmp/. Handlers derive the socket and APIC
diff --git a/drivers/platform/x86/amd/hsmp/sysfs.h b/drivers/platform/x86/amd/hsmp/sysfs.h
index c4e4c98b36054..01294de874e06 100644
--- a/drivers/platform/x86/amd/hsmp/sysfs.h
+++ b/drivers/platform/x86/amd/hsmp/sysfs.h
@@ -63,6 +63,22 @@ ssize_t hsmp_freq_limit_source_show(struct device *dev, struct device_attribute
 				    char *buf);
 
 umode_t hsmp_sysfs_attr_mode(struct hsmp_socket *sock, struct hsmp_sys_attr *hattr);
+ssize_t hsmp_bool_show(struct device *dev, struct device_attribute *attr,
+		       char *buf);
+ssize_t hsmp_bool_store(struct device *dev, struct device_attribute *attr,
+			const char *buf, size_t count);
+ssize_t hsmp_cclk_boost_limit_store(struct device *dev,
+				    struct device_attribute *attr,
+				    const char *buf, size_t count);
+ssize_t hsmp_apb_disable_show(struct device *dev, struct device_attribute *attr,
+			      char *buf);
+ssize_t hsmp_apb_disable_store(struct device *dev, struct device_attribute *attr,
+			       const char *buf, size_t count);
+ssize_t hsmp_socket_power_limit_show(struct device *dev,
+				     struct device_attribute *attr, char *buf);
+ssize_t hsmp_socket_power_limit_store(struct device *dev,
+				      struct device_attribute *attr,
+				      const char *buf, size_t count);
 
 struct device *hsmp_sysfs_dir_create(struct device *parent, const char *name,
 				     const struct attribute_group **groups);
-- 
2.34.1

