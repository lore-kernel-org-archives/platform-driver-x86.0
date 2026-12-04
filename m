Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355009;
	b=eESU0Ad3Dji1eAJzP1+Ju/+k+JhpJLQ4tQz0ZHxbwkivQiTXPWqSu6U8zLFmUNcuuZCq
	 OpWLOXFxpSj0bPqTPIVoXPRx2VOyC+MkM9WOJ9BHmzxS9iqjf8jF11G1qbU835Pii3gXD
	 8Omm/y2GUjkycHkmhWXAJ/oLsA5gS1nRnrLr60bNeJvJZ8vUHWhP4SmOaPHWlz6kixuDe
	 ErJORw/USocWwZKokXPd2cOqT+7kWGBhV2T0E86l7C6IJP9oYg7/L2ZGVsyzjSkltK0nt
	 YtNe0BWejWCtcRvCD0L24FjyQ0HV5hKeuu7gYjmpC7m4BQNhkowu92essqPzx/acaXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0IYH52rEu836B/GbrI+5Gju5WG05AGgnbnO/sCihAcE=;
	b=1ExLlTBKWbwgAzCcmAfpEaCrbvQrshMnNewwjJy7vDnwBgCsnoYV0c4o3VpngerquIlt
	 YfH5QTSam7hMnMBPqCoryEWLZZe3sEG+n4dMI/SG21IQoSOg0izLvLov9tRVfO3AjzcXr
	 YfyMwn+Yyr5YNZxjtkzjiUuLzE7w5f2c6kX9HTvvCGxSC71TESz+r9LbrBl3wP2WFKmKY
	 li0oZI7A+9N17APA2HtkkSza3mDSbrSaMmQb41xTJjF1GVJQyVuEarqfffU35MT6VbHbC
	 z2avReHaFA77F3MpcekWDs9oRtU/s0T/vBpF019tADEB5UBYCab4HVfhbYkcyllX1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYQbTOt8;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E55C606A32F
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 03:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E55C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYQbTOt8
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc91ddf447so190266137.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 19:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355008; x=1796959808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IYH52rEu836B/GbrI+5Gju5WG05AGgnbnO/sCihAcE=;
        b=hYQbTOt8likoZkq+oUiYY1GvrKG06vYK8OwaJpF/eJ2cdt4IaVsnx7J4Ov0uHBlSA3
         DOmEahtznuBLXndGc3c/BbkpqCpTI10ubC+2dxq8dC9yf+W1q2JiUOheqhu5c1fLDmwp
         jqfR5Lr+Q0gaotstwgJM9tcVCUAD5t3q2xF3eVJ+5IF3IoP2ucRXHBuRwVjvp6b53wl6
         93X7b6m6vHsufQ17Bromal7VnYjrsRIUuFnTJlFbD7FEiNp851CNDo9hQEySRqC3WTzn
         PbmRYRmdf3lj8ZseVpGxEhFZvdQWECWpq/gDH0j1CN+BHJEVgG1AY/3mst8lqhb0OQoZ
         P3lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355008; x=1796959808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IYH52rEu836B/GbrI+5Gju5WG05AGgnbnO/sCihAcE=;
        b=zWvy/sYEDnzFLEoL+N+j3RCBwjjaAyJZymdyF5j0mikXg4hc95v44ku4LwFUcyE6Nu
         6K5VpRhiYa48OrV35QZ889nLFiWErV++5N1/8o7nHYewfagFQRYes82LjzYaAyQKXdVQ
         zqUsY9qLwJxWPs3bDwGFI4zCtqu0PBAaA9a8X/FV8IfKx+440K5SjE7WdALyaBdZqBTD
         BkYu/C6rhufPibMdNK/Lk/thTeGZasaA1h0VG9IXaTMgwGEl2+OxbybpyAI42SYFmgIu
         MeT4NEvkBJhjQNZzkhUbtbSa04svb7WtSauYgjwOQIYebtNr+nJRJvtncHAs+ruXx72W
         Dwuw==
X-Gm-Message-State: APuU4Z9eOig/WVlyNAkFUeqd2SLsSBeLKysP0flJTmEYwJ/8OFBAwPuk
	fEwbJrLJnEq494omdE/IJR4I7l24MQ075Q/ql5HBzj8xsuvezUXmr7dXif/f4Spn
X-Gm-Gg: AZFdTZftsRY1Ml0MGXc7H2YuVbfH01+JkXqOn2aZy7By52rTdVL/Ry/t0Y1rCMVNdTO
	94EIRtgC4wztveSoy8rwc5UWEnsHG4hRV0UbvvlCp+CPbRtgxlYKnrjigbEvk2+oMNCzjuJ+MyK
	1PIMHYsAdl+2hvMITMibHVa+brY5Xm6l7c8blWVM5aeT8iAJ4MpQaFiN03RIYJFuYe1WZg/JLo1
	pU6NuwxX9CfQd/4F1S5UI89N2cFxkDfisjFKaHH6/kAJS8Jf7DJXyNa4A+C6kSG4i9dApsFIhXw
	O+7IHXZuK7G5IWXQ9LcsHGjqRe5CI+ucuCcbwliMxrbyDEDLvgbsNbwrGfd4/aTW5BVNX6zDBSY
	UgMMDPExfuEFYWyAQdLyGKrHNAaiee+B/g9loB0EEXDtYJNb///KLjZLmbQG0tl+DNUQQmVOWmF
	5NV7kkZmGdLZfgfrWaJ47OtpJrMOZqnlj+3m0Ld0oMGP0HSdgS3Ldx+dJVQ+JgIIqI4N9gBGMhx
	hM/Mo+o0cQ1zQXYcWuRqHM27Xg7XkYhVWPFwgo+R1U4XDauQ8ucpKHVelS5C1wHbs7LEJJusw9y
	SfmAb86oM1891ipOm7mdq60WKPE=
X-Received: by 2002:a05:6102:2921:b0:7cc:2712:cafb with SMTP id ada2fe7eead31-7daec7b4356mr387383137.15.1796355007884;
        Thu, 03 Dec 2026 19:30:07 -0800 (PST)
Received: from danozmo ([38.51.243.38])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm467815137.6.2026.12.03.19.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:30:06 -0800 (PST)
From: Daniel Ortiz <letargopausado@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Gibson <daniel@gibson.sh>,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-kernel@vger.kernel.org,
	Daniel Ortiz <letargopausado@gmail.com>
Subject: [PATCH v2] platform/x86/amd/pmc: Add Lenovo V15 G6 ARP to suspend delay quirk list
Date: Thu,  3 Dec 2026 22:29:40 -0500
Message-ID: <20261204032940.218310-1-letargopausado@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the Lenovo V15 G6 ARP (product name 83UU, Ryzen 7 170, BIOS
TYCN16WW), the internal i8042 keyboard stops working after every s2idle
resume until reboot. The I2C touchpad and USB devices keep working, and
hibernation is not affected. The kernel logs these on suspend and on
resume respectively:

  atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
  atkbd serio0: Failed to enable keyboard on isa0060/serio0

This matches the EC problem handled for other Zen3+ Lenovo laptops by
commit 9b9e60dd31da ("platform/x86/amd/pmc: Delay suspend for some
Lenovo Laptops").
Booting with amd_pmc.delay_suspend=1 makes the keyboard survive
suspend/resume, with no atkbd errors in the log.

Add this model to the list so the delay is applied automatically.

The problem was diagnosed and this change prepared with the help of an
AI coding assistant (Claude Code, claude-opus-5-5). The change was
built as an out-of-tree amd_pmc module against 7.2.15 and tested on
the affected machine.

Cc: stable@vger.kernel.org
Signed-off-by: Daniel Ortiz <letargopausado@gmail.com>
---
v2: Add the Signed-off-by line missing from v1.

 drivers/platform/x86/amd/pmc/pmc-quirks.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/amd/pmc/pmc-quirks.c b/drivers/platform/x86/amd/pmc/pmc-quirks.c
index 854caae6d..1f86f3b6a 100644
--- a/drivers/platform/x86/amd/pmc/pmc-quirks.c
+++ b/drivers/platform/x86/amd/pmc/pmc-quirks.c
@@ -261,6 +261,14 @@ static const struct dmi_system_id fwbug_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "83MM"),
 		}
 	},
+	{
+		.ident = "V15 G6 ARP (83UU)",
+		.driver_data = &quirk_s2idle_need_suspend_delay,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83UU"),
+		}
+	},
 	/* https://bugzilla.kernel.org/show_bug.cgi?id=221273 */
 	{
 		.ident = "Thinkpad L14 Gen3",
-- 
2.56.0

