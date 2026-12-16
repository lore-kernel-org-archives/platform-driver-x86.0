Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457967;
	b=U8dSHrxceAdOS/eFPMCMu3sBPaM7lfAq5N49v0wmQ4BE9X81S2TS/b3k2hjDDyoq3OZf
	 lODXmau2UFDGXAiNX8HOmr6jiaj8upwbRY3BIuycKROTJxVxmjeJq6WevM+b0tb56cKWU
	 JPBLH3FS7FBvOi/PTtCbU1Icbp7rg62aHm0MTbJd+qOsHn9TKq4hj5Dq66yIMr5yI3Ud3
	 CsUCISRZh1Wn2/EBPs0QLZyd7UGJWPEg89xs9PN4lANE/gvXVH4jBKh0wm23CzKAJ9diT
	 YL6d8F7vPwVT5Dm4bwmya6//59cjAlqEEuuO9x3FORqEMfPSZuGPCcgqKh9EirG0C0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
	b=3yrC4tz/vsWsvZZCPcib96CINLT3eY8Vrx6GJ8DmKjDkV4vs853b/oxpFh5woPkknD2E
	 ZpV0sncZZCsTVR5kjzKqST359BpQRIDaIHef1+vkab2HMExNJYf9zHMVNqSlCgYynOno0
	 1Dz9Yar21hALB8GgZj5mWpIGwBqZeLKTqvVjpxEPbjhY91ny9KOp1Ok4qNBahUmw68IvW
	 tHBcOUXNCakWu8vG6xeZx58yhGwsACNVW3kSvAYYkEu7dylP75yV80YNtyXo0c0vBfIPL
	 uOFpHmhB3kIas0bbSL9sF+Z9TpX8ldNqPgzVGGUmdYwvEyQN97Q5sW92kUUV07WL8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE4E606A339
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE4E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqV1rtKi
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f533bc59c2so526715ad.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457963; x=1798062763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZqV1rtKikBt19Gr1qy/65IowjFbdS2uPU0JtqIOBsMI/wqgcou9PIGnXOwwyy2naQk
         st1lXW7U1GKlhhCr6F3g6T3vbzSUWl9sCQa3FVNZcsxwNE10yiPBXrn0y1Y98XgAIoxF
         hvWblBmXWXBIdma+KMNtNVgYB3dPa4MYSYB65gL1zS7wfT1bzOF7TF17tl0f+Fuk2LlX
         Gbd1M+M4DyQ6Rm94GErUUKbwhwB74gGnGU68r+kZ/hOX+EfdEZa6DLaia/hpGYYdZH8q
         ystP1Qs6GvKVFJa33W76cK2gxF12jx6Gli+ghgZ9pDtppcE7MexJus5tV8DHOKMTTHms
         BBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457963; x=1798062763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWc5KlXxXYDIHPWHko2jE9PqTA5L1DGX0WRKxB+uPn4=;
        b=ZOQvvoubMcAFyS+cx26bsuJ2kBiD9r6Gg6RskqpDz/85tVjCSpSX/9m9k/8YL/iJZA
         q6WCPeSCntuXLuZ9HYKSKNaivcJeFwA7SEG1b9VgtyOxsoNfVTgIM739O3OP58PQsiol
         wtmjncW6+Fivv79ERH8f1f/hYguRe7QMdAbmyHejf6UT2I07AZbfwGXtfWPOmQz0e/hZ
         IsAuAWX4xSyyPZpXhWdKmXwIBjWxH+3Qz4aqLqVFzg5K+U+uFuY/LUZ8AB9K+G+dGnXQ
         So6Wq0sv2PmqAEvpnNQHzvklub7HJjqJqCjK+NSXX8i6zDrZ6tsPYzcgIZpxDHwrE5Rm
         z4ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFynKd0/yBh7EQvQNXyldeK0JmRLrDae7vlgAQ65T/JNPXIMFSCEq9Okl4iXwuFMzZjZYJoTISJrw9V1j1+jYBZPxr2@vger.kernel.org
X-Gm-Message-State: AB4q+uGOUXjaCda4SgvnQuci0JTrBe0w4F9t8L2LruJWaK13+7QKXkhX
	aMrHdU6VMLFUonu6qqd4Gy32K6DBVMt57pXvTf3r4KKOex8RY4hfWvNM
X-Gm-Gg: AZFdTZd/h8yuLvChhSH2pp4tgdqEqrMK8MhjLJdWgtssk7SLSzyKKs6IT1lprZhmUPI
	knEkHPE16f5XUG4tTX8j2WJLeRcciIA0z77nZf0UhPFocGxxKBKO5UKDgO4NVh1hG7x5Mmw1L4V
	xJ/ubrgmdBDwGnUo/Z93vtPYfeA7a2LhmviEG+KK1jus7yU96Sxf3+YmmyY2ois4aV6TByF9Mcz
	kUVNxSPgZinWiiejoskLazy8sqHhUoEfaRUD4HdAGvMhBhU4yr3VvvJ2wu0gGaUA/e6DdDZGcxA
	XQI3kSYKqDumIAMxMGGEiyA7dLv9RobWi1p7wim/2Czqhn6zJ1Oo3u4Ax4ACUsQs2hxsFFXll80
	WOvPHCDnxERzbrVnDcy2UX11rzpKfgyohMkB9se2rvSSSu4QCNpzmJ3g5rFw+WAZEsPImgHbhRs
	XJYylw6Ur01ITdRRgeO1nYUIk5Zih2SuPHmqKhhqkVKU3rlUxIlIXK09SyECvZtiNGwoBqWJMU0
	UN5MKtXHiau9Plq9WxeN3jUlHH7LNQymUD4s8JqSk6K0iOPAXocD8CwnYKCK9RKdt4FvUs6/4KB
	5xsutvnsxkq1L31FVwDEG4iIB3c4Ua9XS7f+yCrQKzfdA7FduO3wmQp0hoLwKpLMDWPTWv8Ftoa
	Rybvmjo4msddHsAbIP3y4rBG3WydVOkvgcyQgM0Jb4kbXocYjXCYEGuies9hvq8vEnQ3eWUYlrI
	6dWR57dNlA
X-Received: by 2002:a17:903:32c7:b0:2e8:4f3f:60dd with SMTP id d9443c01a7336-2f51f299a64mr33231215ad.37.1797457963372;
        Wed, 16 Dec 2026 13:52:43 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:42 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded controller
Date: Thu, 17 Dec 2026 03:22:31 +0530
Message-ID: <20261216215233.1962-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This series adds a binding and a driver for the embedded controller of
the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon X2
Plus/Elite SoC.

The EC sits on I2C at 0x76 and takes commands through a mailbox. Its
protocol and its command and event codes follow HP's ACPI methods on
this laptop. The driver exposes the fan speed and four thermistors
through hwmon (the thermistors can also serve as thermal sensors for
skin temperature zones), the mute and mic mute LEDs, the keyboard
backlight level as a read-only LED and its timeout, the function-key
lock, and the F9 and F11 hotkeys, which only the EC reports. On suspend
and resume it tells the EC what HP's modern standby _DSM tells it.

The hwmon device is registered from the platform driver, as the other
EC drivers in drivers/platform/arm64/ do.

The board device tree that uses this binding will follow in a separate
series to the Qualcomm maintainers.

I would like this to make 7.5 if it is not too late; the ABI entries
say 7.5 and can move to 7.6 if it is.

Testing: the driver has run on the laptop daily since late September,
on Qualcomm's qcom-next, including suspend and resume. The board device
tree with the EC node passes dtbs_check against this binding.

Changes in v2:
- dt-bindings: describe the EC's event interrupt, make it required and
  add it to the example
- Drop the kbd_backlight_level attribute; register the level as a
  read-only platform::kbd_backlight LED with LED_BRIGHT_HW_CHANGED,
  notified on the EC's keyboard backlight events
- Read the LED state through a named mask instead of "& 1"
- Explain in a comment why commands without a reply do not read the
  reply buffer, as HP's ACPI does not
- Add a read-only fn_lock attribute, notified when Left Shift+Fn
  switches the mode inside the EC
- Add suspend and resume: display off and standby entry, then standby
  exit and display on, as HP's modern standby _DSM; retry the standby
  exit, since the first transfer after wake-up can fail
- Retry the event read and clear in the interrupt handler: the EC holds
  its event line until the event is cleared
- Link to v1: https://lore.kernel.org/r/20261109104914.1534-1-theflyingrahul@gmail.com

Rahul Pon (2):
  dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
  platform: arm64: Add HP OmniBook 5 16 embedded controller driver

 .../ABI/testing/sysfs-driver-hp-omnibook-5-ec |  26 +
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           |  54 ++
 MAINTAINERS                                   |   8 +
 drivers/platform/arm64/Kconfig                |  17 +
 drivers/platform/arm64/Makefile               |   1 +
 drivers/platform/arm64/hp-omnibook-5-ec.c     | 555 ++++++++++++++++++
 6 files changed, 661 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hp-omnibook-5-ec
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
 create mode 100644 drivers/platform/arm64/hp-omnibook-5-ec.c


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

