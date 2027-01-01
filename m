Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815518;
	b=Gkc36PgAaWLufgqDBdnRumgto7WQr4eHplOz1mqz5ExI/5SX0XkEdN54/KdUZkBGJ87a
	 c5xGc04T1Cf1pnm9SMAmQhSebomSIlzjHB5SF5ZByhMsywG7cdqfLI+SXPdLWJ4MiFNXC
	 1LwOO2DTyySHZHs1Z3stqlAlryLqNvdqhnZ2MeQdCbgMaDUIDcJjHRt1Zm5dpdqe/fqHD
	 eYdH6B1L5E7/X5nh2yQCiTxtE+YqdK8Cl6pyBJ1930wDkPTxH/T6EdAqARUaikayF8mk6
	 BeUyItkoMTVRk5iSJrPPGEZT/sx1uHtHGfuUYfUJ3dPGWkr5mMdnHai5byyB1UvHUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZoN1/51fUR7ivYVSkgLBWL1a+MhPdo5I3fSeOJn+OA0=;
	b=U911AH4MJ3Oea3I2lXkcGEXdhFrdAiP8jMWZxORJSDEDFXswKXedEUhcu2c4zbPpaOt3
	 mZilGuqft4UPD9Ti/UpEvOV01qlMrsy92M1ClhnskgWcro4+0zHJRyOJIes+IJrtaQ2XB
	 JPX6RBm7/T7o3H1SExu0cxFienHoTU3xNzxduX2Wh3OFQGhktage9ntLlVajAaP75xJK2
	 jwr2m0oJcAcT1tc3x732JoRheboBGY6+Th616LKUMcVV9u43ipoKbwR3JeS0w3jQLIJY0
	 4TLlaZyLp0L8LtLUh8BUp9wnYJw2lQjuFwZ6LS/d9nJnR1PDkYCMw/sx0X3Kn3rAggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyf5w6jf;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4B606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyf5w6jf
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d6231bbce7so6935409c88.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815518; x=1799420318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoN1/51fUR7ivYVSkgLBWL1a+MhPdo5I3fSeOJn+OA0=;
        b=Vyf5w6jfJ7dqZV5uw20NNpdxxia/50bN6J08urnA1L9Z5tWmy6t5oAsDmdgtBJxTzt
         CR5Qiw28zQMJkwhTw9IirFLRRhO1Q9kdUumrp1R5UxpI6kUzVWqv0ebE7I7zKCJ2V2E/
         xw63M0ZXO6M2X3bDyBjXjW/DnDc6kjnJyEMkDYW/OQeIMhXOqRGzyv3MsHLLKWytKnLh
         MduMnGx8kQQks4RcHqa2/ce37fZSi0BS/2SQO8JZGD4O0Bm6WiFwT/ATwfXWw9TLHp6J
         dfmIdFcq5vN3TCd9cWdRDNbWoX6epOUB1+KVp8Yv56WlLDaIkYUB7GrL+ItAPlN60M+k
         tPzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815518; x=1799420318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoN1/51fUR7ivYVSkgLBWL1a+MhPdo5I3fSeOJn+OA0=;
        b=w5Npcm73MgukP1VeS/VysvD6+MDzhkz+W04Ft6ZA9ThupIG/r/qEStG6ZZutnBmUwu
         xM+L7XKHLYVRwVZELTiTOZF4w1FOkWrXwivMqafDPvj5hPjzWBe+R4pVK6GbjmgBKHHR
         nLbBQeWXIN2ykQz1d8hYmQ8Lmj6VKPc9uJZU2/M2wPJeLjcjDZWJ14uDYpsV9WaJ1z5w
         j0Ulyd/uf+Tw2os6weeGQcH6vgw3zofPQuPzgLfA1XalbASg1S04v1+8XLMoiRvgoyi0
         AWZ6lSASCo3IIbKoTAqM3YDf+jMqcbxVN2U2yLJTWKQXSrz055q1LDn7DwKo9RnaXV8b
         ipjQ==
X-Forwarded-Encrypted: i=1; AL+hErFZEf4qbaLVCHOp8wd5yi1R2LV+wE8S7H+4Aws3xpzOVNQMYhCW/goRPv9LxU6X9MsvjAOfF62eNnQszb8af2aQkgHx@vger.kernel.org
X-Gm-Message-State: AB4q+uGQaJaWXm0IPxV7KJCt6an47Ow6QZl2ktKB/NQCotDPE2hdA1xx
	iIENxlu1f0IqglWKIYkiikHAKghI0a8LAov5tpAppd5lck0N6Zp49qEQ
X-Gm-Gg: AZFdTZcbJSOABnI9kQ0fwh72AKMgoEt2Ep3hXDFYz+fD+GaC3eF7j7Kx/A20nLZFOXd
	a7RwEARCwSdBPF3UStO0ML2SWGBhDWd2RJTzkDDZ8QHltjqvg19JQph0yWe8EXqtHudqxodduR9
	/clUeryQGZC0QsnktIPKV7Tsfghg6GcqI+hYJ5wLebkYgZpz3uGLI/jKaE3Cc7UcFOyQXFtGja3
	Hdy+IB/npEyxDg1M9mLjmM6YSG8mc9ka+hwQ/hx/y3ef/kIec0prWirlWvhe1TpW3ks/adQs+Fn
	/qDmeZtYElXRxwTMKWMqKUgu0JO1M92aIql8xQhfupXIUjkWy7iCxCJVhB8//zUDyC4txXxxQys
	5sZL/L/AHcYzzdN+3/8wJPe9h20r5/LBTeRT1brfuSlD9Z7vEk/1LzCbmTayxZA0p/caFdo5fVB
	jRmbV/UBOsTmxcahmHJiPItzMhd6ZZ9RAhBSd1rOiQWSnfHfi9xwQV0+NJ+W3LAMa4yXeksaSHv
	ynkeaDcOcfFHp1bXdjPITi00FQqEXThf0KoIGYGlnZiIhnqVtaVcxcjkkvj9tLmZvW+6IE3Hh+i
	qL2Jue05g0Prdxy3AgWj5+EN1jrBellHblvWex9lYUR2KaDU61G7NqojkgtyfstbE95kjXJs7nW
	PZYFbPuQx7tsDz20oYkEwYtDgHspTXIRe0qC+QO6j0vHOTzSqAU/wIGeu1swJCT7MbntM3n2hzC
	t5ZxQpurHzxzNeleYosHesOjFXAXgaz/m7tEyl0fGFwTCePo2UxO8QkLUvRYmYrTaWUHDAREYwp
	WDDm3YjwLFPPjI9QQ==
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr47985786eec.19.1798815517395;
        Fri, 01 Jan 2027 06:58:37 -0800 (PST)
Received: from laptop.tailnet.hchu.me ([175.242.198.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm103741878eec.0.2027.01.01.06.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:58:37 -0800 (PST)
From: holybaechu <holybaechu@gmail.com>
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	holybaechu@gmail.com
Subject: [PATCH v2] platform/x86: samsung-galaxybook: Cache charge end threshold
Date: Fri,  1 Jan 2027 23:56:53 +0900
Message-ID: <20270101145653.469854-1-holybaechu@gmail.com>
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

Every read of charge_control_end_threshold calls the CSFI ACPI method,
which triggers an SMI. On my Galaxy Book6 Pro (NT960XJG), each one stops
all CPUs for 2.6 to 6.2 ms. With small audio buffers, that is enough to
cause a dropout.

These reads happen often. The power supply core reads all battery
properties when it sends a change uevent, and again when something reads
the uevent file. i3status does that on every refresh by default.

Cache the threshold after the first read. Clear the cache on every write,
because some devices don't keep the value that was written. Also clear it
at the end of resume, because another OS may have changed the threshold
during hibernation. Writes still check the current value on the device
first.

If something else changes the threshold at runtime, reads return the old
value until the next write or resume. A read during resume may also return
the old value.

SMIs per CPU on the Galaxy Book6 Pro, counted with MSR_SMI_COUNT:

                             before  after
  10 threshold reads             10      0
  10 uevent file reads           10      0
  5 change uevents                5      0

Reads also returned the new value after writing 80 and then 100.

Signed-off-by: holybaechu <holybaechu@gmail.com>
---

Notes:
    Changes in v2:
    - Drop galaxybook_suspend() and the suspended flag, and clear the cache at
      the end of galaxybook_resume() instead, also when it returns early
      (Joshua)
    - Drop the Assisted-by tag (Joshua)
    
    v1: https://lore.kernel.org/r/20270101060736.804104-1-holybaechu@gmail.com
    
    This still applies on top of "platform/x86: samsung-galaxybook: Skip
    unchanged charge end threshold":
    https://patchwork.kernel.org/project/platform-driver-x86/patch/20261229145707.368069-1-josh@joshuagrisham.com/
    
    I tested suspend (s2idle) and hibernation on my Galaxy Book6 Pro, and the
    threshold read back correctly after both. I'm on v7.4, so I built the
    current driver with this patch as a module and changed
    devm_acpi_battery_hook_register() to its old name.
    
    The SMI counts are from v1.
    
    Claude found the cause and wrote the patch.

 drivers/platform/x86/samsung-galaxybook.c | 39 ++++++++++++++++++++---
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform/x86/samsung-galaxybook.c
index 4ef581187..8d643bf55 100644
--- a/drivers/platform/x86/samsung-galaxybook.c
+++ b/drivers/platform/x86/samsung-galaxybook.c
@@ -56,6 +56,10 @@ struct samsung_galaxybook {
 	struct input_dev *input;
 
 	struct acpi_battery_hook battery_hook;
+	/* block in case charge threshold is read and written in multiple threads */
+	struct mutex charge_threshold_lock;
+	bool charge_threshold_valid;
+	u8 charge_threshold;
 
 	u8 profile_performance_modes[PLATFORM_PROFILE_LAST];
 };
@@ -453,9 +457,21 @@ static int galaxybook_battery_ext_property_get(struct power_supply *psy,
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
+		galaxybook->charge_threshold_valid = true;
+	}
+
+	value = galaxybook->charge_threshold;
 
 	/*
 	 * device stores "no end threshold" as 0 instead of 100;
@@ -495,6 +511,11 @@ static int galaxybook_battery_ext_property_set(struct power_supply *psy,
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
@@ -550,6 +571,10 @@ static int galaxybook_battery_threshold_init(struct samsung_galaxybook *galaxybo
 	u8 value;
 	int err;
 
+	err = devm_mutex_init(&galaxybook->platform->dev, &galaxybook->charge_threshold_lock);
+	if (err)
+		return err;
+
 	err = charge_control_end_threshold_acpi_get(galaxybook, &value);
 	if (err) {
 		dev_dbg(&galaxybook->platform->dev,
@@ -1462,7 +1487,7 @@ static int galaxybook_resume(struct device *dev)
 					    GB_ACPI_METHOD_ENABLE_ON);
 	if (ACPI_FAILURE(status)) {
 		dev_warn(dev, "failed to re-enable ACPI device on resume\n");
-		return 0;
+		goto out;
 	}
 
 	err = galaxybook_enable_acpi_notify(galaxybook);
@@ -1485,6 +1510,12 @@ static int galaxybook_resume(struct device *dev)
 			dev_dbg(dev, "failed to re-enable block_recording, error %d\n", err);
 	}
 
+out:
+	/* another OS may have changed the threshold while the system was hibernated */
+	mutex_lock(&galaxybook->charge_threshold_lock);
+	galaxybook->charge_threshold_valid = false;
+	mutex_unlock(&galaxybook->charge_threshold_lock);
+
 	return 0;
 }
 
-- 
2.98.0

