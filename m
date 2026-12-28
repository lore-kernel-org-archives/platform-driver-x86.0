Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459748;
	b=3ym1tDVXy2T7x6UEHt+w4OXRk9Ba0mXyMsHf48J+JWLqDFrxEXDMf7XXKjfaAI6GYkDc
	 C0NT39bYRhlDIK8pFTSA05JGetV2gYwJijIIwK2IWvl19wVo4wBbLWdLH9x4U0ofR8oFP
	 oDB7uzeBwKGfBR1f1MctT8iNKdVj6qRc4nPjV9yIPvwyheX6I2iz/pX0Kmd++2R1TApLw
	 NBWyPB5W8Gv3Z7zClh0sh8Bq9yUJnZo0VccQyQRG8APPeol9iWIrqIqBlnz697tPpL/zs
	 SqE6pBNVzVWrX5QYUkMQlDr40FC+QjKCLHs6RJ/7sP9A+2ax99Ihz0Wm3uvqGA+9a9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459748;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RYn1Pdtkhw7hWqu2QrwI7VfPCL2B0XkRZwKD7kx3lbs=;
	b=x/FON/st/nfud5p6uP6gxozGBslT8NyBO8ns113PtCN0D2oWVQDiLwjenU/ku3l9z5om
	 z24aVbU2GyBGDpBhvqTcp2GygzJqUBPBafdKYIbbaKkGTJKu16bs6h9km6fGGrr7lvq6u
	 mx2aqnE2iwmi9j1vDadJUnzk9URE3q/rExJ5HzLvguvH4FTIuf3/kjwlRX9KYrS0a4M7J
	 2/2K1UCqwsYGXULWzl8AFbb3aYKp0xCHQxhg2myIQJVnk/YyjdakmTWoQ1ArhBNv/pdT/
	 +JwGtydYP7JtnxOGOe7Z05UKExuQIKuly9N5MmSNf66h0vMGlKGLWvY3ded6RB/iExg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q47WYEYd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E18606A683
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q47WYEYd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798459748;
	b=2sjCyWc+vjc3tXyatut6Oia0NGCStp+WJe1LGwSjye8bbBkHiBnpMIOk1PeOXtpVbgWs
	 q70FbA68XrT+x4Z6/3Y+8zd7NEBrrp/88gFk60l9GpTRqCQMRraMlSiiSfwWrmyh34D64
	 XEfOL1N7FxEDjUNjH6YfAnbZw9kvF6b12PYiKtycIQ6mbjl+TUMTteahxpJ9huXFtQCos
	 83PehdSXfNm9GsVX0pI4zrjeKeVvqUzGOcH5Ukk8JDQuM2qU9j4NmkQOGuEeOmbd+9W3e
	 O5hqfY+WC8fGkpF+EcTJ5DeuZs3CVQa7cG+0Fmc1u/9/2HN0UNMO2grH+s/xpgN+YlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798459748;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RYn1Pdtkhw7hWqu2QrwI7VfPCL2B0XkRZwKD7kx3lbs=;
	b=c+PmC6YUNNB6PFMIKuPQzKOwd1e/Wp6OEGRyr2kePuMdDiLEB/aqSL9cjCXTUYJhlLnn
	 t2WGElpJVNRxEPab4jRkGomJynED3iOi2OMbbSLbLi6+2wW39Tld6VeiKFytxPnASBasf
	 YJKBWiJ+F24DT383YE7OHSa7lV4Kv1A49RW7/e/L94By+3joqXcJjsP/U2IKKayK/+1+i
	 RF4HJS69j9OziCel9BXfoSf+6b+IJJDhwEzj6iDGoj4qXVmndF0VMEZQCF9B7Xg/sPMVx
	 BCFGDqrUSjCA5tghRAXyIfVdr0boMQJuROn3zXyQqeLOGlJc9R9LWzZ7A2buhMyqIDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 650BB1F000D9;
	Mon, 28 Dec 2026 12:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459748;
	bh=RYn1Pdtkhw7hWqu2QrwI7VfPCL2B0XkRZwKD7kx3lbs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q47WYEYdFnoqutHuDN1XkqdvSzdCeIBbNpQ8jaHkFRlE/ZFh6P/qhgwo8Yjs2+Gzi
	 o7cD4jdFFbqZw8k5AlRBfPxpRYsvs+uZIF21SjZGnZ1x5+W3qP5iyHPUv4CjQ7uRxU
	 BicmFZJ709CcY6OpTcqCXbyP1/0hhc9dl+lpG7mU3GARXno/Z4BDbhSQ2DtIMx3mnV
	 dKyJij+yZemN69H3gvfSDAw5NIwUbY/WSbRE3u0xkFj9iCb/WAANroO/Bo5eSe5k7P
	 c6hnFJJ4CHWKrEiT0+2pha26xPUJNduWD+fuzU/qW6uMsKckN548TJF4zWRB8k4EaE
	 AO3mHmys/5lAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6D2958340;
	Mon, 28 Dec 2026 12:09:06 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] platform/x86: bitland-mifs-wmi: Add Xiaomi TM2424
 feature support
Date: Mon, 28 Dec 2026 20:09:04 +0800
Message-Id: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGBRMmsC/yXMQQ6CMBBA0auQWTuJDKWiVzEuaDvVMVJJpxoTw
 t0tunyL/xdQzsIKp2aBzG9ReaaKbteAv43pyiihGmhPtiUa0Bl0Uh5jCjhJVCwTGTJoY9eHoz/
 Y1g5Q4zlzlM9vfL78rS93Z1+2G6zrF+DiAD16AAAA
X-Change-ID: 20261228-b4-bitland-mifs-tm2424-6f35d9c76168
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798459745; l=3469;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=Y07Ha5ZVXVvUuUT4BQn8okY+oMz6SCVnO5Tg2FpA1eQ=;
 b=nuLBHV5Q6syKUCC3UmW68O7jb2xo7X1wy2K9lRp+lMpiZTj7hU/Vhhvacvd5rmn2l54cqIdec
 LR88/vSpQfSAjd94WOtlzkpeV1e4D9sETV79GDOQhSsBFLtwM6dgVG8
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com

On the Xiaomi Book Pro 14 2026 (board TM2424, BIOS XMAPT4B0P0A0A),
several Bitland MIFS WMI functions (GPU mode, fan speeds, keyboard
backlight brightness, max fan switch, CPU temperature) are unimplemented
(0xE000 / -EOPNOTSUPP), while function 0x1000 sub-command 0x02 manages
battery charging end thresholds and 0x0A00 sub-command 0x05 controls the
microphone mute LED.

This 3-patch series adds full TM2424 support on top of pdx86/for-next
without altering existing models:

1. Replace unconditional legacy feature registration with a
   supported_features bitmask in struct bitland_mifs_quirks (keeping all
   existing features enabled on legacy models while disabling them on
   tm2424_quirks), hide control sysfs attributes on the event WMI device,
   mark CapsLock events as KE_IGNORE, and let WMI_EVENT_KBD_BRIGHTNESS
   reach the keymap when BITLAND_FEATURE_KBD_LED is unset.
2. Add native battery charge_control_end_threshold support (40%..100%)
   via devm_acpi_battery_hook_register() and
   power_supply_register_extension(), plus depends on ACPI_BATTERY in
   Kconfig.
3. Add native "platform::micmute" LED support with default_trigger set to
   "audio-micmute", suppressing the synthetic 0x21 echo emitted ~150 ms
   after WMAA updates.

Changes in v3 (addressing review feedback from Mingyou Chen):
- Drop "MIFS v1" / "MIFS v2" naming throughout commit messages and
  comments since TM2424 shares the same WMI GUID and data structure.
- Patch 1-3: Replace individual bool capability fields in struct
  bitland_mifs_quirks with a u32 supported_features bitmask matching the
  BITLAND_FEATURE_* convention (keeping BIT(0)..BIT(2) aligned with the
  WUJIE15 PRO HPT series).
- Patch 1: Drop the unnecessary !data NULL check in
  laptop_attr_is_visible() (keeping !data->pp_dev to hide control
  attributes on the event WMI device).
- Patch 2: Update devm_battery_hook_register() to
  devm_acpi_battery_hook_register() for current pdx86/for-next.
- Patch 3: Sort added #include directives alphabetically.

Changes in v2:
- Patch 2: Serialize bitland_charge_limit_get() under data->battery_lock
  across the 80 ms threshold latch sleep in bitland_charge_limit_set().
- Patch 2: Round valid 0..100 percentages to the nearest supported
  threshold (40%..100% in 10% steps) per sysfs-class-power ABI instead of
  returning -EINVAL on intermediate values.
- Patch 3: Replace jiffies with a 64-bit monotonic ktime_get_ns()
  deadline stored in atomic64_t (0 = inactive) and gate echo suppression
  on the mic-mute LED feature flag to eliminate 32-bit INITIAL_JIFFIES /
  wraparound issues.
- Patch 3: Arm the echo suppression deadline inside data->lock right
  before wmidev_invoke_method() and clear it on WMI call failure.

Link: https://lore.kernel.org/r/20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com [v2]
---
Qianyou Wu (3):
      platform/x86: bitland-mifs-wmi: Describe optional features with bitflags
      platform/x86: bitland-mifs-wmi: Support battery charge end threshold
      platform/x86: bitland-mifs-wmi: Support mic-mute LED

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 410 +++++++++++++++++++++++++++++---
 2 files changed, 379 insertions(+), 32 deletions(-)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261228-b4-bitland-mifs-tm2424-6f35d9c76168

Best regards,
--  
Qianyou Wu <qianywu@gmail.com>


