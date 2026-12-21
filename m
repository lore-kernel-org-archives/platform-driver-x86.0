Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892536;
	b=RZednBVIGDKV/6hM3M3aUIBIXZd3FsMCwgnSa++l3ZE4sMgFtkT2lmoqLyXuPwDqMSiI
	 k+kqQyumixQd1QO/OirlqEN7HjozWm/cl/88IKQ5e+0AtyV+XRb1x49gOeNAryVh/zy8K
	 hsNDmVApkRHWlzb4slS5bGEhYh7ekQa7Mm1cLNLbcWF9wOKmbvwiYQfKtGRKOehNDz/gt
	 7IdgjS6Dwim2Ul133H7kw+PODKBERmCeVN478ef5wPkXFLfgAxOVWoJHtCMIeB4wSffO0
	 ovjC+r3HnHqSQG0W1GmJJu9hjalPf70tjloui6Y/q4pYfxKOuNNEBtzoSSvOS0KTXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
	b=1r79yxQjfCvIFS3/+fa023jdoMZ3hSh0bgBj6/EXdBpkRUUwoNDHJwCqOXelA/ZgNmMT
	 ir2NZ43dYB1SDELlPS/nA5XcftwN5qxQerjdFJIEUCiYRWgflkYV5RP/m8g3HiebvJ5xf
	 22ILk047y/ZyJ6RBwW9Qg/6/6AY8uqaEjlzjQgvuxQ/r8xefxK/JNGAo5aOqlaWxCjIQO
	 5J157kewQGqV0FPBFQzGMBsOlQ56mGN23U8nG4KO00+j6Taw6xY4uLIgVFzbnjP+zNBCF
	 F8K9MWqJPGi4IB5evVv13npr/n/uSEp6RK9eY7bqSTPF7ARAVBvZj9pQ8kFI3AtHtow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0uJrVNc;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE05E606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 22:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE05E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0uJrVNc
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso360134c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 14:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892535; x=1798497335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
        b=X0uJrVNcGxRnRuw2pkG2EFNKoPcv38iBCtirCI3GHHa5ZmsvdAMEJcfcN9zbXXG8fv
         oCORCXiiLJeC/m7Mejqmd+zCuUCqvxA2wSYas8kgwYFg3TDoTHdf4MjOXccdzSW9AHYE
         NnbFIy8UIfE7rK7pL/QSvy2a67siP3Lh/tY+MKxgig25l93fKwk8S/bUW2sAfStmEmVj
         THBlr+Gqmmkbax7QXWzegg7wyqDCCbAbPw4vxmHMHhJMhE+UAge5ojWyv+Yh1sP79ZyV
         nkAUZb0QmaNi+A4t8G/MOs2Bru86wM15ph2yDJbt4qOfbA7mnfzagBmAe6E1LxoeuCAT
         y/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892535; x=1798497335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
        b=j57HWUSMdrh6+sCbHj4Y9ZarE18WvhbWPoLZfIl5KGyRr9OCvRAdfrHypgSkuAkT3Y
         JveumZOa4pnOtldgQjhbNWAqV9msLVB09cCMqChi7wOo3czGjHZJGdJfjhnFLtS1vdJu
         p7Dna2t1yBy4WgS/vj1m/df9k+8Sg4ZzNYK5m4DLgWIpnL3OYTn38cB5t5vPGjt98Pn3
         C8syWsrXskrYme6HRLvbf23t54e6hZdJZLgqM9auNk5284lays263KBcPgD39v6ANcMt
         /om3vJ85+EYjLZDejx05XktwD4F2U8N8SPyiN+UbYwKWphnnU9PMYuIkYZuiA01d1K7C
         i6eA==
X-Forwarded-Encrypted: i=1; AL+hErEd0YFCKLeLBIqJPQoUauwPvj0WBc0Gc1dwvo2+RINBXN9j8UncK3YQ7ics+ghkx44R4XGekWjorDqxYp77jNWlHK1h@vger.kernel.org
X-Gm-Message-State: AB4q+uHyfVdZfrb56sGQa8bqOdMB/n+KakPOWplW6eygWZFeg2KeeTnU
	Z7FWmTNawW82TZnx7f4BSA2TEPcnrHKLA/Wd+4XdYHI9dxPla7VzP1vD
X-Gm-Gg: AZFdTZeEkoezKh6Sle5tp73M/8lWFExvvF6Q4o7Sr8Wg8LNzG5ziRYaQvem4NnOuLMY
	31MpbniuqTNlhKXay0LCueabZGecuY3k3yW3k4Rh9T0nnnlVFw0c/iQchlxghxmbWXTfO0mDY6x
	s+xI+otgzWeqkrqf+EPAyFkIh964Ci7CDYU9k5gbBAjosmHE5Rtbigjb4OM90FCt4toCnHi9wMP
	XM5fOSiqIn/PktlIw6sUbxj5fsh0NDLOuhKUCK2e67WDR2J0nXM3CTvoAShusito2kUL/rtF25m
	r6A7Dpp08cyuhvo4WwPyLc+VLTxttGmGT5uFL8dDGPSBZH2IchS7/WGu3tI9338Q1hJFidtG1NR
	+0OTyEmYWQSz5IlaUgZJVmEsYcPvU/XGLzC4KVOP7U/VCFP5ddrgjaC5CrGUnyH8vfe8FIO6z88
	HCnUGsVPWylwG+09KoTOfncaGwDo86QSIWq5QulU82A/PRo8cAwIlITSg4uKWXdf/l3v1RcrCwx
	lJK0ysWiTA8/sIFGGG3oKBPupJTuWrmhQP0psrS8Npuvp67+xMf1OknLE+QA4R+k7mValSY/cRz
	LmmRbtnOH/hDEm3wOwyQhoHqogufvaN2lBwzmCmvJ3GCOmbOtUo4W75HWz+vUBa1uS4NStShKTj
	gKWCRYdk7MF+AMAIINh/qv8tECSwGZaBkdraxvAz7/dVtbERyCNp5ZNAPMw==
X-Received: by 2002:a05:7023:e61:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1c9b8752e66mr25641c88.27.1797892534645;
        Mon, 21 Dec 2026 14:35:34 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm27329155c88.6.2026.12.21.14.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:35:34 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:34:27 -0300
Message-ID: <cover.1797892432.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797890969.git.ldominguezvega@gmail.com>
References: <cover.1797890969.git.ldominguezvega@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v6:
- Shared header: use sizeof(*val) for the read length, and a __be16
  address with cpu_to_be16() (a packed struct for the write) instead of
  open-coded byte splitting (Ilpo).

Changes in v5:
- hwmon: drop <linux/mod_devicetable.h>, <linux/auxiliary_bus.h> already
  provides struct auxiliary_device_id (Uwe Kleine-König)
- platform/x86: drop the duplicated module-name paragraph from the
  BITLAND_EC Kconfig help (Sashiko review of v4)
- Add Guenter's Acked-by to the hwmon patch

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v5: https://lore.kernel.org/all/cover.1797890969.git.ldominguezvega@gmail.com/
v4: https://lore.kernel.org/all/cover.1797215076.git.ldominguezvega@gmail.com/
v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 280 ++++++++++++
 drivers/platform/x86/Kconfig                  |  15 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  55 +++
 12 files changed, 905 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

