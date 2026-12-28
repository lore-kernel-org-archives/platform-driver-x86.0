Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462156;
	b=JlneiM5FlqPrNPvYUo8Lir0qcQh0lJ9M0Nc9QDB0QQb3dKVsbIYBiFuo75MuCVlGzCwz
	 Dr7EBtp5aasGLimE9IKWaWMSpwOdct26N+mfS/fhwGt36qxZX9HHlD+5ZdFblhOghkrFl
	 O8Tqcq0Sf6VDGan8Uf6wTnNIivdBOSoxDzcmJkempGuSDoT2DGtAkmK+EjwVEvC1tjcNQ
	 nKB6ggSJoQxIH8Cm1vjLPMOKcTysHMKGBSAUBoLS2de6MIJ6cqIbyHOGXuVGYvd2hg+Cb
	 FvcqEgrxNndAsafm7A2wN/2FiVoaDyKPkPKeefBBteZmgHcKElrjFhwf+3XB2fm22wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UoJuMymy65PRgKxho9wqGAHOf1nbHNx2VJnI4m9V4DQ=;
	b=iQCV0lG0Pcx1HGHdqdNzV/2QFy6bqxXBwGA86ivhT8YZifZMLLtgGHE/4JoPBczzgy5g
	 2ioMT4toDVeD87gwN9mOjxq1SevQoH3Wtoi1odI+/bTsmmyEBEce42uqTHe19kxm3JmoM
	 C0bnAvyw8rpFTkIMcGs78WyYzCESDPZ8zWRYEYGhh+zH+R5gEBAR94ZRP5bdJi9U5pXU+
	 WQ7PiMps185aa13xyF7PZ9wq/+p7IJzmBqLEZ28/Y4W1TqcumHwggKOkXjXUryVjb0afx
	 4J2sbDXZnOL7XuDucRwSxbhNnKelcjOMASWvTIazLwysYVevkEBNRiHuLwxZj2PWUdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIoYpbDJ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0C4606A684
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0C4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIoYpbDJ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so9399993eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 04:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462155; x=1799066955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoJuMymy65PRgKxho9wqGAHOf1nbHNx2VJnI4m9V4DQ=;
        b=mIoYpbDJKjMCR6YejQYDq5T9YCUL9U7CKNVwq/kYzjaRR0BzGwArXl5HXKJpgF3P65
         eouLdO3J/GcuuYmmorCD/S/DU9Mdd3OulFDgbCY4LrCQ48tr7A9dx+eCW+ZB35jAc5UU
         eY/1ZBKXvJRU8D0G9FIM00wY/5Otkfhj2ZR73GieROyemd8Y+Oes3FNSt6/9sSlrSSqG
         5hve4VLJpeUoTD/A1/5EwhIxG6BMLt+77QTsLiXnnRZxIEjtrU4LoVwBA/9SxF74Znuk
         RoMf4l1KmB2jW1X0S+wzXPj5wtwORNnZ6IN2YOG2nXgZKDqo7ykvvCbUYqnRmUxhbtWn
         ChnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462155; x=1799066955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoJuMymy65PRgKxho9wqGAHOf1nbHNx2VJnI4m9V4DQ=;
        b=rS2Xi1HdzhEdSf85XOpnTYJkvGZjyCMvk9Ew12hb5LCNX/K6tcg8CKtVKm7yEOklru
         zuQ4DvyM7FkqNfH6Qu1+0eCWF+xW7c2ly3YAhI+SGqGbiT6fYcXstiG/JKxi0sp8FLmx
         5A5R6lUPtHTmdrJFEG+JZX1GiJEAvCQ9dERrBc0VBkKqh3KT1ryL29spwiYh/UkIDcvk
         8OzQ8yJVMbKGZCzAo+NKUZRHTkfEECFgmnkDmpVqUafd9ZCx4h9kCGObpFj35kHzRrtx
         eRYeRSPHVdC33Hd2qwidProXpk531xw2VbnmKBv85HWhaj6Vccg/UBbdBtwTsrN2ET0F
         /UNg==
X-Forwarded-Encrypted: i=1; AL+hErHfWAicluk1wnahFiqG9kB7U6ewiUuO1+Uc/ybzmARNy5jYOqL1vv8RT2goX2XoxtSmbzMJb9BSGz5zH+XG9YwVmzp/@vger.kernel.org
X-Gm-Message-State: AB4q+uGbev+fGVCLhgMTBPrCgSZ3XEg8RXV4q2FG9rXoOkezQYoRAki0
	MYUA9L9Q1R6ivq8uPyAjtCbl3iKe4kjXFHquoYgFI+Bj4TcL5d48r32Y
X-Gm-Gg: AZFdTZfFJfGi3naYBjRy9A4HcxlQENlI0eoobtWv8j4RMh5RGHydaKIplK1mO14NH+L
	p/DLtURuoZWMfFgPUam+/prtCxy52Glb5Ir3xqjWhZwdcHcXIS5jep5MmZO7dW1pO5JafJVvVF1
	Cs9ViZQKUaOJaNKuSswFapJ0WxWUNVJCokuxS71fQ09GRYKzc6nXXeyjO7mFNI9yZ4NOkoWyoOp
	oBDYjSOoUzIGUISgL6BDHcofZQ23xLLsm/PRN9xqaR4ncE3Wi1WcuYMyhuk70OTIODXhaQVhz8p
	z/NF2MFAJ88wPMFkoqIv/5Xfa5hcwP35WkKe3qL65T7OywH7yQ+EzCinG9iBXbPdcqqMItBbdvh
	TeFA0zsNhF42QxfJOtCUP37m1PYVwl+oznB9NzbbnRMNct7OrfqVH65VasBDVlWoOF+ECrAgem0
	jO8HobjzAQv0UBbO4H2rUN7gyALEbhzDYeOSbMb5fC2szcnDQPuN4jozq+Ii3CCB/YB7ll2MKy9
	KFU1hkGSZzMMus2puLTW5Crt+d0FW4q4WhL0RQ3L518Sn9/mCxMRPRmqqvOa91MKaPpyqouR07y
	+4iro1UDRDcXmf9dfSKtYtZvnix0xGdggRw4izKUXBjwmE8+d3JmUSsqJfHqFgRLN90J
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr31032299eec.26.1798462155320;
        Mon, 28 Dec 2026 04:49:15 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm27366906eec.6.2026.12.28.04.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:49:15 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Chen Yu <yu.c.chen@intel.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/surface: surfacepro3_button: Report a power press that woke the system
Date: Mon, 28 Dec 2026 08:49:06 -0400
Message-ID: <20261228124906.2840826-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a Surface Pro 3 (MSHW0028), one press of the power button after the
screen timed out often leaves the screen dark, and it takes several
presses to turn it on. While the driver is suspended,
surface_button_notify() signals the PM core on a press and reports no
key, and resume only clears the flag. The press wakes the system, or
aborts a suspend still in progress ("Abort: Last active Wakeup Source:
MSHW0028:00"), but userspace never sees a key, counts no user activity
and suspends again about 200 ms later.

Remember a power press that came while suspended and report it on
resume as one KEY_WAKEUP press and release, as the ACPI button driver
does for the power button in acpi_button_resume(). Volume and Home
presses still only wake the system.

Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---

Notes:
    Tested on a Surface Pro 3 by a user of a downstream 7.2.15 based kernel
    that carries this change: "Surface Pro 3/4 Buttons" now advertises
    KEY_WAKEUP, and after an s2idle cycle one short power button press
    turns the screen on, with no new suspend right after it. Volume
    presses during sleep still do not turn the screen on.
    
    On linux-next itself the change was only compile checked.

 drivers/platform/surface/surfacepro3_button.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/surface/surfacepro3_button.c b/drivers/platform/surface/surfacepro3_button.c
index b38aa0100..3ce2061b0 100644
--- a/drivers/platform/surface/surfacepro3_button.c
+++ b/drivers/platform/surface/surfacepro3_button.c
@@ -70,6 +70,8 @@ struct surface_button {
 	char phys[32];			/* for input device */
 	unsigned long pushed;
 	bool suspended;
+	/* a power press woke the system, or aborted its suspend */
+	bool wake_press;
 };
 
 static void surface_button_notify(acpi_handle handle, u32 event, void *data)
@@ -121,8 +123,16 @@ static void surface_button_notify(acpi_handle handle, u32 event, void *data)
 		return;
 	if (pressed)
 		pm_wakeup_dev_event(dev, 0, button->suspended);
-	if (button->suspended)
+	if (button->suspended) {
+		/*
+		 * The press is not reported while suspended, so userspace
+		 * would not know the power button woke the system and puts
+		 * it back to sleep: resume reports it as KEY_WAKEUP.
+		 */
+		if (pressed && key_code == KEY_POWER)
+			WRITE_ONCE(button->wake_press, true);
 		return;
+	}
 	input_report_key(input, key_code, pressed?1:0);
 	input_sync(input);
 }
@@ -141,6 +151,12 @@ static int surface_button_resume(struct device *dev)
 	struct surface_button *button = dev_get_drvdata(dev);
 
 	button->suspended = false;
+	if (xchg(&button->wake_press, false)) {
+		input_report_key(button->input, KEY_WAKEUP, 1);
+		input_sync(button->input);
+		input_report_key(button->input, KEY_WAKEUP, 0);
+		input_sync(button->input);
+	}
 	return 0;
 }
 #endif
@@ -219,6 +235,7 @@ static int surface_button_probe(struct platform_device *pdev)
 	input->id.bustype = BUS_HOST;
 	input->dev.parent = &pdev->dev;
 	input_set_capability(input, EV_KEY, KEY_POWER);
+	input_set_capability(input, EV_KEY, KEY_WAKEUP);
 	input_set_capability(input, EV_KEY, KEY_LEFTMETA);
 	input_set_capability(input, EV_KEY, KEY_VOLUMEUP);
 	input_set_capability(input, EV_KEY, KEY_VOLUMEDOWN);
-- 
2.56.1

