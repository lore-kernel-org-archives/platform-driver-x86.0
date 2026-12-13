Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165429;
	b=XVAabn3mau0JjZDjINKWMYV3OU48seDpInEP2Ip8xT/ywa1rE/IBkag2vmvA9FCtiPp/
	 fB8fn4oZe7ktfTN4Z2Erqw6sA4+v3PsBeY0f6kOXmC3Bqdi70xQj9oq/h36+eT4VwraFk
	 cuOjjNKPv0/OYp/SDdUev8TXrTue64AI2qb0DDIZDgBjTPCQDQ+5Xfa4gPqeoQh8FV1lQ
	 B8dHbn0Te9lplRfUpNpsfEGVhAdRYjG9VSnwopkBjIF8BPwkZL6tl1OykUtvrTSrfdegt
	 9a2pfsnhVYAd8Y/V+AXI4sj37+15m8WNduL7WH2QDgORCm9yShN04JK6Fbv3olYP0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ohuHR2xcMfzP5jPUJ67p+tzY0mkA/Sk9GSSramPjh94=;
	b=vV+cFV6m2NYgiYepOghKt96p7tLVI8PVKC+QBUNOq4nOVugpX0FjS5gtuaS+Y6CicNnO
	 ohblzgldeHbRL97tCec7F8r7FXiZh6mhmQeCiRKgiAWR1fJ6TfgtW7BGNL1wNrY9VZjT2
	 R189kBqpgZEW6kcg62b3KWLBStK7DZObn3Waj8bcPUgHStrsbX8qvJ/ffpnmvXkdgShks
	 ev+orJ0JdYTGxj+5rYx990dsxB2kZZ/YBsC1x0A4/MQJXKNygRoTctacaEluouSwAvZlR
	 wWOEHv3gzZfnggZGM6IocCubffMHFYTZoaUHUngFdh9ZdbEUkDEXZrDhwct4Wf5hmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuTM2q7z;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5EA606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 12:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuTM2q7z
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f49818eabfso14280925ad.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 04:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165428; x=1797770228; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ohuHR2xcMfzP5jPUJ67p+tzY0mkA/Sk9GSSramPjh94=;
        b=JuTM2q7zA33BdaeBkwLzlM2GNOByXUJeE6m2CGbHWhFkfK4+VsI459soj0cDPMNUGH
         sOxQT+4cU0GfTsdNxtAnkPSOfzMk8ZnVPSC0zCfQpTL1NTA5cJTKYhmlfA217iHVF2Rw
         /Qt7J5MxEJSGP+TQtD9lc0TQnByK88JcLWITnyN0PieWyCIYt1FlQ9DE2MLcqyVDBmo1
         bAgpW6GUN9er+ncABl+MC30TF42XV9bpqnqByKr3/4pZmz+y0BGf89MZMV6LZHzppEW1
         W85oEhdp/5pMS9cGUjrzN2Fv5tHGQ0pexIjtYk3HQO7DpoHigG+o8nzWB4jMy84jVq1c
         vCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165428; x=1797770228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohuHR2xcMfzP5jPUJ67p+tzY0mkA/Sk9GSSramPjh94=;
        b=b4Ga4+3r5lcAY1IcJsMGS3/lbcCLubkmpuZ8LtrreXnMZtqiX01vCd9EEcMSKOAWyv
         uctaqC9jzhKE37zPPVNOpQkoLgMnQ5Ff0LzW0L/pz+0kanA544T0EUNbVzoSOqelNad8
         8Y+6pmmyypSr6o+h0ASqkj65xh5/M/OfMekUjFZRukQrGHmHTJD8vOPy5taGrYGGjFC9
         t3VlC01dPfDHXb4og136srNC3VB6MUbOMFy1iRY7fI53JcpfQQfJNJoz5tHNTmBX5zXX
         NnogP2b/UhA94wiSdYwlyC05FUwZLaS0Xf6XokF9+fZ9VBn2fEv9BpCCQeNIeeO3ccVi
         l9Dg==
X-Forwarded-Encrypted: i=1; AL+hErGzw9M2oOu+gpTv5uR8EvpMii9j74gu7vhuwUvZOgXn1viekW6okd7JhGCOOKkju4Qr4zjcSFk9PDSwpw7oEG9Hb11D@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ETGrOxFG2FFQzmtHlDFUg9V7lng9GL2DbdY133T6zJ+viyOf
	rQKj3IdilxeTTLAPkANZUBA+tvGbCiFzHvr/qvwtamkRjqyFKyIHz6G7
X-Gm-Gg: AZFdTZe+eEttpsV6o8FOu1afjtmCwgkbQ6bWduyfPrACZoFUnJS2jP28Nom1DyF5Xk4
	7YNuwb3d49dRKRGmtJalAC/v2xGX4O+t+P5T2pitmHZBxV2UkcukWbxqzPaiUVTgB+Jy0gJ6MH6
	LbzMoRpaZcBhR55oDBIFtbxZNoix3KkMd8QgJAiMzhKyfcUgbkWKAVqcOeUW4CsuqV88Rfu0nFU
	NYpt/YC2dZp9ThvlBqDx+JGUGv7prP2Ll7kmanA/cRxtHZHGtJuqJLhdnQmr0T7j95QI9b8THC9
	koji1Iq8a4En5qU0bJKKXmUK53Jl0+HBmhaw48XIfgDGmDqclZ/fL1Xkw12lbqyEi2eJnAgAGsU
	pnbmBf4lQ4OkZvbKZORjk+ySunJFLzpGKMMS35tT0TX9MAyzBpMySL/m79t+E+78b31SqsEOw8o
	NC7iYddCuy5iEqjZyLmjhn0xuNP3ANYhsD3sDWdLtptdVPnKXj6CPFTidFPMCEUd4E72psXrtbA
	f9k6qnx+K1yUqj21ZmzkDQ3FKjHFxf9FkD/7EKlGaXm88H3OLnXQxQX8R4qDblSqB3N3w8cYzyz
	IwElIItsdjPjTK02LkweXfk=
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr2418561a91.32.1797165428223;
        Sun, 13 Dec 2026 04:37:08 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm7289139a91.0.2026.12.13.04.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:37:07 -0800 (PST)
Date: Sun, 13 Dec 2026 20:36:57 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/4] platform/x86: bitland-mifs-wmi: Split out MIFS WMI
 events driver
Message-ID: <ax6QhSft77kAzGXu@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-3-1b315d8dd4db@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-3-1b315d8dd4db@gmail.com>

On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> From: tsubaki39 <tsubakui39@gmail.com>
> 
> The MIFS WMI event GUID (46C93E13-EE9B-4262-8488-563BCA757FEF) is also
> present on laptops that control platform profiles through a different
> WMI interface.
> 
> Move the event device, sparse keymap, and notifier chain out of
> bitland-mifs-wmi into a shared mifs-wmi-events module exporting
> devm_mifs_wmi_register_notifier() under the MIFS_WMI_EVENTS namespace.
> Keep the "Bitland MIFS WMI hotkeys" input device name to avoid
> breaking existing userspace rules, and update the WMI device
> documentation accordingly.
> 
> Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> ---
>  Documentation/wmi/devices/bitland-mifs-wmi.rst |   7 +-
>  MAINTAINERS                                    |   1 +
>  drivers/platform/x86/Kconfig                   |   8 +-
>  drivers/platform/x86/Makefile                  |   1 +
>  drivers/platform/x86/bitland-mifs-wmi.c        | 276 +---------------------
>  drivers/platform/x86/mifs-wmi-events.c         | 303 +++++++++++++++++++++++++
>  drivers/platform/x86/mifs-wmi-events.h         |  24 ++
>  7 files changed, 349 insertions(+), 271 deletions(-)
> 
> diff --git a/Documentation/wmi/devices/bitland-mifs-wmi.rst b/Documentation/wmi/devices/bitland-mifs-wmi.rst
> index 27c3fd24827..39b4e98d0e6 100644
> --- a/Documentation/wmi/devices/bitland-mifs-wmi.rst
> +++ b/Documentation/wmi/devices/bitland-mifs-wmi.rst
> @@ -154,9 +154,10 @@ The following Command IDs know to be used on some models:
>  WMI Events (HID_EVENT20)
>  ========================
>  
> -The driver listens for events from the ``HID_EVENT20`` class
> -(GUID: ``{46c93e13-ee9b-4262-8488-563bca757fef}``). These events are triggered
> -by hotkeys or system state changes (e.g., plugging in AC power).
> +The ``mifs-wmi-events`` driver listens for events from the ``HID_EVENT20`` class
> +(GUID: ``{46c93e13-ee9b-4262-8488-563bca757fef}``) and forwards notifications to
> +subscribed control drivers such as ``bitland-mifs-wmi``. These events are
> +triggered by hotkeys or system state changes (e.g., plugging in AC power).
>  
>  Event Structure
>  ---------------
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba7650cb86b..4aa6e8e2114 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23698,6 +23698,7 @@ M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
>  L:	platform-driver-x86@vger.kernel.org
>  S:	Maintained
>  F:	drivers/platform/x86/bitland-mifs-wmi.c
> +F:	drivers/platform/x86/mifs-wmi-events.[ch]
>  
>  REDPINE WIRELESS DRIVER
>  L:	linux-wireless@vger.kernel.org
> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 78e39cafea9..c65f7f448b1 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -109,6 +109,12 @@ config GIGABYTE_WMI
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called gigabyte-wmi.
>  
> +config MIFS_WMI_EVENTS
> +	tristate
> +	depends on ACPI_WMI
> +	depends on INPUT
> +	select INPUT_SPARSEKMAP
> +
>  config BITLAND_MIFS_WMI
>  	tristate "Bitland MIFS (MiInterface) WMI driver"
>  	depends on ACPI_WMI
> @@ -118,7 +124,7 @@ config BITLAND_MIFS_WMI
>  	depends on POWER_SUPPLY
>  	default REDMI_WMI if REDMI_WMI
>  	select ACPI_PLATFORM_PROFILE
> -	select INPUT_SPARSEKMAP
> +	select MIFS_WMI_EVENTS
>  	help
>  	  This is a driver for Bitland MiInterface based laptops.
>  
> diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
> index 405e487a458..072a35c55e0 100644
> --- a/drivers/platform/x86/Makefile
> +++ b/drivers/platform/x86/Makefile
> @@ -11,6 +11,7 @@ obj-$(CONFIG_NVIDIA_WMI_EC_BACKLIGHT)	+= nvidia-wmi-ec-backlight.o
>  obj-$(CONFIG_XIAOMI_WMI)		+= xiaomi-wmi.o
>  obj-$(CONFIG_XIAOMI_WMI_KEYS)		+= xiaomi-wmi-keys.o
>  obj-$(CONFIG_GIGABYTE_WMI)		+= gigabyte-wmi.o
> +obj-$(CONFIG_MIFS_WMI_EVENTS)		+= mifs-wmi-events.o
>  obj-$(CONFIG_BITLAND_MIFS_WMI)		+= bitland-mifs-wmi.o
>  
>  # Acer
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 4aa05b8b45b..182df866031 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -9,7 +9,6 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/array_size.h>
> -#include <linux/bits.h>
>  #include <linux/cleanup.h>
>  #include <linux/container_of.h>
>  #include <linux/dev_printk.h>
> @@ -19,9 +18,6 @@
>  #include <linux/err.h>
>  #include <linux/hwmon.h>
>  #include <linux/init.h>
> -#include <linux/input-event-codes.h>
> -#include <linux/input.h>
> -#include <linux/input/sparse-keymap.h>
>  #include <linux/kernel.h>
>  #include <linux/leds.h>
>  #include <linux/module.h>
> @@ -39,14 +35,10 @@
>  #include <linux/units.h>
>  #include <linux/wmi.h>
>  
> -#define BI_HOTKEY_CODE(id, low, high) \
> -	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
> -
> -#define AI_KEY_VALUE_MASK    BIT(8)
> +#include "mifs-wmi-events.h"
>  
>  #define DRV_NAME		"bitland-mifs-wmi"
>  #define BITLAND_MIFS_GUID	"B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B"
> -#define BITLAND_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"
>  
>  enum bitland_mifs_operation {
>  	WMI_METHOD_GET	= 0xFA00,
> @@ -205,48 +197,6 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
>  	{}
>  };
>  
> -enum bitland_mifs_event_id {
> -	WMI_EVENT_SWITCHVIDEOMODE	= 1,
> -	WMI_EVENT_SELECTIVE_SCREENSHOT	= 2,
> -	WMI_EVENT_ALL_APPLICATIONS	= 3,
> -	WMI_EVENT_AIRPLANE_MODE		= 4,
> -	WMI_EVENT_KBD_BRIGHTNESS	= 5,
> -	WMI_EVENT_TOUCHPAD_STATE	= 6,
> -	WMI_EVENT_FNLOCK_STATE		= 7,
> -	WMI_EVENT_KBD_MODE		= 8,
> -	WMI_EVENT_CAPSLOCK_STATE	= 9,
> -	WMI_EVENT_CALCULATOR_START	= 11,
> -	WMI_EVENT_BROWSER_START		= 12,
> -	WMI_EVENT_NUMLOCK_STATE		= 13,
> -	WMI_EVENT_SCROLLLOCK_STATE	= 14,
> -	WMI_EVENT_PERFORMANCE_PLAN	= 15,
> -	WMI_EVENT_FN_J			= 16,
> -	WMI_EVENT_FN_F			= 17,
> -	WMI_EVENT_FN_0			= 18,
> -	WMI_EVENT_FN_1			= 19,
> -	WMI_EVENT_FN_2			= 20,
> -	WMI_EVENT_FN_3			= 21,
> -	WMI_EVENT_PERFORMANCE_PLAN_ALT	= 22,
> -	WMI_EVENT_FN_5			= 24,
> -	WMI_EVENT_REFRESH_RATE		= 25,
> -	WMI_EVENT_CPU_FAN_SPEED		= 26,
> -	WMI_EVENT_CONFIG		= 27,
> -	WMI_EVENT_GPU_FAN_SPEED		= 32,
> -	WMI_EVENT_MIC_MUTE		= 33,
> -	WMI_EVENT_RESERVED_23		= 34,
> -	WMI_EVENT_OPEN_APP		= 35,
> -	WMI_EVENT_PERFORMANCE_CYCLE	= 40,
> -};
> -
> -enum bitland_mifs_event_type {
> -	WMI_EVENT_TYPE_HOTKEY	= 1,
> -};
> -
> -enum bitland_wmi_device_type {
> -	BITLAND_WMI_CONTROL	= 0,
> -	BITLAND_WMI_EVENT	= 1,
> -};
> -
>  struct bitland_mifs_input {
>  	__le16 operation;
>  	__le16 function;
> @@ -271,28 +221,6 @@ union bitland_mifs_output_buf {
>  	u8 raw[32];
>  };
>  
> -struct bitland_mifs_event {
> -	u8 event_type;
> -	u8 event_id;
> -	u8 value_low;	/* For most events, this is the value */
> -	u8 value_high;	/* For fan speed events, combined with value_low */
> -	u8 reserved[4];
> -} __packed;
> -
> -static BLOCKING_NOTIFIER_HEAD(bitland_notifier_list);
> -
> -enum bitland_notifier_actions {
> -	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> -	BITLAND_NOTIFY_HWMON,
> -};
> -
> -struct bitland_fan_notify_data {
> -	int channel; /* 0 = CPU, 1 = GPU */
> -	u16 speed;
> -};
> -
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> @@ -300,7 +228,6 @@ struct bitland_mifs_wmi_data {
>  	struct led_classdev kbd_led;
>  	struct notifier_block notifier;
>  	struct notifier_block ac_notifier;
> -	struct input_dev *input_dev;
>  	struct device *hwmon_dev;
>  	struct device *pp_dev;
>  	const struct bitland_mifs_quirks *quirks;
> @@ -572,7 +499,6 @@ static int bitland_mifs_wmi_suspend(struct device *dev)
>  	enum platform_profile_option profile;
>  	int ret;
>  
> -	/* Skip event device */
>  	if (!data->pp_dev)
>  		return 0;
>  
> @@ -593,7 +519,6 @@ static int bitland_mifs_wmi_resume(struct device *dev)
>  	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	int ret;
>  
> -	/* Skip event device, or nothing was saved on suspend */
>  	if (!data->pp_dev || !data->profile_saved)
>  		return 0;
>  
> @@ -914,88 +839,33 @@ static const struct attribute *const laptop_attrs[] = {
>  };
>  ATTRIBUTE_GROUPS(laptop);
>  
> -static const struct key_entry bitland_mifs_wmi_keymap[] = {
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
> -
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_CALCULATOR_START, 1, 0), { KEY_CALC } },
> -
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_BROWSER_START, 1, 0), { KEY_WWW } },
> -
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_J, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_F, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_0, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_1, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_2, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_3, 0, 0), {} },
> -	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_FN_5, 0, 0), {} },
> -
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SELECTIVE_SCREENSHOT, 0, 0),
> -		{ KEY_SELECTIVE_SCREENSHOT } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_ALL_APPLICATIONS, 0, 0), { KEY_ALL_APPLICATIONS } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_CONFIG, 0, 0), { KEY_CONFIG } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_CONFIG, 1, 0), { KEY_CONFIG } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 1, 0), { KEY_SWITCHVIDEOMODE } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 0, 0), { KEY_SWITCHVIDEOMODE } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0), { KEY_REFRESH_RATE_TOGGLE } },
> -
> -	/* Mic-mute key */
> -	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 0, 0), { KEY_MICMUTE } },
> -	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 1, 0), { KEY_MICMUTE } },
> -
> -	/* AI button has code for each position */
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_5, 1, 0), { KEY_ASSISTANT } },
> -
> -	{ KE_KEY, BI_HOTKEY_CODE(0x19, 1, 0), { KEY_ASSISTANT } },
> -
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0, 0), {KEY_KBDILLUMTOGGLE} },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0x80, 0), {KEY_KBDILLUMTOGGLE} },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 5, 0), {KEY_KBDILLUMTOGGLE} },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0x0a, 0), {KEY_KBDILLUMTOGGLE} },
> -
> -	/* Xiaomi G Command Center */
> -	{ KE_KEY, BI_HOTKEY_CODE(0x0a, 1, 0), { KEY_VENDOR } },
> -
> -	/* Fn Lock state */
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FNLOCK_STATE, 0, 0), { KEY_FN_ESC } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FNLOCK_STATE, 1, 0), { KEY_FN_ESC } },
> -
> -	/* Fn+`/1/2/3/4 */
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_F, 1, 0), { KEY_F13 } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_0, 1, 0), { KEY_F14 } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_1, 1, 0), { KEY_F15 } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_2, 1, 0), { KEY_F16 } },
> -	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_FN_3, 1, 0), { KEY_F17 } },
> -
> -	{ KE_END }
> -};
> -
>  static int bitland_notifier_callback(struct notifier_block *nb,
>  				     unsigned long action, void *data)
>  {
>  	struct bitland_mifs_wmi_data *data_ctx =
>  		container_of(nb, struct bitland_mifs_wmi_data, notifier);
> -	struct bitland_fan_notify_data *fan_info;
> +	struct mifs_wmi_fan_data *fan_info;
>  	u8 *brightness;
>  
>  	switch (action) {
> -	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
> +	case MIFS_WMI_KBD_BRIGHTNESS:
>  		brightness = data;
>  		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
>  							  *brightness);
>  		return NOTIFY_OK;
> -	case BITLAND_NOTIFY_PLATFORM_PROFILE:
> +	case MIFS_WMI_PROFILE_CHANGED:
>  		if (!data_ctx->pp_dev)
>  			return NOTIFY_DONE;
>  
>  		platform_profile_notify(data_ctx->pp_dev);
>  		return NOTIFY_OK;
> -	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> +	case MIFS_WMI_PROFILE_CYCLE:
>  		if (!data_ctx->pp_dev)
>  			return NOTIFY_DONE;
>  
>  		platform_profile_cycle();
>  		return NOTIFY_OK;
> -	case BITLAND_NOTIFY_HWMON:
> +	case MIFS_WMI_FAN_SPEED:
>  		if (!data_ctx->has_fans)
>  			return NOTIFY_DONE;
>  
> @@ -1035,8 +905,6 @@ static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data *data)
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  {
>  	struct bitland_mifs_wmi_data *drv_data;
> -	enum bitland_wmi_device_type dev_type =
> -		(enum bitland_wmi_device_type)(unsigned long)context;
>  	struct led_init_data init_data = {
>  		.devicename = DRV_NAME,
>  		.default_label = ":" LED_FUNCTION_KBD_BACKLIGHT,
> @@ -1066,25 +934,6 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	if (dmi_id)
>  		drv_data->quirks = dmi_id->driver_data;
>  
> -	if (dev_type == BITLAND_WMI_EVENT) {
> -		/* Register input device for hotkeys */
> -		drv_data->input_dev = devm_input_allocate_device(&wdev->dev);
> -		if (!drv_data->input_dev)
> -			return -ENOMEM;
> -
> -		drv_data->input_dev->name = "Bitland MIFS WMI hotkeys";
> -		drv_data->input_dev->phys = "wmi/input0";
> -		drv_data->input_dev->id.bustype = BUS_HOST;
> -		drv_data->input_dev->dev.parent = &wdev->dev;
> -
> -		ret = sparse_keymap_setup(drv_data->input_dev,
> -					  bitland_mifs_wmi_keymap, NULL);
> -		if (ret)
> -			return ret;
> -
> -		return input_register_device(drv_data->input_dev);
> -	}
> -
>  	/* Register platform profile */
>  	ret = bitland_mifs_register_profile(drv_data);
>  	if (ret)
> @@ -1108,117 +957,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
> -	return devm_blocking_notifier_chain_register(&wdev->dev,
> -						     &bitland_notifier_list,
> -						     &drv_data->notifier);
> -}
> -
> -static bool bitland_is_ai_key_scancode(unsigned int code)
> -{
> -	return code == BI_HOTKEY_CODE(WMI_EVENT_FN_5, 1, 0) ||
> -		code == BI_HOTKEY_CODE(0x19, 1, 0);
> -}
> -
> -static void bitland_mifs_wmi_report_key(struct wmi_device *wdev, u32 payload)
> -{
> -	struct bitland_mifs_wmi_data *data = dev_get_drvdata(&wdev->dev);
> -	struct key_entry *entry;
> -	bool autorelease = true;
> -	int value = 1;
> -
> -	entry = sparse_keymap_entry_from_scancode(data->input_dev, payload);
> -	if (!entry) {
> -		dev_dbg(&wdev->dev, "Unknown WMI hotkey with payload 0x%08x\n", payload);
> -		return;
> -	}
> -
> -	/* AI key quirk */
> -	if (bitland_is_ai_key_scancode(entry->code)) {
> -		value = !(payload & AI_KEY_VALUE_MASK);
> -		autorelease = false;
> -	}
> -
> -	guard(mutex)(&data->lock);
> -	sparse_keymap_report_entry(data->input_dev, entry, value, autorelease);
> -}
> -
> -static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
> -				    const struct wmi_buffer *buffer)
> -{
> -	const struct bitland_mifs_event *event = buffer->data;
> -	struct bitland_fan_notify_data fan_data;
> -	u8 brightness;
> -	u32 payload;
> -
> -	/* Validate event type */
> -	if (event->event_type != WMI_EVENT_TYPE_HOTKEY)
> -		return;
> -
> -	dev_dbg(&wdev->dev,
> -		"WMI event: id=0x%02x value_low=0x%02x value_high=0x%02x\n",
> -		event->event_id, event->value_low, event->value_high);
> -
> -	switch (event->event_id) {
> -	case WMI_EVENT_KBD_BRIGHTNESS:
> -		brightness = event->value_low;
> -		blocking_notifier_call_chain(&bitland_notifier_list,
> -					     BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -					     &brightness);
> -		return;
> -
> -	case WMI_EVENT_PERFORMANCE_PLAN:
> -	case WMI_EVENT_PERFORMANCE_PLAN_ALT:
> -		blocking_notifier_call_chain(&bitland_notifier_list,
> -					     BITLAND_NOTIFY_PLATFORM_PROFILE,
> -					     NULL);
> -		return;
> -
> -	case WMI_EVENT_PERFORMANCE_CYCLE:
> -		blocking_notifier_call_chain(&bitland_notifier_list,
> -					     BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> -					     NULL);
> -		return;
> -
> -	/*
> -	 * The device has 3 fans (CPU, GPU, SYS),
> -	 * but there are only the CPU and GPU fan has events
> -	 */
> -	case WMI_EVENT_CPU_FAN_SPEED:
> -	case WMI_EVENT_GPU_FAN_SPEED:
> -		/* Redmi refresh rate toggle quirk */
> -		if (event->event_id == WMI_EVENT_CPU_FAN_SPEED &&
> -		    event->value_low == 0 && event->value_high == 0) {
> -			payload = BI_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0);
> -			bitland_mifs_wmi_report_key(wdev, payload);
> -			return;
> -		}
> -
> -		if (event->event_id == WMI_EVENT_CPU_FAN_SPEED)
> -			fan_data.channel = 0;
> -		else
> -			fan_data.channel = 1;
> -
> -		/* Fan speed is 16-bit value (value_low is LSB, value_high is MSB) */
> -		fan_data.speed = (event->value_high << 8) | event->value_low;
> -		blocking_notifier_call_chain(&bitland_notifier_list,
> -					     BITLAND_NOTIFY_HWMON,
> -					     &fan_data);
> -		return;
> -
> -	default:
> -		dev_dbg(&wdev->dev,
> -			"Unknown WMI event: id=0x%02x value_low=0x%02x value_high=0x%02x\n",
> -			event->event_id, event->value_low, event->value_high);
> -		break;
> -	}
> -
> -	payload = get_unaligned_le32(buffer->data);
> -	bitland_mifs_wmi_report_key(wdev, payload);
> +	return devm_mifs_wmi_register_notifier(&wdev->dev, &drv_data->notifier);
>  }
>  
>  static const struct wmi_device_id bitland_mifs_wmi_id_table[] = {
> -	{ BITLAND_MIFS_GUID, (void *)BITLAND_WMI_CONTROL },
> -	{ BITLAND_EVENT_GUID, (void *)BITLAND_WMI_EVENT },
> +	{ BITLAND_MIFS_GUID },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(wmi, bitland_mifs_wmi_id_table);
> @@ -1231,9 +974,7 @@ static struct wmi_driver bitland_mifs_wmi_driver = {
>  		.pm = pm_sleep_ptr(&bitland_mifs_wmi_pm_ops),
>  	},
>  	.id_table = bitland_mifs_wmi_id_table,
> -	.min_event_size = sizeof(struct bitland_mifs_event),
>  	.probe = bitland_mifs_wmi_probe,
> -	.notify_new = bitland_mifs_wmi_notify,
>  };
>  
>  module_wmi_driver(bitland_mifs_wmi_driver);
> @@ -1241,3 +982,4 @@ module_wmi_driver(bitland_mifs_wmi_driver);
>  MODULE_AUTHOR("Mingyou Chen <qby140326@gmail.com>");
>  MODULE_DESCRIPTION("Bitland MIFS (MiInterface) WMI driver");
>  MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("MIFS_WMI_EVENTS");
> diff --git a/drivers/platform/x86/mifs-wmi-events.c b/drivers/platform/x86/mifs-wmi-events.c
> new file mode 100644
> index 00000000000..bd416abfa1d
> --- /dev/null
> +++ b/drivers/platform/x86/mifs-wmi-events.c
> @@ -0,0 +1,303 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * MIFS WMI events
> + *
> + * Copyright (C) 2026 Mingyou Chen <qby140326@gmail.com>
> + */
> +
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/device/devres.h>
> +#include <linux/errno.h>
> +#include <linux/export.h>
> +#include <linux/input-event-codes.h>
> +#include <linux/input.h>
> +#include <linux/input/sparse-keymap.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/notifier.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/wmi.h>
> +
> +#include "mifs-wmi-events.h"
> +
> +#define MIFS_WMI_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"
> +#define AI_KEY_VALUE_MASK	BIT(8)
> +
> +enum mifs_wmi_event_id {
> +	WMI_EVENT_SWITCHVIDEOMODE	= 1,
> +	WMI_EVENT_SELECTIVE_SCREENSHOT	= 2,
> +	WMI_EVENT_ALL_APPLICATIONS	= 3,
> +	WMI_EVENT_AIRPLANE_MODE		= 4,
> +	WMI_EVENT_KBD_BRIGHTNESS	= 5,
> +	WMI_EVENT_TOUCHPAD_STATE	= 6,
> +	WMI_EVENT_FNLOCK_STATE		= 7,
> +	WMI_EVENT_KBD_MODE		= 8,
> +	WMI_EVENT_CAPSLOCK_STATE	= 9,
> +	WMI_EVENT_CALCULATOR_START	= 11,
> +	WMI_EVENT_BROWSER_START		= 12,
> +	WMI_EVENT_NUMLOCK_STATE		= 13,
> +	WMI_EVENT_SCROLLLOCK_STATE	= 14,
> +	WMI_EVENT_PERFORMANCE_PLAN	= 15,
> +	WMI_EVENT_FN_J			= 16,
> +	WMI_EVENT_FN_F			= 17,
> +	WMI_EVENT_FN_0			= 18,
> +	WMI_EVENT_FN_1			= 19,
> +	WMI_EVENT_FN_2			= 20,
> +	WMI_EVENT_FN_3			= 21,
> +	WMI_EVENT_PERFORMANCE_PLAN_ALT	= 22,
> +	WMI_EVENT_FN_5			= 24,
> +	WMI_EVENT_REFRESH_RATE		= 25,
> +	WMI_EVENT_CPU_FAN_SPEED		= 26,
> +	WMI_EVENT_CONFIG		= 27,
> +	WMI_EVENT_GPU_FAN_SPEED		= 32,
> +	WMI_EVENT_MIC_MUTE		= 33,
> +	WMI_EVENT_RESERVED_23		= 34,
> +	WMI_EVENT_OPEN_APP		= 35,
> +	WMI_EVENT_PERFORMANCE_CYCLE	= 40,
> +};
> +
> +enum mifs_wmi_event_type {
> +	WMI_EVENT_TYPE_HOTKEY	= 1,
> +};
> +
> +#define MIFS_HOTKEY_CODE(id, low, high) \
> +	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
> +
> +struct mifs_wmi_data {
> +	struct input_dev *input_dev;
> +	struct mutex lock;	/* Serializes key reports */
> +};
> +
> +struct mifs_wmi_event {
> +	u8 event_type;
> +	u8 event_id;
> +	u8 value_low;	/* For most events, this is the value */
> +	u8 value_high;	/* For fan speed events, combined with value_low */
> +	u8 reserved[4];
> +} __packed;
> +
> +static BLOCKING_NOTIFIER_HEAD(mifs_wmi_chain);
> +
> +/**
> + * devm_mifs_wmi_register_notifier() - Subscribe to MIFS WMI events
> + * @dev: Device whose lifetime bounds the subscription
> + * @nb: Notifier block for the events
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int devm_mifs_wmi_register_notifier(struct device *dev, struct notifier_block *nb)
> +{
> +	return devm_blocking_notifier_chain_register(dev, &mifs_wmi_chain, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_mifs_wmi_register_notifier, "MIFS_WMI_EVENTS");
> +
> +static const struct key_entry mifs_wmi_keymap[] = {
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
> +
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_CALCULATOR_START, 1, 0), { KEY_CALC } },
> +
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_BROWSER_START, 1, 0), { KEY_WWW } },
> +
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_J, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_F, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_0, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_1, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_2, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_3, 0, 0), {} },
> +	{ KE_IGNORE, MIFS_HOTKEY_CODE(WMI_EVENT_FN_5, 0, 0), {} },
> +
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_SELECTIVE_SCREENSHOT, 0, 0),
> +		{ KEY_SELECTIVE_SCREENSHOT } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_ALL_APPLICATIONS, 0, 0), { KEY_ALL_APPLICATIONS } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_CONFIG, 0, 0), { KEY_CONFIG } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_CONFIG, 1, 0), { KEY_CONFIG } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 1, 0), { KEY_SWITCHVIDEOMODE } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 0, 0), { KEY_SWITCHVIDEOMODE } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0), { KEY_REFRESH_RATE_TOGGLE } },
> +
> +	/* Mic-mute key */
> +	{ KE_KEY,    MIFS_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 0, 0), { KEY_MICMUTE } },
> +	{ KE_KEY,    MIFS_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 1, 0), { KEY_MICMUTE } },
> +
> +	/* AI button has code for each position */
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_5, 1, 0), { KEY_ASSISTANT } },
> +
> +	{ KE_KEY, MIFS_HOTKEY_CODE(0x19, 1, 0), { KEY_ASSISTANT } },
> +
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0, 0), { KEY_KBDILLUMTOGGLE } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0x80, 0), { KEY_KBDILLUMTOGGLE } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 5, 0), { KEY_KBDILLUMTOGGLE } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_KBD_BRIGHTNESS, 0x0a, 0), { KEY_KBDILLUMTOGGLE } },
> +
> +	/* Xiaomi G Command Center */
> +	{ KE_KEY, MIFS_HOTKEY_CODE(0x0a, 1, 0), { KEY_VENDOR } },
> +
> +	/* Fn Lock state */
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FNLOCK_STATE, 0, 0), { KEY_FN_ESC } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FNLOCK_STATE, 1, 0), { KEY_FN_ESC } },
> +
> +	/* Fn+`/1/2/3/4 */
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_F, 1, 0), { KEY_F13 } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_0, 1, 0), { KEY_F14 } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_1, 1, 0), { KEY_F15 } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_2, 1, 0), { KEY_F16 } },
> +	{ KE_KEY, MIFS_HOTKEY_CODE(WMI_EVENT_FN_3, 1, 0), { KEY_F17 } },
> +
> +	{ KE_END }
> +};
> +
> +static bool mifs_wmi_is_ai_key_scancode(unsigned int code)
> +{
> +	return code == MIFS_HOTKEY_CODE(WMI_EVENT_FN_5, 1, 0) ||
> +		code == MIFS_HOTKEY_CODE(0x19, 1, 0);
> +}
> +
> +static void mifs_wmi_report_key(struct wmi_device *wdev, u32 payload)
> +{
> +	struct mifs_wmi_data *data = dev_get_drvdata(&wdev->dev);
> +	struct key_entry *entry;
> +	bool autorelease = true;
> +	int value = 1;
> +
> +	entry = sparse_keymap_entry_from_scancode(data->input_dev, payload);
> +	if (!entry) {
> +		dev_dbg(&wdev->dev, "Unknown WMI hotkey with payload 0x%08x\n", payload);
> +		return;
> +	}
> +
> +	/* AI key quirk */
> +	if (mifs_wmi_is_ai_key_scancode(entry->code)) {
> +		value = !(payload & AI_KEY_VALUE_MASK);
> +		autorelease = false;
> +	}
> +
> +	guard(mutex)(&data->lock);
> +	sparse_keymap_report_entry(data->input_dev, entry, value, autorelease);
> +}
> +
> +static void mifs_wmi_notify(struct wmi_device *wdev, const struct wmi_buffer *buffer)
> +{
> +	const struct mifs_wmi_event *event = buffer->data;
> +	struct mifs_wmi_fan_data fan_data;
> +	u8 brightness;
> +	u32 payload;
> +
> +	/* Validate event type */
> +	if (event->event_type != WMI_EVENT_TYPE_HOTKEY)
> +		return;
> +
> +	dev_dbg(&wdev->dev,
> +		"WMI event: id=0x%02x value_low=0x%02x value_high=0x%02x\n",
> +		event->event_id, event->value_low, event->value_high);
> +
> +	switch (event->event_id) {
> +	case WMI_EVENT_KBD_BRIGHTNESS:
> +		brightness = event->value_low;
> +		blocking_notifier_call_chain(&mifs_wmi_chain,
> +					     MIFS_WMI_KBD_BRIGHTNESS,
> +					     &brightness);
> +		return;
> +
> +	case WMI_EVENT_PERFORMANCE_PLAN:
> +	case WMI_EVENT_PERFORMANCE_PLAN_ALT:
> +		blocking_notifier_call_chain(&mifs_wmi_chain,
> +					     MIFS_WMI_PROFILE_CHANGED,
> +					     NULL);
> +		return;
> +
> +	case WMI_EVENT_PERFORMANCE_CYCLE:
> +		blocking_notifier_call_chain(&mifs_wmi_chain,
> +					     MIFS_WMI_PROFILE_CYCLE,
> +					     NULL);
> +		return;
> +
> +	/*
> +	 * The device has 3 fans (CPU, GPU, SYS),
> +	 * but there are only the CPU and GPU fan has events
> +	 */
> +	case WMI_EVENT_CPU_FAN_SPEED:
> +	case WMI_EVENT_GPU_FAN_SPEED:
> +		/* Redmi refresh rate toggle quirk */
> +		if (event->event_id == WMI_EVENT_CPU_FAN_SPEED &&
> +		    event->value_low == 0 && event->value_high == 0) {
> +			payload = MIFS_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0);
> +			break;
> +		}
> +
> +		if (event->event_id == WMI_EVENT_CPU_FAN_SPEED)
> +			fan_data.channel = 0;
> +		else
> +			fan_data.channel = 1;
> +
> +		/* Fan speed is 16-bit value (value_low is LSB, value_high is MSB) */
> +		fan_data.speed = (event->value_high << 8) | event->value_low;
> +		blocking_notifier_call_chain(&mifs_wmi_chain,
> +					     MIFS_WMI_FAN_SPEED,
> +					     &fan_data);
> +		return;
> +
> +	default:
> +		payload = get_unaligned_le32(buffer->data);
> +		break;
> +	}
> +
> +	mifs_wmi_report_key(wdev, payload);
> +}
> +
> +static int mifs_wmi_events_probe(struct wmi_device *wdev, const void *context)
> +{
> +	struct device *dev = &wdev->dev;
> +	struct mifs_wmi_data *data;
> +	int ret;
> +
> +	data = devm_kzalloc_obj(dev, *data);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Register input device for hotkeys */
> +	data->input_dev = devm_input_allocate_device(dev);
> +	if (!data->input_dev)
> +		return -ENOMEM;
> +
> +	data->input_dev->name = "Bitland MIFS WMI hotkeys";
> +	data->input_dev->phys = "wmi/input0";
> +	data->input_dev->id.bustype = BUS_HOST;
> +
> +	ret = sparse_keymap_setup(data->input_dev, mifs_wmi_keymap, NULL);
> +	if (ret)
> +		return ret;
> +
> +	dev_set_drvdata(dev, data);
> +	return input_register_device(data->input_dev);
> +}
> +
> +static const struct wmi_device_id mifs_wmi_events_id_table[] = {
> +	{ MIFS_WMI_EVENT_GUID },
> +	{}
> +};
> +MODULE_DEVICE_TABLE(wmi, mifs_wmi_events_id_table);
> +
> +static struct wmi_driver mifs_wmi_events_driver = {
> +	.no_singleton = true,
> +	.driver = {
> +		.name = "mifs-wmi-events",
> +		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
> +	},
> +	.id_table = mifs_wmi_events_id_table,
> +	.min_event_size = sizeof(struct mifs_wmi_event),
> +	.probe = mifs_wmi_events_probe,
> +	.notify_new = mifs_wmi_notify,
> +};
> +module_wmi_driver(mifs_wmi_events_driver);
> +
> +MODULE_AUTHOR("Mingyou Chen <qby140326@gmail.com>");
> +MODULE_DESCRIPTION("MIFS WMI events and hotkeys");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/platform/x86/mifs-wmi-events.h b/drivers/platform/x86/mifs-wmi-events.h
> new file mode 100644
> index 00000000000..b5a50c74795
> --- /dev/null
> +++ b/drivers/platform/x86/mifs-wmi-events.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _MIFS_WMI_EVENTS_H_
> +#define _MIFS_WMI_EVENTS_H_
> +
> +#include <linux/types.h>
> +
> +struct device;
> +struct notifier_block;
> +
> +enum mifs_wmi_action {
> +	MIFS_WMI_KBD_BRIGHTNESS,
> +	MIFS_WMI_PROFILE_CHANGED,
> +	MIFS_WMI_PROFILE_CYCLE,
> +	MIFS_WMI_FAN_SPEED,
> +};
> +
> +struct mifs_wmi_fan_data {
> +	int channel; /* 0 = CPU, 1 = GPU */
> +	u16 speed;
> +};
> +
> +int devm_mifs_wmi_register_notifier(struct device *dev, struct notifier_block *nb);
> +
> +#endif
> 
> -- 
> 2.56.1
> 
> 
Hi,

bitland-mifs-wmi already handles the event device independently even if
the control interface is not present.

Could we export devm_bitland_mifs_register_notifier() directly from
bitland-mifs-wmi instead? That would avoid adding a new module and keep
the changes minimal.
