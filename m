Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493515;
	b=BAl1zXU14qq1IPlg43VbWWG6Tmm4NLDzxsdoJPzUTIpxMgrfG5qHRXptXQw2xH6PvmOy
	 mbLduNcrC1MC9roh6FllwpviafsX7QyN920L8EQToxtzVWYuacYVV//u5dwTQSW3JTLSO
	 SSslKL9BHbsur1X8QzEo2Mg5ZZGpycWkZiMju21C6xyvXZvMIyM3sXxaFG0yN/ks3364N
	 EY3m2C/3r7zy3/LeYN/AIKawLqgd1N77ss4Bu++JYuYpLNxvbvg1s7jXcVF9nGg8xEf+h
	 70b3QV/oAWPs54ytzM2DNm4pvc+55IAHcwVmyk34nEYnwUQ6dlAx4NsY4l1leGws2xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493515;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l+fS1KfG7DawY0QDthEXy3RQMQ6A2kFLtcXCjhmeMFA=;
	b=F01HpyjvJz7AeDyomB3Lhticj3oFqnRrpt3aVzUnmIfFLNItmoRIhHodYI3q2b8ynnBm
	 d9PuOBu1wWTFGsO7XPmjcY9k+HL8z85N81eKZmH1Riip/B7qJSk38yxsWUyka1lESfLGn
	 Lsb/gYpuq4LHpw5w6nIv/Xa3Vz5PHPa0VQQ4fjjAkhcRfcTCN2139e0ZUYi2ROVjnIPYq
	 L590SqtZC1M7lo9kme2/6Ep8Lw5h9iDzUGanyNyLS2/+kFWC91hMmyNVzhhIBB888fuvb
	 H7JVnNO/t8vIxCJXlD+ErhDgJkACnLIo/nLBhpL++GMzddyAalGzbMfTlnarw0WLM3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXIjCt7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06DD606A329
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 07:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXIjCt7c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493515;
	b=i5eyFhCU0VHjgD/P7Rzs8IEbfZRlo3SNw8H2T07o5MLrrOjNwFXcuSEiZmVX0A+h0Uq4
	 EEdwl8Fv8henmHArfXR694eObqkuKWOe0P5M60wQ1enQfW6SDN92Ix6CCW5ANQiG0fS5G
	 GJdyYByB2n65hHLceFCKCmydkAA8zlPZqJO0u51509+GIULEnHVEqdhPR+f+8sarZC5I7
	 E5UmrcCbZJRp/rSaZhlbj0/Yi1g0w8xl10Dj47kAvXXbpRR207hGVwx0qMEEdEW+3ibLG
	 F6adFT8bXWm9ylInhPY8X7PLiGRwdLVt1N9gAqjczlwoeUuaH57yi+CkvjjeAc6X1qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493515;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l+fS1KfG7DawY0QDthEXy3RQMQ6A2kFLtcXCjhmeMFA=;
	b=Hfi5d6oWZ/pQaA/XyunqVsYx4OgSqtrMN1ay5rab8v9ZldBAC6qajuLg+6HG8M8MNdSe
	 4Gdsb5c32CIu7bUaZQbhOC9FM28M63+8BUBFj14BiKwO/jwH/soiF+DJbXt9F08636vZO
	 /g7D5Dr8OQV4PAfBlvIOqMQ+us8ExDXdGiEsV1FW+kVodvCnxyd9t6IlD4NryJRe74cjK
	 CKiMPJuBw5NxQKIq6bXZ/UEkDJqqpAehl8TujYK0E4eKz6/PkSol2UI7upBTSbIIZ7Gjr
	 Bkd3sAVX7FwuklckWD2pTypIPpbLSujHro4SAxrybatFAlP8nbQW9okDexwNGxmV4qQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C05661F01564;
	Thu, 17 Dec 2026 07:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493515;
	bh=l+fS1KfG7DawY0QDthEXy3RQMQ6A2kFLtcXCjhmeMFA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=RXIjCt7c84ZeHtKp4GEWEfcFnZRRAQ6ORVsrgrPIc9kfTTNorW1ZfTP++ixU5CbEI
	 8jD74zJ21PzWOfTUQKCoRPF560rIbHPQVGHcPg/XdHvdbxFboYIPgsSUxrtPh0EeO8
	 hbScR9GFkINMMZf5Q2CMZjMWV58iICvOd+wa952ip7p6KyS1G+7PY8Odi31eYqvDdf
	 N/rGD7JPrw8Ui5cWl1iS/BLBXf+aR3/E2ot7yfFRThejAMMOwk12zz4z4xw7Zs3V1G
	 ERMH5isIE21cYYzV4AgO92SpAHg2QFXz/JjIQUqjlviyFJkyIZIf1TljvnEYUcnV6Y
	 BqF/Eg7jbRMrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50DC954AEF;
	Thu, 17 Dec 2026 07:45:14 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND 0/3] platform/x86: bitland-mifs-wmi: Add MIFS v2
 support for Xiaomi TM2424
Date: Thu, 17 Dec 2026 15:45:07 +0800
Message-Id: <20261217-bitland-mifs-v2-resend-0-1797493497@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493513; l=2015;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=89Q1BQqSPyFa0oLNInt2j2dqxf2OxZ8QmcM9eKdJ9T8=;
 b=cD7OcbzCr0oWIVdIZxjFeU+1RtlVrt8zcDeX7POdWAWOyJ0zQJZ9tbZW9/rxtg4wo9CE/7KTo
 aWoZ40NftVOCUFO4lDgoi3I4n8RRT8H7MvitjCMraeecC1Fpn59VamO
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com

[RESEND: Resending the complete series cleanly via b4 web submission;
patches 1/3-3/3 were rejected by Gmail outbound filtering on the first
attempt. No code changes.]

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

Tested on Xiaomi Book Pro 14 2026 (TM2424): verified clean sysfs/hwmon/led
exposure, 40%-100% battery charge limit reads/writes, and ALSA ctl-led
audio-micmute trigger toggling without echo oscillation.

Qianyou Wu (3):
  platform/x86: bitland-mifs-wmi: Quirk-gate unsupported MIFS v1
    features
  platform/x86: bitland-mifs-wmi: Support battery charge end threshold
  platform/x86: bitland-mifs-wmi: Support mic-mute LED on MIFS v2

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 357 ++++++++++++++++++++++--
 2 files changed, 330 insertions(+), 28 deletions(-)

-- 
2.56.1



