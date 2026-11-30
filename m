Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044532;
	b=wvhZpAG/Bw6iUQVCyMxOIzAyPIgjKF/nat2edK+0VUhzHH2W1bvZvdnE4QEQE+KfE/g3
	 1ZMSyJ205RjjPhOux1HWDVI1C3twN+fDPqnvaQWtqVNtpPKAd6O8EqBCSJg2W1ntk7lLv
	 /NXMVykAAftGCQmrwVoONskiT4tjrgRcQIchGY89xYzFKm7M+J0DDH11HSZPmmaRPCB+H
	 rU4DedRDUVpNxmsqUeG9iRF/HVXaESnMwc6h3Mf468uGPnZ7OXpS6IX9m3uXqWnZlnIgQ
	 GbcRxcxmhh6QyBoDjdW2p23t0/sLIiyPC+wxFNBIvOz1C06pKltEtAxJU55JPXHztSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
	b=tfiO7fRXDePBMzDbu52xqcLY7hbsBL47Wip1o9LxKDwUQTlejlL3/iswDFN/4rXo19QW
	 MV/V7R6VcBskywa5wPj0naCB0oiZyZK7JymxTnHZOFkxXPGnxZ/NQwM2K8g1ZRLc0Cn6w
	 kOxYWHdC+bXQ5/s5oWGipcMZlXl19hUtpzW+7z2aE7vgVc/EoBua5D1rg/orVc8DvwFUh
	 02RubmfPTXz+hmHEQ9DFv5g1bzWv8l8ia3cII9/ckCKjdkLqMESTZSxYmKoPBvonJ2j4b
	 dbthS2/VFX8ap7Gu/CP9Yb4JJAynpPfcBWSApVdTXv8fvbkyV9DiHNIYG5gV3Ta97Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usPuMeB8;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FCD606A325
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FCD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usPuMeB8
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1287977eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044531; x=1796649331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=usPuMeB8jLqpNA0U6qdwqkD5OgkoPP5NAe6b+fofAYnZ572RzTturJlYUIm4bo/233
         h0jz0X2AJggSzlKvOPepyVa3l5nSDhWLBYZj9SyIIbOVBIG6mij4IzS37e7oaBsT2glZ
         fQWMK+f0Qwbmfomt0GpwqC4jL4Gizd5WVmD3KarcUEaJJABmjf+rdNyLsMfLHSxTBMpE
         QrRWpJK0I7oX3tzJlDW0ENj6470mVajb06ACsyQF8nmGOLSlxQAqicg4hRwxua0FMIsX
         nxbma8dgJuU0EImUvbOs6FFWupQ6VE23KAYaYLu4V93OxfZBC0FvTLbenWIIMzCEVa3d
         h5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044531; x=1796649331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqHqP0M5aeqeZ2PfbDkv9TVYu8OFTFAdbK8RTzQzPGM=;
        b=dzgiMcenTTc+1b6+T22v7aFvP9nVrGjL4jVkEPs7v6nMFC2aw4H60EHtOOR4+Me2CK
         KacCVipFm2VqcGIEZjSF/nSW36TSg87qQNlkKFHe8GMinM25tFntyX6mSg1JeQLDE69P
         ZgBZvYOiV0kfIK/v31WXHfa0TbVdzmzfwa+yt1Pny7hb7rzZoJeut5aVjoI/jnyur0xT
         rFbyDXCK3pcp/3NNkn4vCEPi6BTr71P55hbOerxRTj1bQoIjrTInjYuXEEy4PB/sfjaw
         pU4wvidNft1MTzZLfsTmVP4+gQeUOdOwkyP3lkKycvESlodbKnRllktN0vMxOPZyFPga
         c8Ug==
X-Gm-Message-State: APuU4Z+sbWdM7Jd7r7sHqjVKBmopeggqopuIQ5ZZ5xNRh8xs8IwzFU6g
	Z7vz1PJXkILTopZbxZYa3UDEHtR2x7ds7qSoDSyqWxJl/CAHEQVig16m
X-Gm-Gg: AZFdTZdfDoKKGHIamB0ur37WlMYXj/Qp0t+VfZW1L7aOSulaKUxFwuvUS2N9ddxivnH
	L5PMDncvqzZMsQxrjEE0+6oSVRDoV6zWAXMGMvYWXpmstmASRVJvdjCNuaPwPxJ+Wo5OLsvkk2M
	9P/bkPV7QZZBH2mzfTQ9CytVj487kjKtz5ftPtDQw+ryQtzVL8Ts608xkI+hfp/QhGDsZfxnYek
	pmfQPx0wkRcJ4bI1JvLRiexSovb2uvvjd6LD/OrpRL3Djm4QWRLQmkhd9fcJkPHMgwDZY2RjV/0
	/buhLZQfh680kW2pgKfezF7zmIZXHWoAGWDA3qlSeQzk7pDC9MkTLMCDemNRfoVQHbCtvSpc8hk
	oKq/YG8T0H0W0GVEOGBxfTWOQvppMpWOjtLmQJJga6yAwdCwJX1O9eJvBbTHnEzkEptgbPr1Llv
	uguWpqdC/X7d2UX8Tdf0BpMGdfA3q9Xo4WKzzo0CfDnN6HhL4tVuolk2vbEdbKYXPADD3Iw1mZg
	SbhJB400fVmczQprPB3PDZSRknmj1CH4W/3IUc2eQTTJelVv9adst1s10WPFLIUeeqtrpkZW6hW
	jEwVVNG8WYe4mTjnbIyLkE88U0fJaA==
X-Received: by 2002:a05:7300:a9c:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-386a8a1ade6mr25271509eec.1.1796044530717;
        Mon, 30 Nov 2026 05:15:30 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:15:30 -0800 (PST)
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
Subject: [PATCH v5 1/6] platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as off
Date: Mon, 30 Nov 2026 21:12:47 +0800
Message-ID: <20261130131252.80436-2-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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

