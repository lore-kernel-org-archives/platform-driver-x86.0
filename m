Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176120;
	b=M1S3qIaEnu6FRVd+PDkUrj3/H4D6qIrb0tvwWseh5YY1+3Zos4F1HLQcfsJ7raifC3v9
	 yXdwG2eBD9LnTrz7CVXrZqyZ3bgtE5AOAW15dWsHlr4uY1jo+FtvMyNsIiU6WGyMKdq+n
	 CebRkitAU7Sq7GaQdE6Atxpn50aESx4Or1G9lxatVndvw4TPsXz9RzjOX0ssr+TnEUnjf
	 7EoOsHTqJMutEYqwAbB/f+ggWuJwxYurbaY1MTbKqwXELo634FQpMWJ0z2ut8iD1wtrdm
	 2FrM7TJNtZ6moPtvXSASHoT0HY8GTELG1oBiLm4SLJCZrIYv4WyxF7VZrUDDSmfH46Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176120;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PauMBRuFvQDY0DJM3739SBwozXihO4uaVNqRe1zNDr4=;
	b=LasvDRcgir12J5KZ59F2bwu3l60zOwFX0NJmfn8Wk8qBUoEirjY1n7iYNoqk22vprXRj
	 vF3ZQVdDn1rEm71xK3Qe84lzGZ95XecWJR4nDz2nXZ36n1NqzAhUh6FcWL3uphuWFTmAv
	 l2Gxa6MBfhRtY0xC2rn/RFthI6/zDMMEaqBM3+ksuTzfQhzYPUZ2vRkHrOlBfllYsXCmw
	 5dgz23qJsuxegx2CqproDWJ1CWtU/YAi2AhFI5jPSR5C7UPBa362c5PsdZ0IluIkwdswm
	 8OlVDERHKZLoRBOUNkmVB+3BGONbzGpBYyt4QY3KVv4KTRQXRzb3RlzCdja+VLd+rPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EvGEgOX5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.28
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012028.outbound.protection.outlook.com [52.101.53.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA56606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 15:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EvGEgOX5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfX/KuklYgkLsGEHWuzE2rJPigY0TJZBzNVlxt/dT8R8gh0Dc2mZFnjvEnU6Z+HrrnCMxWmdYlVPp3d/j0Lw9/qHpnNO/tzXccFOIL3+R5V7lIf2rdkWjKwaNvEDuXykoe319AYKGa4lqbLdbdR19GzMag/qfGRL5fl6t1IrCHYeGxWeUROKmngT7FM6x/IoynufsMcSUKm2HdOe6oe6C1qz87giWF9qwlbv/Y/Gk55H7GNYfN20f7P/wDOmRLXIXH9ozz60Z3qeT6evHM08EZ8bGyrztnu25g3eZxcIIER8+CTjoipoYoRqrNb6Lhzc51QrHdw/k7SogEODBktOjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PauMBRuFvQDY0DJM3739SBwozXihO4uaVNqRe1zNDr4=;
 b=Fx3wWLxUG63/kcaiFuq14tFez1AfdigtI+uRe4b1746tC3XXVPXqBo5noNBHCzC4QqyWxOh070E9J8uV1LbgO4KwLtAeC2NUVkTVi0Vw2yeOPqYOxK4Qif40IRJfxXCY0IR0KsLUruXsYWScKcG+29BIRwAENJK4hXIhyvTE/TWlFvr6LjzG0898N7YVbxj4TexQwuPhfVidfnpsdLDPGhIXDBGg/FvEQqGG9DyZrQLHsahukhZaZR5qCnsHE7eOQE4kz3fhBZqu1LrMQRfyQlCDUXICDOmhbwAXyJs8flD5GPSRuTZD6w1QDQK2p92MacHSjohSNVEKP8ARY/IOlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PauMBRuFvQDY0DJM3739SBwozXihO4uaVNqRe1zNDr4=;
 b=EvGEgOX5bomMNxGAypTkPxVk7BiL/uTK2hkBSwaKNcPetB9vqy8iAFc/lykLlYjYxSe/7M0NsYGjR3Yt0H4VdZRR0u8Y22a7WghakISVo/WfdNmL/DkD8GQTJxBZT2euC8nj17/o21pcX9WLLE3AkCvu+OF6Fo2asg+DxYP4kcYYUFYA+Vr/9rRUsJ+1HgYh5CqKogX9PSI92mJHlgeIIC56g1ghpu49Yocuspmb7zwDje9cQ/DH8Ia8G8xQQWyItH0scfOVAwgodKD88GKVx+s8omAschhkRnS3EANAKeEbTlGHtDPk4NuJfzw5/Sptco+t2/5Hz3JSBxV4JwW0MA==
Received: from MN2PR11CA0008.namprd11.prod.outlook.com (2603:10b6:208:23b::13)
 by BY5PR12MB4211.namprd12.prod.outlook.com (2603:10b6:a03:20f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 15:35:12 +0000
Received: from BN2PEPF0000A890.namprd04.prod.outlook.com
 (2603:10b6:208:23b:cafe::44) by MN2PR11CA0008.outlook.office365.com
 (2603:10b6:208:23b::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 15:35:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A890.mail.protection.outlook.com (10.167.248.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 15:35:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:34:56 -0800
Received: from r-build-bsp-06.mtr.labs.mlnx (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 07:34:53 -0800
From: Felix Radensky <fradensky@nvidia.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, "Hans de
 Goede" <hansg@kernel.org>, Vadim Pasternak <vadimp@nvidia.com>
CC: Felix Radensky <fradensky@nvidia.com>,
	<platform-driver-x86@vger.kernel.org>
Subject: [PATCH v5 3/3] platform/mellanox: nvsw-host-spc6: Add support for SPC6 air cooled switches
Date: Sun, 13 Dec 2026 17:33:55 +0200
Message-ID: <20261213153355.2406352-4-fradensky@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213153355.2406352-1-fradensky@nvidia.com>
References: <20261213153355.2406352-1-fradensky@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A890:EE_|BY5PR12MB4211:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d605fe5-0979-470a-99de-08df592ead11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eaGeqHrfwmgWRqHCXtqJ/shn0KzH0Oa6xD9YG5pau4xHEZpBa7R1iEdcZhHdzIlSpCEiYklwgUmKaPjaA9iURG5vSZfjcEb7kiLqZkuMLD5/WDNQRHnbABm5nWdBN3ZSeeZcEPlzT8d3OSXbdFZEfWl8oOWOEK0UrZyZ0BM4EsltVWQqEMRNbxnGRPac007YF5jDhWvB9zo+KW8xlT/ZvYFWk+ol6ndATKJNVeqXpFeynRK1Q64o99KVsqU2Ym/acvIeh43bWVNjyzVenIqiDI7jPxFCUJY3fJJY750H8cy/x2lFTYVuhNeYCyhzOgj6PPyHsnR/RLvQV6oTapXPJYBE+RNvoUgKQhmyDk8Gbcd8n3EpkKFIMAJOvtbX4zWa3UdYNVwpwAGDE4f816i9T7VRJP/84RinRVouR/njkJ3mD0au63nhHGiLr4nEPwH+CjezHPioXewa0zJXZrHOTTADRCcK2Hn7IbWXwesotSRF3xcdmvPG3iTg5HYDU0Bcku7cfDw+9yPQgumichiuLWjJzAXB73hBgWe7q2hyXAJwFFOZ1gRttDDEmXkayN+nwAOBrFcSZvZxTWTW93PICyo6WwvXfC8hYjBlK6kpN4FV2+JbjlF+AAr5toYSDVEw4LA2ZUjesteoDcmzhFeofh85tt/ycmgzDQGvdlt1iai5u0f8FZlkxRqc7x6oHTOnSGz72tzZS3fAqFFevvMTjw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	m6eGf7ewpug0U7jWUFDxz3WBgAQpioIp8LGHzXupDh/SE1PWd6n9Hp01SD2mIGh+0+Yh1p8EBrGZoFhapPgoXNgT0FHt7d+mCLeiyxCu3jHqo6bppc3Hz9a12WR8DNFyUD7a5KtwleSswA1IYGxxMCV9GNPdYGsA+cb2edq/HbeKjyTvPidDV74DZfTISh3oz6fa1QwasUVSt58CkyAYs+N8VGsdWWLxyI3Wi5SgTKbsmKTqjXtFqOns9wcCriYnWf5lDI5Efv4pH72Z4EEl8FkXVa84+CKyfQ60BTdtoDV+QrsTn7cW2/ghTPuFGCw2ZVtiuFRmzQ1IrlLeCS1fgFHXvb6/b/JLjkKfx+Ko3HxqYinZZxbBLbqaMzHGtsrtYLj2QroZ3LkpRxMrITn3saZuZujpn5ODXHyWh/KKRWPQMq1QU7MB9VZOicgCB3gL
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:35:11.5218
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d605fe5-0979-470a-99de-08df592ead11
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A890.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4211

Add support for air cooled Ethernet switches based on the Nvidia SPC6
ASIC. Unlike the liquid cooled systems already supported by the
driver, these carry their own power supplies and fan drawers.

They therefore expose a different set of register access attributes:
power supply presence, AC and DC status and fan drawer presence, in
place of the coolant leakage detection and power distribution board
status of the liquid cooled systems. They also come with their own LED
layout, adding power supply and per fan drawer LEDs, and with fan
control. Add the LED and power supply registers these attributes use
to the nvsw-core register map. As for the other status registers in the
map, the mask registers of the two power supply status registers are
added too, so that a board can describe hotplug items over them. These
systems do not create a hotplug device; they report power supply and
fan events through the mlxreg-io event attributes.

The CPLD of these systems can override the fan PWM and drive the fans at
full speed when it detects a fan fault. The override is enabled by bit 0
of the general purpose register at 0x252e, which is set by default.
Clear it through the set_reg_default callback, which runs before the fan
device is registered, leaving the fan speed to the software. Set it
again through restore_reg_default when the driver is removed or fails to
probe, so that the CPLD handles fan faults whenever no software controls
the fans.

Describe the system and select its description through the driver_data
of the matching DMI entry, so that the board data is chosen by the SKU
that was matched rather than by inspecting DMI again.

Document the power supply and fan drawer attributes the new system
exposes, which are not yet covered by
Documentation/ABI/stable/sysfs-driver-mlxreg-io.

Signed-off-by: Felix Radensky <fradensky@nvidia.com>
Reviewed-by: Vadim Pasternak <vadimp@nvidia.com>
---

Notes:
    v4->v5
    Comments pointed out by Ilpo:
    - Make the air cooled register access, LED and fan platform data, and
      the fan pointer of struct nvsw_host_spc6_cfg, const, as in patch 2.
    Additional fixes added by Felix:
    - Add asic1_reset and asic1_health next to asic_reset and asic_health,
      as in patch 2.
    - Update the ABI Date and KernelVersion to December 2026 and 7.6, as
      in patch 2.
    Issues reported by a local sashiko review:
    - Start the comments in the register default callbacks with /* on a
      line of its own, as in patch 1.
    
    v3->v4
    Comments pointed out by Ilpo:
    - Take the fan platform data and the set_reg_default callback from
      the matched board description in the probe path, following the
      rework in patch 2. The two module scope copies are gone.
    - Update the ABI Date and KernelVersion to November 2026 and 7.5, as
      in patch 2.
    Issues reported by a local sashiko review:
    - Add only the registers this patch uses to the nvsw-core register
      map. The power supply alarm status, event and mask registers,
      TACHO13 to TACHO20, and CURRENT_TEMP_RO and SWITCH_IC_QTY were made
      accessible with no attribute, LED or fan entry over them, widening
      regmap and debugfs access for no user. They are dropped from the
      tables, along with the definitions this patch introduced for them,
      and the commit message now says which registers are added. The mask
      registers of the power supply and power supply AC status registers
      (0x255d, 0x2563) stay, so that every status register in the map has
      its event and mask registers, as in patch 1. Nothing in the series
      accesses them, since these systems create no hotplug device and
      report power supply and fan events through mlxreg-io, and the commit
      message says so.
    - Restore the CPLD fan fault override on remove and on probe failure.
      The override was cleared at probe and never set again, so after an
      unbind, or a probe that failed past set_reg_default, the fans were
      left at their last PWM value with neither the CPLD nor software
      reacting to a fan fault. The new restore_reg_default callback sets
      NVSW_FAN_CONTROL_EN_MASK again once the fan device is gone.
    - Drop the claim that mlx-platform clears the same override. Its
      defaults write PWM_CONTROL, whose SPC6 counterpart at 0x2537 holds
      SPD write protect and power controls instead. The override is bit 0
      of 0x252e on the air cooled CPLD only; the liquid cooled one uses
      that bit for a USB to UART bridge reset. The commit message names
      the register, and NVSW_FAN_CONTROL_EN_MASK carries a comment.
    - Say in the ABI what a write to psu_event, psu_ac_event,
      psu_dc_event and fan_event does to the other bits. The attributes
      cover the whole register, so a write reaches every bit of it, and
      the CPLD clears the bits written as 0 and leaves those written as 1
      unchanged. The text only said that writing 0 to a bit clears it.
    - On the sashiko.dev finding against this patch: it is valid, and it
      is fixed in the LED tree rather than here. The fan drawer LEDs are
      described by a slot index because the capability register of these
      systems reports a count rather than a bitmap, and
      mlxreg_led_config() only understood the bitmap flavour. The same
      description style is used by mlx-platform, which has been losing
      all twenty of its fan LEDs since v6.16, so the gap belongs to
      leds-mlxreg. Lee has applied the fix, commit 68a2bfdf7b4d ("leds:
      mlxreg: Fix missing fan LEDs on systems reporting a unit count"),
      queued for the same merge window. The LED table is unchanged here.
    Additional fixes added by Felix:
    - Make asic_reset write only, as in patch 2.
    - Drop the cpu_mctp_ready attribute, as in patch 2.
    - Drop the asic_pg_fail attribute, which the liquid cooled table does
      not have either. GP4_RO, the register only it used, is dropped from
      the patch 1 register map with it.
    
    v2->v3
    Additional fixes added by Felix:
    - Describe jtag_enable as the single bit it is, as in patch 2.
    - Drop the aux_pwr_cycle attribute, which is not supported on systems
      with power supply units.
    - Clear the CPLD fan fault override enable bit, so that the fan speed
      is left to the software. This is done from the board driver through
      the set_reg_default callback, which the core calls before the fan
      device is registered.
    
    Issues reported by the sashiko.dev review:
    - Fix the documented polarity of psu_status. The CPLD reports power
      supply presence active low, so bit value 0 means the unit is
      present. psu_ac_status and psu_dc_status share the same
      description block but are active high, so the polarity is now
      spelled out per attribute instead of in one sentence covering all
      three.
    - Fix the documented polarity of fan_status. The CPLD reports fan
      drawer presence active low, so bit value 0 means the drawer is
      present, which is what mlxreg_fan_read() already assumes when it
      reads the same register through .reg_prsnt. The ABI text claimed
      the opposite.
    - Drop the claim that this system exposes power supply alarm
      indications from the commit message. The alarm registers are
      defined and reachable through the register map, but no attribute is
      described over them.
    - Correct the mode of the pwr_cycle attribute, which was 0244 instead
      of the 0200 used by the liquid cooled table and documented in the
      ABI. 0244 denied read access to root while granting it to everyone
      else on a write only attribute.
    
    v1->v2
    - No change. The hunk offsets moved because of the include additions
      in patches 1 and 2.

 .../ABI/stable/sysfs-driver-mlxreg-io         |  46 ++
 drivers/platform/mellanox/nvsw-core.c         |  16 +
 drivers/platform/mellanox/nvsw-host-spc6.c    | 615 ++++++++++++++++++
 drivers/platform/mellanox/nvsw.h              |  15 +
 4 files changed, 692 insertions(+)

diff --git a/Documentation/ABI/stable/sysfs-driver-mlxreg-io b/Documentation/ABI/stable/sysfs-driver-mlxreg-io
index cce8eff632e2..f7c045ac01cb 100644
--- a/Documentation/ABI/stable/sysfs-driver-mlxreg-io
+++ b/Documentation/ABI/stable/sysfs-driver-mlxreg-io
@@ -957,3 +957,49 @@ Description:	These files show the system reset cause. Respectively:
 		the last reset.
 
 		The files are read only.
+
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_status
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_ac_status
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_dc_status
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Felix Radensky <fradensky@nvidia.com>
+Description:	These files show the state of the system power supply units, one
+		bit per unit. Respectively: unit presence, unit AC power good
+		and unit DC power good. In psu_status bit value 0 means the
+		related unit is present, 1 - otherwise. In psu_ac_status and
+		psu_dc_status bit value 1 means the related power is good,
+		0 - otherwise.
+
+		The files are read only.
+
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/fan_status
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Felix Radensky <fradensky@nvidia.com>
+Description:	This file shows the presence of the system fan drawers, one bit
+		per drawer. Bit value 0 means the related drawer is present,
+		1 - otherwise.
+
+		The file is read only.
+
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_event
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_ac_event
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/psu_dc_event
+What:		/sys/devices/platform/mlxplat/mlxreg-io/hwmon/hwmon*/fan_event
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Felix Radensky <fradensky@nvidia.com>
+Description:	These files show the sticky indication of a change in the
+		matching status file: power supply unit presence, power supply
+		unit AC power, power supply unit DC power and fan drawer
+		presence. Bit value 1 means the related unit changed its state
+		since the indication was last cleared.
+
+		A write applies to all the bits of the file at once: a bit
+		written as 0 is cleared, and a bit written as 1 is left
+		unchanged. Writing 0 clears all the indications, and writing
+		a value with only the bit of one unit at 0 clears the
+		indication of that unit alone.
+
+		The files are read/write.
diff --git a/drivers/platform/mellanox/nvsw-core.c b/drivers/platform/mellanox/nvsw-core.c
index 0475de5d318d..eb8eafefd264 100644
--- a/drivers/platform/mellanox/nvsw-core.c
+++ b/drivers/platform/mellanox/nvsw-core.c
@@ -34,10 +34,17 @@ static bool nvsw_writeable_reg(struct device *dev, unsigned int reg)
 	case NVSW_REG_ASIC1_EVENT_OFFSET:
 	case NVSW_REG_ASIC1_MASK_OFFSET:
 	case NVSW_REG_LED1_OFFSET:
+	case NVSW_REG_LED2_OFFSET:
+	case NVSW_REG_LED3_OFFSET:
+	case NVSW_REG_LED4_OFFSET:
 	case NVSW_REG_LED5_OFFSET:
 	case NVSW_REG_LED6_OFFSET:
+	case NVSW_REG_PS_AC_2_EVENT_OFFSET:
+	case NVSW_REG_PS_AC_2_MASK_OFFSET:
 	case NVSW_REG_PS_DC_OK_EVENT_OFFSET:
 	case NVSW_REG_PS_DC_OK_MASK_OFFSET:
+	case NVSW_REG_PS_2_EVENT_OFFSET:
+	case NVSW_REG_PS_2_MASK_OFFSET:
 	case NVSW_REG_FAN_EVENT_OFFSET:
 	case NVSW_REG_FAN_MASK_OFFSET:
 	case NVSW_REG_LEAK_EVENT_OFFSET:
@@ -83,6 +90,9 @@ static bool nvsw_readable_reg(struct device *dev, unsigned int reg)
 	case NVSW_REG_RESET_CAUSE1_OFFSET:
 	case NVSW_REG_RESET_CAUSE2_OFFSET:
 	case NVSW_REG_LED1_OFFSET:
+	case NVSW_REG_LED2_OFFSET:
+	case NVSW_REG_LED3_OFFSET:
+	case NVSW_REG_LED4_OFFSET:
 	case NVSW_REG_LED5_OFFSET:
 	case NVSW_REG_LED6_OFFSET:
 	case NVSW_REG_CPLD7_PN_OFFSET:
@@ -101,6 +111,12 @@ static bool nvsw_readable_reg(struct device *dev, unsigned int reg)
 	case NVSW_REG_ASIC1_HEALTH_OFFSET:
 	case NVSW_REG_ASIC1_EVENT_OFFSET:
 	case NVSW_REG_ASIC1_MASK_OFFSET:
+	case NVSW_REG_PS_AC_2_OFFSET:
+	case NVSW_REG_PS_AC_2_EVENT_OFFSET:
+	case NVSW_REG_PS_AC_2_MASK_OFFSET:
+	case NVSW_REG_PS_2_OFFSET:
+	case NVSW_REG_PS_2_EVENT_OFFSET:
+	case NVSW_REG_PS_2_MASK_OFFSET:
 	case NVSW_REG_PS_DC_OK_OFFSET:
 	case NVSW_REG_PS_DC_OK_EVENT_OFFSET:
 	case NVSW_REG_PS_DC_OK_MASK_OFFSET:
diff --git a/drivers/platform/mellanox/nvsw-host-spc6.c b/drivers/platform/mellanox/nvsw-host-spc6.c
index f59e3f082777..f4a11213a240 100644
--- a/drivers/platform/mellanox/nvsw-host-spc6.c
+++ b/drivers/platform/mellanox/nvsw-host-spc6.c
@@ -33,10 +33,16 @@
  * struct nvsw_host_spc6_cfg - per SKU board description
  * @regs_io: register access platform data;
  * @led: led platform data;
+ * @fan: fan platform data, NULL on systems without fans;
+ * @set_reg_default: set default registers callback, NULL if not required;
+ * @restore_reg_default: restore default registers callback, NULL if not required;
  */
 struct nvsw_host_spc6_cfg {
 	const struct mlxreg_core_platform_data *regs_io;
 	const struct mlxreg_core_platform_data *led;
+	const struct mlxreg_core_platform_data *fan;
+	int (*set_reg_default)(struct regmap *regmap);
+	int (*restore_reg_default)(struct regmap *regmap);
 };
 
 /* Platform mux channels */
@@ -859,6 +865,359 @@ static const struct mlxreg_core_platform_data nvsw_host_spc6_lc_4asic_regs_io =
 	.counter = ARRAY_SIZE(nvsw_host_spc6_lc_4asic_regs_io_data),
 };
 
+/* Platform register access data for air cooled system */
+static struct mlxreg_core_data nvsw_host_spc6_ac_regs_io_data[] = {
+	{
+		.label = "cpld1_version",
+		.reg = NVSW_REG_CPLD1_VER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld1_version_min",
+		.reg = NVSW_REG_CPLD1_MVER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld2_version",
+		.reg = NVSW_REG_CPLD2_VER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld2_version_min",
+		.reg = NVSW_REG_CPLD2_MVER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld3_version",
+		.reg = NVSW_REG_CPLD3_VER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld3_version_min",
+		.reg = NVSW_REG_CPLD3_MVER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld4_version",
+		.reg = NVSW_REG_CPLD4_VER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld4_version_min",
+		.reg = NVSW_REG_CPLD4_MVER_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpld1_pn",
+		.reg = NVSW_REG_CPLD1_PN_OFFSET,
+		.bit = GENMASK(15, 0),
+		.mode = 0444,
+		.regnum = 2,
+	},
+	{
+		.label = "cpld2_pn",
+		.reg = NVSW_REG_CPLD2_PN_OFFSET,
+		.bit = GENMASK(15, 0),
+		.mode = 0444,
+		.regnum = 2,
+	},
+	{
+		.label = "cpld3_pn",
+		.reg = NVSW_REG_CPLD3_PN_OFFSET,
+		.bit = GENMASK(15, 0),
+		.mode = 0444,
+		.regnum = 2,
+	},
+	{
+		.label = "cpld4_pn",
+		.reg = NVSW_REG_CPLD4_PN_OFFSET,
+		.bit = GENMASK(15, 0),
+		.mode = 0444,
+		.regnum = 2,
+	},
+	{
+		.label = "asic_reset",
+		.reg = NVSW_REG_RESET_GP2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0200,
+	},
+	{
+		.label = "asic1_reset",
+		.reg = NVSW_REG_RESET_GP2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0200,
+	},
+	{
+		.label = "reset_long_pb",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(0),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_short_pb",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(1),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_aux_pwr_or_reload",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(2),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_swb_dc_dc_pwr_fail",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_platform",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(4),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_swb_wd",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(6),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_asic_thermal",
+		.reg = NVSW_REG_RESET_CAUSE_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(7),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_soc",
+		.reg = NVSW_REG_RESET_CAUSE1_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(5),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_system",
+		.reg = NVSW_REG_RESET_CAUSE2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(1),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_sw_pwr_off",
+		.reg = NVSW_REG_RESET_CAUSE2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(2),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_cpu_thermal",
+		.reg = NVSW_REG_RESET_CAUSE2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_ac_pwr_fail",
+		.reg = NVSW_REG_RESET_CAUSE2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(6),
+		.mode = 0444,
+	},
+	{
+		.label = "reset_mgmt_pwr",
+		.reg = NVSW_REG_RESET_CAUSE2_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(7),
+		.mode = 0444,
+	},
+	{
+		.label = "fan_dir",
+		.reg = NVSW_REG_GP0_RO_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "cpu_shutdown_req",
+		.reg = NVSW_REG_GP0_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(2),
+		.mode = 0444,
+	},
+	{
+		.label = "vpd_wp",
+		.reg = NVSW_REG_GP0_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0644,
+		.secured = 1,
+	},
+	{
+		.label = "pcie_asic_reset_dis",
+		.reg = NVSW_REG_GP0_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(4),
+		.mode = 0644,
+	},
+	{
+		.label = "cpu_power_off_ready",
+		.reg = NVSW_REG_GP0_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(6),
+		.mode = 0644,
+	},
+	{
+		.label = "pwr_converter_prog_en",
+		.reg = NVSW_REG_GP7_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(0),
+		.mode = 0644,
+	},
+	{
+		.label = "graceful_pwr_off",
+		.reg = NVSW_REG_GP7_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0644,
+	},
+	{
+		.label = "pwr_cycle",
+		.reg = NVSW_REG_GP1_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(2),
+		.mode = 0200,
+	},
+	{
+		.label = "pwr_down",
+		.reg = NVSW_REG_GP1_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0200,
+	},
+	{
+		.label = "bmc_to_cpu_ctrl",
+		.reg = NVSW_REG_GP1_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(5),
+		.mode = 0644,
+	},
+	{
+		.label = "uart_sel",
+		.reg = NVSW_REG_GP1_OFFSET,
+		.mask = NVSW_UART_SEL_MASK,
+		.bit = 7,
+		.mode = 0644,
+	},
+	{
+		.label = "psu1_on",
+		.reg = NVSW_REG_GP4_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(0),
+		.mode = 0200,
+	},
+	{
+		.label = "psu2_on",
+		.reg = NVSW_REG_GP4_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(1),
+		.mode = 0200,
+	},
+	{
+		.label = "psu3_on",
+		.reg = NVSW_REG_GP4_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(2),
+		.mode = 0200,
+	},
+	{
+		.label = "psu4_on",
+		.reg = NVSW_REG_GP4_OFFSET,
+		.mask = GENMASK(7, 0) & ~BIT(3),
+		.mode = 0200,
+	},
+	{
+		.label = "jtag_enable",
+		.reg = NVSW_REG_FIELD_UPGRADE,
+		.mask = GENMASK(7, 0) & ~BIT(0),
+		.mode = 0644,
+	},
+	{
+		.label = "jtag_cap",
+		.reg = NVSW_REG_FU_CAP_OFFSET,
+		.mask = NVSW_FU_CAP_MASK,
+		.bit = 1,
+		.mode = 0444,
+	},
+	{
+		.label = "asic_health",
+		.reg = NVSW_REG_ASIC1_HEALTH_OFFSET,
+		.mask = NVSW_ASIC_MASK,
+		.bit = 1,
+		.mode = 0444,
+	},
+	{
+		.label = "asic1_health",
+		.reg = NVSW_REG_ASIC1_HEALTH_OFFSET,
+		.mask = NVSW_ASIC_MASK,
+		.bit = 1,
+		.mode = 0444,
+	},
+	{
+		.label = "psu_status",
+		.reg = NVSW_REG_PS_2_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "psu_event",
+		.reg = NVSW_REG_PS_2_EVENT_OFFSET,
+		.mask = GENMASK(7, 0),
+		.bit = 1,
+		.mode = 0644,
+	},
+	{
+		.label = "psu_ac_status",
+		.reg = NVSW_REG_PS_AC_2_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "psu_ac_event",
+		.reg = NVSW_REG_PS_AC_2_EVENT_OFFSET,
+		.mask = GENMASK(7, 0),
+		.bit = 1,
+		.mode = 0644,
+	},
+	{
+		.label = "psu_dc_status",
+		.reg = NVSW_REG_PS_DC_OK_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "psu_dc_event",
+		.reg = NVSW_REG_PS_DC_OK_EVENT_OFFSET,
+		.mask = GENMASK(7, 0),
+		.bit = 1,
+		.mode = 0644,
+	},
+	{
+		.label = "fan_status",
+		.reg = NVSW_REG_FAN_OFFSET,
+		.bit = GENMASK(7, 0),
+		.mode = 0444,
+	},
+	{
+		.label = "fan_event",
+		.reg = NVSW_REG_FAN_EVENT_OFFSET,
+		.mask = GENMASK(7, 0),
+		.bit = 1,
+		.mode = 0644,
+	},
+	{
+		.label = "spi_chnl_select",
+		.reg = NVSW_REG_SPI_CHNL_SELECT,
+		.mask = GENMASK(7, 0),
+		.bit = 1,
+		.mode = 0644,
+	},
+};
+
+static const struct mlxreg_core_platform_data nvsw_host_spc6_ac_regs_io = {
+	.data = nvsw_host_spc6_ac_regs_io_data,
+	.counter = ARRAY_SIZE(nvsw_host_spc6_ac_regs_io_data),
+};
+
 /* Platform led data for liquid cooled system */
 static struct mlxreg_core_data nvsw_host_spc6_lc_led_data[] = {
 	{
@@ -893,6 +1252,219 @@ static const struct mlxreg_core_platform_data nvsw_host_spc6_lc_led = {
 	.counter = ARRAY_SIZE(nvsw_host_spc6_lc_led_data),
 };
 
+/* Platform led data for air cooled system */
+static struct mlxreg_core_data nvsw_host_spc6_ac_led_data[] = {
+	{
+		.label = "status:green",
+		.reg = NVSW_REG_LED1_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+	},
+	{
+		.label = "status:amber",
+		.reg = NVSW_REG_LED1_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+	},
+	{
+		.label = "psu:green",
+		.reg = NVSW_REG_LED1_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+	},
+	{
+		.label = "psu:amber",
+		.reg = NVSW_REG_LED1_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+	},
+	{
+		.label = "fan:green",
+		.reg = NVSW_REG_LED6_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+	},
+	{
+		.label = "fan:amber",
+		.reg = NVSW_REG_LED6_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+	},
+	{
+		.label = "uid:blue",
+		.reg = NVSW_REG_LED5_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+	},
+	{
+		.label = "fan1:green",
+		.reg = NVSW_REG_LED2_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 1,
+	},
+	{
+		.label = "fan1:orange",
+		.reg = NVSW_REG_LED2_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 1,
+	},
+	{
+		.label = "fan2:green",
+		.reg = NVSW_REG_LED2_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 2,
+	},
+	{
+		.label = "fan2:orange",
+		.reg = NVSW_REG_LED2_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 2,
+	},
+	{
+		.label = "fan3:green",
+		.reg = NVSW_REG_LED3_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 3,
+	},
+	{
+		.label = "fan3:orange",
+		.reg = NVSW_REG_LED3_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 3,
+	},
+	{
+		.label = "fan4:green",
+		.reg = NVSW_REG_LED3_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 4,
+	},
+	{
+		.label = "fan4:orange",
+		.reg = NVSW_REG_LED3_OFFSET,
+		.mask = NVSW_LED_HI_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 4,
+	},
+	{
+		.label = "fan5:green",
+		.reg = NVSW_REG_LED4_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 5,
+	},
+	{
+		.label = "fan5:orange",
+		.reg = NVSW_REG_LED4_OFFSET,
+		.mask = NVSW_LED_LO_NIBBLE_MASK,
+		.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+		.slot = 5,
+	},
+};
+
+static const struct mlxreg_core_platform_data nvsw_host_spc6_ac_led = {
+	.data = nvsw_host_spc6_ac_led_data,
+	.counter = ARRAY_SIZE(nvsw_host_spc6_ac_led_data),
+};
+
+/* Platform fan data for air cooled system */
+static struct mlxreg_core_data nvsw_host_spc6_ac_fan_data[] = {
+	{
+		.label = "pwm1",
+		.reg = NVSW_REG_PWM1_OFFSET,
+	},
+	{
+		.label = "tacho1",
+		.reg = NVSW_REG_TACHO1_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 1,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho2",
+		.reg = NVSW_REG_TACHO2_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 2,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho3",
+		.reg = NVSW_REG_TACHO3_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 3,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho4",
+		.reg = NVSW_REG_TACHO4_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 4,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho5",
+		.reg = NVSW_REG_TACHO5_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 5,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho6",
+		.reg = NVSW_REG_TACHO6_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 6,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho7",
+		.reg = NVSW_REG_TACHO7_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 7,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho8",
+		.reg = NVSW_REG_TACHO8_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 8,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho9",
+		.reg = NVSW_REG_TACHO9_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 9,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "tacho10",
+		.reg = NVSW_REG_TACHO10_OFFSET,
+		.mask = GENMASK(7, 0),
+		.capability = NVSW_REG_FAN_CAP1_OFFSET,
+		.slot = 10,
+		.reg_prsnt = NVSW_REG_FAN_OFFSET,
+	},
+	{
+		.label = "conf",
+		.capability = NVSW_REG_TACHO_SPEED_OFFSET,
+	},
+};
+
+static const struct mlxreg_core_platform_data nvsw_host_spc6_ac_fan = {
+	.data = nvsw_host_spc6_ac_fan_data,
+	.counter = ARRAY_SIZE(nvsw_host_spc6_ac_fan_data),
+	.capability = NVSW_REG_FAN_DRW_CAP_OFFSET,
+	.version = 1,
+};
+
 /* Watchdog platform data */
 static struct mlxreg_core_data nvsw_host_spc6_wd_main_regs[] = {
 	{
@@ -1006,6 +1578,30 @@ static void nvsw_host_spc6_mux_topology_exit(struct nvsw_core *nvsw_core)
 		platform_device_unregister(spc6->mux[i]);
 }
 
+/* Register default values callback. */
+static int nvsw_host_spc6_set_reg_default(struct regmap *regmap)
+{
+	/*
+	 * The CPLD can override the fan PWM and drive the fans at full speed
+	 * on a fan fault. Clear the enable bit for that override, leaving the
+	 * fan speed to the software.
+	 */
+	return regmap_update_bits(regmap, NVSW_REG_GP0_OFFSET,
+				  NVSW_FAN_CONTROL_EN_MASK, 0);
+}
+
+/* Register default values restore callback. */
+static int nvsw_host_spc6_restore_reg_default(struct regmap *regmap)
+{
+	/*
+	 * Hand fan fault handling back to the CPLD, as no software controls
+	 * the fans once the fan device is gone.
+	 */
+	return regmap_update_bits(regmap, NVSW_REG_GP0_OFFSET,
+				  NVSW_FAN_CONTROL_EN_MASK,
+				  NVSW_FAN_CONTROL_EN_MASK);
+}
+
 /* Liquid cooled single ASIC systems, without power supplies and fans. */
 static const struct nvsw_host_spc6_cfg nvsw_host_spc6_cfg_lc = {
 	.regs_io = &nvsw_host_spc6_lc_regs_io,
@@ -1018,7 +1614,23 @@ static const struct nvsw_host_spc6_cfg nvsw_host_spc6_cfg_lc_4asic = {
 	.led = &nvsw_host_spc6_lc_led,
 };
 
+/* Air cooled system, equipped with power supplies and fan drawers. */
+static const struct nvsw_host_spc6_cfg nvsw_host_spc6_cfg_ac = {
+	.regs_io = &nvsw_host_spc6_ac_regs_io,
+	.led = &nvsw_host_spc6_ac_led,
+	.fan = &nvsw_host_spc6_ac_fan,
+	.set_reg_default = nvsw_host_spc6_set_reg_default,
+	.restore_reg_default = nvsw_host_spc6_restore_reg_default,
+};
+
 static const struct dmi_system_id nvsw_host_dmi_table[] __initconst = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "VMOD0025"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU, "HI186"),
+		},
+		.driver_data = (void *)&nvsw_host_spc6_cfg_ac,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "VMOD0025"),
@@ -1098,6 +1710,9 @@ static int nvsw_host_probe(struct platform_device *pdev)
 		nvsw_core->wd_data[i] = &nvsw_host_spc6_wd_set[i];
 	nvsw_core->regio_data = cfg->regs_io;
 	nvsw_core->led_data = cfg->led;
+	nvsw_core->fan_data = cfg->fan;
+	nvsw_core->set_reg_default = cfg->set_reg_default;
+	nvsw_core->restore_reg_default = cfg->restore_reg_default;
 	nvsw_core->mux_init = nvsw_host_spc6_mux_topology_init;
 	nvsw_core->mux_exit = nvsw_host_spc6_mux_topology_exit;
 	platform_set_drvdata(pdev, nvsw_core);
diff --git a/drivers/platform/mellanox/nvsw.h b/drivers/platform/mellanox/nvsw.h
index f6a06961ff53..86ae198556aa 100644
--- a/drivers/platform/mellanox/nvsw.h
+++ b/drivers/platform/mellanox/nvsw.h
@@ -37,6 +37,9 @@ struct regmap;
 #define NVSW_REG_RESET_CAUSE1_OFFSET	0x251e
 #define NVSW_REG_RESET_CAUSE2_OFFSET	0x251f
 #define NVSW_REG_LED1_OFFSET		0x2520
+#define NVSW_REG_LED2_OFFSET		0x2521
+#define NVSW_REG_LED3_OFFSET		0x2522
+#define NVSW_REG_LED4_OFFSET		0x2523
 #define NVSW_REG_LED5_OFFSET		0x2524
 #define NVSW_REG_LED6_OFFSET		0x2525
 #define NVSW_REG_CPLD7_PN_OFFSET	0x2528
@@ -55,6 +58,12 @@ struct regmap;
 #define NVSW_REG_ASIC1_HEALTH_OFFSET	0x2550
 #define NVSW_REG_ASIC1_EVENT_OFFSET	0x2551
 #define NVSW_REG_ASIC1_MASK_OFFSET	0x2552
+#define NVSW_REG_PS_2_OFFSET		0x255b
+#define NVSW_REG_PS_2_EVENT_OFFSET	0x255c
+#define NVSW_REG_PS_2_MASK_OFFSET	0x255d
+#define NVSW_REG_PS_AC_2_OFFSET		0x2561
+#define NVSW_REG_PS_AC_2_EVENT_OFFSET	0x2562
+#define NVSW_REG_PS_AC_2_MASK_OFFSET	0x2563
 #define NVSW_REG_PS_DC_OK_OFFSET	0x2567
 #define NVSW_REG_PS_DC_OK_EVENT_OFFSET	0x2568
 #define NVSW_REG_PS_DC_OK_MASK_OFFSET	0x2569
@@ -113,6 +122,12 @@ struct regmap;
 #define NVSW_REG_TACHO_SPEED_OFFSET	0x25f8
 #define NVSW_REG_MAX			0x26ff
 
+/*
+ * CPLD fan PWM override on fan failure, in NVSW_REG_GP0_OFFSET of the air
+ * cooled SPC6 systems only. The liquid cooled ones use the same bit for a
+ * pulsed USB to UART bridge reset.
+ */
+#define NVSW_FAN_CONTROL_EN_MASK	BIT(0)
 /*
  * Health fields of the first to the fourth ASIC, two bits each, all held in
  * NVSW_REG_ASIC1_HEALTH_OFFSET.
-- 
2.34.1

