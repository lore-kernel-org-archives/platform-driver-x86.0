Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121673;
	b=Klxf5G7S5ThiK3Dp6+aUNWzCXB/g+Mw64ShdZ5CRqxSzpdFF8eHsmMKvUXgMy0xggUzc
	 0uRUnfvexQfo/BVB39Qdcv8r5lp53QXXknPMGkgFXMw8LI4pwPUM/wbo1RagOyfMv8Uy2
	 KkKLTXKzelKoiRJcQJKVYaHO1MavTlcZGxoubYL0Va+815gn4UhGVLbSU/VxQ5+Ni1TeZ
	 k/5IUJGK2y3HUbmEcdgT/x4GTHkM6/YxOzlp35a9fE0UUbhMC5woYXbnVc0g68YHcmCUf
	 8UX66AqFtBX2TU213AzP0QUBWYCmY8KNVl7VdRfEa3zZqFDdbivyThtzbsempKsmzfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
	b=msbA9e3HeY+9azeqsZqzFd/do4Aq84KzK5RJK7O2j5T0KKgUDrQlffcHTdhRqs4/ju3Y
	 E2CsF8S+2v3TyHE42w3AeiBliLoPn5+1lihDGUzpu0YCPLycrqhMxdS3YQRH/kNqvHmFQ
	 i5aDGkOJVxh3kNSJGS4q+PYJBRSM9HXifqZatt4ExAvLejBiKO6M9EkpFJxkjmZtjy5Xz
	 L1IdBch6UI0G49RirfLrSCJGfN6cMbjvdhv2Trn7M2ip7ZL4mT+FsmQur2OSoxMWpV2wF
	 Py9wgatkNowWYQHOGPorcm+SFO1yLCiZWaPQVNCgqT2ctr3gfGB3bLplgRNNeCcGIrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkPPYdav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDA4606A320
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 10:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkPPYdav
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so100319261fa.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 02:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121671; cv=none;
        d=google.com; s=arc-20260327;
        b=bLknTSjuABC3RcETIA443iQ/A3DDC2SS7jqTT+jr4ty77hCl7SmC5XMElOtOJCguLp
         TbP4Ff/eMzLvc1dOQbtIhF7jsaF0wPbwEN4idVVAS8tr7gtIZN77rfkqcE2A+BkDwYAs
         +R464kBFhVNIMHD5N3cdFqq0C3BLfzHhMv/rw5JtlGgFXcmj2nAgTcS/G/aQwNWNUoTY
         46QuR6DDWckCBVWGO0VAbxdHzcyZnUGsRT2o/HxmNOfXqdBWdaaCnVTtX3cEyNjoFN/Q
         kJGSgEEinwIo3nP1jilS8rbGyR9OXGN9sCHDPQEA186SUN0tPtBWMv0593m5BhFaqur/
         lBZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        fh=vO7RHpV5ogBqjwmXNYpQLDlMe4HX25WzcNhdiaTEWdE=;
        b=kE0Wg6xeq5f/zIZJVdnKEgMmOGjoCg4fKfM9Zk0JDe8/NWxIpUXCe48mc+i86DHVe1
         wf6ved5F2Ug7FhHAN9ELp3mdsXY/+2MDI++n89aesAAXq6mJt3LvdMTOTTVjVUxIkx7t
         HaCvG84ywkj8vb6MrkiYw7HSyFs+FrohEE2VBNqaIGvPJfKVXroXQCTN00/JTQX/2lAu
         WlG0THdEMV1pXn2BxxJqvp/4rBxdUxUbGVrUC+/YF4lkbrbpgBmdtVAc3HKdIZ6CCRSu
         anMsUuZ3ibRU6tW9q8Epx/g5D9p5lfAv7zFCzHW6XuU7hgqb54VF+RVfsS61mQaAXBIH
         pyMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121671; x=1796726471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        b=fkPPYdavK9fSphssyoRQg1lgBotp4sJztMB+E1uSC/gUQ8cvsoTiIdYz+Ju1IGfjRS
         QOjmCDnDVezrzQZ53Wciraomvx404SkvaY1PJ872oy65wWy9JHqQevz3Vc+Qzqlsh5P5
         Y7jCYlNYtw3GXPANZaCglanAS++16DB7nUN3L91GHjJqBlGaNbUYRuwViSaoF6iUApqZ
         MOoQDw3sPEExBuiuO9NQF8VL/wNR4FhzALDeFgkX8JKQ4McViLJ1Kcjq7tZp2atCMDl8
         IgC6XXo+Txq467sihjeGHAaEfJB8E23HwQ5VTinoI6glw4R8yhxa3d5qL8E0YgA6Y7/S
         kQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121671; x=1796726471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hLUBkiM9lq/x6SlVHOHqQrNxDTTvfumlkTjKXe9VV0=;
        b=v6ITIcpPWftTmHJBRMqUGFx6xhmPaXxmC2dgZmQpg2eeck1owoGpD+Je5K71gg937d
         9fNan0sxexUDRuBkQlWM0qlDEN/b929zuuVrbD5Riqajj0e6tWCvp6ihFMqElTcx2Y/o
         dQqh6oCfPykxSGmOj+DQXr4D2cNLy360+mJtDso+qAXMiFstuDYR5ZnHd0MIcGe6jJke
         epWQKFeX8zZxSYWByMKcpAoe/HpxkirpDzURHYsbDOdQicgijEOZvE2LzlVYLnSiDknv
         wmgdqrfKWPePKvct5t2GEnXZIUQ82f+qcxNcTOc9azjv2hcJ3OELvsQnVoOnJYv1O/QN
         LXMw==
X-Forwarded-Encrypted: i=1; AL+hErHqZZIK7V/nLEZPhPcEho4T9h8NDzW+KZ9GUS6SlPFn+i5FPUTjdBRjx964NGXCHWHpXbvpafqX2Io/pHVsVdcVCQXd@vger.kernel.org
X-Gm-Message-State: APuU4Z+4j3KoT/BPDTTDqmsjv/7vOYAQa+W86uGQiKwtjutPGPS5c4v6
	T1nbEaW52ab9kdO7a1oA6c9QDD5WAQiZpr5DZ/nsPBLnRCXbmpvvKPzT6r6r9Rs7YQDKGKPKwS0
	NEgPLNwE8Ya/4RQUCDidBh/6cQF9QXYI=
X-Gm-Gg: AZFdTZfk5xln7t+Dq3C2U0jqqORW9lJVcnnb9k2wYeciMhcM650qXLuUCqFr199aU9b
	sOg3Xb3fK2CAceRNPppsxGTlCa4Q30+SgFJntKw/qkBCr0ImwSU6KK9NudoLBt+55d7mmm1NbE6
	LjuLg/xhS1OiYDBRTpGhwBPFFfofmf16acB5QBjS1sNOHZJhXYEajQH/21QjjAoB4b8X+px92ZM
	0nGPRzBWk9ERF/COsxFDk3YTQAKjNx74q40IgSISwFZXk3t18jBLUAnXdI9rWTKLz2AEaD1YJ3p
	v9Aa3ObpJRvhjWr9bOBzyHzKg8If7JY/F9m25M/cfJzz87chg6reoz4y18BDPWTQPALY/jPEfT0
	gn0YAvmdOaMB7LfEtg5yIUlfk8hakfNJXShXsJcbIB1owta1vuSny5ghvuK3LUaYGuIQl0h+1uF
	zf6O2AW0g2nKI+oMxfweppBdf3OKH2o1Ys1byaUt/2uIQWssy80Ha0XWgUZVazIw==
X-Received: by 2002:a2e:be91:0:b0:3ac:e902:f22d with SMTP id
 38308e7fff4ca-3ae7fa65534mr122202101fa.27.1796121670783; Tue, 01 Dec 2026
 02:41:10 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201002430.75063-1-vishnuocv@gmail.com> <cfdefe1a-011e-2528-e00e-5aaf89a7d9a9@linux.intel.com>
In-Reply-To: <cfdefe1a-011e-2528-e00e-5aaf89a7d9a9@linux.intel.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 1 Dec 2026 19:40:33 +0900
X-Gm-Features: Aa3M54p64L2qPT-9dQT9r7p3PVIc5jbGyawXctE7SijYsdJ7zcJxFfubsaRwHYs
Message-ID: <CABxCQKsEQjWLjt7LefJ-rkrYst3v_BHvNNmZi5B1dRtas+ufWg@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: thinkpad_acpi: Fix fan speed reporting
 on X9 Gen 1
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>, Huang Wei <huangwei@kylinos.cn>, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

On Tue, Dec 1, 2026 at 7:02=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Tue, 1 Dec 2026, Vishnu Sankar wrote:
>
> > On the ThinkPad X9-14 Gen 1 and X9-15 Gen 1, the EC reports fan1 RPM
> > in registers 0x84/0x85 and fan2 RPM in 0x82/0x83, and does not use
> > bit 0 of 0x31 as a fan select. As a result fan2 reports fan1's speed,
> > and every fan read overwrites an EC-owned bit.
> >
> > The EC also does not latch either register pair, so a read can combine
> > the LSB of a new value with the MSB of an old one.
> >
> > Add two quirks: TPACPI_FAN_2REG reads fan2 from 0x82/0x83 and never
> > touches 0x31, and TPACPI_FAN_UNLATCH re-reads an RPM register pair
> > until the MSB is stable. Enable both for the X9 Gen 1 models. The
> > unlatched read intentionally reads the MSB first; the LSB-first order
> > is only needed on ECs that latch the MSB when the LSB is read.
> >
> > A single fan level write controls both fans on these models, so second
> > fan control is disabled when TPACPI_FAN_2REG is set.
> >
> > Tested on X9-14 Gen 1 (BIOS N4DET42W, EC N4DHT39W).
> >
> > Reviewed-by: Huang Wei <huangwei@kylinos.cn>
> > Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > Reviewed-by: Rong Zhang <i@rong.moe>
> > Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
> > ---
> >
> > Notes:
> >     v2:
> >     - Add a comment explaining the unlatched read order (Huang Wei)
> >     - Collect Reviewed-by tags
> >
> >  drivers/platform/x86/lenovo/thinkpad_acpi.c | 82 ++++++++++++++++++---
> >  1 file changed, 71 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/plat=
form/x86/lenovo/thinkpad_acpi.c
> > index 4f81855ad721..e2869f68d81e 100644
> > --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> > +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> > @@ -7964,6 +7964,8 @@ enum {                                  /* Fan co=
ntrol constants */
> >       fan_select_offset =3D 0x31,       /* EC register 0x31 (Firmware 7=
M)
> >                                          bit 0 selects which fan is act=
ive */
> >
> > +     fan2_rpm_offset =3D 0x82,         /* EC register 0x82: LSB, 0x83 =
MSB (fan2 RPM) */
> > +
> >       fan_status_offset_ns =3D 0x93,    /* Special status/control offse=
t for non-standard EC Fan1 */
> >       fan2_status_offset_ns =3D 0x96,   /* Special status/control offse=
t for non-standard EC Fan2 */
> >       fan_rpm_status_ns =3D 0x95,       /* Special offset for Fan1 RPM =
status for non-standard EC */
> > @@ -8012,6 +8014,8 @@ static int fan_watchdog_maxinterval;
> >  static bool fan_with_ns_addr;
> >  static bool ecfw_with_fan_dec_rpm;
> >  static bool fan_speed_in_tpr;
> > +static bool fan2_with_own_rpm_reg;
> > +static bool fan_rpm_unlatched;
> >
> >  static struct mutex fan_mutex;
> >
> > @@ -8073,6 +8077,9 @@ static void fan_quirk1_handle(u8 *fan_status)
> >  /* Select main fan on X60/X61, NOOP on others */
> >  static bool fan_select_fan1(void)
> >  {
> > +     if (fan2_with_own_rpm_reg)
> > +             return true;
> > +
> >       if (tp_features.second_fan) {
> >               u8 val;
> >
> > @@ -8093,6 +8100,9 @@ static bool fan_select_fan2(void)
> >       if (!tp_features.second_fan)
> >               return false;
> >
> > +     if (fan2_with_own_rpm_reg)
> > +             return true;
> > +
> >       if (ec_read(fan_select_offset, &val) < 0)
> >               return false;
> >       val |=3D 0x01U;
> > @@ -8202,21 +8212,51 @@ static int fan_get_status_safe(u8 *status)
> >       return 0;
> >  }
> >
> > +/* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) =
*/
> > +static bool fan_read_rpm(u8 offset, unsigned int *rpm)
> > +{
> > +     u8 hi, lo, hi2;
> > +     int retries =3D 3;
> > +
> > +     if (fan_rpm_unlatched) {
> > +             /*
> > +              * Not latched, so the LSB-first order is not needed:
> > +              * read MSB, LSB, MSB and retry until the MSB is stable
> > +              */
> > +             do {
> > +                     if (!acpi_ec_read(offset + 1, &hi) ||
> > +                         !acpi_ec_read(offset, &lo) ||
> > +                         !acpi_ec_read(offset + 1, &hi2))
> > +                             return false;
> > +             } while (hi !=3D hi2 && --retries);
> > +
> > +             if (hi !=3D hi2)
> > +                     return false;
> > +     } else {
> > +             if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + =
1, &hi))
> > +                     return false;
> > +     }
> > +
> > +     *rpm =3D (hi << 8) | lo;
> > +     return true;
> > +}
> > +
> >  static int fan_get_speed(unsigned int *speed)
> >  {
> > -     u8 hi, lo;
> > +     unsigned int rpm;
> > +     u8 lo;
> >
> >       switch (fan_status_access_mode) {
> >       case TPACPI_FAN_RD_TPEC:
> >               /* all except 570, 600e/x, 770e, 770x */
> >               if (unlikely(!fan_select_fan1()))
> >                       return -EIO;
> > -             if (unlikely(!acpi_ec_read(fan_rpm_offset, &lo) ||
> > -                          !acpi_ec_read(fan_rpm_offset + 1, &hi)))
> > +
> > +             if (unlikely(!fan_read_rpm(fan_rpm_offset, &rpm)))
> >                       return -EIO;
> >
> >               if (likely(speed)) {
> > -                     *speed =3D (hi << 8) | lo;
> > +                     *speed =3D rpm;
>
> Hi,
>
> What I'd like to see is a two patch series. First change refactors the
> existing code and then only in the second one add the new stuff to better
> differentiate these two from each other.
>
> --
>  i.
Sure, I'll split it into a refactor patch and the X9 change and send v3.
>
> >                       if (fan_speed_in_tpr && *speed !=3D 0)
> >                               *speed =3D FAN_CLOCK_TPM / *speed;
> >               }
> > @@ -8238,7 +8278,8 @@ static int fan_get_speed(unsigned int *speed)
> >
> >  static int fan2_get_speed(unsigned int *speed)
> >  {
> > -     u8 hi, lo, status;
> > +     unsigned int rpm;
> > +     u8 lo, status;
> >       bool rc;
> >
> >       switch (fan_status_access_mode) {
> > @@ -8246,14 +8287,16 @@ static int fan2_get_speed(unsigned int *speed)
> >               /* all except 570, 600e/x, 770e, 770x */
> >               if (unlikely(!fan_select_fan2()))
> >                       return -EIO;
> > -             rc =3D !acpi_ec_read(fan_rpm_offset, &lo) ||
> > -                          !acpi_ec_read(fan_rpm_offset + 1, &hi);
> > +
> > +             rc =3D !fan_read_rpm(fan2_with_own_rpm_reg ? fan2_rpm_off=
set : fan_rpm_offset,
> > +                                &rpm);
> > +
> >               fan_select_fan1(); /* play it safe */
> >               if (rc)
> >                       return -EIO;
> >
> >               if (likely(speed)) {
> > -                     *speed =3D (hi << 8) | lo;
> > +                     *speed =3D rpm;
> >                       if (fan_speed_in_tpr && *speed !=3D 0)
> >                               *speed =3D FAN_CLOCK_TPM / *speed;
> >               }
> > @@ -8873,6 +8916,8 @@ static const struct attribute_group fan_driver_at=
tr_group =3D {
> >  #define TPACPI_FAN_DECRPM    0x0020          /* For ECFW's with RPM in=
 register as decimal */
> >  #define TPACPI_FAN_TPR               0x0040          /* Fan speed is i=
n Ticks Per Revolution */
> >  #define TPACPI_FAN_NOACPI    0x0080          /* Don't use ACPI methods=
 even if detected */
> > +#define TPACPI_FAN_2REG              0x0100          /* Fan2 RPM in EC=
 regs 0x82/0x83, no fan select */
> > +#define TPACPI_FAN_UNLATCH   0x0200          /* RPM registers are not =
latched */
> >
> >  static const struct tpacpi_quirk fan_quirk_table[] __initconst =3D {
> >       TPACPI_QEC_IBM('1', 'Y', TPACPI_FAN_Q1),
> > @@ -8908,6 +8953,8 @@ static const struct tpacpi_quirk fan_quirk_table[=
] __initconst =3D {
> >       TPACPI_Q_LNV3('R', '0', '0', TPACPI_FAN_NOACPI),/* E560 */
> >       TPACPI_Q_LNV3('R', '1', '2', TPACPI_FAN_NOACPI),/* T495 */
> >       TPACPI_Q_LNV3('R', '1', '3', TPACPI_FAN_NOACPI),/* T495s */
> > +     TPACPI_Q_LNV3('N', '4', 'D', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH=
),     /* X9-14 Gen 1 */
> > +     TPACPI_Q_LNV3('N', '4', 'C', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH=
),     /* X9-15 Gen 1 */
> >  };
> >
> >  static int __init fan_init(struct ibm_init_struct *iibm)
> > @@ -8959,6 +9006,12 @@ static int __init fan_init(struct ibm_init_struc=
t *iibm)
> >               tp_features.fan_ctrl_status_undef =3D 1;
> >       }
> >
> > +     if (quirks & TPACPI_FAN_2REG)
> > +             fan2_with_own_rpm_reg =3D true;
> > +
> > +     if (quirks & TPACPI_FAN_UNLATCH)
> > +             fan_rpm_unlatched =3D true;
> > +
> >       if (quirks & TPACPI_FAN_NOACPI) {
> >               /* E560, T495, T495s */
> >               pr_info("Ignoring buggy ACPI fan access method\n");
> > @@ -8993,9 +9046,16 @@ static int __init fan_init(struct ibm_init_struc=
t *iibm)
> >                       if (res >=3D 0 && speed !=3D FAN_NOT_PRESENT) {
> >                               /* It responded - so let's assume it's th=
ere */
> >                               tp_features.second_fan =3D 1;
> > -                             /* fan control not currently available fo=
r ns ECFW */
> > -                             tp_features.second_fan_ctl =3D !fan_with_=
ns_addr;
> > -                             pr_info("secondary fan control detected &=
 enabled\n");
> > +                             /*
> > +                              * fan control not currently available fo=
r ns ECFW,
> > +                              * and not needed with 2REG: one write dr=
ives both fans
> > +                              */
> > +                             tp_features.second_fan_ctl =3D !fan_with_=
ns_addr &&
> > +                                                          !fan2_with_o=
wn_rpm_reg;
> > +                             if (tp_features.second_fan_ctl)
> > +                                     pr_info("secondary fan control de=
tected & enabled\n");
> > +                             else
> > +                                     pr_info("secondary fan detected\n=
");
> >                       } else {
> >                               /* Fan not auto-detected */
> >                               tp_features.second_fan =3D 0;
> >



--=20

Regards,

      Vishnu Sankar
