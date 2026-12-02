Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237026;
	b=5ABwkfZZuzoP4B635kpsMOtBooO66ARvCVPWFklJoZhn+Tz/IZpls0xmWPD8D0gSKj02
	 TkyiNA2ifUjpSw/ovMEB+mWWglXcZp0oWqsJha9FIVmgOVgwgKtcMdoZ68gVMJeXrKyZ/
	 5NAq8bfjWDwblqG2p0JoopkWC0zTqFULAjqiUJdLAbAn59CJlmmS31lJtZkMRz4UO2Mz9
	 umi6XRKj1IreiQLuGJmTY5AlbZFGAk0AI35+LzBifJvncrMvZculJYhxVGsPo2Hd7gOed
	 oj28jlgtRiyfNjrQ8FIHNFosv1/QqAIdQR0Cv1D+Oi0lcYwZnrbMkWlDOBXirKBHTJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kw4JJh5i0qCJaF9V3M7U/DgG7dUZAVuxO+u2ENuNeRA=;
	b=DXLHt3OtmljsEiIY6JNmzQPtzcOF97JKJzH8Q34QfBRSFlK2sedOJqJJGM9jdebz+K8e
	 ZpqpS0ero/C9f6DJ0xfwbOqIPr3jVRlxMiGV2rc/tdEteAefg47byLhrqXEIpxXrQSCWZ
	 +dZ+7Z1tXnfFaDO4hu00J5FZ0CjWPeRYYVkrxob8CQGEE+IVqG7FvvoVaZHsQunwJ6XK3
	 3xCjKBxmBSSpAHZZ/dnSZ6BgjMLa/qY0suirsU5GELJWG1ncBJO3PQnEKHvdMvHqP1yiv
	 y910qsk+u09BoMJ4+ob18yQYUt5YmnrXOzzx9oQA+iPvVixDG/zkuZtZtLs/6YGJFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uZLgr/o8";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F53606A695
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 18:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F53606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZLgr/o8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo99755f8f.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 02 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796237017; x=1796841817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kw4JJh5i0qCJaF9V3M7U/DgG7dUZAVuxO+u2ENuNeRA=;
        b=uZLgr/o83B/C0/lwQFY9G+XRqLL2LsbY0xCpu/tTRFTe9fHQpTM4pSaig/D6fEY2nW
         Lrn5pW2eSNsixrLsOnSLDsRqZN8v03y0v739F0WsMru0Ii5QmWxU3Tc2cY6y0v0TyXhs
         3uSGNTvxCewbtpfCMSdFST5aDtnLr1eWdc0S78T5+vC32WhJd87faOuEs4fXgqLlc7VP
         JU/a7qHeShUxZSfzvJNMFJvKFNnM74XBNfbwKJqiVEJIN+0FxQZxF8xwDGMa1mYe8Vjm
         rUMnpSXv8S+jHMbubfXSBUT5EyMWk8jissYUntk+fi4J1+CGtawu3HRJAMLJ9GXjLLfV
         Rsgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237017; x=1796841817;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kw4JJh5i0qCJaF9V3M7U/DgG7dUZAVuxO+u2ENuNeRA=;
        b=Yf0u0U4/0A6Uz75JzKYFbFEdeDZoZvSdDvAw+ja+kkPIbhFKiGMOskKVme8wHHBCHm
         J6glBwL5WpBm1/N5iZ0/NRIKetrlCov/9q5vbwSe3Tr0OzU4p34AMkl5BM7Os1gZpP8n
         L2kt7sCyYKFBrlftakNeYb47WppxhI8lJK1oNSM0NyBrklemK/ixqX+LLlxPsrzusQtP
         6XKSQkJYO4kYzw5oMLopue+aqi6JDAlFnl395z3hUW80tQwHSQXW0ZApsABpUjbpM721
         fSVQHodkGYFdPbqF9bA0iDdDWewRtHPQXktNwJxYOBnPWl52q/YLBxN8Lm9s5Waqojin
         mf1A==
X-Forwarded-Encrypted: i=1; AL+hErFrKBCUjp73NcBt2BWYC/Kmb2trQ9Ran1tqvjIwERXZYAj2aFVMs5wvljyI7MDrnJbhUj3VKTMero2IU2LPt5hpnZTu@vger.kernel.org
X-Gm-Message-State: APuU4Z9IzfJjESs85mJpO51joFbla05Xw6cEeesxzRPEjT/RSKaj+Jch
	X/MsZLXk/MIFKHnF+O6uLvqzZYW4PJPfeoRbopgN7Zjw14rfr9Fq1N85EKhssGPK
X-Gm-Gg: AZFdTZdKGjsB7idihqy91IgJG56b4xz6468hEfCuZXBfBAMgq3QFIoLCoWwIgZpSEwa
	p9aFXcTLLumV8hz57cF0Hfi+QCtRf0gjADHW74oVS0u6Ve4mUOXgKmc8i5YeL3IXHy5oHms0zkO
	S+75738P+eW2XJafmnBe24Y5y1gVhNyFNtXDe2wje6pWsk+Hit5PQGsInQm/IQ8oTLJjd6qW4z6
	xV17TbIAds5dNgtTPdRlrGXlV7ved/mbvMaY6DOHurDfzOy70tUJzeqf9VqJx4HgTWGap7npzx9
	UINFldxz9kF9rz+rbLNbK0Plry6TAPXMewLnnZMcPxSlvoagyMo7chQ5F96HJEjhUl3wwYnC++s
	ITe5LVFWmfaMBXF9JqoDZBdHhLWvwYqBo1W5//Q5OzeMTC8oqSJv0zXwfS9p3RFghVoKrUwLwj/
	rLyRHM5zGlxuEBLwq6BbigE71w9/m3APRFwqE77miSpa7bXchMvSbYMV0oOH/5CR6ZviwHSbWKZ
	jhoBdt9aGIczAS/3cN+N8ODVjRhE712KUnrRCf9q8Vugy2OXRJ82def3Y25/UDQsJloVxqocDby
	bjOVH/ao3rpiXYf+vmbVBQ==
X-Received: by 2002:adf:fc8e:0:b0:4a6:4ac6:d94f with SMTP id ffacd0b85a97d-4abb3956acamr67832933f8f.19.1796237016979;
        Wed, 02 Dec 2026 10:43:36 -0800 (PST)
Received: from acer ([46.196.225.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm81264425f8f.8.2026.12.02.10.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:43:36 -0800 (PST)
From: Batuhan <tuugspeedman@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: =?UTF-8?q?Batuhan=20G=C3=BCvener?= <tuugspeedman@gmail.com>,
	"Lee, Chun-Yi" <jlee@suse.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v5] platform/x86: acer-wmi: Add 4-zone RGB keyboard support for Nitro AN515-58
Date: Wed,  2 Dec 2026 21:40:16 +0300
Message-ID: <20261202184015.83305-3-tuugspeedman@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Batuhan Güvener <tuugspeedman@gmail.com>

Add support for the 4-zone RGB keyboard backlights found on Acer Nitro
AN515-58 laptops.

The hardware operates via a dual-control mechanism: global hardware
brightness is managed by the EC via RAM offset 0x31 with a range of 0 to 4
(where 0x04 is maximum intensity), while per-zone RGB color control is
handled via WMI Method 6.

Exposing max_brightness = 4 to match the EC hardware level causes the
led-class-multicolor subsystem to scale color components down, restricting
the palette to 5x5x5 (125) total color combinations. Keeping max_brightness
at 255 allows fine-grained 8-bit per-channel control from userspace, though
it creates a dual-control scenario where hardware EC brightness and
userspace multicolor brightness operate concurrently (e.g. EC brightness at
4 while userspace intensity is 0).

Additionally, when the system resumes from a shutdown or power cycle
while brightness is set to 0, the hardware initializes with 0
brightness but cannot derive valid multi-intensity values. To ensure
consistent state evaluation, it defaults to max intensity
(255, 255, 255 - white).

Since the Nitro AN515-58 SKU ships with both 4-zone RGB
and single-color red backlight options, add SMBIOS Type 0xAC checks
to ensure non-functional LED devices are not registered
on single-color models.

This implementation builds upon initial findings and reverse-engineering
efforts by Dirga Yuza and open-source community driver implementations.

Link: https://lore.kernel.org/r/20260503062131.158944-1-dirgayuza123@gmail.com/
Link: https://github.com/0x7375646F/Linuwu-Sense
Link: https://github.com/JafarAkhondali/acer-predator-turbo-and-rgb-keyboard-linux-module
Link: https://github.com/archivesteak/opensense

Signed-off-by: Batuhan Güvener <tuugspeedman@gmail.com>

---
The SMBIOS Type 0xAC parsing logic (type_ac_dmi_decode()) was written
with assistance from LLM, and was reviewed and verified against raw
DMI dumps from target hardware to ensure accurate capability detection.

Changes since v4:
- Rename LED devices to fit in with leds-class.rst
- Fix whitespace before error checking
- Replace wmidev_evaluate_method() with wmidev_invoke_method()
- Rebase onto next-20261201

Changes since v3:
- Instead of masking wmi_evaluate_method() with a helper, migrated to newer wmidev approach
- Added RGB capability checking on top of DMI checks based on archivesteak's findings
- Fix spacing on newly added #define lines
- Rename led_information struct to be more informative acer_kbd_zone_led
- Switch kbl_four_zone quirk into a boolean and rename it into kbd_bl_four_zone
- Separate AN16-41's quirks to set target hardware cleanly
- Initial zone colors are now read through WMI method 7 and not directly from EC
- Rebased onto next-20261125

Changes since v2:
- Remove redundant comments
- Place new #include headers near alphabetical neighbors
- Replace deprecated wmi_evaluate_method() with WMI_gaming_execute_buf() using __free(kfree)
- Use __packed structs for WMI command payloads
- Switch to guard(mutex), devm_mutex_init(), and FIELD_MAX()
- Use dev_warn() instead of pr_warn()
- Fix indentation and reverse xmas-tree variable ordering

Changes since v1:
- Clear non-English comments
- Rebase onto linux-next
---
 drivers/platform/x86/Kconfig    |   1 +
 drivers/platform/x86/acer-wmi.c | 398 +++++++++++++++++++++++++++++++-
 2 files changed, 398 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 7daef6ad5dbe..a200fd3d5308 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -178,6 +178,7 @@ config ACER_WMI
 	select LEDS_CLASS
 	select NEW_LEDS
 	select PLATFORM_PROFILE
+	select LEDS_CLASS_MULTICOLOR
 	help
 	  This is a driver for newer Acer (and Wistron) laptops. It adds
 	  wireless radio and bluetooth control, and on some laptops,
diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index f9d92395e8a5..73a5d8a0d119 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -14,11 +14,13 @@
 #include <linux/kernel.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/init.h>
 #include <linux/types.h>
 #include <linux/dmi.h>
 #include <linux/fixp-arith.h>
 #include <linux/backlight.h>
+#include <linux/led-class-multicolor.h>
 #include <linux/leds.h>
 #include <linux/platform_device.h>
 #include <linux/platform_profile.h>
@@ -26,6 +28,7 @@
 #include <linux/i8042.h>
 #include <linux/rfkill.h>
 #include <linux/workqueue.h>
+#include <linux/wmi.h>
 #include <linux/debugfs.h>
 #include <linux/slab.h>
 #include <linux/input.h>
@@ -36,6 +39,10 @@
 #include <linux/unaligned.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/bits.h>
+#include <linux/container_of.h>
+#include <linux/compiler_attributes.h>
+#include <linux/cleanup.h>
 
 MODULE_AUTHOR("Carlos Corbacho");
 MODULE_DESCRIPTION("Acer Laptop WMI Extras Driver");
@@ -77,6 +84,29 @@ MODULE_LICENSE("GPL");
 #define ACER_WMID_SET_GAMING_MISC_SETTING_METHODID 22
 #define ACER_WMID_GET_GAMING_MISC_SETTING_METHODID 23
 
+#define ACER_WMID_SET_GAMING_STATIC_LED_METHODID 6
+#define ACER_WMID_SET_GAMING_KBD_BL_METHODID 20
+
+#define ACER_GAMING_LED_KBD_BL_ENABLE	BIT_ULL(3)
+#define ACER_GAMING_LED_KBD_BL_INTERFACE_MASK	GENMASK_ULL(43, 40)
+
+#define ACER_KBD_STATIC_PREAMBLE_BRIGHTNESS	100
+#define ACER_KBD_RGB_MAX_INTENSITY		255
+#define ACER_KBD_NUM_ZONES			4
+#define ACER_KBD_NUM_COLOR_CHANNELS		3
+
+#define ACER_KBD_MODE_STATIC			0
+#define ACER_SMBIOS_TYPE_KBD_INFO		0xAC
+#define ACER_SMBIOS_KBD_TYPE_FOUR_ZONE		4
+#define ACER_SMBIOS_KBD_COLOR_RGB		2
+#define ACER_SMBIOS_KBD_RECORD_TYPE		0x08
+#define ACER_SMBIOS_KBD_RECORD_COLOR		0x0A
+
+#define ACER_WMID_GET_GAMING_STATIC_LED_METHODID 7
+#define ACER_KBD_COLOR_R_MASK GENMASK_ULL(15, 8)
+#define ACER_KBD_COLOR_G_MASK GENMASK_ULL(23, 16)
+#define ACER_KBD_COLOR_B_MASK GENMASK_ULL(31, 24)
+
 #define ACER_GAMING_FAN_BEHAVIOR_CPU BIT(0)
 #define ACER_GAMING_FAN_BEHAVIOR_GPU BIT(3)
 
@@ -389,6 +419,159 @@ struct wmi_interface {
 /* The static interface pointer, points to the currently detected interface */
 static struct wmi_interface *interface;
 
+struct acer_kbd_zone_led {
+	struct led_classdev_mc led_general;
+	struct mc_subled led_colors[3];
+	struct rgb_wmi *parent;
+	u8 zone_id;
+	u8 current_brightness;
+};
+
+struct rgb_wmi {
+	struct wmi_device *wdev;
+	struct mutex led_lock; /* making sure EC receives single command at a time */
+	struct acer_kbd_zone_led zones[ACER_KBD_NUM_ZONES];
+};
+
+static int acer_gaming_wmi_eval_buf(struct wmi_device *wdev, u32 method_id,
+				    const void *in, size_t in_size, u64 *out)
+{
+	struct wmi_buffer input = {
+		.length = in_size,
+		.data = (void *)in,
+	};
+	struct wmi_buffer output = { };
+	int ret;
+
+	if (!out)
+		return wmidev_invoke_procedure(wdev, 0, method_id, &input);
+
+	ret = wmidev_invoke_method(wdev, 0, method_id, &input, &output,
+				   sizeof(u8));
+	if (ret)
+		return ret;
+
+	void *buf __free(kfree) = output.data;
+
+	if (output.length >= sizeof(u64))
+		*out = get_unaligned_le64(buf);
+	else if (output.length >= sizeof(u32))
+		*out = get_unaligned_le32(buf);
+	else
+		*out = *(u8 *)buf;
+
+	return 0;
+}
+
+static int acer_gaming_wmi_eval_u64(struct wmi_device *wdev, u32 method_id,
+				    u64 in, u64 *out)
+{
+	return acer_gaming_wmi_eval_buf(wdev, method_id, &in, sizeof(in), out);
+}
+
+struct acer_gaming_kbd_bl_input {
+	u8 mode;
+	u8 speed;
+	u8 brightness;
+	u8 reserved;
+	u8 direction;
+	u8 r;
+	u8 g;
+	u8 b;
+	u8 cmd_flags[2];
+	u8 padding[6];
+} __packed;
+
+static int acer_kbd_set_static_preamble(struct wmi_device *wdev, u8 ec_brightness)
+{
+	struct acer_gaming_kbd_bl_input gm_input = {
+		.mode = ACER_KBD_MODE_STATIC,
+		.brightness = ec_brightness,
+		.cmd_flags = { 3, 1 },
+	};
+	u64 resp = 0;
+	int ret;
+
+	ret = acer_gaming_wmi_eval_buf(wdev, ACER_WMID_SET_GAMING_KBD_BL_METHODID,
+				       &gm_input, sizeof(gm_input), &resp);
+	if (ret < 0 || resp)
+		return -EIO;
+
+	return 0;
+}
+
+struct acer_gaming_static_led_input {
+	u8 zone_bit;
+	u8 r;
+	u8 g;
+	u8 b;
+	u32 padding;
+} __packed;
+
+static int send_zone_color(struct wmi_device *wdev, u8 zone_bit, u8 r, u8 g, u8 b)
+{
+	struct acer_gaming_static_led_input input = {
+		.zone_bit = zone_bit,
+		.r = r,
+		.g = g,
+		.b = b,
+	};
+	u64 resp = 0;
+	u64 payload;
+	int ret;
+
+	memcpy(&payload, &input, sizeof(payload));
+
+	ret = acer_gaming_wmi_eval_u64(wdev, ACER_WMID_SET_GAMING_STATIC_LED_METHODID,
+				       payload, &resp);
+	if (ret < 0 || resp)
+		return -EIO;
+
+	return 0;
+}
+
+static enum led_brightness rgb_get(struct led_classdev *led_cdev)
+{
+	struct led_classdev_mc *general_mcolor = lcdev_to_mccdev(led_cdev);
+	struct acer_kbd_zone_led *led_info = container_of(general_mcolor,
+							struct acer_kbd_zone_led,
+							led_general);
+	return led_info->current_brightness;
+}
+
+static int rgb_set(struct led_classdev *led_cdev, enum led_brightness brightness)
+{
+	struct led_classdev_mc *general_mcolor = lcdev_to_mccdev(led_cdev);
+	struct acer_kbd_zone_led *led_info = container_of(general_mcolor,
+							struct acer_kbd_zone_led,
+							led_general);
+	struct rgb_wmi *data = led_info->parent;
+	u8 r, g, b;
+	int ret;
+
+	guard(mutex)(&data->led_lock);
+
+	if (brightness == 0) {
+		r = 0;
+		g = 0;
+		b = 0;
+	} else {
+		led_mc_calc_color_components(general_mcolor, brightness);
+		r = led_info->led_colors[0].brightness;
+		g = led_info->led_colors[1].brightness;
+		b = led_info->led_colors[2].brightness;
+	}
+
+	ret = send_zone_color(data->wdev, led_info->zone_id, r, g, b);
+	if (ret)
+		return ret;
+
+	led_info->current_brightness = brightness;
+	led_cdev->brightness = brightness;
+
+	return 0;
+}
+
 /*
  * Embedded Controller quirks
  * Some laptops require us to directly access the EC to either enable or query
@@ -407,10 +590,154 @@ struct quirk_entry {
 	bool platform_profile;
 	bool pwm;
 	bool commun_bluetooth;
+	bool kbd_bl_four_zone;
 };
 
 static struct quirk_entry *quirks;
 
+struct acer_smbios_type_ac {
+	struct dmi_header header;
+	u16 version;
+} __packed;
+
+struct acer_smbios_type_ac_entry {
+	u8 id;
+	u16 value;
+} __packed;
+
+static void type_ac_dmi_decode(const struct dmi_header *header, void *data)
+{
+	const u8 *ptr, *end;
+	bool has_four_zone = false;
+	bool has_rgb = false;
+	bool *supported = data;
+
+	if (header->type != ACER_SMBIOS_TYPE_KBD_INFO)
+		return;
+
+	if (header->length < sizeof(struct acer_smbios_type_ac))
+		return;
+
+	ptr = (const u8 *)header + sizeof(struct acer_smbios_type_ac);
+	end = (const u8 *)header + header->length;
+
+	while (ptr + sizeof(struct acer_smbios_type_ac_entry) <= end) {
+		const struct acer_smbios_type_ac_entry *entry =
+			(const struct acer_smbios_type_ac_entry *)ptr;
+
+		if (entry->id == ACER_SMBIOS_KBD_RECORD_TYPE &&
+		    le16_to_cpu(entry->value) == ACER_SMBIOS_KBD_TYPE_FOUR_ZONE)
+			has_four_zone = true;
+		else if (entry->id == ACER_SMBIOS_KBD_RECORD_COLOR &&
+			 le16_to_cpu(entry->value) == ACER_SMBIOS_KBD_COLOR_RGB)
+			has_rgb = true;
+
+		ptr += sizeof(*entry);
+	}
+
+	if (has_four_zone && has_rgb)
+		*supported = true;
+}
+
+static bool acer_kbd_four_zone_supported(void)
+{
+	bool supported = false;
+
+	dmi_walk(type_ac_dmi_decode, &supported);
+	return supported;
+}
+
+static int acer_kbd_rgb_init(struct wmi_device *wdev, struct rgb_wmi *rgb_data)
+{
+	static const char * const zone_names[] = {
+		"::kbd_zoned_backlight-left",
+		"::kbd_zoned_backlight-center-left",
+		"::kbd_zoned_backlight-center-right",
+		"::kbd_zoned_backlight-right",
+	};
+	u64 led_mode;
+	int ret;
+	int i;
+
+	led_mode = ACER_GAMING_LED_KBD_BL_ENABLE |
+		   FIELD_PREP(ACER_GAMING_LED_KBD_BL_INTERFACE_MASK,
+			      FIELD_MAX(ACER_GAMING_LED_KBD_BL_INTERFACE_MASK));
+
+	ret = acer_gaming_wmi_eval_u64(wdev, ACER_WMID_SET_GAMING_LED_METHODID,
+				       led_mode, NULL);
+	if (ret < 0)
+		return ret;
+
+	ret = acer_kbd_set_static_preamble(wdev, ACER_KBD_STATIC_PREAMBLE_BRIGHTNESS);
+	if (ret)
+		dev_warn(&wdev->dev, "Failed to set static preamble on init: %d\n", ret);
+
+	ret = devm_mutex_init(&wdev->dev, &rgb_data->led_lock);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ACER_KBD_NUM_ZONES; i++) {
+		struct acer_kbd_zone_led *zone = &rgb_data->zones[i];
+		u64 color_out = 0;
+		u8 r, g, b;
+		u8 max_val;
+
+		zone->zone_id = BIT(i);
+		zone->parent = rgb_data;
+
+		ret = acer_gaming_wmi_eval_u64(wdev,
+					       ACER_WMID_GET_GAMING_STATIC_LED_METHODID,
+					       zone->zone_id, &color_out);
+		if (ret) {
+			dev_warn(&wdev->dev,
+				 "Failed to read initial color for zone %d, defaulting to white\n",
+				 i);
+			r = ACER_KBD_RGB_MAX_INTENSITY;
+			g = ACER_KBD_RGB_MAX_INTENSITY;
+			b = ACER_KBD_RGB_MAX_INTENSITY;
+		} else {
+			r = FIELD_GET(ACER_KBD_COLOR_R_MASK, color_out);
+			g = FIELD_GET(ACER_KBD_COLOR_G_MASK, color_out);
+			b = FIELD_GET(ACER_KBD_COLOR_B_MASK, color_out);
+		}
+
+		max_val = max3(r, g, b);
+
+		if (max_val == 0) {
+			zone->led_colors[0].intensity = ACER_KBD_RGB_MAX_INTENSITY;
+			zone->led_colors[1].intensity = ACER_KBD_RGB_MAX_INTENSITY;
+			zone->led_colors[2].intensity = ACER_KBD_RGB_MAX_INTENSITY;
+			zone->current_brightness = 0;
+		} else {
+			zone->led_colors[0].intensity = (r * ACER_KBD_RGB_MAX_INTENSITY) / max_val;
+			zone->led_colors[1].intensity = (g * ACER_KBD_RGB_MAX_INTENSITY) / max_val;
+			zone->led_colors[2].intensity = (b * ACER_KBD_RGB_MAX_INTENSITY) / max_val;
+			zone->current_brightness = max_val;
+		}
+
+		zone->led_colors[0].color_index = LED_COLOR_ID_RED;
+		zone->led_colors[1].color_index = LED_COLOR_ID_GREEN;
+		zone->led_colors[2].color_index = LED_COLOR_ID_BLUE;
+
+		zone->led_general.subled_info = zone->led_colors;
+		zone->led_general.num_colors = ACER_KBD_NUM_COLOR_CHANNELS;
+
+		zone->led_general.led_cdev.name = zone_names[i];
+		zone->led_general.led_cdev.max_brightness = ACER_KBD_RGB_MAX_INTENSITY;
+		zone->led_general.led_cdev.brightness = zone->current_brightness;
+		zone->led_general.led_cdev.brightness_set_blocking = rgb_set;
+		zone->led_general.led_cdev.brightness_get = rgb_get;
+		zone->led_general.led_cdev.flags = LED_RETAIN_AT_SHUTDOWN;
+
+		ret = devm_led_classdev_multicolor_register(&wdev->dev,
+							    &zone->led_general);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static void __init set_quirks(void)
 {
 	if (quirks->mailled)
@@ -473,10 +800,17 @@ static struct quirk_entry quirk_acer_travelmate_2490 = {
 	.mailled = 1,
 };
 
+static struct quirk_entry quirk_acer_nitro_an16_41 = {
+	.hwmon = true,
+	.platform_profile = true,
+	.pwm = true,
+};
+
 static struct quirk_entry quirk_acer_nitro_an515_58 = {
 	.hwmon = true,
 	.platform_profile = true,
 	.pwm = true,
+	.kbd_bl_four_zone = true,
 };
 
 static struct quirk_entry quirk_acer_predator_ph315_53 = {
@@ -716,7 +1050,7 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN16-41"),
 		},
-		.driver_data = &quirk_acer_nitro_an515_58,
+		.driver_data = &quirk_acer_nitro_an16_41,
 	},
 	{
 		.callback = dmi_matched,
@@ -2950,11 +3284,64 @@ static int acer_resume(struct device *dev)
 
 	return 0;
 }
+
 #else
 #define acer_suspend	NULL
 #define acer_resume	NULL
 #endif
 
+static int acer_gaming_wmi_probe(struct wmi_device *wdev, const void *context)
+{
+	struct rgb_wmi *rgb_data;
+
+	if (!quirks || !quirks->kbd_bl_four_zone)
+		return -ENODEV;
+
+	if (!acer_kbd_four_zone_supported())
+		return -ENODEV;
+
+	rgb_data = devm_kzalloc(&wdev->dev, sizeof(*rgb_data), GFP_KERNEL);
+	if (!rgb_data)
+		return -ENOMEM;
+
+	rgb_data->wdev = wdev;
+	dev_set_drvdata(&wdev->dev, rgb_data);
+
+	return acer_kbd_rgb_init(wdev, rgb_data);
+}
+
+static int acer_gaming_wmi_resume(struct device *dev)
+{
+	struct rgb_wmi *rgb_data = dev_get_drvdata(dev);
+	int ret;
+
+	ret = acer_kbd_set_static_preamble(rgb_data->wdev,
+					   ACER_KBD_STATIC_PREAMBLE_BRIGHTNESS);
+	if (ret)
+		dev_warn(dev, "Failed to restore keyboard static mode on resume: %d\n",
+			 ret);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(acer_gaming_wmi_pm_ops, NULL,
+				acer_gaming_wmi_resume);
+
+static const struct wmi_device_id acer_gaming_wmi_id_table[] = {
+	{ WMID_GUID4, NULL },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, acer_gaming_wmi_id_table);
+
+static struct wmi_driver acer_gaming_wmi_driver = {
+	.driver = {
+		.name = "acer-gaming-wmi",
+		.pm = pm_sleep_ptr(&acer_gaming_wmi_pm_ops),
+	},
+	.id_table = acer_gaming_wmi_id_table,
+	.probe = acer_gaming_wmi_probe,
+};
+
 static SIMPLE_DEV_PM_OPS(acer_pm, acer_suspend, acer_resume);
 
 static void acer_platform_shutdown(struct platform_device *device)
@@ -3344,6 +3731,12 @@ static int __init acer_wmi_init(void)
 	if (err)
 		goto error_device_add;
 
+	err = wmi_driver_register(&acer_gaming_wmi_driver);
+	if (err) {
+		pr_err("Unable to register gaming WMI driver\n");
+		goto error_wmi_register;
+	}
+
 	if (wmi_has_guid(WMID_GUID2)) {
 		interface->debug.wmid_devices = get_wmid_devices();
 		create_debugfs();
@@ -3354,6 +3747,8 @@ static int __init acer_wmi_init(void)
 
 	return 0;
 
+error_wmi_register:
+	platform_device_del(acer_platform_device);
 error_device_add:
 	platform_device_put(acer_platform_device);
 error_device_alloc:
@@ -3378,6 +3773,7 @@ static void __exit acer_wmi_exit(void)
 	remove_debugfs();
 	platform_device_unregister(acer_platform_device);
 	platform_driver_unregister(&acer_platform_driver);
+	wmi_driver_unregister(&acer_gaming_wmi_driver);
 
 	pr_info("Acer Laptop WMI Extras unloaded\n");
 }
-- 
2.56.1

