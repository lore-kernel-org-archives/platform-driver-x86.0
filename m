Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237678;
	b=dApFJHJM+pLVcDe6+jtOYZEnJUVCIp5NadC56ZQnJnUOI0yAAW6DaL8eYTIDLaInM1tv
	 5V/Hgny+mANbyr1CYzKC7dcGW+1l+pMnLd8hG7we7Y0qScmAIR/xy7Qn5d/JfgpnEelG6
	 mgwddTqn+wPAy6Lnpbx11CvmxaJkonljeBNzji3bH4FuEVgwvWb4dZGi2mnWUEEs/lYk3
	 3+vseJafnEPygHl0Q72h0jxzu4EDH3hQuWhr5RDm7oBf7dzo0ampddWgZy2+1JvFCkCoA
	 v+50b1Cf0yX9BJIJi72boqFcZVxo2my/VkX5Ax5KE9xtMr+bIcKMeJ7nNAWWqmAwJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=i6LXvMpDJ7dvmRw8XfBvuv0Gnf1pjJJJsWxUDkxoUjY=;
	b=MNpBntAvYyA2qQJYw0CsMH48/aeyOy50Gvw3r8X1rUBBKsAZdaH9bEQK2X2FgaFx10Hy
	 6C88Jtu6VctS6Jig0AZzUThr9s9pOUCRctD9NJXskTMy42bDBWtXSy4sycBHbI/mgzLfJ
	 urt5pznwad7nWq3ltg7Nm1XSQoTRx3LrptK9hFfxm2HFvF0iOx0z6ZLfPyoj5KEbRlxK2
	 6SX0epRJAwj8j68/1t9Wk54rb5PoEnUqCsD2W8VprmjwYTTvgUoaqPBrWhlUCq89HzIIa
	 CSfZfeDcdWKDijSp44MtX9PgWDzQuMiM3MAZQtujJvqt1D9ItW4/Rq0bmrcTO33uVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEtRZpU0;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF9C606A31D;
	Mon, 14 Dec 2026 08:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEtRZpU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797237678; x=1828773678;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=i6LXvMpDJ7dvmRw8XfBvuv0Gnf1pjJJJsWxUDkxoUjY=;
  b=EEtRZpU0E+AlbPKSWzyHv+DfXn64qdVFVw9TrIAca+FVtLLGbC0PfG3j
   bcioA+sZu4mAu3VkoUVcBVCS1SPUfuJ775yKuXyGKw5YIcHECgkqlt6Z7
   TVENZRRrpCZWmaop++VPGzD7f3UTdtkWF5VTXkufbzOb6A4Da0qqoKknw
   atdQxyBlJxxIoiRerl+ATNFZznDuMfslRvlNDjBKF0ZzTxvA8+E4/6wMP
   leMCweh+mGxjuGT70yAN3mveNWmjzezb7UG9dnID59aVtFzOaYMqrDh9i
   QA3OvSYjRwkVNGprWDltson4M0SPhjjH07fAYH1nfdipc8fng9v5IDuYh
   w==;
X-CSE-ConnectionGUID: uMC9SnxPTjWDK16uoOc2rA==
X-CSE-MsgGUID: kJLJBXq8SJCno8yJe5Q/qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6261436"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6261436"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:41:15 -0800
X-CSE-ConnectionGUID: I8yjwe5bQ7WX6CGT+H7FdA==
X-CSE-MsgGUID: 4mOvkbosQ++vZ2Hp1qy1vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16489673"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:41:08 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 10:41:04 +0200 (EET)
To: Ayman Bagabas <ayman.bagabas@gmail.com>
cc: Denis Yakovlev <denis@mfthesun.ru>, Hans de Goede <hansg@kernel.org>, 
    Guenter Roeck <linux@roeck-us.net>, 
    =?ISO-8859-15?Q?Eren_=D6zen?= <erenozen@protonmail.com>, 
    Fuwei Xie <12313607@mail.sustech.edu.cn>, 
    Nikita Dubrovskih <testname142@gmail.com>, 
    platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, Denis Yakovlev <mfthesun@vivaldi.net>
Subject: Re: [PATCH v8 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
In-Reply-To: <CAB3uXr59Avwvn-nDTk9_PTBoRq-o7f9nE1uHm73Fo1vNwsRrKg@mail.gmail.com>
Message-ID: <bc355412-c904-d582-ccd4-36aee96c34db@linux.intel.com>
References: <20261212190600.370177-1-denis@mfthesun.ru> <20261212190600.370177-3-denis@mfthesun.ru> <CAB3uXr59Avwvn-nDTk9_PTBoRq-o7f9nE1uHm73Fo1vNwsRrKg@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-463820291-1797237664=:1197"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-463820291-1797237664=:1197
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sat, 12 Dec 2026, Ayman Bagabas wrote:

> Denis,
>=20
> Please ensure that the changes introduced here are compatible with the
> out-of-tree module.

Hi,

What goal is that? This is upstream kernel driver development list,=20
out-of-tree module compatibility is not among our concerns.

--
 i.

> On Sat, Dec 12, 2026 at 2:12=E2=80=AFPM Denis Yakovlev <denis@mfthesun.ru=
> wrote:
> >
> > From: Denis Yakovlev <mfthesun@vivaldi.net>
> >
> > HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
> > control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
> > (0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
> > 0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).
> >
> > Register a platform::kbd_backlight LED class device with max_brightness=
=3D2
> > (0=3Doff, 1=3Dlow, 2=3Dhigh) using LED_BRIGHT_HW_CHANGED when \GKBM/\SK=
BM
> > are present and report a known mode, and expose stop_timeout when
> > \GKBT/\SKBT are present.
> >
> > The driver has no PM callbacks and leaves the EC state untouched during
> > suspend/resume. The firmware preserves raw modes, including AUTO, acros=
s
> > s2idle. The stop_timeout ABI accepts decimal values with s/m/h/d suffix=
es
> > and reads back in seconds with an s suffix.
> >
> > Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
> > across suspend/resume.
> >
> > Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
> > ---
> >  .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
> >  drivers/platform/x86/huawei-wmi.c             | 280 +++++++++++++++++-
> >  2 files changed, 284 insertions(+), 8 deletions(-)
> >  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-hu=
awei-wmi
> >
> > diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wm=
i b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > new file mode 100644
> > index 000000000..11757daa7
> > --- /dev/null
> > +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > @@ -0,0 +1,12 @@
> > +What:          /sys/class/leds/platform::kbd_backlight/stop_timeout
> > +Date:          December 2026
> > +KernelVersion: 7.5
> > +Contact:       platform-driver-x86@vger.kernel.org
> > +Description:
> > +               Read/write keyboard backlight auto-off timeout, provide=
d by
> > +               the huawei-wmi driver. Accepted values are 0..65535 sec=
onds,
> > +               with an optional suffix: 's' (seconds), 'm' (minutes),
> > +               'h' (hours), or 'd' (days). Values are parsed in decima=
l.
> > +               Writing 0 or 0s disables automatic turn-off. Reading re=
turns
> > +               the timeout in seconds followed by 's' (for example, "3=
0s").
> > +               Exposed only when the ACPI \GKBT and \SKBT methods are =
present.
> > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/h=
uawei-wmi.c
> > index 6671bdca1..13c820b41 100644
> > --- a/drivers/platform/x86/huawei-wmi.c
> > +++ b/drivers/platform/x86/huawei-wmi.c
> > @@ -39,6 +39,10 @@ enum {
> >         FN_LOCK_GET                     =3D 0x00000604, /* \GFRS */
> >         FN_LOCK_SET                     =3D 0x00000704, /* \SFRS */
> >         MICMUTE_LED_SET                 =3D 0x00000b04, /* \SMLS */
> > +       KBDLIGHT_TIMEOUT_SET            =3D 0x00001106, /* \SKBT */
> > +       KBDLIGHT_TIMEOUT_GET            =3D 0x00001206, /* \GKBT */
> > +       KBDLIGHT_MODE_GET               =3D 0x00001306, /* \GKBM */
> > +       KBDLIGHT_MODE_SET               =3D 0x00001406, /* \SKBM */
> >  };
> >
> >  union hwmi_arg {
> > @@ -65,6 +69,8 @@ struct huawei_wmi {
> >
> >         struct huawei_wmi_debug debug;
> >         struct led_classdev cdev;
> > +       struct led_classdev kbd_cdev;
> > +       bool kbd_available;
> >         struct device *dev;
> >
> >         struct mutex wmi_lock;
> > @@ -94,6 +100,11 @@ static const struct key_entry huawei_wmi_keymap[] =
=3D {
> >         { KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
> >         /* Touchpad disabled by the EC, see 0x283 */
> >         { KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
> > +       /* Keyboard backlight mode changed by the EC (Fn+Space) */
> > +       { KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
> > +       { KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
> > +       { KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
> > +       { KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
> >         // Ignore Ambient Light Sensoring
> >         { KE_KEY,    0x2c1, { KEY_RESERVED } },
> >         { KE_END,        0 }
> > @@ -311,6 +322,236 @@ static int huawei_wmi_micmute_led_set(struct led_=
classdev *led_cdev,
> >         }
> >  }
> >
> > +#define HWMI_KBD_MODE_OFF      0x02
> > +#define HWMI_KBD_MODE_LOW      0x03
> > +#define HWMI_KBD_MODE_HIGH     0x04
> > +#define HWMI_KBD_MODE_AUTO     0x10
> > +
> > +static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
> > +{
> > +       switch (mode) {
> > +       case HWMI_KBD_MODE_OFF:
> > +               return 0;
> > +       case HWMI_KBD_MODE_LOW:
> > +       case HWMI_KBD_MODE_AUTO:
> > +               return 1;
> > +       case HWMI_KBD_MODE_HIGH:
> > +               return 2;
> > +       default:
> > +               return -EINVAL;
> > +       }
> > +}
> > +
> > +static int huawei_wmi_kbd_mode_get(u8 *mode)
> > +{
> > +       u8 ret[0x100] =3D { 0 };
> > +       int err;
> > +
> > +       err =3D huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
> > +       if (err)
> > +               return err;
> > +
> > +       *mode =3D ret[1];
> > +       return 0;
> > +}
> > +
> > +static int huawei_wmi_kbd_mode_set(u8 mode)
> > +{
> > +       union hwmi_arg arg;
> > +
> > +       arg.cmd =3D KBDLIGHT_MODE_SET;
> > +       arg.args[2] =3D mode;
> > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > +}
> > +
> > +static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev =
*led_cdev)
> > +{
> > +       u8 mode;
> > +       int b;
> > +
> > +       if (huawei_wmi_kbd_mode_get(&mode))
> > +               return 0;
> > +
> > +       b =3D huawei_wmi_kbd_mode_to_brightness(mode);
> > +       return b < 0 ? 0 : b;
> > +}
> > +
> > +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> > +                                 enum led_brightness brightness)
> > +{
> > +       static const u8 modes[] =3D {
> > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIG=
H,
> > +       };
> > +
> > +       if (brightness >=3D ARRAY_SIZE(modes))
> > +               return -EINVAL;
> > +
> > +       return huawei_wmi_kbd_mode_set(modes[brightness]);
> > +}
> > +
> > +static int huawei_wmi_kbd_timeout_get(u16 *seconds)
> > +{
> > +       u8 ret[0x100] =3D { 0 };
> > +       int err;
> > +
> > +       err =3D huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
> > +       if (err)
> > +               return err;
> > +
> > +       *seconds =3D ret[1] | (ret[2] << 8);
> > +       return 0;
> > +}
> > +
> > +static int huawei_wmi_kbd_timeout_set(u16 seconds)
> > +{
> > +       union hwmi_arg arg;
> > +
> > +       arg.cmd =3D KBDLIGHT_TIMEOUT_SET;
> > +       arg.args[2] =3D seconds & 0xff;
> > +       arg.args[3] =3D (seconds >> 8) & 0xff;
> > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > +}
> > +
> > +static ssize_t stop_timeout_show(struct device *dev,
> > +                                struct device_attribute *attr, char *b=
uf)
> > +{
> > +       u16 seconds =3D 0;
> > +       int err;
> > +
> > +       err =3D huawei_wmi_kbd_timeout_get(&seconds);
> > +       if (err)
> > +               return err;
> > +
> > +       return sysfs_emit(buf, "%us\n", seconds);
> > +}
> > +
> > +static ssize_t stop_timeout_store(struct device *dev,
> > +                                 struct device_attribute *attr,
> > +                                 const char *buf, size_t count)
> > +{
> > +       u32 multiplier =3D 1;
> > +       u32 seconds =3D 0;
> > +       size_t len =3D count;
> > +       u32 max;
> > +       int err;
> > +       size_t i;
> > +
> > +       if (len && buf[len - 1] =3D=3D '\n')
> > +               len--;
> > +
> > +       if (len) {
> > +               switch (buf[len - 1]) {
> > +               case 's':
> > +                       len--;
> > +                       break;
> > +               case 'm':
> > +                       multiplier =3D 60;
> > +                       len--;
> > +                       break;
> > +               case 'h':
> > +                       multiplier =3D 3600;
> > +                       len--;
> > +                       break;
> > +               case 'd':
> > +                       multiplier =3D 86400;
> > +                       len--;
> > +                       break;
> > +               }
> > +       }
> > +
> > +       if (!len)
> > +               return -EINVAL;
> > +
> > +       max =3D U16_MAX / multiplier;
> > +       for (i =3D 0; i < len; i++) {
> > +               u32 digit;
> > +
> > +               if (buf[i] < '0' || buf[i] > '9')
> > +                       return -EINVAL;
> > +
> > +               digit =3D buf[i] - '0';
> > +               if (seconds > max / 10 ||
> > +                   (seconds =3D=3D max / 10 && digit > max % 10))
> > +                       return -ERANGE;
> > +               seconds =3D seconds * 10 + digit;
> > +       }
> > +
> > +       err =3D huawei_wmi_kbd_timeout_set(seconds * multiplier);
> > +       if (err)
> > +               return err;
> > +
> > +       return count;
> > +}
> > +
> > +static DEVICE_ATTR_RW(stop_timeout);
> > +
> > +static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
> > +                                             struct attribute *attr, i=
nt n)
> > +{
> > +       if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL, =
"\\SKBT"))
> > +               return 0;
> > +
> > +       return attr->mode;
> > +}
> > +
> > +static struct attribute *huawei_wmi_kbd_attrs[] =3D {
> > +       &dev_attr_stop_timeout.attr,
> > +       NULL
> > +};
> > +
> > +static const struct attribute_group huawei_wmi_kbd_group =3D {
> > +       .is_visible =3D huawei_wmi_kbd_attr_is_visible,
> > +       .attrs =3D huawei_wmi_kbd_attrs,
> > +};
> > +
> > +static const struct attribute_group *huawei_wmi_kbd_groups[] =3D {
> > +       &huawei_wmi_kbd_group,
> > +       NULL
> > +};
> > +
> > +static void huawei_wmi_kbd_led_setup(struct device *dev)
> > +{
> > +       struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > +       u8 mode =3D 0;
> > +       int err;
> > +
> > +       huawei->kbd_available =3D false;
> > +
> > +       if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, =
"\\SKBM"))
> > +               return;
> > +
> > +       err =3D huawei_wmi_kbd_mode_get(&mode);
> > +       if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> > +               return;
> > +       huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> > +       huawei->kbd_cdev.max_brightness =3D 2;
> > +       huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_led=
_set;
> > +       huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> > +       huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED;
> > +       huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> > +
> > +       if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> > +               huawei->kbd_available =3D true;
> > +}
> > +
> > +static void huawei_wmi_kbd_led_notify(int code)
> > +{
> > +       static const u8 modes[] =3D {
> > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> > +               HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> > +       };
> > +       int b;
> > +
> > +       if (!huawei_wmi || !huawei_wmi->kbd_available)
> > +               return;
> > +
> > +       b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> > +       if (b < 0)
> > +               return;
> > +
> > +       led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev=
, b);
> > +}
> > +
> >  static void huawei_wmi_leds_setup(struct device *dev)
> >  {
> >         struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > @@ -827,6 +1068,9 @@ static void huawei_wmi_process_key(struct input_de=
v *idev, int code)
> >                 kfree(response.pointer);
> >         }
> >
> > +       if (code >=3D 0x2b1 && code <=3D 0x2b4)
> > +               huawei_wmi_kbd_led_notify(code);
> > +
> >         key =3D sparse_keymap_entry_from_scancode(idev, code);
> >         if (!key) {
> >                 dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x=
\n", code);
> > @@ -902,28 +1146,46 @@ static int huawei_wmi_probe(struct platform_devi=
ce *pdev)
> >         platform_set_drvdata(pdev, huawei_wmi);
> >         huawei_wmi->dev =3D &pdev->dev;
> >
> > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > +               mutex_init(&huawei_wmi->wmi_lock);
> > +
> > +               huawei_wmi_leds_setup(&pdev->dev);
> > +               huawei_wmi_kbd_led_setup(&pdev->dev);
> > +               huawei_wmi_fn_lock_setup(&pdev->dev);
> > +               huawei_wmi_battery_setup(&pdev->dev);
> > +               huawei_wmi_debugfs_setup(&pdev->dev);
> > +       }
> > +
> >         while (*guid->guid_string) {
> >                 if (wmi_has_guid(guid->guid_string)) {
> >                         err =3D huawei_wmi_input_setup(&pdev->dev, guid=
->guid_string);
> >                         if (err) {
> >                                 dev_err(&pdev->dev, "Failed to setup in=
put on %s\n", guid->guid_string);
> > -                               return err;
> > +                               goto err_input;
> >                         }
> >                 }
> >
> >                 guid++;
> >         }
> >
> > -       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > -               mutex_init(&huawei_wmi->wmi_lock);
> > +       return 0;
> >
> > -               huawei_wmi_leds_setup(&pdev->dev);
> > -               huawei_wmi_fn_lock_setup(&pdev->dev);
> > -               huawei_wmi_battery_setup(&pdev->dev);
> > -               huawei_wmi_debugfs_setup(&pdev->dev);
> > +err_input:
> > +       while (guid > huawei_wmi_events_id_table) {
> > +               guid--;
> > +               if (wmi_has_guid(guid->guid_string))
> > +                       huawei_wmi_input_exit(&pdev->dev, guid->guid_st=
ring);
> >         }
> >
> > -       return 0;
> > +       huawei_wmi->kbd_available =3D false;
> > +
> > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > +               huawei_wmi_debugfs_exit(&pdev->dev);
> > +               huawei_wmi_battery_exit(&pdev->dev);
> > +               huawei_wmi_fn_lock_exit(&pdev->dev);
> > +       }
> > +
> > +       return err;
> >  }
> >
> >  static void huawei_wmi_remove(struct platform_device *pdev)
> > @@ -937,6 +1199,8 @@ static void huawei_wmi_remove(struct platform_devi=
ce *pdev)
> >                 guid++;
> >         }
> >
> > +       huawei_wmi->kbd_available =3D false;
> > +
> >         if (wmi_has_guid(HWMI_METHOD_GUID)) {
> >                 huawei_wmi_debugfs_exit(&pdev->dev);
> >                 huawei_wmi_battery_exit(&pdev->dev);
> > --
> > 2.53.0
> >
>=20

--=20
 i.

--8323328-463820291-1797237664=:1197--
