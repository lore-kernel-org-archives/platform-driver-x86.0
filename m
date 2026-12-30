Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645398;
	b=w55pV2vtLoG4CRGkb+g//4fVuRavUgIFFJEufYakewpIErZc8QybOBNhMfyoXNAIRhd0
	 Vw9ceg0RJMIDHe/SS7NNMqGLy4aDh1/agP6WivuZvyzcvXVAaxWCKmpsGaT5sBrwza5wj
	 NhgE0pQ1D7eQkRE2Sv9ip+xZRObFx6xHGlyp4g8GsZUNCtlaRt3HTACYjVCzpEb97u6pA
	 vOZH8u3RxBASdaTM9HNRr6j/c1g5uFL/YAEnmzMVvIVX6nRd5Lyx2ESuETI74NJjbvXcB
	 sHYRUpu5t+FAgoj/xHC2mttPLuKfuKqzkNeSORUknl8t9ESThypuGgGB/YIrO1OjF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
	b=cVNXR4ytXC2Am2VBGSbSsVbfYxXyBNc2CT6972LEO/CPhFdollZ8nFDpVuFxrDUGLZBi
	 QR1L7bSwt85Jj8QTmq6fejlIw1Y6g0UW+u4fb5/PPh7IGr5lWVR0qWLxWZCSu1roSX/xj
	 V59nF9IKD7lYa96BTcMImMhcxxBQVZvITNUurQThwKTtDARm9Vb37dDx3WqtqOys/YIsx
	 LHc+ivovAZhLIt+ed0ioNNPrvLYAvag6qwMIiAr675q8mZdQRRvoFKV3Xk0ZfrT4pwzjQ
	 lTxhH/mj4e1VTf0y5nxYl80nLf15FEexN0VgfKWkGEO1r11Y3yb8KMkFZgvTKL9fgOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEQjbrQN;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD4B606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEQjbrQN
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3594529b3a.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 07:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645397; x=1799250197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
        b=gEQjbrQNMY74y7zhVDXJiudE8odNKtpkDSaUpOVUQjryEvJ5SHrm8D5NfhqQG11bLs
         udq1QbHNaf2svRIpMDFxs7WPS6jam8wPH46dmgZa/m7O7T+3gPP1F0JEEbr93hl2nxV6
         3f6gMcxdze9zy5mleMRgDIqmAXXnClrG+HAhT3B2dJlhgQR71UALAeZK4XQI3jHq3XgJ
         zf5PSngUMcxfu+PoVvBiG1eRs4qQztSmT7GuUiKcRXTbYSdkM6a9XL9zFZQd1L0LXiSU
         W9Ms7H4eE97B+psrazckV8m4W/UDTJudwz9isemlsIc0xsdEkOnXk6ibvCDy+2wOv2o6
         BLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645397; x=1799250197;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGzXbBpdP6/ZsIOJ+Z2+PPRA5QZ86I6UpCrjnQw94DI=;
        b=0ZJif9jZ24W6/aq1/JaYOUHKcUhDZZJpS/vBvqwe7Jt+iclX9KxyFEoibAinuEKAVd
         EbX7sC9YOF+AwnkqxmW0oarNCMUJWiSg1nDAD0YejWKm4Os7i5knoX/OEzS6PLKz+Ejr
         LJRZioUe5bLKfSPVOzSGvSr03ebmoueiBM9KTr8UJeuo57LLqbTjmXKmv9l2W0RLTIul
         uAW+9EmNAa2jC7oq9P8Ioigv4aTVVnw8g/CQcmHAYtkkV0VTL11eBcCnALecYGwLvL2T
         u2JvcuWVmWUBJZBdGqqVIqjpaAWhbDgGXa5vTKSk5qM7G1p2gCBItJiC/pV6NRwteOUn
         zOOw==
X-Forwarded-Encrypted: i=1; AL+hErHBJdR84mBkTlnWtR15pJYNtq7XSCZZM8Nxht7yeOx9yW61/bToJumahGqPh829hlUxvlpM9Ws5D5ACy06f92x+/gqv@vger.kernel.org
X-Gm-Message-State: AB4q+uG2VRcwqt1W1E0AWaRmEOwvqrkI3dzEogaoo97GRhK+TxsT28R4
	YYNDqZ+g2fMKci5MZBBeso9Jrnp9igw2tumZ4umEF64DSxLpm7ep1lY3
X-Gm-Gg: AZFdTZdLtXl1iVOSjUPQFrFyUPRIZhzYPv4kvwMadybVX3WfLep4uETmmViTOdxLQ05
	gNUlCQn2O8olGRgb4BcgeFkSy1k0fQoZcJ1NgB+EH6uH/Cs51Cl/6+ncJ41daaH8d54pAUj4tMu
	Qp34E3IhZOebUiAwtIdgdl28Afa9Q8xATRVkjelWHcRDXc9l9XH9NRhDBdd7g4OZAcFOLVJk0NW
	r43zMDhkwL8uw3/8dJyGq5dfx0g1jlp5hZIkDq1p641JopgovmfOEMw7ZBql+jDzxgRa17/GGE1
	fmduR2dox5bMMDbZgPrz9dwPe2ymb2Y86SreeUPim9hxiAQF/qHnDM6KYx73Te/AiOnzjyC1yjP
	B/1Jdz/dcf+NsxPYKeJO9cNFO+ILhI0QVzKk0/4xbIr0wcOa/oMRj5Zwnki5WtDGzEPZgNiIZzp
	ASe423ZKAgykl06+2rgWFEE2z5TcglqyyKenUpaP+ydbLV6rVNsMIBvVCIVnHeYw1UQ88ttJ1U/
	jAQRxKQyRRnIWx1Vyq7NsxkR50Z7us7hu4EEKN6F8WjWIwaYB1gfd64YoU3cNuohnvm3sgqW8Qw
	WDo6MVNXkOwBiRctnItHe0IJIfHZqMO/tzE/eEp3BA+pR68WzInwSbdfElSWfSDha64IWSluBxd
	In4b0txah0DsFSzG/
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id 98e67ed59e1d1-3bceeef754bmr1049564a91.24.1798645396825;
        Wed, 30 Dec 2026 07:43:16 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:16 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: lenovo-wmi-gamezone: Keep the selected mode on events
Date: Wed, 30 Dec 2026 21:12:56 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-1-e51df87e7bf9@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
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
Content-Transfer-Encoding: 8bit

A thermal mode event has the mode that the firmware is running, and that
is not always the selected one. On my LOQ 15IRX10 with custom selected, it
runs balanced on battery. So after I unplug the charger, the driver saves
balanced, and every write to a power limit gives -EBUSY until something
reads the platform profile. tuned-ppd and power-profiles-daemon do that
after an event, so they usually hide it. Selecting custom on battery has
the same problem.

Don't save the mode from the event, read the selected one instead.

Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
If the read fails, the old mode stays and the error is logged.

This is one more read per event, also when tuned-ppd or
power-profiles-daemon already reads the profile. I think that's fine, but
on the LOQ 15APH8 (82XT) every read also notifies the NVIDIA GPU [1], and
maybe on the Legion Slim 7 16APH8 [2] too.

Limit reads use the saved mode too, so with custom selected on battery
they now ask for the custom value. On my laptop the numbers were the same.

On battery my firmware probably uses a new CPU limit right away, I didn't
try that. The Legion Slim 7 16APH8 [2] just ignores it there. And the
Legion Pro 7 16IRX8H [3] sends custom in the event when extreme is
selected, so limit writes in extreme now give -EBUSY, which is right
anyway.

[1] https://github.com/NVIDIA/open-gpu-kernel-modules/issues/1549#issuecomment-7183994592
[2] https://github.com/hhd-dev/hwinfo/tree/master/devices/Legion_Slim_7_16APH8
[3] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/Legion/Legion%20Pro%207%2016IRX8H%2082WQ/AD748CA8B13D

 drivers/platform/x86/lenovo/wmi-gamezone.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/x86/lenovo/wmi-gamezone.c
index c2d64f5265d8..644410ce279a 100644
--- a/drivers/platform/x86/lenovo/wmi-gamezone.c
+++ b/drivers/platform/x86/lenovo/wmi-gamezone.c
@@ -47,6 +47,9 @@ static struct quirk_entry quirk_no_extreme_bug = {
 	.extreme_supported = false,
 };
 
+static int lwmi_gz_profile_get(struct device *dev,
+			       enum platform_profile_option *profile);
+
 /**
  * lwmi_gz_mode_call() - Call method for lenovo-wmi-other driver notifier.
  *
@@ -82,28 +85,29 @@ static int lwmi_gz_mode_call(struct notifier_block *nb, unsigned long cmd,
  * block call chain.
  * @nb: The notifier_block registered to lenovo-wmi-events driver.
  * @cmd: The event type.
- * @data: The data to be updated by the event.
+ * @data: The event data, not used.
  *
- * For LWMI_EVENT_THERMAL_MODE, set current_mode and notify platform_profile
- * of a change.
+ * For LWMI_EVENT_THERMAL_MODE, read the selected thermal mode into current_mode
+ * and notify platform_profile of a change. The event has the mode the firmware
+ * is running, which can differ from the selected one.
  *
  * Return: notifier_block status.
  */
 static int lwmi_gz_event_call(struct notifier_block *nb, unsigned long cmd,
 			      void *data)
 {
-	enum thermal_mode *mode = data;
+	enum platform_profile_option profile;
 	struct lwmi_gz_priv *priv;
+	int ret;
 
 	priv = container_of(nb, struct lwmi_gz_priv, event_nb);
 
 	switch (cmd) {
 	case LWMI_EVENT_THERMAL_MODE:
-		scoped_guard(spinlock, &priv->gz_mode_lock) {
-			priv->current_mode = *mode;
-		}
+		/* Called only to update current_mode. */
+		ret = lwmi_gz_profile_get(priv->ppdev, &profile);
 		platform_profile_notify(priv->ppdev);
-		return NOTIFY_STOP;
+		return ret ? NOTIFY_BAD : NOTIFY_STOP;
 	default:
 		return NOTIFY_DONE;
 	}
@@ -144,7 +148,8 @@ static int lwmi_gz_thermal_mode_get(struct wmi_device *wdev,
  * @profile: Pointer to provide the current platform profile with.
  *
  * Call lwmi_gz_thermal_mode_get and convert the thermal mode into a platform
- * profile based on the support level of the interface.
+ * profile based on the support level of the interface. Then save the thermal
+ * mode in current_mode.
  *
  * Return: 0 on success, or an error code.
  */

-- 
2.98.0
