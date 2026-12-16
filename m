Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428498;
	b=T69xIOer+xj6obXx79/a5qfzmcjAudZgbM34iPi7TODIlBwTuY77k2pmQST7W8z/QDfL
	 s7jBixgbCdibIe2v/QAgVvb5GNoX2LMUSkGWYPHExmU490BWKzyPTSdhOVv9fmZcJLxh+
	 ESLgBh7WU5eFg1ACETYs4oepzxmfj2+tK6X6ZdMHtbk0yAsiuPVaXLwR/Zy+B/qcdpgNx
	 KPtWlvnOimABILSgtpr4erElBhlINubOYew/ZNYooOfe3sNjd6VD0h7jt+k8ihheLXCTK
	 OIYpafFMsvZUuPu6+4DAxMoDtiZJKQIZtYXwj+aMkSnWvTjX8WczEQnmJzv7OyceIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428498;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=GjUVaNzihtJhhQIupwwANspJNIJEJcNp9RQVpx4sRVU=;
	b=TdKmSQ/XGBcW26XQ53Bl1X5wSRK1Kd2uNdYRe3tXiStxDHAXpFon+kGGjtyvws5ne7NK
	 2xDIXxOY+SA2AGKyKsiFnDfVaiJLCvRNZveCof/25wBoy42P8Q6VdVU9dGaJ0NBi0y2Gp
	 oGiY7uy7nsko5QG4iYLB6AU28lIa2akoQ5yFy1sLmUP908XSWz47HpOElrOxfJUDjjsvs
	 1i91rKlCjM9lkAcIfw3Li4pAnyDkQ64at/dgsS+JiMqPkR+JCLXJLgj6Gv3gE5S3Z9BlJ
	 9CSSjiWYLJ/Ph3Hilr95DdMiI2dZishTsIIfPT3RPiwTmDs7tAoCf/oUu1W80Nz2CMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/v9USgX";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87CD606A31D;
	Wed, 16 Dec 2026 13:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/v9USgX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797428497; x=1828964497;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=GjUVaNzihtJhhQIupwwANspJNIJEJcNp9RQVpx4sRVU=;
  b=G/v9USgXHDLy0eFXi+HMHGnhHQptc5KAdjyb1HgKGnAUq5D9llhgainN
   H77hGdtQv16I8ogyTc0OS//79GLalDsS7D08e8q08sJ0I1wo2AlweJvLN
   eqleKd2fbS1OF1luoHygHZ44j3nCueSx8OuMwXBn5IqEpzhnrYa7STYWt
   iW3IBU/AksW0CRDsJPNrCsMsBWtTRU6e5TYJgTRT92GHtlVvSTZZAicBE
   bE9yszUWwRD28YAWGysF8oz0NuKcUBh0ZVx7eONJNEZMCXt6/Zk8alFx6
   ms5oPaWZqaa9JLfC6ZeSQDfZQ3wEaYlzP/O+iDaK8h2URnZmvQng/V2N5
   g==;
X-CSE-ConnectionGUID: mvDM312GRIq36VEqxmKUMQ==
X-CSE-MsgGUID: gjhZKHPHRdePj7aJBgf3nA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6447428"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6447428"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:41:35 -0800
X-CSE-ConnectionGUID: JWAvcq0oRQSpajGdJ8p51w==
X-CSE-MsgGUID: dKNXR4l8TCyncHDb9E8UBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17258103"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:41:32 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 15:41:28 +0200 (EET)
To: Denis Yakovlev <denis@mfthesun.ru>
cc: Hans de Goede <hansg@kernel.org>, Ayman Bagabas <ayman.bagabas@gmail.com>, 
    Guenter Roeck <linux@roeck-us.net>, 
    Fuwei Xie <12313607@mail.sustech.edu.cn>, 
    Nikita Dubrovskih <testname142@gmail.com>, 
    platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, Denis Yakovlev <mfthesun@vivaldi.net>
Subject: Re: [PATCH v9 3/5] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
In-Reply-To: <20261216053053.22756-4-denis@mfthesun.ru>
Message-ID: <7380b443-374f-1f5e-978c-cfe0dfd00e2b@linux.intel.com>
References: <20261216053053.22756-1-denis@mfthesun.ru> <20261216053053.22756-4-denis@mfthesun.ru>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 16 Dec 2026, Denis Yakovlev wrote:

> From: Denis Yakovlev <mfthesun@vivaldi.net>
> 
> HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
> control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
> (0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
> 0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).
> 
> Register a platform::kbd_backlight LED class device with max_brightness=2
> (0=off, 1=low, 2=high) using LED_BRIGHT_HW_CHANGED when \GKBM/\SKBM
> are present and report a known mode, and expose stop_timeout when
> \GKBT/\SKBT are present.
> 
> The driver has no PM callbacks and leaves the EC state untouched during
> suspend/resume. The firmware preserves raw modes, including AUTO, across
> s2idle. The stop_timeout ABI accepts decimal values with s/m/h suffixes
> and reads back in seconds with an s suffix.
> 
> Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
> across suspend/resume.
> 
> Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
> ---
>  .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
>  drivers/platform/x86/huawei-wmi.c             | 242 ++++++++++++++++++
>  2 files changed, 254 insertions(+)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> 
> diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> new file mode 100644
> index 000000000..dfeb0d53d
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> @@ -0,0 +1,12 @@
> +What:		/sys/class/leds/platform::kbd_backlight/stop_timeout
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:
> +		Read/write keyboard backlight auto-off timeout, provided by
> +		the huawei-wmi driver. Accepted values are 0..65535 seconds,
> +		with an optional suffix: 's' (seconds), 'm' (minutes), or
> +		'h' (hours). Values are parsed in decimal.
> +		Writing 0 or 0s disables automatic turn-off. Reading returns
> +		the timeout in seconds followed by 's' (for example, "30s").
> +		Exposed only when the ACPI \GKBT and \SKBT methods are present.
> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
> index 91261dad5..bb01eabcf 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -6,6 +6,7 @@
>   */
>  
>  #include <linux/acpi.h>
> +#include <linux/array_size.h>
>  #include <linux/cleanup.h>
>  #include <linux/debugfs.h>
>  #include <linux/delay.h>
> @@ -13,11 +14,15 @@
>  #include <linux/input.h>
>  #include <linux/input/sparse-keymap.h>
>  #include <linux/leds.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/platform_device.h>
>  #include <linux/power_supply.h>
> +#include <linux/sprintf.h>
> +#include <linux/string.h>
>  #include <linux/sysfs.h>
> +#include <linux/unaligned.h>
>  #include <linux/wmi.h>
>  #include <acpi/battery.h>
>  
> @@ -39,8 +44,17 @@ enum {
>  	FN_LOCK_GET			= 0x00000604, /* \GFRS */
>  	FN_LOCK_SET			= 0x00000704, /* \SFRS */
>  	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
> +	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
> +	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
> +	KBDLIGHT_MODE_GET		= 0x00001306, /* \GKBM */
> +	KBDLIGHT_MODE_SET		= 0x00001406, /* \SKBM */
>  };
>  
> +#define HWMI_KBD_EVENT_FIRST	0x2b1
> +#define HWMI_KBD_EVENT_LAST	0x2b4
> +#define HWMI_KBD_VALUE_OFFSET	1
> +#define HWMI_KBD_ARG_OFFSET	2
> +
>  union hwmi_arg {
>  	u64 cmd;
>  	u8 args[8];
> @@ -65,6 +79,8 @@ struct huawei_wmi {
>  
>  	struct huawei_wmi_debug debug;
>  	struct led_classdev cdev;
> +	struct led_classdev kbd_cdev;
> +	bool kbd_available;
>  	struct device *dev;
>  
>  	struct mutex wmi_lock;
> @@ -94,6 +110,11 @@ static const struct key_entry huawei_wmi_keymap[] = {
>  	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
>  	/* Touchpad disabled by the EC, see 0x283 */
>  	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
> +	/* Keyboard backlight mode changed by the EC (Fn+Space) */
> +	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
> +	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
> +	{ KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
> +	{ KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
>  	// Ignore Ambient Light Sensoring
>  	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
>  	{ KE_END,	 0 }
> @@ -311,6 +332,219 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
>  	}
>  }
>  
> +#define HWMI_KBD_MODE_OFF	0x02
> +#define HWMI_KBD_MODE_LOW	0x03
> +#define HWMI_KBD_MODE_HIGH	0x04
> +#define HWMI_KBD_MODE_AUTO	0x10
> +
> +static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
> +{
> +	switch (mode) {
> +	case HWMI_KBD_MODE_OFF:
> +		return 0;
> +	case HWMI_KBD_MODE_LOW:
> +	case HWMI_KBD_MODE_AUTO:
> +		return 1;
> +	case HWMI_KBD_MODE_HIGH:
> +		return 2;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int huawei_wmi_kbd_mode_get(u8 *mode)
> +{
> +	u8 ret[0x100] = {};

Not a full review, but there's a define for this magic value now.

-- 
 i.

> +	int err;
> +
> +	err = huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	*mode = ret[HWMI_KBD_VALUE_OFFSET];
> +	return 0;
> +}
> +
> +static int huawei_wmi_kbd_mode_set(u8 mode)
> +{
> +	union hwmi_arg arg;
> +
> +	arg.cmd = KBDLIGHT_MODE_SET;
> +	arg.args[HWMI_KBD_ARG_OFFSET] = mode;
> +	return huawei_wmi_cmd(arg.cmd, NULL, 0);
> +}
> +
> +static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev *led_cdev)
> +{
> +	u8 mode;
> +	int brightness;
> +
> +	if (huawei_wmi_kbd_mode_get(&mode))
> +		return 0;
> +
> +	brightness = huawei_wmi_kbd_mode_to_brightness(mode);
> +	return brightness < 0 ? 0 : brightness;
> +}
> +
> +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> +				  enum led_brightness brightness)
> +{
> +	static const u8 modes[] = {
> +		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
> +	};
> +
> +	if (brightness >= ARRAY_SIZE(modes))
> +		return -EINVAL;
> +
> +	return huawei_wmi_kbd_mode_set(modes[brightness]);
> +}
> +
> +static int huawei_wmi_kbd_timeout_get(u16 *seconds)
> +{
> +	u8 ret[0x100] = {};
> +	int err;
> +
> +	err = huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	*seconds = get_unaligned_le16(ret + HWMI_KBD_VALUE_OFFSET);
> +	return 0;
> +}
> +
> +static int huawei_wmi_kbd_timeout_set(u16 seconds)
> +{
> +	union hwmi_arg arg;
> +
> +	arg.cmd = KBDLIGHT_TIMEOUT_SET;
> +	put_unaligned_le16(seconds, &arg.args[HWMI_KBD_ARG_OFFSET]);
> +	return huawei_wmi_cmd(arg.cmd, NULL, 0);
> +}
> +
> +static ssize_t stop_timeout_show(struct device *dev,
> +				 struct device_attribute *attr, char *buf)
> +{
> +	u16 seconds;
> +	int err;
> +
> +	err = huawei_wmi_kbd_timeout_get(&seconds);
> +	if (err)
> +		return err;
> +
> +	return sysfs_emit(buf, "%us\n", seconds);
> +}
> +
> +static ssize_t stop_timeout_store(struct device *dev,
> +				  struct device_attribute *attr,
> +				  const char *buf, size_t count)
> +{
> +	u32 multiplier = 1;
> +	u64 seconds;
> +	char suffix;
> +	int length;
> +	int err;
> +
> +	err = sscanf(buf, "%llu%n %c%n", &seconds, &length, &suffix, &length);
> +	if (err < 1)
> +		return -EINVAL;
> +
> +	if (err > 1) {
> +		switch (suffix) {
> +		case 's':
> +			break;
> +		case 'm':
> +			multiplier = 60;
> +			break;
> +		case 'h':
> +			multiplier = 3600;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (strspn(buf + length, " \t\r\n") != strlen(buf + length))
> +		return -EINVAL;
> +
> +	if (seconds > U16_MAX / multiplier)
> +		return -ERANGE;
> +
> +	err = huawei_wmi_kbd_timeout_set(seconds * multiplier);
> +	if (err)
> +		return err;
> +
> +	return count;
> +}
> +
> +static DEVICE_ATTR_RW(stop_timeout);
> +
> +static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
> +					      struct attribute *attr, int n)
> +{
> +	if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL, "\\SKBT"))
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
> +static struct attribute *huawei_wmi_kbd_attrs[] = {
> +	&dev_attr_stop_timeout.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group huawei_wmi_kbd_group = {
> +	.is_visible = huawei_wmi_kbd_attr_is_visible,
> +	.attrs = huawei_wmi_kbd_attrs,
> +};
> +
> +static const struct attribute_group *huawei_wmi_kbd_groups[] = {
> +	&huawei_wmi_kbd_group,
> +	NULL
> +};
> +
> +static void huawei_wmi_kbd_led_setup(struct device *dev)
> +{
> +	struct huawei_wmi *huawei = dev_get_drvdata(dev);
> +	u8 mode;
> +	int err;
> +
> +	huawei->kbd_available = false;
> +
> +	if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\\SKBM"))
> +		return;
> +
> +	err = huawei_wmi_kbd_mode_get(&mode);
> +	if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> +		return;
> +	huawei->kbd_cdev.name = "platform::kbd_backlight";
> +	huawei->kbd_cdev.max_brightness = 2;
> +	huawei->kbd_cdev.brightness_set_blocking = huawei_wmi_kbd_led_set;
> +	huawei->kbd_cdev.brightness_get = huawei_wmi_kbd_led_get;
> +	huawei->kbd_cdev.flags = LED_BRIGHT_HW_CHANGED | LED_RETAIN_AT_SHUTDOWN;
> +	huawei->kbd_cdev.groups = huawei_wmi_kbd_groups;
> +
> +	if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> +		huawei->kbd_available = true;
> +}
> +
> +static void huawei_wmi_kbd_led_notify(int code)
> +{
> +	static const u8 modes[] = {
> +		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> +		HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> +	};
> +	int brightness;
> +
> +	if (!huawei_wmi || !huawei_wmi->kbd_available)
> +		return;
> +
> +	brightness = huawei_wmi_kbd_mode_to_brightness(modes[code - HWMI_KBD_EVENT_FIRST]);
> +	if (brightness < 0)
> +		return;
> +
> +	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, brightness);
> +}
> +
>  static void huawei_wmi_leds_setup(struct device *dev)
>  {
>  	struct huawei_wmi *huawei = dev_get_drvdata(dev);
> @@ -827,6 +1061,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
>  		kfree(response.pointer);
>  	}
>  
> +	if (code >= HWMI_KBD_EVENT_FIRST && code <= HWMI_KBD_EVENT_LAST)
> +		huawei_wmi_kbd_led_notify(code);
> +
>  	key = sparse_keymap_entry_from_scancode(idev, code);
>  	if (!key) {
>  		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
> @@ -906,6 +1143,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
>  		mutex_init(&huawei_wmi->wmi_lock);
>  
>  		huawei_wmi_leds_setup(&pdev->dev);
> +		huawei_wmi_kbd_led_setup(&pdev->dev);
>  		huawei_wmi_fn_lock_setup(&pdev->dev);
>  		huawei_wmi_battery_setup(&pdev->dev);
>  		huawei_wmi_debugfs_setup(&pdev->dev);
> @@ -932,6 +1170,8 @@ static int huawei_wmi_probe(struct platform_device *pdev)
>  			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
>  	}
>  
> +	huawei_wmi->kbd_available = false;
> +
>  	if (wmi_has_guid(HWMI_METHOD_GUID)) {
>  		huawei_wmi_debugfs_exit(&pdev->dev);
>  		huawei_wmi_battery_exit(&pdev->dev);
> @@ -952,6 +1192,8 @@ static void huawei_wmi_remove(struct platform_device *pdev)
>  		guid++;
>  	}
>  
> +	huawei_wmi->kbd_available = false;
> +
>  	if (wmi_has_guid(HWMI_METHOD_GUID)) {
>  		huawei_wmi_debugfs_exit(&pdev->dev);
>  		huawei_wmi_battery_exit(&pdev->dev);
> 
