Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299816;
	b=3XteeRoyLfLm110LN1oMudmCEBjr1vKzT12XuL6V0AaK5NRCMIZJtVz1UWYhEUtgOg48
	 LXTGa14/dYqhqZijk5d2i1GmEFeN3bg6wqm0Qb+PQ/fcaz3BGV3fLMf7osW1FOJMTpIDg
	 taqdzbnwidqKkegSRvn0D35uc4thYO4W5WldPDU3BuPW1y3gE/bnV05MBuZgmT8qKuou1
	 JxcKVTEV1Ppkl47BoYLb7ZWbTfS7u+NKhaK0BYofquiN3vfJ/2kF2Aeh5wFsWENE7rDAj
	 xZZbIZQlrsa4EwwJMJ45xEqv3sw1T0g6VOx16ojDLOX8iTpxfs2MTpEeTPf/fzMUohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
	b=M0zA5jLQkTKVFGuAhFrBnrU3e9yX+KgCUeb8eLOOPmn6YfOEmVID3SuzdZLRbGpnSEa/
	 8wdvv18aesI+estcG8yRllRpLY4WDUhCh0sQZLsnEYlB5uKz6DY+PzuDwlAv2I3KkqXAs
	 MUOa0JgUbiXnUWW2K0pPJE47NWAlbF+qZ0cBJj03cWiw9IpREyoMfHTVTs8hsK7yTME4e
	 oh/smBQkiTxamntZ+7nGCcSM+Vf6ft/hBAlG6WOEUicc6HgKtiV66DVCjHW7uVVG3wdWK
	 0A9kAXu7ALTjVGzOOFtKHuiX5Fjz0NdNI9BAWXlE6IN7xh3BAXYG12HBKJ9p0R3E/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhR93cQK;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B626079CC8
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 12:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B626079CC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhR93cQK
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso4355016eec.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 04:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299815; x=1796904615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=hhR93cQK1V3FycWecyYMgDr5db3IVvk+AGCst4IUFSiKgIc4MNHEYV61iRM4cEk6o1
         SwvzAoN7Weer3+m8kfSr3OUK5hTlsGmkINa5t+ANWOmolxZ/H5qL7Gb06o2RfDm6chRj
         eH11MM+6Aue5Y9xFvMBb8cBu2CYm1UTc656S0wVrt1gjEs8FzjYUpSpVC/ehD9MkYuNE
         19gercdZb4evsF0+QclsAcUzRUtkuQdAbfbAhGR3PdhkLHn7C5Jde7/3DoVvw/m19y7u
         u2ra9+R26d29K3Avd6GeuNlNItFedD+94Rf5nJe4Aa7vCK5FJA8P4fvjJR9jQDcagVBv
         ZJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299815; x=1796904615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=T3bkPYRPE/+g6Ij6Warg7SJ+BVBwlXgUuZ9NZUs1inDSkZyEsQq05Iiu/Hih/4vzWd
         guFeA2nEJSE0G+ZdBS6hwQdLaytMUwezyK0UBaZhZJGbKWfSeX4xYh+1ZIoK8ezVZTRF
         4oWq8mam3cWGmlIp0+60TYkj8GsX8Fyr1BXnM73Rg7LZpL8mUJfzl4M34RXItZD18fTF
         QPSTVcwbtqjufvCTeGtKbeqtLc6pWdctwgfIBBJvlBptQV17ZdoPOpnYhtp2KaGBV+Wh
         jkBe8zT0ZaMgXzSgI3lu7MJPJy0o9vGJt0ABudNrNms3yWAABOm5ouBPpq9CqQTOqDXA
         24Zg==
X-Gm-Message-State: APuU4Z8Qjf3JfHlFUP/tjqpTSWZLZ/GbX8cYnKLEb9ej/u+XjWV+bi8X
	s+5KfwZYat/HOjBAkWnPo0himIa8fYwMngsIiyBzV/7ujcYmDRl4vo2d
X-Gm-Gg: AZFdTZfcYs2AMABDRDxgmu/uw68vJRvFtz79l99Tkhl1ehamurKkNQOO++PAE++GJc2
	fNA2kihBIEKt4lgV3C5xY3cjOYFI6apxbTc8/skvzIn0o+7AhP2zqOkh8NvkbfatAovg0Sa3Sw0
	6eoRwg84ptYBuFz6ixfjoG5URpN2Nw5UO7LVlbytpT8yAAQdPkslbvr1NVOJDdlTuvXAyGNub8g
	XmS+68Hu15MEvWd06jqGIDlRAYwdrF6YgKkQkxVIdqfkdHcPiDYDk0aZcui6ija3WdZE5EAeEf2
	ZF12PvApu1unKTq9CJPGsn6gqv4vMjYnn83ic0MsbN5dI8BmZK+H9NyhgIE8O9/qgvemx6k8RP7
	Z4JrZHf9r/23pEvzkQCqGZ9vzbn3mR3R0YeAoMhTRrOp4fVzzdPz1+Pct604LSCt2EGYkyB5Xjc
	kxBelt3O/4n9iuKHCHOfHMBSNwx1/eRIzLVtGavfFCSx+klmvVQjqUNqZ4FkreYn+T+QKa56vvX
	GZz5nh+WTksVIOyszeMQoGTrn74XozRt5JI6KhItDRjyVLHQu046bKDU9SA2F6Peg1dzPArhn5t
	NkivkOASRruqpgBV/cWPo2hkNJO8cKjI2nGUnEHLrGtjLZgyoQ==
X-Received: by 2002:a05:7022:b189:20b0:1b2:4e29:92f4 with SMTP id a92af1059eb24-1b5d1a4dce0mr710131c88.39.1796299814702;
        Thu, 03 Dec 2026 04:10:14 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:14 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v6 1/6] platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as off
Date: Thu,  3 Dec 2026 20:06:59 +0800
Message-ID: <20261203120704.41431-2-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

The EC keyboard backlight level 3, which selects the auto mode, is
passed to the LED classdev verbatim by kbdlight_sysfs_get().  The LED
then reports a brightness of 3 with max_brightness 2, both through the
brightness sysfs attribute and through brightness_hw_changed
notifications.

This is not only cosmetic.  According to a report on a ThinkPad X9-14
Gen 1, UPower 1.91.x treats the out-of-range value as invalid and stops
watching brightness_hw_changed, so the desktop no longer follows the
Fn+Space hotkey after auto mode has been entered.

The auto mode is not a brightness level.  Report it as 0, which is
within the exported brightness range, in a new helper,
kbdlight_level_to_brightness(), as ideapad-laptop does for its auto
mode.

Fixes: bb28f3d51ff5 ("thinkpad_acpi: Add support for keyboard backlight")
Reported-by: Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Closes: https://lore.kernel.org/r/CAENjc+w0Rqy=kDSew7XtNJCSvyPiXPJ5faWdmCr5RGYFhpunCA@mail.gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>

---
With this patch on its own, on kernels that still use the LED core
suspend/resume path, a backlight that went to sleep in auto mode comes
back off after resume; before, it came back in auto mode, since that
path wrote the unmapped value back.  The rest of this series restores
the level the EC had.
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad..31d3721bb 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5102,6 +5102,9 @@ static struct ibm_struct video_driver_data = {
  * Keyboard backlight subdriver
  */
 
+/* EC level that selects the auto mode for the keyboard backlight */
+#define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
+
 static enum led_brightness kbdlight_brightness;
 static DEFINE_MUTEX(kbdlight_mutex);
 
@@ -5135,6 +5138,15 @@ static int kbdlight_get_level(void)
 	return status & 0x3;
 }
 
+static int kbdlight_level_to_brightness(int level)
+{
+	/* Auto mode is not a brightness level; report it as off. */
+	if (level == TPACPI_KBD_LIGHT_AUTO_LEVEL)
+		return 0;
+
+	return level;
+}
+
 static bool kbdlight_is_supported(void)
 {
 	int status = 0;
@@ -5194,7 +5206,7 @@ static enum led_brightness kbdlight_sysfs_get(struct led_classdev *led_cdev)
 	if (level < 0)
 		return 0;
 
-	return level;
+	return kbdlight_level_to_brightness(level);
 }
 
 static struct tpacpi_led_classdev tpacpi_led_kbdlight = {
-- 
2.56.1

