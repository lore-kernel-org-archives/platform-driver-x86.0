Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045593;
	b=vDESUUEiLZF5q12lduCoUNmu3fqkX12yuzJW0poTwVWfm4pMZoev8yNgNvzAD7J2nk49
	 8RHpja0MlOAl7dursWoBoeivFJTuHbm7CtJZsy4CIo6YTniQoZ2nSiGRu7sO8yo1JyoVw
	 fBb05b5rsWb2zUAvVH3BQjOMRX1mYO93hs/nCOQP3cvvkTh+JUpsLUMLMriYyDXXXGT45
	 Xn0j9gwnp8KgnVQL2anDUZn4ITl/BEk9jqwZdoKso94U0M3ifWwLsohXdSBO/ki3K5o86
	 Z4aJWaYUnhc+Xby4J0KzQW/vGIpcpirT7Sil6EmTshsp16gvb3GbUB68uivAUSU0Kzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045593;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=gmRgSO/tMawX8LS6pojDS/OZosWrxUWRlCJoaavAq/I=;
	b=1GgwFpVD8BHdhnVIiOu+WB9ng4VnjvQRZrAkVObFbNNMeJDLzT1j/CHMMIphujjfR6RI
	 mpL5sH9+0mpbIgGvf+5qFDBfQW0pk9dIAd7AAyhauK+jihkt1/9yV1mlMnBWyBi16shdv
	 9LzbX3/PfrNwgEsNeMyA58369/xmXziZnmfNTT/kyEGPPj4E68lYr0H62ASPRFG9WJX0Y
	 +Xk9f+TA/cmb2C/1JCaDCvGYuj5xwdRNr4OlVHX9s1XqMxxbkf7OzI+7/0C+il+hLGRbG
	 tdF2X5vqr57aKB6YDQFHu1bEC7KYzW7U10by6GeiIIVoD+gNBG1negWGAKRXeCdaC9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dIQgAL9c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.65
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012065.outbound.protection.outlook.com [52.101.53.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D632606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dIQgAL9c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dZMln6AvzWVQGSP8vlaYCzs3Shl1lr/WFc0hsQF60aVsEODvawJUemYSA5pQUica+8hB/jSXCu1McMxIs7rGjN42gWyuC4C/Ux5k1weJeQiBAIHIucC3qLDDhHHFI3gEktkiOV6U9gvhH+oiDh24lnhNrj829le3SeYp0axUarnfpUFQio8ZFGW3OfZQgacZ4+VqGXtvASA9OED0wwCQt5NdgLydoG1Cg/JLrvpj9LRYydrGGumYnQ/W3drbxoaHO9SQnzS8yy1JaO0z6XjCZ6sEjTEz0o2UyDG4V7qDTXJPuadpfWkcFL76wJy7vclQeZozteZ/fIXf2c14VAWruw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmRgSO/tMawX8LS6pojDS/OZosWrxUWRlCJoaavAq/I=;
 b=cfjYuBiMWrJ8ywnrq6j2GgJwzzYwlzVUmzI2pdi9v1G42xKW8II41UTamOxl/+TiGPNndBIIMmP1qfZ8R/T6oM21mbiTytYBFNx0E2J0oZqObNTxvT1LWEW35HHZ3WUjtOAFkZWz06BadR1QBw4N8x4YtTuV1d12TVifise3vchyhfRRxpNRHymq14hTxmP8YrvI0bxQepHviWWiMaYOblL5VWhv1NosO2VXSv/MPgPoqPvZQ9CDIdlp0QOIY+sQnXDZ7f2tnvgidY7WUKWwKHRFDX1q9gpzxN5Blt40mL/LI1qqK4h0E0tDQHnQDmqr0PhwDQNtICk0fePbYr3aUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gmRgSO/tMawX8LS6pojDS/OZosWrxUWRlCJoaavAq/I=;
 b=dIQgAL9ceKeSPSOVr0KL5g2LSocY2uGGDpHpVi/tmh6G4VzDCxEibuTQVA2fUXETXQMa0H7oYEQBxEXtIO2NsdcIQ+JbrjO3ETLiyoa7NdILPMOa3Eji2LTFaA1v7eq6gxIMn1mY4lwt5SjPQFi5iiACvrqcHVW6JEItIdxjuFY=
Received: from PH8P222CA0022.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::33)
 by LV0PR12MB720236.namprd12.prod.outlook.com (2603:10b6:408:3e0::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:06:30 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:510:2d7:cafe::21) by PH8P222CA0022.outlook.office365.com
 (2603:10b6:510:2d7::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 17:06:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:29 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:27 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 00/12] platform/x86/amd/hsmp: Unify sysfs interface across ACPI and platform drivers
Date: Wed, 23 Dec 2026 17:05:47 +0000
Message-ID: <cover.1798010065.git.Suma.Hegde@amd.com>
X-Mailer: git-send-email 2.25.1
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|LV0PR12MB720236:EE_
X-MS-Office365-Filtering-Correlation-Id: 98ae833a-47aa-460b-1914-08df61171684
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|261028144727099003|261022105027099003|10067099003|260925021311599003|260925022911599003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|260925021911599003|261009223027099003|261102124527099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	3bGJWY+IAjLila+EfKfh7wwLg8bKeTeo8sVvYjd0XljN0C/QLtBiR6B0w/dCcNoyCUfTwzsbXTg+DoOZ6m9LA9x2x8jUJV6dG0JU52cnuV8jkBc8kHGgk7BuLz9eom8V+MGcFrlIG8DoSdrTUhz2sJm9hkh/Ayw4oFEFmZPK92l1ASHrGdzTp9eZyy+T0KXlSD1tWrPeWQNrMFwrWMfWvTGIYzihKCCl3Fh65u/lju2SQ6SlWzezKaki9B3gxFHchUzJ+b4u6pltziZJYC0kWX4JYoeQHblv3rAuPSPqs34Vcw7EQHftrT1dXKYW5uoREuus0zspI1W5YwGXmhc3bWGk0QAa2ei0Tk2aHoA/aO2qqntDMPLBppEar+jpCGKioX+LFIdYnH/2+RgGg/wrmy9Uh9uyqj8iwb+K7h5HX4fb+6RCxjq1ZFBocWGoLAuA6hmwN0dQfz2eQMSN8Hva5G08CmIcgFktCgQ72aYU15fnMYM03lhu04KJh8/Nk2xO3YgcJzkZXKg/njaQmfNI7HHZaLiiKom4pbcpFusyXRTcu63DMzqed8c71AFjLT06tfU/3Y9fcTQHz3dpm9eIgwAnuV8aJ53nuU5kXMxXDvIHwFhJ4Tltf75H5jA4pf36KtLO5/oOzCZnc22FrzjagvrPGFy0P03zPvZr0KnKRdY=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(261028144727099003)(261022105027099003)(10067099003)(260925021311599003)(260925022911599003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(260925021911599003)(261009223027099003)(261102124527099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	59eivPyJu+pW+hxtFlZfcECtuQDCk1ymxaIjfmnaVCazlG7XOV6OTOfp8q1AhkPmG/37ESRH1mk0UWhJCwSVWZjNqULwKMkUUIqIShLch/RrfaQ3kdt/9E+EKa+U/75tnxPboGL/B+s7Y4AA11qIxAWaXduK/Z8OCEryjZoNFKY2BOsPwYpFuo6Jz08261bdFGPmUbOu01S6rHB+MgQK5B/Cxl62tn6z3Sk05ezcbBro+AsRMXdH38dBkDuLxng6M4gFASHlnU0Z3aZXO3hLUZRqi4o9kqamS3MNDrlI2FURVyqEOUVf9pih7SvXZCBztl0gLNLs0vXfuwGWrUg0p3YDaqoHLxgqFxL3lauQuX9BKMHenhTKvDzl95ew9FIh08YVtpTo8oPppphtCi+8b9N60Eg5rYGA8Kl1lH33zomRLjnHRwNfIHu9fn6Tn66a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:29.9126
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 98ae833a-47aa-460b-1914-08df61171684
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB720236

From: Suma Hegde <Suma.Hegde@amd.com>

This series unifies the sysfs interface for ACPI and platform drivers,
allowing userspace applications to use a common path without needing
to know the underlying driver type.

The ACPI driver reuses the existing /sys/devices/platform/amd_hsmp path
instead of introducing a separate one.

A new socket/ subdirectory is also added to organize socket-specific
files and provide flexibility for future extensions, rather than
placing socketN directories directly under /sys/devices/platform/amd_hsmp/.

The unified path is /sys/devices/platform/amd_hsmp/socket/socketN/

The platform driver creates the socket/ directory and the per-socket
groups itself; the ACPI driver adds socketN symlinks that point to the
AMDI0097:0X devices. The platform driver also gains the telemetry files
the ACPI driver already had.

Also per-CPU files are added under /sys/devices/system/cpu/cpuX/amd_hsmp
for both drivers, and new sysfs files are added for further HSMP messages
(DFC/PC6/CC6 enable, rail isolation policy, APB disable, socket power limit,
socket power, tdelta and a write-only cclk_boost_limit).

Visibility of each file follows the per-platform enabled-message bitmaps
introduced by "[PATCH v2 00/11] platform/x86/amd/hsmp: Per-platform
enabled-message bitmaps", on top of which this series is based. Because
some read/write files use different GET and SET messages, struct
hsmp_sys_attr carries separate read and write message IDs.

The existing and new sysfs files are documented under
Documentation/ABI and Documentation/arch/x86/amd_hsmp.rst.

Changes since v1:
- Grow the series from 8 to 12 patches by splitting the patches into small
  logical patches.
- Move the common handlers and the visibility helper into sysfs.c
  first, so the platform driver no longer carries a copy of them.
- Back the socket/ and amd_hsmp/ directories with struct device instead
  of kobjects, keep the old amd_hsmp/socketN paths as compatibility
  symlinks and add an obsolete ABI file for them.
- Put the per-CPU files in an amd_hsmp group on each CPU device, add
  ccd_power, freq_limit, floor_limit and floor_limit_eff, and follow CPU
  hotplug.
- Share hsmp_bool_show()/hsmp_bool_store() between the boolean controls,
  rework apb_disable and let firmware clamp the written values.
- Size the socket name buffer for a u16 index to fix a W=1 warning.
- Add the Documentation/ABI descriptions of the sysfs files.
- See the per-patch "Changes since v1" for details.
- Some portions of the code are taken from Erwan's patch series.
  His authorship and Signed-off-by tag have been included to acknowledge
  his contribution.

Patch summary:
  01/12  Move the sysfs show handlers from acpi.c to common sysfs.c
  02/12  Add sock_ind to hsmp_sys_attr for socket selection
  03/12  Move the sysfs attribute visibility helper to sysfs.c
  04/12  Create the socket/ sysfs directory in the platform driver
  05/12  Add amd_hsmp/socket sysfs links for ACPI devices
  06/12  Make the socket name buffer large enough
  07/12  Rename the HSMP_BIN_ATTR_GRP macro
  08/12  plat: Add sysfs files to display HSMP telemetry
  09/12  Add per-CPU sysfs attributes for ACPI and platform
  10/12  Add wr_msg_id for sysfs attribute visibility
  11/12  Document existing per-socket sysfs ABI
  12/12  Add sysfs support for new HSMP messages

Muthusamy Ramalingam (1):
  platform/x86/amd/hsmp: Make the socket name buffer large enough

Suma Hegde (11):
  platform/x86/amd/hsmp: acpi: Move sysfs show handlers to common
    sysfs.c
  platform/x86/amd/hsmp: Add sock_ind to hsmp_sys_attr for socket
    selection
  platform/x86/amd/hsmp: Move sysfs attribute visibility helper to
    sysfs.c
  platform/x86/amd/hsmp: Create socket sysfs directory in platform
    driver
  platform/x86/amd/hsmp: Add amd_hsmp/socket sysfs links for ACPI
    devices
  platform/x86/amd/hsmp: Rename the HSMP_BIN_ATTR_GRP macro
  platform/x86/amd/hsmp: plat: Add sysfs files to display HSMP telemetry
  platform/x86/amd/hsmp: Add per-CPU sysfs attributes for ACPI and
    platform
  platform/x86/amd/hsmp: Add wr_msg_id for sysfs attribute visibility
  platform/x86/amd/hsmp: Document existing per-socket sysfs ABI
  platform/x86/amd/hsmp: Add sysfs support for new HSMP messages

This series is rebased on review-ilpo-next + below patch series
https://lore.kernel.org/platform-driver-x86/cover.1795061419.git.Suma.Hegde@amd.com/T/#m5968bb7d838d52fc492988d6e13754ff2490606c

 .../obsolete/sysfs-devices-platform-amd-hsmp  |  18 +
 .../testing/sysfs-devices-platform-amd-hsmp   | 119 +++
 .../testing/sysfs-devices-system-cpu-amd-hsmp |  42 +
 Documentation/arch/x86/amd_hsmp.rst           |  70 +-
 MAINTAINERS                                   |   3 +
 drivers/platform/x86/amd/hsmp/Makefile        |   2 +-
 drivers/platform/x86/amd/hsmp/acpi.c          | 429 +++-----
 drivers/platform/x86/amd/hsmp/hsmp.h          |   5 +-
 drivers/platform/x86/amd/hsmp/plat.c          | 263 ++++-
 drivers/platform/x86/amd/hsmp/sysfs.c         | 978 ++++++++++++++++++
 drivers/platform/x86/amd/hsmp/sysfs.h         |  90 ++
 11 files changed, 1726 insertions(+), 293 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-devices-platform-amd-hsmp
 create mode 100644 Documentation/ABI/testing/sysfs-devices-platform-amd-hsmp
 create mode 100644 Documentation/ABI/testing/sysfs-devices-system-cpu-amd-hsmp
 create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
 create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.h

-- 
2.34.1

