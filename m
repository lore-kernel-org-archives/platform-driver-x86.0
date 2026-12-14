Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272449;
	b=ts9l3NZmbss/MkYwaooU+1wT01cyZZPuqmw5A06h8cOrjUWc68qv3RUEK4+QbH2lpIsc
	 K9ewvJ+C48//ZnP60ZcqxFkN2fHGexrCgKly5qIsTBGgOmXn4pFoV5s4v8f8zVk227NRK
	 mMyyKMEWWiveqr4Btg7IlYiK/B2y1GIsQ3LoJN4/z3mMN5RU8SxFlWqfSTdXK9oFVhzjS
	 +4YNXxZQngSKsh0+lXTtfZGpGrXxF6XqEnK+0eBRP1NMoVIYIQL/zm0MEXG5SpSK5G1fK
	 yXK2iYcWfOc1WlZ7+fTjgch8RrSjMYy3aiu4tz6EII5LtYTPReJQ/AL48MAD1T+NfCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
	b=kXHhNtEY748JXC+NiMiif+yzMifePuEd9tzoWgNmE28APz4D3zo4VcmOnEM4QX7cWYtm
	 R/Z1DK9S+6X74NL5aJLrm67gLzNZylPgr4o/nM62qW/zjsVwUwwOD1mRAe4xGvMP/oF6H
	 51FbZ65bQNtEZJuaWC2aLSIPmCtEEbrNILz8mQj5/ZtRpXvDk9EX2w/PDqZZ0elitO4dk
	 cCiXkdXTUOWAbGEs9uIcHMeSLbID7J1p4bGNXxtIZtVHd7uH5wRtoHInewZNkvZIY3Um4
	 wGmwQThD7rOpmrK8aX9f2y3QVNYVtNfOGFXUwPx+s2FwALvw+Versm9Nw/nVn6axlOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOdcUeP6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A95606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 18:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOdcUeP6
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so2133785e87.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 10:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272447; cv=none;
        d=google.com; s=arc-20260327;
        b=SRgCd/vECX9vq1sx1m6CYMh1+s5PTe2QlFpIAusBa5VaZv9/NELYkZQyCMLO4dNTRw
         5Yvw6db/RVnci5Aftyl2va29v0wNmrjshgX0s9SN60Rl2OslPgSZVMXKVFr5nkUqVjhm
         Wc8utomWA6aQsX9LFJ8jr7aUdr7Prggc6zW4Wp+X06ppUqP2F6ezjdnhoIm1Gg3Q/I/y
         aGbeSIIoSd+h+1JyUIl3oaG+jJxG2R+lHJP5yQSLooNO1vXjJrpkBax2XxDIZf83nRps
         2kyPl0u7DZxqTrxBsZHDptNqq7xzQOYBJDrVqVAYH4GwT1fxsttmSUhLWmzNMCG5ZJLN
         3dEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        fh=XsOF+3HIU/qmju84VEJb7FkDbDdnh9HMDpMXXDMdNaQ=;
        b=EGFxqPPTwNGo2BV/itGy/DL5Y9BolQ+GmQA5VgHO06j+8UzADHLRfsM7lS01LXpKss
         RIcBS+7PQTcIuXfU6IfBbd3/QAbbSbUUA+l3l1mpesMly/kM+FPmQvJDdSyspOtZlo7E
         d5OoZKXf1nPld4uoYQrBcqppMzBmaLIu2C9UZyTv54U4IMCqbysGJWFrm4uxlfLF+WT2
         voODzuwS0xQDztDMJ4n82OPWrlnK73UpKZ/ulgeBdX1eXNxXI55fox3X62pzyhK0JcUX
         xJnRSpL5Ek2BfeOMZPlnBYTlClEPCuTCewv1V8748esu/NJDd/c3Fs6r6LxWuaWg6PlI
         Ir8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272447; x=1797877247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        b=DOdcUeP6Jsuo/SPqPC46J3Uj9jf/IwG3pxDy7WC+VtK+75xYgl7tVRW8OS9G8lyuhc
         9+klAY3A4X5sjEkNBUdcPI3YTIh1S/wBJR35aw0cjgvbVuFfAa37es4/CqQlX7j/xh83
         o4/gW5lIicQSiy+KqjlpbT+ejVv1Ecmt8O7Rq8y1nbO3RE1WpUS2ABu1kRVR7TdQLH4A
         rHdfXHsVuEzk0AQKv2kTd8PDb2U2Igq8q4ookNRLTjRVWso8NfOs8zEP6+6g1hXwamJ0
         5A4Do22GWLPUxKbvQFOYk3ua8FrRxupjaP1N+nQ3lgqnG9LqiTA9T7VNfp4yLxiUNFpU
         YVYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272447; x=1797877247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=En4Kl1jmd+hGeQ5zWgMEFu9+I1ney/7npE3RIP8Y004=;
        b=qByKFkLg7JFH51GMLBcoUip1kc5Q2s6ZBR3Fd4224d/UuOu2cw9BBiA18k88x1JTJd
         srhuk7svadf18JZiscwApu8TqmascaXkVwdxutDXpUrXMXrrNNt+auWJqqrvEvBsoGqN
         TcGqzY4+SjJnKN+JK0JraackBYPtrvyun/ZpZh40D18aPXwAMczGCvZFDAgLpknud9Y2
         DSSAaDkQb+p86kDw5iVD5oALSEW0R+RbsCbvSJebfey8GWrVuv+iIzdEM68W2MUXWlGz
         U/eEaeUQoQ8xXcv94xPB8zy30m+qYs4vBXGKSGLbO0S6KtUvCVsN6zK06xQQzF9cdXVq
         o+VA==
X-Forwarded-Encrypted: i=1; AL+hErF6QW6tF8co6M2fCAgnbRll6c6lxevO4itGzdYZAev+ZdcSs2KaLm38Y2XjgXSzJ/vuiziVkXIadYnb96ltKmsH+EFP@vger.kernel.org
X-Gm-Message-State: AB4q+uFEEi4EKnSuTEmXGeUSWTnzJGZBKD/s88F3Js1uglGTVyOKt1tr
	mF5QvJXSURBpspbMQ5t+SO15OgK/2PZCKnXWJ277DFdRc/6ROTe11W2QVZ+yQH36JNm/62UtF5J
	Uxs2eH/TIXqK1RzOn2VsMWPpoiAcgyQ==
X-Gm-Gg: AZFdTZcAdEL3WUBty2M/gGOPugJfWZHw6jdjWYgds9puoeI4H9SPv2r/kMWD6gKrOuc
	emsQ6WvwN490C2GZ+14wiYnXLTnpGmvKgZOYt28lJCmnbqBrTVNiuONX6VNCKNANOvbHi75dGFi
	9QAR9UU6pky2otLCsMpWw44qBbVy4US7oA/xmG68IVMvUV8hb5K2V79ILcM3jbJfIzCGyQpkKgZ
	4R7dOm/r+tD6mZrVJ11pizRJQBwENB/RqNjxIOS+GS5EZwpWoBzJP8AQa4A3ngMS6LwnHeJENQi
	dsTwJYbES0pz31jmokpHty3q36ORfEeuWJkrZzxP94jpVCoK9m/AKExRjbNm4fVKAkiUNHr3M3B
	Q4mD71RoNMqa6MoPMoCJB36UA3Fyxmi4yuoXltXRTLJ/CbLoW1bvq4O+NQLZyRM4Cd7/lOZhBoO
	EEtk/+U3ob2nRYJ+PUnU0BFXk5gOFdI66PIuEut/s6rGOkeXEZaixPWx8mOUXph4atw0Sgcg==
X-Received: by 2002:a05:6512:3707:b0:5c5:1bdc:eb65 with SMTP id
 2adb3069b0e04-5c51bdcec9cmr1207419e87.26.1797272447089; Mon, 14 Dec 2026
 10:20:47 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212190600.370177-1-denis@mfthesun.ru> <20261212190600.370177-3-denis@mfthesun.ru>
 <CAB3uXr59Avwvn-nDTk9_PTBoRq-o7f9nE1uHm73Fo1vNwsRrKg@mail.gmail.com> <bc355412-c904-d582-ccd4-36aee96c34db@linux.intel.com>
In-Reply-To: <bc355412-c904-d582-ccd4-36aee96c34db@linux.intel.com>
From: Ayman Bagabas <ayman.bagabas@gmail.com>
Date: Mon, 14 Dec 2026 13:20:35 -0500
X-Gm-Features: Aa3M54ocqLcOkEEPE_4tAEbMPtOIq7GJfgPXXLWp7a_GxJZtWOVoCXb4JOUymuw
Message-ID: <CAB3uXr7i-JcH4u65uobpLHumT8BWsPt727H0FkDZWgAdafev=A@mail.gmail.com>
Subject: Re: [PATCH v8 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>, Hans de Goede <hansg@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, 
	Fuwei Xie <12313607@mail.sustech.edu.cn>, Nikita Dubrovskih <testname142@gmail.com>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Denis Yakovlev <mfthesun@vivaldi.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:41=E2=80=AFAM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Sat, 12 Dec 2026, Ayman Bagabas wrote:
>
> > Denis,
> >
> > Please ensure that the changes introduced here are compatible with the
> > out-of-tree module.
>
> Hi,
>
> What goal is that? This is upstream kernel driver development list,
> out-of-tree module compatibility is not among our concerns.

You're absolutely right. I'm just concerned about upstreaming the
out-of-tree module
and the work needed there.

>
> --
>  i.
>
> > On Sat, Dec 12, 2026 at 2:12=E2=80=AFPM Denis Yakovlev <denis@mfthesun.=
ru> wrote:
> > >
> > > From: Denis Yakovlev <mfthesun@vivaldi.net>
> > >
> > > HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
> > > control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
> > > (0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
> > > 0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).
> > >
> > > Register a platform::kbd_backlight LED class device with max_brightne=
ss=3D2
> > > (0=3Doff, 1=3Dlow, 2=3Dhigh) using LED_BRIGHT_HW_CHANGED when \GKBM/\=
SKBM
> > > are present and report a known mode, and expose stop_timeout when
> > > \GKBT/\SKBT are present.
> > >
> > > The driver has no PM callbacks and leaves the EC state untouched duri=
ng
> > > suspend/resume. The firmware preserves raw modes, including AUTO, acr=
oss
> > > s2idle. The stop_timeout ABI accepts decimal values with s/m/h/d suff=
ixes
> > > and reads back in seconds with an s suffix.
> > >
> > > Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
> > > across suspend/resume.
> > >
> > > Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
> > > ---
> > >  .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
> > >  drivers/platform/x86/huawei-wmi.c             | 280 ++++++++++++++++=
+-
> > >  2 files changed, 284 insertions(+), 8 deletions(-)
> > >  create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-=
huawei-wmi
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-=
wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > > new file mode 100644
> > > index 000000000..11757daa7
> > > --- /dev/null
> > > +++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
> > > @@ -0,0 +1,12 @@
> > > +What:          /sys/class/leds/platform::kbd_backlight/stop_timeout
> > > +Date:          December 2026
> > > +KernelVersion: 7.5
> > > +Contact:       platform-driver-x86@vger.kernel.org
> > > +Description:
> > > +               Read/write keyboard backlight auto-off timeout, provi=
ded by
> > > +               the huawei-wmi driver. Accepted values are 0..65535 s=
econds,
> > > +               with an optional suffix: 's' (seconds), 'm' (minutes)=
,
> > > +               'h' (hours), or 'd' (days). Values are parsed in deci=
mal.
> > > +               Writing 0 or 0s disables automatic turn-off. Reading =
returns
> > > +               the timeout in seconds followed by 's' (for example, =
"30s").
> > > +               Exposed only when the ACPI \GKBT and \SKBT methods ar=
e present.
> > > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86=
/huawei-wmi.c
> > > index 6671bdca1..13c820b41 100644
> > > --- a/drivers/platform/x86/huawei-wmi.c
> > > +++ b/drivers/platform/x86/huawei-wmi.c
> > > @@ -39,6 +39,10 @@ enum {
> > >         FN_LOCK_GET                     =3D 0x00000604, /* \GFRS */
> > >         FN_LOCK_SET                     =3D 0x00000704, /* \SFRS */
> > >         MICMUTE_LED_SET                 =3D 0x00000b04, /* \SMLS */
> > > +       KBDLIGHT_TIMEOUT_SET            =3D 0x00001106, /* \SKBT */
> > > +       KBDLIGHT_TIMEOUT_GET            =3D 0x00001206, /* \GKBT */
> > > +       KBDLIGHT_MODE_GET               =3D 0x00001306, /* \GKBM */
> > > +       KBDLIGHT_MODE_SET               =3D 0x00001406, /* \SKBM */
> > >  };
> > >
> > >  union hwmi_arg {
> > > @@ -65,6 +69,8 @@ struct huawei_wmi {
> > >
> > >         struct huawei_wmi_debug debug;
> > >         struct led_classdev cdev;
> > > +       struct led_classdev kbd_cdev;
> > > +       bool kbd_available;
> > >         struct device *dev;
> > >
> > >         struct mutex wmi_lock;
> > > @@ -94,6 +100,11 @@ static const struct key_entry huawei_wmi_keymap[]=
 =3D {
> > >         { KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
> > >         /* Touchpad disabled by the EC, see 0x283 */
> > >         { KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
> > > +       /* Keyboard backlight mode changed by the EC (Fn+Space) */
> > > +       { KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
> > > +       { KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
> > >         // Ignore Ambient Light Sensoring
> > >         { KE_KEY,    0x2c1, { KEY_RESERVED } },
> > >         { KE_END,        0 }
> > > @@ -311,6 +322,236 @@ static int huawei_wmi_micmute_led_set(struct le=
d_classdev *led_cdev,
> > >         }
> > >  }
> > >
> > > +#define HWMI_KBD_MODE_OFF      0x02
> > > +#define HWMI_KBD_MODE_LOW      0x03
> > > +#define HWMI_KBD_MODE_HIGH     0x04
> > > +#define HWMI_KBD_MODE_AUTO     0x10
> > > +
> > > +static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
> > > +{
> > > +       switch (mode) {
> > > +       case HWMI_KBD_MODE_OFF:
> > > +               return 0;
> > > +       case HWMI_KBD_MODE_LOW:
> > > +       case HWMI_KBD_MODE_AUTO:
> > > +               return 1;
> > > +       case HWMI_KBD_MODE_HIGH:
> > > +               return 2;
> > > +       default:
> > > +               return -EINVAL;
> > > +       }
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_mode_get(u8 *mode)
> > > +{
> > > +       u8 ret[0x100] =3D { 0 };
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       *mode =3D ret[1];
> > > +       return 0;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_mode_set(u8 mode)
> > > +{
> > > +       union hwmi_arg arg;
> > > +
> > > +       arg.cmd =3D KBDLIGHT_MODE_SET;
> > > +       arg.args[2] =3D mode;
> > > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > > +}
> > > +
> > > +static enum led_brightness huawei_wmi_kbd_led_get(struct led_classde=
v *led_cdev)
> > > +{
> > > +       u8 mode;
> > > +       int b;
> > > +
> > > +       if (huawei_wmi_kbd_mode_get(&mode))
> > > +               return 0;
> > > +
> > > +       b =3D huawei_wmi_kbd_mode_to_brightness(mode);
> > > +       return b < 0 ? 0 : b;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
> > > +                                 enum led_brightness brightness)
> > > +{
> > > +       static const u8 modes[] =3D {
> > > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_H=
IGH,
> > > +       };
> > > +
> > > +       if (brightness >=3D ARRAY_SIZE(modes))
> > > +               return -EINVAL;
> > > +
> > > +       return huawei_wmi_kbd_mode_set(modes[brightness]);
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_timeout_get(u16 *seconds)
> > > +{
> > > +       u8 ret[0x100] =3D { 0 };
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret)=
);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       *seconds =3D ret[1] | (ret[2] << 8);
> > > +       return 0;
> > > +}
> > > +
> > > +static int huawei_wmi_kbd_timeout_set(u16 seconds)
> > > +{
> > > +       union hwmi_arg arg;
> > > +
> > > +       arg.cmd =3D KBDLIGHT_TIMEOUT_SET;
> > > +       arg.args[2] =3D seconds & 0xff;
> > > +       arg.args[3] =3D (seconds >> 8) & 0xff;
> > > +       return huawei_wmi_cmd(arg.cmd, NULL, 0);
> > > +}
> > > +
> > > +static ssize_t stop_timeout_show(struct device *dev,
> > > +                                struct device_attribute *attr, char =
*buf)
> > > +{
> > > +       u16 seconds =3D 0;
> > > +       int err;
> > > +
> > > +       err =3D huawei_wmi_kbd_timeout_get(&seconds);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       return sysfs_emit(buf, "%us\n", seconds);
> > > +}
> > > +
> > > +static ssize_t stop_timeout_store(struct device *dev,
> > > +                                 struct device_attribute *attr,
> > > +                                 const char *buf, size_t count)
> > > +{
> > > +       u32 multiplier =3D 1;
> > > +       u32 seconds =3D 0;
> > > +       size_t len =3D count;
> > > +       u32 max;
> > > +       int err;
> > > +       size_t i;
> > > +
> > > +       if (len && buf[len - 1] =3D=3D '\n')
> > > +               len--;
> > > +
> > > +       if (len) {
> > > +               switch (buf[len - 1]) {
> > > +               case 's':
> > > +                       len--;
> > > +                       break;
> > > +               case 'm':
> > > +                       multiplier =3D 60;
> > > +                       len--;
> > > +                       break;
> > > +               case 'h':
> > > +                       multiplier =3D 3600;
> > > +                       len--;
> > > +                       break;
> > > +               case 'd':
> > > +                       multiplier =3D 86400;
> > > +                       len--;
> > > +                       break;
> > > +               }
> > > +       }
> > > +
> > > +       if (!len)
> > > +               return -EINVAL;
> > > +
> > > +       max =3D U16_MAX / multiplier;
> > > +       for (i =3D 0; i < len; i++) {
> > > +               u32 digit;
> > > +
> > > +               if (buf[i] < '0' || buf[i] > '9')
> > > +                       return -EINVAL;
> > > +
> > > +               digit =3D buf[i] - '0';
> > > +               if (seconds > max / 10 ||
> > > +                   (seconds =3D=3D max / 10 && digit > max % 10))
> > > +                       return -ERANGE;
> > > +               seconds =3D seconds * 10 + digit;
> > > +       }
> > > +
> > > +       err =3D huawei_wmi_kbd_timeout_set(seconds * multiplier);
> > > +       if (err)
> > > +               return err;
> > > +
> > > +       return count;
> > > +}
> > > +
> > > +static DEVICE_ATTR_RW(stop_timeout);
> > > +
> > > +static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
> > > +                                             struct attribute *attr,=
 int n)
> > > +{
> > > +       if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL=
, "\\SKBT"))
> > > +               return 0;
> > > +
> > > +       return attr->mode;
> > > +}
> > > +
> > > +static struct attribute *huawei_wmi_kbd_attrs[] =3D {
> > > +       &dev_attr_stop_timeout.attr,
> > > +       NULL
> > > +};
> > > +
> > > +static const struct attribute_group huawei_wmi_kbd_group =3D {
> > > +       .is_visible =3D huawei_wmi_kbd_attr_is_visible,
> > > +       .attrs =3D huawei_wmi_kbd_attrs,
> > > +};
> > > +
> > > +static const struct attribute_group *huawei_wmi_kbd_groups[] =3D {
> > > +       &huawei_wmi_kbd_group,
> > > +       NULL
> > > +};
> > > +
> > > +static void huawei_wmi_kbd_led_setup(struct device *dev)
> > > +{
> > > +       struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > > +       u8 mode =3D 0;
> > > +       int err;
> > > +
> > > +       huawei->kbd_available =3D false;
> > > +
> > > +       if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL=
, "\\SKBM"))
> > > +               return;
> > > +
> > > +       err =3D huawei_wmi_kbd_mode_get(&mode);
> > > +       if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
> > > +               return;
> > > +       huawei->kbd_cdev.name =3D "platform::kbd_backlight";
> > > +       huawei->kbd_cdev.max_brightness =3D 2;
> > > +       huawei->kbd_cdev.brightness_set_blocking =3D huawei_wmi_kbd_l=
ed_set;
> > > +       huawei->kbd_cdev.brightness_get =3D huawei_wmi_kbd_led_get;
> > > +       huawei->kbd_cdev.flags =3D LED_BRIGHT_HW_CHANGED;
> > > +       huawei->kbd_cdev.groups =3D huawei_wmi_kbd_groups;
> > > +
> > > +       if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
> > > +               huawei->kbd_available =3D true;
> > > +}
> > > +
> > > +static void huawei_wmi_kbd_led_notify(int code)
> > > +{
> > > +       static const u8 modes[] =3D {
> > > +               HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
> > > +               HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
> > > +       };
> > > +       int b;
> > > +
> > > +       if (!huawei_wmi || !huawei_wmi->kbd_available)
> > > +               return;
> > > +
> > > +       b =3D huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
> > > +       if (b < 0)
> > > +               return;
> > > +
> > > +       led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cd=
ev, b);
> > > +}
> > > +
> > >  static void huawei_wmi_leds_setup(struct device *dev)
> > >  {
> > >         struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> > > @@ -827,6 +1068,9 @@ static void huawei_wmi_process_key(struct input_=
dev *idev, int code)
> > >                 kfree(response.pointer);
> > >         }
> > >
> > > +       if (code >=3D 0x2b1 && code <=3D 0x2b4)
> > > +               huawei_wmi_kbd_led_notify(code);
> > > +
> > >         key =3D sparse_keymap_entry_from_scancode(idev, code);
> > >         if (!key) {
> > >                 dev_info(&idev->dev, "Unknown key pressed, code: 0x%0=
4x\n", code);
> > > @@ -902,28 +1146,46 @@ static int huawei_wmi_probe(struct platform_de=
vice *pdev)
> > >         platform_set_drvdata(pdev, huawei_wmi);
> > >         huawei_wmi->dev =3D &pdev->dev;
> > >
> > > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > +               mutex_init(&huawei_wmi->wmi_lock);
> > > +
> > > +               huawei_wmi_leds_setup(&pdev->dev);
> > > +               huawei_wmi_kbd_led_setup(&pdev->dev);
> > > +               huawei_wmi_fn_lock_setup(&pdev->dev);
> > > +               huawei_wmi_battery_setup(&pdev->dev);
> > > +               huawei_wmi_debugfs_setup(&pdev->dev);
> > > +       }
> > > +
> > >         while (*guid->guid_string) {
> > >                 if (wmi_has_guid(guid->guid_string)) {
> > >                         err =3D huawei_wmi_input_setup(&pdev->dev, gu=
id->guid_string);
> > >                         if (err) {
> > >                                 dev_err(&pdev->dev, "Failed to setup =
input on %s\n", guid->guid_string);
> > > -                               return err;
> > > +                               goto err_input;
> > >                         }
> > >                 }
> > >
> > >                 guid++;
> > >         }
> > >
> > > -       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > -               mutex_init(&huawei_wmi->wmi_lock);
> > > +       return 0;
> > >
> > > -               huawei_wmi_leds_setup(&pdev->dev);
> > > -               huawei_wmi_fn_lock_setup(&pdev->dev);
> > > -               huawei_wmi_battery_setup(&pdev->dev);
> > > -               huawei_wmi_debugfs_setup(&pdev->dev);
> > > +err_input:
> > > +       while (guid > huawei_wmi_events_id_table) {
> > > +               guid--;
> > > +               if (wmi_has_guid(guid->guid_string))
> > > +                       huawei_wmi_input_exit(&pdev->dev, guid->guid_=
string);
> > >         }
> > >
> > > -       return 0;
> > > +       huawei_wmi->kbd_available =3D false;
> > > +
> > > +       if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > > +               huawei_wmi_debugfs_exit(&pdev->dev);
> > > +               huawei_wmi_battery_exit(&pdev->dev);
> > > +               huawei_wmi_fn_lock_exit(&pdev->dev);
> > > +       }
> > > +
> > > +       return err;
> > >  }
> > >
> > >  static void huawei_wmi_remove(struct platform_device *pdev)
> > > @@ -937,6 +1199,8 @@ static void huawei_wmi_remove(struct platform_de=
vice *pdev)
> > >                 guid++;
> > >         }
> > >
> > > +       huawei_wmi->kbd_available =3D false;
> > > +
> > >         if (wmi_has_guid(HWMI_METHOD_GUID)) {
> > >                 huawei_wmi_debugfs_exit(&pdev->dev);
> > >                 huawei_wmi_battery_exit(&pdev->dev);
> > > --
> > > 2.53.0
> > >
> >
>
> --
>  i.
