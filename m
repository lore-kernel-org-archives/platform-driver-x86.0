Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783664;
	b=b3lcujEOkksWyHYWKWF3+oMHA2L3UkMWa4bGiWm+0zXxHp8nI5aVB9ltigWFe+szX63m
	 YOzS6KW9IyEE96RL9PnCxLkUUJ/3zgKbHaIPc6PhaTB9eG4+EXLRk7ryMHkH+CYY5xi+I
	 TjPt+GMz9HNAxzUAePFARFzBHKdNWQHWAgnVl9hqb61ycBXmrk2fzD9ualxHLDk/suh6W
	 9iO3g9HAD8bepK6ldWY5OpWQCqOFZS2J+1bsWC/l12PTtUDEJihoG1tp1cOuIf8t0C3Di
	 JpOYpWdpZ1e/T+dWOcJe83UsoSyemQABQxMPdYOYHZoZ0MU+tEd7w1HlxnfZL0Lwrcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D8jxK3eYTdd8SJRaXPy9I6RkTe9bCqLmbtZDLXOGlKo=;
	b=01RXGvYTsHFd+lPM4mZVl72lSi2FbZ0C6e1TW7lsdkOA0yNTHdk/tff35Rwrt9I7wxC0
	 MImTm/fXCF9DFJWpPouBVsgS6mDUaBL5EN4mxDvxgpR/UgN0IvSUmt5LfRQiJvaIUjBCu
	 qPhKy4cwW/6brAYC7h/uvbJeIC6MACnoRGsgkAXwDPAkzYOMECSZ17cJp7QujcBZrlHJ1
	 kpZ2m1KbrZ27Cdh/zjkiFKxPddcqsoESMFfxqBq5NyzoVQBjbHEjM7TJJLwpCxN4i7pHM
	 8xHSDRSK4DoiyaCKprYNSlqgkSRX0tEp2G2yyQFButh+8K0x7OU61/Asb9lGIF36rAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xNe/j/8K";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7A0606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 06:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNe/j/8K
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d03109f4cso2009673eec.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 22:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798783663; x=1799388463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8jxK3eYTdd8SJRaXPy9I6RkTe9bCqLmbtZDLXOGlKo=;
        b=xNe/j/8KVf0heKLG2jZiONDKWobfik1oQlxr70Htm/uXuDYffAWW1Yrdz4/17EnjEk
         RhYDALaa4FPY7YOnRpDqtHI8QZbTHWceIioAUH28LVybKgc4tePrNdcPx5fRAF9s9ha2
         Eq95IkJmO1GIyX3nDBqZ9DAbO8N7qkOS8BHvlufbL9xl0yxK/PXv9OSMNTUJ58iI0Shb
         +LAlP+M99MRUqhS2O9M0DQu4NGkPh9tfz5iFrJNKfkpb1093GOglZEHHZyfrEnOr+IIZ
         prYqn8VGI+ew3a3cTq025qn5k1+MElG/pGtJCY24pVCEV5y6nsBpAv9KRb9Dl1guYn9a
         oSvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798783663; x=1799388463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8jxK3eYTdd8SJRaXPy9I6RkTe9bCqLmbtZDLXOGlKo=;
        b=mqk2n9TJzo8f7RSjoCCMm4hROWtHh5Ja4cuHdackbPy39z3eB5uBvUfmi1ngvvppuW
         ymkO2Et7+dtcJRSmt4x1eV5tYRzsGpEq6vFzuESZR76kkpgSqhFeiEg+dP0G77m8eNap
         heeHKp4O4oOSyVuoWMQVEskjRg9nQQ9BHm9VZyoperlRMyEADOE1CNjfILt7KT1WP3Ok
         z2UqyYVJ/Ft+JqYnsLD2ttv/+5nAz6AlhptqMqRqAVxuDLSr8uFOY5ZQelTtaZ8KqE+P
         Vh77GfU95MqYoxNlnEE76oeTCrxueMOrAWkT/6IDQzqBBbGmn20JfmqmaGns4pmUzO+x
         SLKw==
X-Forwarded-Encrypted: i=1; AL+hErEEhuky8VSoTGlwiWhJmhweNzGQpzvxJwR4fSQtMyIaOOAC//6WkPIQ5MdXkGmzMDdPdKnAsh5rtvEr1SydHRIPKhHP@vger.kernel.org
X-Gm-Message-State: AB4q+uFFu8S7dAAoEA/lGQFfD7QBwTQfNHG/8AvepIIbHj+1BV1Jh0IB
	i8DiV2smzg7a14kxOQ1mjMCxDUaigKIuvQjXq9+35OhecgVoyzUW7VHX
X-Gm-Gg: AZFdTZeN6m/kzz+yPf+9CbmrQHCw+lv3lFlPB0kxK0w1SIqiyZmOxi4BBGPTQCmSO+A
	JYYSOFC29Om9Qc57O8e2Es8uv2aj+sgd81U6gNlSFsVngqTDRSarTqjZnrx+ihXVqAHCLRHo8zK
	A0TN1ae2rFtYqYZTDbfyQ9abFFTDTjAss1YoWu46VrBAbVG8rfJ6sFfQ6COVu6DMiy/a4TaMGvY
	mXPbBfhpBdyIJdJ3HfOq/QHhNfcNvHd+MQWKU2Vyaeu0WFRRRfa/hq72C3ub5THoPoRSsdOd/JZ
	apYEBX2TO7obiQjGasMMJKChS4zfOEFrxZxfRbQM/ntY9qPHNglpZjUDCWfJFOKSJqj2aKOT7VX
	8/eqsZmTwE9kp/uEDLqmig3Ds4xTEI2OkUyM/bTPurub2SYSHs+Q6gejaBWv1P047rZ/5SH39wK
	sp6wRbm/OFrUbQtrEgXtbnTGVsWK3Zp4ALDSEEVdLGH08ACvvKHcE0LjNzVpSNx3ffRJJZwpN1z
	Al1/FqHl7rzhfZz+xJyUL5jdJqRKuIfJPnOtNTH9WweD9EEGxfjsgWMJzJpYrH6Ut7MnbUeMl+H
	AN6X4RkjtOV2JzYe4MUnxIIwtp2CH3JhjGjfBjTXAid3ErVKWjaXSI75bFv2S8Srw0nNWHg4tsq
	S1/1qBwcPqy7UhepWnsX6RxZIvwC6DcK5fUFWk8btVdfFFgVtfPSdWAOg3uIzJ84LwtE4PtwFC+
	DYvZzpHMo3u94=
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr50670226eec.7.1798783663019;
        Thu, 31 Dec 2026 22:07:43 -0800 (PST)
Received: from laptop.tailnet.hchu.me ([175.242.198.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm72160883eec.26.2026.12.31.22.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:07:42 -0800 (PST)
From: holybaechu <holybaechu@gmail.com>
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	holybaechu@gmail.com
Subject: [PATCH] platform/x86: samsung-galaxybook: Cache charge end threshold
Date: Fri,  1 Jan 2027 15:07:36 +0900
Message-ID: <20270101060736.804104-1-holybaechu@gmail.com>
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

Reading charge_control_end_threshold calls the CSFI ACPI method, which
triggers an SMI. On my Galaxy Book6 Pro (NT960XJG), this stops all CPUs
for 2.6 to 6.2 ms.

The power supply core reads every battery property whenever it sends a
change uevent or the uevent file is read, and i3status reads that file on
every refresh by default. With small audio buffers, a single stall is
enough to cause a dropout.

Cache the threshold when it is read. Drop the cached value on every write,
since some devices don't keep what was written. Don't cache anything
between suspend and the end of resume, since another OS may change the
threshold while the system is hibernated. Writes still check the current
value on the device first.

The downside is that if something else changes the threshold at runtime,
reads return the old value until the next write or suspend.

SMIs per CPU on the Galaxy Book6 Pro, counted with MSR_SMI_COUNT:

                             before  after
  10 threshold reads             10      0
  10 uevent file reads           10      0
  5 change uevents                5      0

Reads also returned the new value after writing 80 and then 100.

This was tested on v7.4 with "Skip unchanged charge end threshold" applied,
but without the suspend and resume changes, since the driver has no resume
handler there. Those were only tested in QEMU with a mock SAM0430 device.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: holybaechu <holybaechu@gmail.com>
---

Notes:
    This applies on top of "platform/x86: samsung-galaxybook: Skip unchanged
    charge end threshold":
    https://patchwork.kernel.org/project/platform-driver-x86/patch/20261229145707.368069-1-josh@joshuagrisham.com/
    
    Claude found the cause, wrote the patch and ran the QEMU tests. I tested it
    on my Galaxy Book6 Pro and reviewed the patch.

 drivers/platform/x86/samsung-galaxybook.c | 54 ++++++++++++++++++++---
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform/x86/samsung-galaxybook.c
index 4ef581187..b9f92d45b 100644
--- a/drivers/platform/x86/samsung-galaxybook.c
+++ b/drivers/platform/x86/samsung-galaxybook.c
@@ -56,6 +56,11 @@ struct samsung_galaxybook {
 	struct input_dev *input;
 
 	struct acpi_battery_hook battery_hook;
+	/* block in case charge threshold is read and written in multiple threads */
+	struct mutex charge_threshold_lock;
+	bool charge_threshold_valid;
+	bool suspended;
+	u8 charge_threshold;
 
 	u8 profile_performance_modes[PLATFORM_PROFILE_LAST];
 };
@@ -453,9 +458,21 @@ static int galaxybook_battery_ext_property_get(struct power_supply *psy,
 	if (psp != POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD)
 		return -EINVAL;
 
-	err = charge_control_end_threshold_acpi_get(galaxybook, &value);
-	if (err)
-		return err;
+	guard(mutex)(&galaxybook->charge_threshold_lock);
+
+	/*
+	 * CSFI stalls every CPU for several milliseconds on some devices, and
+	 * the power supply core reads this property for each battery uevent
+	 */
+	if (!galaxybook->charge_threshold_valid) {
+		err = charge_control_end_threshold_acpi_get(galaxybook,
+							    &galaxybook->charge_threshold);
+		if (err)
+			return err;
+		galaxybook->charge_threshold_valid = !galaxybook->suspended;
+	}
+
+	value = galaxybook->charge_threshold;
 
 	/*
 	 * device stores "no end threshold" as 0 instead of 100;
@@ -495,6 +512,11 @@ static int galaxybook_battery_ext_property_set(struct power_supply *psy,
 	if (value == 100)
 		value = 0;
 
+	guard(mutex)(&galaxybook->charge_threshold_lock);
+
+	/* the device may not keep the written value, so the next read must ask it */
+	galaxybook->charge_threshold_valid = false;
+
 	/*
 	 * rewriting the same value repeatedly can drain the battery on AC power;
 	 * only write the value if it is different from the current one
@@ -550,6 +572,10 @@ static int galaxybook_battery_threshold_init(struct samsung_galaxybook *galaxybo
 	u8 value;
 	int err;
 
+	err = devm_mutex_init(&galaxybook->platform->dev, &galaxybook->charge_threshold_lock);
+	if (err)
+		return err;
+
 	err = charge_control_end_threshold_acpi_get(galaxybook, &value);
 	if (err) {
 		dev_dbg(&galaxybook->platform->dev,
@@ -1447,6 +1473,19 @@ static int galaxybook_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static int galaxybook_suspend(struct device *dev)
+{
+	struct samsung_galaxybook *galaxybook = dev_get_drvdata(dev);
+
+	guard(mutex)(&galaxybook->charge_threshold_lock);
+
+	/* the threshold may change until resume has finished, so do not cache it */
+	galaxybook->suspended = true;
+	galaxybook->charge_threshold_valid = false;
+
+	return 0;
+}
+
 /*
  * The firmware forgets that the ACPI device and its features were enabled
  * when the system is restored from hibernation, after which every CSFI call
@@ -1462,7 +1501,7 @@ static int galaxybook_resume(struct device *dev)
 					    GB_ACPI_METHOD_ENABLE_ON);
 	if (ACPI_FAILURE(status)) {
 		dev_warn(dev, "failed to re-enable ACPI device on resume\n");
-		return 0;
+		goto out;
 	}
 
 	err = galaxybook_enable_acpi_notify(galaxybook);
@@ -1485,10 +1524,15 @@ static int galaxybook_resume(struct device *dev)
 			dev_dbg(dev, "failed to re-enable block_recording, error %d\n", err);
 	}
 
+out:
+	mutex_lock(&galaxybook->charge_threshold_lock);
+	galaxybook->suspended = false;
+	mutex_unlock(&galaxybook->charge_threshold_lock);
+
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(galaxybook_pm_ops, NULL, galaxybook_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(galaxybook_pm_ops, galaxybook_suspend, galaxybook_resume);
 
 static const struct acpi_device_id galaxybook_device_ids[] = {
 	{ "SAM0426" },
-- 
2.98.0

