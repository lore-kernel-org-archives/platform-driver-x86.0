Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797729536;
	b=m90UKb8noIJnjl9FUFjEmzsR68zWCC+ySkg15Ji2EGZwQrgwaW2Qd4WhwlJW8mvcR0UT
	 ZNRJLFyrsUKiHsjGeL+Z8osdCzIuygkZ07pHKg0huKZWkGoYDlI9elqDQQsrV0w9ldOGi
	 uNLI0EjfZFsi4OZ21McTfKjItp+fH9GblY4d5fkG4asS+Xq9X6jpmmurvF5FDwNbhZg7c
	 S+FNowwCtMlvoi7CmElvZtLxJpBFXY0ekhgCbKyqFT3iFZl5qbZd9lEgQrnETSFNdrqDZ
	 7ey+aup6tDPyeUvYiPYXfpL+eM4PSFQfNfKbzM6tFqyAE3ez/EpL0w4s2miS62/3Jsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729536;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+LKKCXvjUvex4u2FRoJHepHkJCJ+upqYNGr6l9Ve/jU=;
	b=gaqZtHi7tWnhL30TVJ0kA7XoxhLbFtTPlg9O+kVnt5eYoJPnrHQo3uaaLP+tHJHtK3x/
	 UyEyrHDwsRSbZzHCpud2YdGY0JJWXQX0uyFruDwxJxfoXLNi3aCRaQqjORsFetYlCamXd
	 niTDbiy2tIRxocBoNBhuaQJceZHKpAxSzjEOohmTfn6PVvURG9Kh12dt5FrjlxJftsa0K
	 tHnXhtyeHEysoytRU/SlEk1OAiLzU8lDo0iYH57NG0VT9fCI8ba5DNndBulsdGzmSk3AB
	 P/Vj6dzcX8I3uBuFK5qiMECq3zRuM3k/yiNvRsAfNuJ5J/UDDj22bEWtSzplQkzU/9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMbLAyIV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDC4606A32F
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 01:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMbLAyIV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797729536;
	b=NkUC59gluvgyxWhVhAqNpUJ5dRV/RZEQ5YFlnXjlHawZd+94vVIGVJ1uP3lgCjgoNPsM
	 QV0EsrZTfY/0woNBGOwY2ValFqDb8nR0e9ywbvKiiW13tPdtNnoLSWj+9FGsXAIxAo16P
	 HBJmO4ntCjlIKk+ztGUS9Yf/cpiZ+CMH4phEEDJEn8OMcyKHLtBdtkREYkR9a6Zwyjk3h
	 EAji4GW6LjRJmchvj1Wm4DNl4kBB+y3i/ocQku0dGWb9cnpfmxXp9uGipDDDNs9snFzj3
	 39y4gwzvcUhKsgsi2NOl+PmrFsZjFyn6l4oHMAuoAkEd/XoS5lX/FmdMFfnky4pgPcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797729536;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+LKKCXvjUvex4u2FRoJHepHkJCJ+upqYNGr6l9Ve/jU=;
	b=PNR2RFcG+W/tMuO1pWWvrKyLIXYBkSDCySv08ZqeZifcUgNBRjgmz8Ki5mT8paXVULXy
	 +skgaz7JNIgY63Wq6u09chrAWC3TQRTMR9Twq5agD8yYMJtokjLDp5JqT0sMRc2WwLpdj
	 nLINWcwYjEqU3qA3rPHKgKuxy/hvEIDROY88PQdKJkar6f9kNrTBf+SdIJgruzbGoiZkB
	 q7/vDRz+6aVUuYdC3bvsO7oqCmAfb8dF4ugiRsA8/ItmQ1pf5eA5CMOYxiBYaJTLTsKrf
	 KgtLCGLlHIk+ekx0VSiEMv5KCUmz9akMr8WWykTTYssDC2KCLKkrjeo6HjBFNJicG6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A64AE1F000D9;
	Sun, 20 Dec 2026 01:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729536;
	bh=+LKKCXvjUvex4u2FRoJHepHkJCJ+upqYNGr6l9Ve/jU=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=PMbLAyIVhawW6cGE19zbgAvHaqKPvE4xMsRJdPUfvj4YD773GJOXse4r6gSP7gwu7
	 RrxaHd8bXhKB4FKQxyAb5qH+I98JodOctbwGB855+3wjPR6RLmVl58B+S3bjFePWo3
	 SuGqy7nEDmDzGFO6r9M7hnMPm9vaYS9hSHgFZRwH2HsoRMnPCXZ/XtuFn0tkcBupUU
	 GfAnaDDBPRcFYKX0LEYKhhWYfwiNhWWeuUSeCIkkjYYklLVERp4N55o/CrJvA5I6XY
	 4zWH+gX//4uHFeNoOcwJCH27KvzbkAFk3La1IewAIOvXW8XtuZapUeLrtM2YBaSGDY
	 ycdEQ6tZjszkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D23155A7A;
	Sun, 20 Dec 2026 01:18:55 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH v2 0/3] platform/x86: bitland-mifs-wmi: Add MIFS v2 support
 for Xiaomi TM2424
Date: Sun, 20 Dec 2026 09:18:54 +0800
Message-Id: <20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797729534; l=2559;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=XmtJ5vvIsZdXv6LfjrNJA8KqBBYJpIpo4Nb2y6C7BXg=;
 b=KJeHmQI4T54gSRyy/8dYoYJgSRPDn5IlLS2zYju3Zh/+FU8gv4YLHKrrDrHZcW1PJpYDUe/9r
 Em9Q2mDLleWCQ/ZknOBn+Q5Dja11XSLRyQKQKGhEC6VADScX0foUL7n
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com

On the Xiaomi Book Pro 14 2026 (board TM2424, BIOS XMAPT4B0P0A0A), the
Bitland MIFS (MiInterface) WMI interface uses MIFS v2 firmware semantics:
several MIFS v1 functions (GPU mode, fan speeds, RGB keyboard backlight,
max fan switch, CPU temperature) are unimplemented (0xE000 /
-EOPNOTSUPP), while function 0x1000 sub-command 0x02 manages battery
charging end thresholds and 0x0A00 sub-command 0x05 controls the
microphone mute LED.

This 3-patch series adds full MIFS v2 support on top of pdx86/for-next
without altering legacy models:

1. Quirk-gate unsupported MIFS v1 sysfs attributes, hwmon, and keyboard
   backlight registration under tm2424_quirks (and hide control sysfs
   attributes on the event WMI device), while marking CapsLock events as
   KE_IGNORE and letting WMI_EVENT_KBD_BRIGHTNESS reach the keymap.
2. Add native battery charge_control_end_threshold support (40%..100%)
   via devm_battery_hook_register() and power_supply_register_extension(),
   plus depends on ACPI_BATTERY in Kconfig.
3. Add native "platform::micmute" LED support with default_trigger set to
   "audio-micmute", suppressing the synthetic 0x21 echo emitted ~150 ms
   after WMAA updates.

Note: This series targets pdx86/for-next, where include/acpi/battery.h
still declares devm_battery_hook_register() (renamed to
devm_acpi_battery_hook_register() in the ACPI tree / linux-next).

Changes in v2:
- Patch 2: Serialize bitland_charge_limit_get() under data->battery_lock
  across the 80 ms threshold latch sleep in bitland_charge_limit_set().
- Patch 2: Round valid 0..100 percentages to the nearest supported
  threshold (40%..100% in 10% steps) per sysfs-class-power ABI instead of
  returning -EINVAL on intermediate values.
- Patch 3: Replace jiffies with a 64-bit monotonic ktime_get_ns()
  deadline stored in atomic64_t (0 = inactive) and gate echo suppression
  on data->quirks->has_micmute_led to eliminate 32-bit INITIAL_JIFFIES /
  wraparound issues.
- Patch 3: Arm the echo suppression deadline inside data->lock right
  before wmidev_invoke_method() and clear it on WMI call failure.

Qianyou Wu (3):
  platform/x86: bitland-mifs-wmi: Quirk-gate unsupported MIFS v1
    features
  platform/x86: bitland-mifs-wmi: Support battery charge end threshold
  platform/x86: bitland-mifs-wmi: Support mic-mute LED on MIFS v2

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 398 ++++++++++++++++++++++--
 2 files changed, 367 insertions(+), 32 deletions(-)

-- 
2.56.1



