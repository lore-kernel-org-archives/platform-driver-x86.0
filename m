Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848950;
	b=nnWPAVEyI3fnulhGLOOLCVYEJk8Oo2sGd0M+zt9Obaf+REO2KvbKXdkL4cv71D+gCloO
	 YfDRPj+qJQgezFh/WWQ9Lsq0CerJdSbS41tanTcldECX0puz008F7widmFW2kxm8fTrI8
	 sQbU6AbVFM3AOIWP2XPdwXnTvES9F6Z3If0F0a9JS2fpqc7EcjeiNKmyyfnovy4YmJVbl
	 6OeLii7T+VRakIctIX0tUuQWmiVtgo5LeeV+t3jT+9vgD/vnAbgrDDjG3bGbYLvp35FeP
	 IRF6OAwyXu/0Q296cId9HeyphBfg1WXmL6MS38dVGIb5wnxnFP/H9FkCQaRl8H+DF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KYTJReGcq6tlMcETCHFZ1O9jGieXM2efWy1FiOAsKNo=;
	b=3WQKRFBKtvz5TpeU3w+t9ymYJ2IzjLAvLnwKz20sma0n8odFHGLL32Xi09psTTE8Fdgc
	 u2uJx/+ZewVsvhWXAaGBFpbcIjozp203ghdEMT4OQYJtvi71ChFtCEk5Bi+ZnHRgwuCcB
	 Vp4Br53OO0eCbARwaUiHo0nvoV2AeDqgUrrJgb/YHtK5QNJgFGZQ09/Gx9dNoPptD+B4W
	 hiiz3JD606369OKWUEbXLWQoDcVtl5VrIwPAK1GMgbZtMLt1S7i7K1iTF66IvNTp9gxgS
	 QKShVIohbLk0DvtpmhugvnfkeaOTlH7igNCrU75hgCDgKk5vJv/OHaP7r05kks1rdzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuGre7Io;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7F2606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 00:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuGre7Io
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f221208dadso150521f8f.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 16:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848948; x=1799453748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYTJReGcq6tlMcETCHFZ1O9jGieXM2efWy1FiOAsKNo=;
        b=nuGre7Ioe58PHuxGfF8dwer2XMMOOngZAMn/fgTU2MUg3iGCvQzh8ks/sF8Ey4sC5V
         xDloTuTGn40f8/As2cVm2sOFxSf7v7J2Ihp+NOg3a3k7kMrynTPkW3Lj+kIt8ygzx81J
         Ha8ty0qd4/BeOmcmZhqCbVrZGoD6C8zS/pjll2P9mf8DRchvApd2yGWnUyvXEnxOg8V/
         7PFRREdzAqIFPaVWAXMtiKX7ukz9+xteDlAnI2FVZ5Fg9eV4AYhn98LFhhwocRj38st/
         D/TO0NW/iR9CgHgtifaM14AFq+1DYXoFl4cJgecCJ7i/CwiWWpHS1lPsCusPvt0RCHhT
         7t6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848948; x=1799453748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYTJReGcq6tlMcETCHFZ1O9jGieXM2efWy1FiOAsKNo=;
        b=UqjZSMMT/InAiQ+l+wnshUGWVmeASiA8rJc0MBZhPEXHLxVapn/ljKgvwJwqpRmRau
         3fGYS6qJ+KWNXVV2PojjvnKk14aV5T9fSHG7R1CZsV6v34rOU0gllsHb8xTKamNoLk0Y
         Y7uXIfcZY+hfNd/lvaoCnpw22/g16yZo13lTChAmmoRxx9O1Z7pj3qJadv1NdB6od9oN
         LdeMmNZ2C/xKWIyScPlCK4t0/CLrxa19M5kOYlZKmSUgo6+5hPSdt7T8LjA6/fpS3lzF
         mtDXb55gT7BLU4V3aT+pldARRH3Sk1+DRUO+qzOqzmqvsyXwYMRaUbjzSQC/M/Drqw4B
         BVcA==
X-Gm-Message-State: AB4q+uEnAogselYdMro9nMZom5CNKtWVxa5A2NLfLwfKENpI/mpHQUdT
	3HFKK8WGj9buFbHaqR9Jmz4h53T+ITScnP0YCstxCrEzv+pBqrVteVvr
X-Gm-Gg: AZFdTZdUBZauIfz7PwZaHJzlzl5GeGVQoB8lEIOMPbRKGFQSHBsamHL0K92PM9uPKft
	eJpuRM6cMiGQRax2bTNaIOJT1ONUZ8Euc+bLmODm/FMsHKrGH88Q8gw5d/GiD4GG4BxFp7iv2l8
	aiUrPctn6RcIfOqFqItGtbUr8A8z5rbgblGj6W/RUOST8b1wgNROEgb0X5FwUA4VvjP8jRL9NlS
	30qP6HDLnL/MUWrwtE3eWLQDm93iV9M1kUqHyX2VVzMXLZhDOQU7Qac4rmrFP+KeFGeBzIRsJIH
	xth1nCPmtq/G1J+4o/ksuuCvfX00n0ZBiXI9QqQU+wsZA09HUZwINMVMIt5wI1DyQ76z9ySRo5q
	WJQDT+ZWjz1DbqiVSW67rDNXxb2XuexhnJw2TCXuzDigKhFZd5+m/bx4AUKg+Kcisj5bjE+bi6m
	cUBPq0dfapm7UJ58+GlfGO8+pUIT82C2yJy3+Np0xkWoF8Gqu2pOYw88PpkeTyYIaXi3n+K9mM8
	A85BBXpVplMjkrbJuiBxetpnz5LIGS34rF8nQX11ndXMTGnptGXSnzgJ9GW/Al1JCCyIIr+FRpm
	8vODGp8nZOMBdFnVqLLsp8Bfwmi38lK8RvaEX5FGGqzpaN9x
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id ffacd0b85a97d-4f14fa66314mr41424143f8f.29.1798848948211;
        Fri, 01 Jan 2027 16:15:48 -0800 (PST)
Received: from arch-portable ([2a0c:16c2:500:c50::b4a9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm61864786f8f.45.2027.01.01.16.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:15:47 -0800 (PST)
From: future_undefined <evgenijantonenkov456@gmail.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	future_undefined <evgenijantonenkov456@gmail.com>
Subject: [PATCH 0/2] platform/x86: msi-ec: Add GF76 12UC support and mute LEDs
Date: Sat,  2 Jan 2027 03:14:19 +0300
Message-ID: <20270102001421.78855-1-evgenijantonenkov456@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds support for the MSI Katana GF76 12UC (MS-17L4) and
exposes the EC-controlled mute and micmute LEDs on MSI laptops.

Patch 1 adds firmware version 17L4EMS1.112 to the ALLOWED_FW_13 list.
The machine matches the existing CONF13 configuration, which enables
battery charge threshold control.

Patch 2 registers "platform::mute" and "platform::micmute" LED class
devices with the audio-mute and audio-micmute default triggers. Both
LEDs use the per-firmware EC addresses and bit index already present in
the configuration table. The LED bits share EC registers with other
functions, so writes use a read-modify-write cycle to preserve the
remaining bits. brightness_get() reads the actual EC state, and the two
LEDs are registered independently so a failure to register one does not
prevent the other from working. MSI_EC now selects NEW_LEDS and
LEDS_CLASS.

LED registration is enabled for all configurations with valid LED
addresses in the existing table; testing was performed on MSI Katana
GF76 12UC (MS-17L4, firmware 17L4EMS1.112):

- battery charge thresholds work via CONF13;
- both LEDs toggle through EC writes and follow the audio-mute and
  audio-micmute triggers;
- both LED states are preserved across S3 suspend/resume.

Build-tested with W=1; checkpatch.pl --strict reports no issues.

A note on tooling: OpenCode, using DeepSeek V4.1 Flash 1214, was used
to review the code, suggest minor fixes, and draft this cover letter.
The majority of the code was written by the author, who reviewed and
tested all changes and is responsible for them.

future_undefined (2):
  platform/x86: msi-ec: Add support for MSI Katana GF76 12UC
  platform/x86: msi-ec: Add mute and micmute LED support

 drivers/platform/x86/Kconfig  |   5 +-
 drivers/platform/x86/msi-ec.c | 119 ++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+), 1 deletion(-)

-- 
2.98.0

