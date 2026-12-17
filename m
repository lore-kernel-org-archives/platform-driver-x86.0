Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496890;
	b=cAqh+ejR30PdSfzyX7QRhmOSxsO5bAwfJNGbjb0jKiaRsQuZXYt6V6jLMqd/GmAXiWja
	 XgPla4e+t2tponqHtEf8SAvjC4XJkh2UBigYoK5brxJuPBzwyLwSw3+0/GBFJ2NqofALU
	 3egwi4sjof3v/nBVLzsG1CHJYCiRib4aBBcNeMvO29vBVYufGszl7cNGwdoZpers7Qppj
	 HnJZLNTMUnZg7aX7IhJW+gPH6V4jFoOhg4X5ivy+DMP98L5lrIDha2GS4F4yCsNYoeM2T
	 KVFPC4INwp8yA9/cFHQ0xWHCQiIWO1SVaGH2I9HQREeOJ/76yyu3IB0Qf8nab0vN2cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496890;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=uU4p+sbDaM2ODcm7jXQ4I1l+aXnNVqjprpdyAOzXb1k=;
	b=U17Venuwq93F0DiyVK46L6TdVSCp1U2hXaYHGPjeG/IedLK8YuwTrG18WacELV3A79oG
	 bQwUk9TwsVUn2nwiANBGW/ymdzEVDoS7RnVXRBpc+FSRao42ohatoQPCAHD4GD4CUl2RQ
	 kBKtVNTM56L05sy1ONw3YwzxJR48COlxRgTMNgo7gjRf+kUkabL8k1RMFf/KWKjZrQa0T
	 7cMZtBTCCwScq8RLifdHrjCCbV02mzFToKQ5k+1vHTGvSQd4BPFwRVtui/oHzyHPPeKac
	 ry99T5FFsGm6/mguzhkQKTF5a59f5+JCrTDkGDOWQk0ULmU2Vivq1xebWLtp4Y/uGFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=Sd0TPAbH;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07BE606A6AC;
	Thu, 17 Dec 2026 08:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07BE606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=Sd0TPAbH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496815;
	bh=uU4p+sbDaM2ODcm7jXQ4I1l+aXnNVqjprpdyAOzXb1k=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Sd0TPAbH/Ulo6WZ8g3g/+tEBsl95pPFwq6QgXaqtc2K53ATa6p8pGf3z7lJ1NNBvC
	 QfB/wq4YU57j3qP5z8eRxgMQO4fO4Mdmkro/Y8/LP14gmtOlN5MOnfLxsOg4zmkw6E
	 nVyN87kdbBw0F+Rm7VAdllSsJQg5WZex54CGtAsA=
X-QQ-mid: esmtpgz10t1797496807tbcefece9
X-QQ-Originating-IP: pSVslArBQeSjbmlcR5MzIcnr2vXUn2zzdBbVn9QZmic=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:40:05 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18039988194205491849
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 4/6] platform/x86: huawei-wmi: Use the bound HWMI device for commands
Date: Thu, 17 Dec 2026 16:39:51 +0800
Message-ID: <C14EE12A0480224F+20261217083953.231837-4-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OGRTx1KypL8CZ9vW9ikoDhscME2bdF2oodDPAN0KLhPCGMbVkDJWt8Hd
	lon3Vh9IXXc3Kj7FYpzQlIjXkqjOgs+f2rIT4PbcsGbZtXAi9IdYGfpkrS6PLPjbrt/tkHe
	lH0g263VwN+D2o/H0bbBw06dF9hqWmxmeiWHSa9OFmyhlqo5exM0/AJhJ/aSzLNR6UpIHLy
	DVQ9378O7BSmyPKNsEyZT4KnhXseA1YI8TX48JVmsgT6ETxN2TJThhzEhFwpvmzJkgVR9BN
	t1ozkdwjSv1ekXyqLTiqwC/aKvoH+/UWi8pSG0nvb2bjms4JpjU4nKmdBSBXVit6oW78yit
	kjoHkoaDCRw2QQQcDOkvRnU0qWbA1vtNGR8E18Rj3y60vjocfMpx3/kYRiKmBOGc6358U1s
	zY8H8Oi539QkgMeU6ubo3KeMGLMRuhNPOWW5h85jI36b49hq9cfBNDdfwr0Ptxb7wfLNwHh
	YSSUzqnTq5FDVUZ2khzXzSso17Pn9rOEo4AhAy6p5RE9fPiLA7VMkyv5BpLKgktWgTGHqf0
	S0DZgD8cAl4sfE+HruYItiK32oYlx4Ub0HWYQr/kBd8xKbAyBmql5ihYHmY5AYTTE4p5vqY
	7TIMuyca6aUQk3sIYoru31IPOEmG1pWOKENFB9jUC3iK0HRWUrypiJDprvDIlkfnyEQ7NpP
	NYlPJfCDCXoD37Dyh5qm6mME9vPv2bACq3XIPiiEDJBtlWxMqhjqKIl4QHTlSnejYd/FwCA
	XnH8jOd6SUW3gT8qQZ6FnZt3UyHPnM7sAilvIvVb29Yv42rgq88OcP6D4LDa1SeOyLSFgf7
	K4tC6f7u0H59uvZ10UqeA/fP0tW58pCc3hW+Eq3Yt9CPAwD3p0DHe9FR6GMSgjAWj3XUjZ9
	v8JQ62Su7B8AhBn3cYZoSXo6cjGCVfJKU41unQRSn6R5MjWbFWpjcJJk2/Kez7RxMijVz3K
	I1QHwQNj0bDHzYcM4++rpwJGaRbzKqF+F8qDkhX3AAXt+rAquBlkjr/5nKxxsuv6fCaSAqr
	9pSb9tJckMmyLyL7vdgsuGVx+3XkTuOHhaHwdS9g==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Bind the method GUID and keep the controller alive for the lifetime
of that binding. Keep sysfs and LED parents on the platform device,
but tie LED cleanup to the method device. Remove the battery hook and
other controls before clearing the platform driver data.

Use wmidev_invoke_method() on the bound device. The WMI core flattens
both reply formats into four reserved bytes, one status byte and
command data. Free each reply at the end of its own attempt. Retry
once on nonzero status under the same mutex.

Return the number of data bytes copied. Excluding the status leaves
up to 255 data bytes in a 256-byte result. Convert the callers together
so none can mistake a positive length for an error.

  - Read keyboard brightness at payload offset 1. The write argument
    still uses offset 2.
  - Require the complete four-byte charge mode and preserve its
    parameter under the same lock as the write. Locate the two
    threshold bytes before trailing zero padding.
  - Decode the first nonzero Fn Lock byte. A nonempty all-zero reply
    still reports -1. Preserve the old value minus one for unknown
    encodings. Reject an empty payload.

Debugfs still uses the old helper for raw ACPI objects.

OpenAI Codex helped with the code, changelog and QEMU tests.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 381 +++++++++++++++---------------
 1 file changed, 195 insertions(+), 186 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index d23f32c0f..27614dfa5 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -32,9 +32,6 @@
 #define WMI0_EXPENSIVE_GUID "39142400-C6A3-40FA-BADB-8A2652834100"
 #define WMI0_EVENT_GUID "59142400-C6A3-40FA-BADB-8A2652834100"
 
-/* Size of the buffer returned by HWMI, byte 0 is the return status */
-#define HWMI_BUF_SIZE			0x100
-
 /* HWMI commands */
 
 enum {
@@ -52,8 +49,8 @@ enum {
 /* The EC stores the keyboard backlight level doubled: off/low/high = 0/2/4. */
 #define KBD_BACKLIGHT_MAX		2
 #define KBD_BACKLIGHT_STEP		2
-/* Level byte in the \GLIV result (KBLL) and in the \SLIV argument (SOCP) */
-#define KBD_BACKLIGHT_GET_LEVEL_OFFSET	2
+/* The \GLIV payload excludes the status byte. \SLIV takes the full argument. */
+#define KBD_BACKLIGHT_GET_LEVEL_OFFSET	1
 #define KBD_BACKLIGHT_SET_LEVEL_OFFSET	2
 
 union hwmi_arg {
@@ -76,6 +73,7 @@ struct huawei_wmi_debug {
 };
 
 struct huawei_wmi {
+	struct wmi_device *wdev;
 	bool battery_available;
 	bool charge_mode_available;
 	bool fn_lock_available;
@@ -88,8 +86,6 @@ struct huawei_wmi {
 	struct mutex wmi_lock;
 };
 
-static struct huawei_wmi *huawei_wmi;
-
 /* The existing platform device owns the system-wide userspace paths. */
 static struct platform_device *huawei_pdev;
 
@@ -202,96 +198,48 @@ static int huawei_wmi_call(struct huawei_wmi *huawei,
 	return 0;
 }
 
-/* HWMI takes a 64 bit input and returns either a package with 2 buffers, one of
- * 4 bytes and the other of 256 bytes, or one buffer of size 0x104 (260) bytes.
- * The first 4 bytes are ignored, we ignore the first 4 bytes buffer if we got a
- * package, or skip the first 4 if a buffer of 0x104 is used. The first byte of
- * the remaining 0x100 sized buffer has the return status of every call. In case
- * the return status is non-zero, we return -ENODEV but still copy the returned
- * buffer to the given buffer parameter (buf).
- */
-static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
-{
-	struct huawei_wmi *huawei = huawei_wmi;
-	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
-	struct acpi_buffer in;
-	union acpi_object *obj;
-	size_t len;
-	int err, i;
+/* Both HWMI reply formats start with four reserved bytes and a status. */
+struct hwmi_reply {
+	u8 reserved[4];
+	u8 status;
+	u8 data[];
+};
 
-	in.length = sizeof(arg);
-	in.pointer = &arg;
+/* The HWMI result buffer includes its one-byte status. */
+#define HWMI_RESULT_SIZE	0x100
+#define HWMI_MAX_DATA_SIZE	(HWMI_RESULT_SIZE - sizeof_field(struct hwmi_reply, status))
 
-	/* Some models require calling HWMI twice to execute a command. We evaluate
-	 * HWMI and if we get a non-zero return status we evaluate it again.
-	 */
-	for (i = 0; i < 2; i++) {
-		err = huawei_wmi_call(huawei, &in, &out);
-		if (err)
-			goto fail_cmd;
-
-		obj = out.pointer;
-		if (!obj) {
-			err = -EIO;
-			goto fail_cmd;
-		}
+/* Return the number of command data bytes copied, or a negative errno. */
+static int huawei_wmi_cmd(struct huawei_wmi *huawei, u64 arg, u8 *buf, size_t buflen)
+{
+	struct wmi_buffer in = { .length = sizeof(arg), .data = &arg };
+	int i;
 
-		switch (obj->type) {
-		/* Models that implement both "legacy" and HWMI tend to return a 0x104
-		 * sized buffer instead of a package of 0x4 and 0x100 buffers.
-		 */
-		case ACPI_TYPE_BUFFER:
-			if (obj->buffer.length == 0x104) {
-				// Skip the first 4 bytes.
-				obj->buffer.pointer += 4;
-				len = 0x100;
-			} else {
-				dev_err(huawei->dev, "Bad buffer length, got %d\n", obj->buffer.length);
-				err = -EIO;
-				goto fail_cmd;
-			}
+	lockdep_assert_held(&huawei->wmi_lock);
+	for (i = 0; i < 2; i++) {
+		struct wmi_buffer out;
+		size_t len;
+		int err;
 
-			break;
-		/* HWMI returns a package with 2 buffer elements, one of 4 bytes and the
-		 * other is 256 bytes.
-		 */
-		case ACPI_TYPE_PACKAGE:
-			if (obj->package.count != 2) {
-				dev_err(huawei->dev, "Bad package count, got %d\n", obj->package.count);
-				err = -EIO;
-				goto fail_cmd;
-			}
-
-			obj = &obj->package.elements[1];
-			if (obj->type != ACPI_TYPE_BUFFER) {
-				dev_err(huawei->dev, "Bad package element type, got %d\n", obj->type);
-				err = -EIO;
-				goto fail_cmd;
-			}
-			len = obj->buffer.length;
+		err = wmidev_invoke_method(huawei->wdev, 0, 1, &in, &out,
+					   sizeof(struct hwmi_reply));
+		if (err)
+			return err;
 
-			break;
-		/* Shouldn't get here! */
-		default:
-			dev_err(huawei->dev, "Unexpected obj type, got: %d\n", obj->type);
-			err = -EIO;
-			goto fail_cmd;
-		}
+		struct hwmi_reply *reply __free(kfree) = out.data;
 
-		if (!*obj->buffer.pointer)
-			break;
-	}
+		/* Some machines require a second call after a nonzero status. */
+		if (reply->status)
+			continue;
 
-	err = (*obj->buffer.pointer) ? -ENODEV : 0;
+		len = min(buflen, out.length - sizeof(*reply));
+		if (len)
+			memcpy(buf, reply->data, len);
 
-	if (buf) {
-		len = min(buflen, len);
-		memcpy(buf, obj->buffer.pointer, len);
+		return len;
 	}
 
-fail_cmd:
-	kfree(out.pointer);
-	return err;
+	return -ENODEV;
 }
 
 /* LEDs */
@@ -299,6 +247,8 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 		enum led_brightness brightness)
 {
+	struct huawei_wmi *huawei = container_of(led_cdev, struct huawei_wmi, cdev);
+
 	/* This is a workaround until the "legacy" interface is implemented. */
 	if (quirks && quirks->ec_micmute) {
 		char *acpi_method;
@@ -340,10 +290,16 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 		arg.cmd = MICMUTE_LED_SET;
 		arg.args[2] = brightness;
 
-		return huawei_wmi_cmd(arg.cmd, NULL, 0);
+		guard(mutex)(&huawei->wmi_lock);
+		return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 	}
 }
 
+static void huawei_wmi_led_unregister(void *data)
+{
+	led_classdev_unregister(data);
+}
+
 static void huawei_wmi_leds_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
@@ -352,33 +308,39 @@ static void huawei_wmi_leds_setup(struct device *dev)
 	huawei->cdev.max_brightness = 1;
 	huawei->cdev.brightness_set_blocking = &huawei_wmi_micmute_led_set;
 	huawei->cdev.default_trigger = "audio-micmute";
-	huawei->cdev.dev = dev;
 	huawei->cdev.flags = LED_CORE_SUSPENDRESUME;
 
-	devm_led_classdev_register(dev, &huawei->cdev);
+	if (!led_classdev_register(dev, &huawei->cdev))
+		devm_add_action_or_reset(&huawei->wdev->dev, huawei_wmi_led_unregister,
+					 &huawei->cdev);
 }
 
 /* Keyboard backlight */
 
 static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led_cdev)
 {
-	u8 ret[HWMI_BUF_SIZE];
+	struct huawei_wmi *huawei = container_of(led_cdev, struct huawei_wmi, kbd_cdev);
+	u8 data[KBD_BACKLIGHT_GET_LEVEL_OFFSET + 1];
+	int len;
 
-	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret)))
-		return 0;
+	scoped_guard(mutex, &huawei->wmi_lock)
+		len = huawei_wmi_cmd(huawei, KBD_BACKLIGHT_GET, data, sizeof(data));
+	if (len <= KBD_BACKLIGHT_GET_LEVEL_OFFSET)
+		return LED_OFF;
 
-	return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_STEP;
+	return data[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_STEP;
 }
 
 static int huawei_wmi_kbd_backlight_set(struct led_classdev *led_cdev,
 					enum led_brightness brightness)
 {
-	union hwmi_arg arg;
+	struct huawei_wmi *huawei = container_of(led_cdev, struct huawei_wmi, kbd_cdev);
+	union hwmi_arg arg = { .cmd = KBD_BACKLIGHT_SET };
 
-	arg.cmd = KBD_BACKLIGHT_SET;
 	arg.args[KBD_BACKLIGHT_SET_LEVEL_OFFSET] = brightness * KBD_BACKLIGHT_STEP;
 
-	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
 static void huawei_wmi_kbd_backlight_setup(struct device *dev)
@@ -388,15 +350,19 @@ static void huawei_wmi_kbd_backlight_setup(struct device *dev)
 	if (!quirks || !quirks->kbd_backlight)
 		return;
 
-	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, NULL, 0))
-		return;
+	scoped_guard(mutex, &huawei->wmi_lock) {
+		if (huawei_wmi_cmd(huawei, KBD_BACKLIGHT_GET, NULL, 0))
+			return;
+	}
 
 	huawei->kbd_cdev.name = "platform::kbd_backlight";
 	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
 	huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
 	huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
 
-	devm_led_classdev_register(dev, &huawei->kbd_cdev);
+	if (!led_classdev_register(dev, &huawei->kbd_cdev))
+		devm_add_action_or_reset(&huawei->wdev->dev, huawei_wmi_led_unregister,
+					 &huawei->kbd_cdev);
 }
 
 /* Battery protection */
@@ -431,28 +397,27 @@ union hwmi_charge_mode_arg {
 	};
 };
 
-static int huawei_wmi_charge_mode_get(struct hwmi_charge_mode *values)
+static int huawei_wmi_charge_mode_get(struct huawei_wmi *huawei, struct hwmi_charge_mode *values)
 {
-	u8 ret[HWMI_BUF_SIZE] = {};
-	int err;
-
-	err = huawei_wmi_cmd(BATTERY_CHARGE_MODE_GET, ret, sizeof(ret));
-	if (err)
-		return err;
+	int len;
 
-	/* Skip the status byte. */
-	memcpy(values, &ret[1], sizeof(*values));
+	len = huawei_wmi_cmd(huawei, BATTERY_CHARGE_MODE_GET, (u8 *)values, sizeof(*values));
+	if (len < 0)
+		return len;
+	if (len < sizeof(*values))
+		return -ENODATA;
 
 	return 0;
 }
 
-static int huawei_wmi_charge_mode_set(int start, int end)
+static int huawei_wmi_charge_mode_set(struct huawei_wmi *huawei, int start, int end)
 {
 	union hwmi_charge_mode_arg arg = { .cmd = BATTERY_CHARGE_MODE_SET };
 	int err;
 
 	/* Keep the parameter byte reported by the firmware. */
-	err = huawei_wmi_charge_mode_get(&arg.values);
+	guard(mutex)(&huawei->wmi_lock);
+	err = huawei_wmi_charge_mode_get(huawei, &arg.values);
 	if (err)
 		return err;
 
@@ -463,18 +428,23 @@ static int huawei_wmi_charge_mode_set(int start, int end)
 	arg.values.start = start;
 	arg.values.end = end;
 
-	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
+#define HWMI_BATTERY_THRESHOLD_PAIR_SIZE	2
+
 static int huawei_wmi_battery_get(struct huawei_wmi *huawei, int *start, int *end)
 {
-	u8 ret[HWMI_BUF_SIZE];
-	int err, i, s, e;
+	u8 data[HWMI_MAX_DATA_SIZE];
+	int len, s, e;
+
+	guard(mutex)(&huawei->wmi_lock);
 
 	if (huawei->charge_mode_available) {
 		struct hwmi_charge_mode values;
+		int err;
 
-		err = huawei_wmi_charge_mode_get(&values);
+		err = huawei_wmi_charge_mode_get(huawei, &values);
 		if (err)
 			return err;
 
@@ -489,16 +459,17 @@ static int huawei_wmi_battery_get(struct huawei_wmi *huawei, int *start, int *en
 		}
 	}
 
-	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
-	if (err)
-		return err;
+	len = huawei_wmi_cmd(huawei, BATTERY_THRESH_GET, data, sizeof(data));
+	if (len < 0)
+		return len;
+	if (len < HWMI_BATTERY_THRESHOLD_PAIR_SIZE)
+		return -ENODATA;
 
-	/* Find the last two non-zero values. Return status is ignored. */
-	i = ARRAY_SIZE(ret) - 1;
-	do {
-		s = ret[i - 1];
-		e = ret[i];
-	} while (i > 2 && !ret[i--]);
+	/* The threshold pair can be followed by zero padding. */
+	while (len > HWMI_BATTERY_THRESHOLD_PAIR_SIZE && !data[len - 1])
+		len--;
+	s = data[len - HWMI_BATTERY_THRESHOLD_PAIR_SIZE];
+	e = data[len - 1];
 
 	/* A 0/0 pair means that charging is not limited. */
 	if (huawei->charge_mode_available && !s && !e)
@@ -521,7 +492,7 @@ static int huawei_wmi_battery_set(struct huawei_wmi *huawei, int start, int end)
 		return -EINVAL;
 
 	if (huawei->charge_mode_available)
-		return huawei_wmi_charge_mode_set(start, end);
+		return huawei_wmi_charge_mode_set(huawei, start, end);
 
 	arg.cmd = BATTERY_THRESH_SET;
 	arg.args[2] = start;
@@ -540,9 +511,8 @@ static int huawei_wmi_battery_set(struct huawei_wmi *huawei, int start, int end)
 		msleep(1000);
 	}
 
-	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
-
-	return err;
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
 /*
@@ -692,10 +662,11 @@ static void huawei_wmi_battery_setup(struct device *dev)
 	 * Some HWMI dispatchers may report success for unknown functions, and
 	 * a stub \GBCM would return only zeroes.
 	 */
-	huawei->charge_mode_available = acpi_has_method(NULL, "\\GBCM") &&
-					acpi_has_method(NULL, "\\SBCM") &&
-					!huawei_wmi_charge_mode_get(&values) &&
-					memchr_inv(&values, 0, sizeof(values));
+	if (acpi_has_method(NULL, "\\GBCM") && acpi_has_method(NULL, "\\SBCM")) {
+		guard(mutex)(&huawei->wmi_lock);
+		huawei->charge_mode_available = !huawei_wmi_charge_mode_get(huawei, &values) &&
+						memchr_inv(&values, 0, sizeof(values));
+	}
 	huawei->battery_available = true;
 	if (huawei_wmi_battery_get(huawei, NULL, NULL)) {
 		huawei->battery_available = false;
@@ -719,6 +690,7 @@ static void huawei_wmi_battery_exit(struct device *dev)
 /* Fn lock */
 
 /* GFRS byte[1] / SFRS byte[2] (FRSR) fn-lock state values */
+#define FN_LOCK_UNDEFINED	0
 #define FN_LOCK_OFF		1
 #define FN_LOCK_ON		2
 #define FN_LOCK_ACPI_STAT_OK	0
@@ -806,31 +778,45 @@ static int huawei_acpi_fn_lock_set(int on)
 	return 0;
 }
 
-static int huawei_wmi_fn_lock_get(int *on)
+static int huawei_wmi_fn_lock_get(struct huawei_wmi *huawei, int *on)
 {
-	u8 ret[HWMI_BUF_SIZE] = { 0 };
-	int err, i;
+	u8 data[HWMI_MAX_DATA_SIZE];
+	int len;
 
-	/* Newer models: use direct ACPI \GFRS method */
 	if (acpi_has_method(NULL, "\\GFRS"))
 		return huawei_acpi_fn_lock_get(on);
 
-	/* WMI fallback */
-	err = huawei_wmi_cmd(FN_LOCK_GET, ret, sizeof(ret));
-	if (err)
-		return err;
+	scoped_guard(mutex, &huawei->wmi_lock)
+		len = huawei_wmi_cmd(huawei, FN_LOCK_GET, data, sizeof(data));
+	if (len < 0)
+		return len;
+	if (!len)
+		return -ENODATA;
 
-	/* Find the first non-zero value. Return status is ignored. */
-	i = 1;
-	do {
-		if (on)
-			*on = ret[i] - 1; // -1 undefined, 0 off, 1 on.
-	} while (i < 0xff && !ret[i++]);
+	if (on) {
+		const u8 *state = memchr_inv(data, 0, len);
+
+		switch (state ? *state : FN_LOCK_UNDEFINED) {
+		case FN_LOCK_UNDEFINED:
+			*on = -1;
+			break;
+		case FN_LOCK_OFF:
+			*on = 0;
+			break;
+		case FN_LOCK_ON:
+			*on = 1;
+			break;
+		default:
+			/* Preserve the legacy sysfs value for unknown encodings. */
+			*on = *state - 1;
+			break;
+		}
+	}
 
 	return 0;
 }
 
-static int huawei_wmi_fn_lock_set(int on)
+static int huawei_wmi_fn_lock_set(struct huawei_wmi *huawei, int on)
 {
 	union hwmi_arg arg;
 
@@ -842,7 +828,8 @@ static int huawei_wmi_fn_lock_set(int on)
 	arg.cmd = FN_LOCK_SET;
 	arg.args[2] = on ? FN_LOCK_ON : FN_LOCK_OFF;
 
-	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
 static ssize_t fn_lock_state_show(struct device *dev,
@@ -851,7 +838,7 @@ static ssize_t fn_lock_state_show(struct device *dev,
 {
 	int err, on;
 
-	err = huawei_wmi_fn_lock_get(&on);
+	err = huawei_wmi_fn_lock_get(dev_get_drvdata(dev), &on);
 	if (err)
 		return err;
 
@@ -868,7 +855,7 @@ static ssize_t fn_lock_state_store(struct device *dev,
 			on < 0 || on > 1)
 		return -EINVAL;
 
-	err = huawei_wmi_fn_lock_set(on);
+	err = huawei_wmi_fn_lock_set(dev_get_drvdata(dev), on);
 	if (err)
 		return err;
 
@@ -882,7 +869,7 @@ static void huawei_wmi_fn_lock_setup(struct device *dev)
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 
 	huawei->fn_lock_available = true;
-	if (huawei_wmi_fn_lock_get(NULL)) {
+	if (huawei_wmi_fn_lock_get(huawei, NULL)) {
 		huawei->fn_lock_available = false;
 		return;
 	}
@@ -1129,6 +1116,53 @@ static struct wmi_driver huawei_wmi_event_driver = {
 	.no_singleton = true,
 };
 
+/* The method device supplies the laptop-wide controls on the platform device. */
+static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
+{
+	struct device *dev = &huawei_pdev->dev;
+	struct huawei_wmi *huawei;
+
+	huawei = devm_kzalloc(&wdev->dev, sizeof(*huawei), GFP_KERNEL);
+	if (!huawei)
+		return -ENOMEM;
+
+	huawei->wdev = wdev;
+	huawei->dev = dev;
+	mutex_init(&huawei->wmi_lock);
+
+	dev_set_drvdata(&wdev->dev, huawei);
+	platform_set_drvdata(huawei_pdev, huawei);
+	huawei_wmi_leds_setup(dev);
+	huawei_wmi_kbd_backlight_setup(dev);
+	huawei_wmi_fn_lock_setup(dev);
+	huawei_wmi_battery_setup(dev);
+	huawei_wmi_debugfs_setup(dev);
+	return 0;
+}
+
+static void huawei_wmi_method_remove(struct wmi_device *wdev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(&wdev->dev);
+
+	huawei_wmi_debugfs_exit(huawei->dev);
+	huawei_wmi_battery_exit(huawei->dev);
+	huawei_wmi_fn_lock_exit(huawei->dev);
+	platform_set_drvdata(huawei_pdev, NULL);
+}
+
+static const struct wmi_device_id huawei_wmi_method_ids[] = {
+	{ HWMI_METHOD_GUID },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_method_ids);
+
+static struct wmi_driver huawei_wmi_method_driver = {
+	.driver.name = "huawei-wmi-method",
+	.id_table = huawei_wmi_method_ids,
+	.probe = huawei_wmi_method_probe,
+	.remove = huawei_wmi_method_remove,
+};
+
 static int huawei_wmi_probe(struct platform_device *pdev)
 {
 	int err;
@@ -1136,9 +1170,6 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	if (pdev != huawei_pdev)
 		return -ENODEV;
 
-	platform_set_drvdata(pdev, huawei_wmi);
-	huawei_wmi->dev = &pdev->dev;
-
 	err = wmi_driver_register(&huawei_wmi_keyblock_driver);
 	if (err)
 		return err;
@@ -1147,18 +1178,14 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	if (err)
 		goto err_unregister_keyblock;
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		mutex_init(&huawei_wmi->wmi_lock);
-
-		huawei_wmi_leds_setup(&pdev->dev);
-		huawei_wmi_kbd_backlight_setup(&pdev->dev);
-		huawei_wmi_fn_lock_setup(&pdev->dev);
-		huawei_wmi_battery_setup(&pdev->dev);
-		huawei_wmi_debugfs_setup(&pdev->dev);
-	}
+	err = wmi_driver_register(&huawei_wmi_method_driver);
+	if (err)
+		goto err_unregister_events;
 
 	return 0;
 
+err_unregister_events:
+	wmi_driver_unregister(&huawei_wmi_event_driver);
 err_unregister_keyblock:
 	wmi_driver_unregister(&huawei_wmi_keyblock_driver);
 	return err;
@@ -1167,32 +1194,21 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 static void huawei_wmi_remove(struct platform_device *pdev)
 {
 	wmi_driver_unregister(&huawei_wmi_event_driver);
+	wmi_driver_unregister(&huawei_wmi_method_driver);
 	wmi_driver_unregister(&huawei_wmi_keyblock_driver);
-
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		huawei_wmi_debugfs_exit(&pdev->dev);
-		huawei_wmi_battery_exit(&pdev->dev);
-		huawei_wmi_fn_lock_exit(&pdev->dev);
-	}
 }
 
 static struct platform_driver huawei_wmi_driver = {
-	.driver = {
-		.name = "huawei-wmi",
-	},
+	.driver.name = "huawei-wmi",
 	.probe = huawei_wmi_probe,
 	.remove = huawei_wmi_remove,
 };
 
-static __init int huawei_wmi_init(void)
+static int __init huawei_wmi_init(void)
 {
 	struct platform_device *pdev;
 	int err;
 
-	huawei_wmi = kzalloc_obj(struct huawei_wmi);
-	if (!huawei_wmi)
-		return -ENOMEM;
-
 	quirks = &quirk_unknown;
 	dmi_check_system(huawei_quirks);
 	if (battery_reset != -1)
@@ -1201,11 +1217,8 @@ static __init int huawei_wmi_init(void)
 		quirks->report_brightness = report_brightness;
 
 	pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE, NULL, 0);
-	if (IS_ERR(pdev)) {
-		err = PTR_ERR(pdev);
-		goto pdev_err;
-	}
-
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
 	huawei_pdev = pdev;
 
 	err = platform_driver_register(&huawei_wmi_driver);
@@ -1216,8 +1229,6 @@ static __init int huawei_wmi_init(void)
 
 err_unregister_pdev:
 	platform_device_unregister(huawei_pdev);
-pdev_err:
-	kfree(huawei_wmi);
 	return err;
 }
 
@@ -1225,13 +1236,11 @@ static void __exit huawei_wmi_exit(void)
 {
 	platform_driver_unregister(&huawei_wmi_driver);
 	platform_device_unregister(huawei_pdev);
-	kfree(huawei_wmi);
 }
 
 module_init(huawei_wmi_init);
 module_exit(huawei_wmi_exit);
 
-MODULE_ALIAS("wmi:"HWMI_METHOD_GUID);
 MODULE_AUTHOR("Ayman Bagabas <ayman.bagabas@gmail.com>");
 MODULE_DESCRIPTION("Huawei WMI laptop extras driver");
 MODULE_LICENSE("GPL v2");
-- 
2.55.0

