Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388342;
	b=0Qnu3MTWnrQXIsves4HmKEqQHfC6k/5YjSnU6fA8OpupqMpZQj8DXB53KM7iOG0kJp6F
	 huzzINgX8K2yLgoaRZ47GqMJNKyIZhXsC4PmolnRQQof+ni3Us63PEfrDUPwMbPCHvJVo
	 XHHZbuE3/pmMlwCpD9IxJGSkuu/jk3/vkbM0B2pr3PNXOAdh/DQ/Sv8jbYxeVPIOoSUz7
	 LhN8UKrIWBKZALPkoeHG7UFIqE3z65c4tTMLH0Bzj1ZmidhxgvpZgaxy2Uew8Q9M018VO
	 7LiCoP5nk2n3wKoEzt++rhYDsu1AwLMaAy5DgKIB+sKBFHWjh9l/ooXGmw1rZNbJJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388342;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EGc0VB4uJQC4TWMjstUjzKtH+qA77PS14Fcc+BmdK9c=;
	b=4HyuDpM0JyRHADjMbgRzAL+kbPDuM7VvvL2ZHxaWlmh+sD+Tt80Wj4dofXrwds1kAsvc
	 eZQMlSRTyfwsRrwL/H9IbsR7CPPN7O1FBokl08Oo9izKK2PTO4Z6777igrq7eo62ixSTP
	 6PPepMJtTeQ24r+LBUT1iWBVWMkzcaX/GwD/7k42Vj6uDtjILsGSV5AGeFQrJjq06Wa6F
	 O8LHAJa3LDhDlPcJ83iJ0Wes5qlJRkqrMA/mTReQB1TOGiflr+8KGB8H/qAvaafg9wNAj
	 rOkgRupHry4nyv6W4DzK2D56tJ5/pKgKTlRGRN9aYCHAnLncI4lPaM+PlQOfUMqea9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E082C606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 16:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E082C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55fc7e8596fso52302461cf.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 08:19:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388341; x=1798993141;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGc0VB4uJQC4TWMjstUjzKtH+qA77PS14Fcc+BmdK9c=;
        b=nIXlmxvphCGpCiRRzCKrsjyQCg9vqM4sWin/mdMjXwFQnEdDaE16w8J1VhQ9Zrep0K
         MS6yz57AhihgwTBGUQzpFif6lygL7qDHG5fRs8EOhzf6hAWtcTXLByjZZvU8+dNynNIt
         IXQSo0RJEcsAZKs4obeUG5zcgRQ+jhpPwrIXhPehLBqxolvRZ5/Rk9CbQr5laUXoa8pF
         dWqpgsWKqN9HgyRo3m/s7ZTO0b7CTDS0zxLPcJt7hRPd5aMGcHdTJzQHpERpRE6MWNCb
         M05yhehheUQKLukzTK9HmtVUppusXMCUtYP2lwrW14q8AmAcm00ooqSyVsJMoW2jO6mz
         27GQ==
X-Forwarded-Encrypted: i=1; AL+hErEYsRD8rGDNUO0sxZbm6IM2AVCaXapVC3om2ZipwNhGaf3NzRWBPqkSPslU+WxH1ff159d9I1FjbGQw11+vP4WrzmEU@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ft9jskUjXcVPD+c0ew77YGZw3kxG7PF3iNq2M1bejM7eOOHU
	QGa7dzU+9ihjPehC73q+vd6QaoAW+9Y9gf6ZQAY85SRcGwA5VRdppKr2bC5D+4A7zSI=
X-Gm-Gg: AZFdTZcQakYxXUQj8KZMh7ZjrGLdLTR24AjHyYrWX7roVo9lrhL28U6MmqCdDjdrL9C
	XKuFr63AA3F6TOwzLgz/Zj8R8ZPVosmbr/Wvcm2VMuOQoU3Kea6ABJb23q4I6uszkAQ81+WGw+t
	I/dK7fEJ+iZISwYOdAzi1I3KfeD++QXE+NFeXCoWaQVPx3/bEsP4maEx3FLlgzx/N2gWjVNPOHw
	06V7w+zWusYYsfGreGgtAvQcfWYCo+twMnQME7AODJBNwIWnEUMz2Ae6SmrPY1LqEZdiccWLC3e
	Q2BeWkoqVsudA7wGZr969Fn9xKeNmw36X7Zz7sOPR+ZA+g3DbuUH/uOs0brXBZOW/iyjWvjbMqS
	ZGTnFb1dou/4055uhG7lhYQqXiiG5HIpPu4zqjZl67ABrvHykUG7W/7VBwA+e3/ew1zivzItt/h
	awQDXsMXcPiITEF7Vh0EEg95F8FmzRZ0YZLdZoaxewuYnRx17RWhNsXCpvRJi2/9ugsLYx+gXqM
	JNVbh2QuTtxvPRd7PJKcr7Zo6ftpsN2LuhkLA9K4h7g8Fz+CojiZ0Yta8BNugjd285nOE1K5D6R
	eWvWcvjma+/GVqqZnO2vcirlrbVytxVfIHos76KZc8A4QIJUpWAZ39I3F52IAuX630reSeR/oGN
	snZptC0MDJIbfYuk/b5E=
X-Received: by 2002:a05:622a:4c9:b0:560:7d75:70c7 with SMTP id d75a77b69052e-5608f501e4bmr307690491cf.54.1798388340783;
        Sun, 27 Dec 2026 08:19:00 -0800 (PST)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com. [209.85.222.181])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm182121721cf.20.2026.12.27.08.19.00
        for <platform-driver-x86@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 08:19:00 -0800 (PST)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952863b7614so728260385a.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 08:19:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZL8hiL5xmRyircfntp4VR5VsyFHatqDmDoT0f4Jbv8BLKwR9pvqJNetgVywOvFClCuqC5gHh1Q3r1ZfAcila6Fyjl@vger.kernel.org
X-Received: by 2002:a05:622a:38a:b0:560:6b03:ea89 with SMTP id
 d75a77b69052e-5608f4c3d19mr323423281cf.19.1798388340124; Sun, 27 Dec 2026
 08:19:00 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-galaxybook-perfmode-set-v1-1-9524f21a08d1@gmail.com>
In-Reply-To: <20261026-galaxybook-perfmode-set-v1-1-9524f21a08d1@gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Sun, 27 Dec 2026 17:18:49 +0100
X-Gmail-Original-Message-ID: <CAMF+KebOv2j-vEO7haUVwVFWOuXkgXoQnCHHRwOg5AT8NNor+Q@mail.gmail.com>
X-Gm-Features: Aa3M54qpYGf3wP_AMc4eP23P8_Zjq9sZiNDoZp_qdY6EQRh9Pu3mMVovuwtJ7R0
Message-ID: <CAMF+KebOv2j-vEO7haUVwVFWOuXkgXoQnCHHRwOg5AT8NNor+Q@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Accept performance mode
 set without success code
To: nicola084@gmail.com
Cc: Joshua Grisham <josh@joshuagrisham.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nicola,

Thank you for the patch, and sorry for the slow reply!

I compared it with a DSDT from another NP750XDA owner, and it shows the
same thing: CSXI presets RFLG to 0xff, and the SET path never writes
0xaa. So reading the mode back looks like the right approach to me.
https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/89

I have also tested it on a Galaxy Book2 Pro (SAM0429), and all
performance modes still work, also after suspend (in a build with a few
other patches). The firmware there does return the success code, so this
only shows that there are no regressions; it does not test the new
read-back.

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua


Den m=C3=A5n 26 okt. 2026 kl 20:40 skrev Nicola Nicodemo via B4 Relay
<devnull+nicola084.gmail.com@kernel.org>:
>
> From: Nicola Nicodemo <nicola084@gmail.com>
>
> On the Galaxy Book (NP750XDA, SAM0428) the performance mode SET call
> applies the new mode, but the firmware never writes the 0xaa success
> code to RFLG in its response. The relevant part of the DSDT
> (\_SB.SCAI.CSXI -> HIPF) is:
>
>     Case (0x02)     /* GET */
>     {
>         IOB0 =3D BEST
>         RFLG =3D 0xAA
>     }
>     Case (0x03)     /* SET */
>     {
>         PRVM =3D BEST
>         BEST =3D IOB0
>         Switch (BEST)
>         {
>             ... /* update EC and DPTF state, no RFLG */
>         }
>     }
>
> The platform profile probe ends by setting the balanced mode, so the
> missing success code makes the probe fail, platform profile
> registration fails and, as that error is fatal, the whole driver fails
> to probe:
>
>     acpi SAM0428:00: failed to execute CSXI; device did not respond with =
success code 0xaa
>     samsung-galaxybook SAM0428:00: platform_profile probe failed
>     samsung-galaxybook SAM0428:00: error -ENXIO: failed to initialize pla=
tform profile
>
> This also takes down the features that work fine on this device: the
> battery charge control end threshold and the power_on_lid_open and
> block_recording firmware attributes.
>
> When the SET response has no success code, read the mode back with GET
> and treat the SET as successful if the mode was applied. To do this
> without logging an error on every mode change, split the evaluation of
> the ACPI method out of galaxybook_acpi_method() into
> galaxybook_acpi_evaluate(), which does not check the response codes.
>
> With this change the driver probes on the NP750XDA, the low-power,
> quiet, balanced and performance profiles can be selected and read back,
> and the battery threshold and firmware attributes work.
>
> Fixes: 56f529ce4370 ("platform/x86: samsung-galaxybook: Add samsung-galax=
ybook driver")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
> ---
> Tested on a Galaxy Book NP750XDA (BIOS P22CFD.047.240905.HQ, 09/05/2024).
> ---
>  drivers/platform/x86/samsung-galaxybook.c | 75 +++++++++++++++++++++++--=
------
>  1 file changed, 57 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/platform/x86/samsung-galaxybook.c b/drivers/platform=
/x86/samsung-galaxybook.c
> index 99f72b204..8134fcfc6 100644
> --- a/drivers/platform/x86/samsung-galaxybook.c
> +++ b/drivers/platform/x86/samsung-galaxybook.c
> @@ -220,8 +220,12 @@ static const guid_t performance_mode_guid =3D
>   * ACPI method handling
>   */
>
> -static int galaxybook_acpi_method(struct samsung_galaxybook *galaxybook,=
 acpi_string method,
> -                                 struct sawb *buf, size_t len)
> +/*
> + * Evaluate the method and copy its response into buf without checking t=
he
> + * response codes; most callers want galaxybook_acpi_method() instead.
> + */
> +static int galaxybook_acpi_evaluate(struct samsung_galaxybook *galaxyboo=
k, acpi_string method,
> +                                   struct sawb *buf, size_t len)
>  {
>         struct acpi_buffer output =3D {ACPI_ALLOCATE_BUFFER, NULL};
>         union acpi_object in_obj, *out_obj;
> @@ -254,20 +258,6 @@ static int galaxybook_acpi_method(struct samsung_gal=
axybook *galaxybook, acpi_st
>                 err =3D -EPROTO;
>                 goto out_free;
>         }
> -       if (out_obj->buffer.pointer[GB_SAWB_RFLG_POS] !=3D GB_RFLG_SUCCES=
S) {
> -               dev_err(&galaxybook->acpi->dev,
> -                       "failed to execute %s; device did not respond wit=
h success code 0x%x\n",
> -                       method, GB_RFLG_SUCCESS);
> -               err =3D -ENXIO;
> -               goto out_free;
> -       }
> -       if (out_obj->buffer.pointer[GB_SAWB_GB_GUNM_POS] =3D=3D GB_GUNM_F=
AIL) {
> -               dev_err(&galaxybook->acpi->dev,
> -                       "failed to execute %s; device responded with fail=
ure code 0x%x\n",
> -                       method, GB_GUNM_FAIL);
> -               err =3D -ENXIO;
> -               goto out_free;
> -       }
>
>         memcpy(buf, out_obj->buffer.pointer, len);
>         err =3D 0;
> @@ -277,6 +267,31 @@ out_free:
>         return err;
>  }
>
> +static int galaxybook_acpi_method(struct samsung_galaxybook *galaxybook,=
 acpi_string method,
> +                                 struct sawb *buf, size_t len)
> +{
> +       int err;
> +
> +       err =3D galaxybook_acpi_evaluate(galaxybook, method, buf, len);
> +       if (err)
> +               return err;
> +
> +       if (buf->rflg !=3D GB_RFLG_SUCCESS) {
> +               dev_err(&galaxybook->acpi->dev,
> +                       "failed to execute %s; device did not respond wit=
h success code 0x%x\n",
> +                       method, GB_RFLG_SUCCESS);
> +               return -ENXIO;
> +       }
> +       if (buf->gunm =3D=3D GB_GUNM_FAIL) {
> +               dev_err(&galaxybook->acpi->dev,
> +                       "failed to execute %s; device responded with fail=
ure code 0x%x\n",
> +                       method, GB_GUNM_FAIL);
> +               return -ENXIO;
> +       }
> +
> +       return 0;
> +}
> +
>  static int galaxybook_enable_acpi_feature(struct samsung_galaxybook *gal=
axybook, const u16 sasb)
>  {
>         struct sawb buf =3D {};
> @@ -581,6 +596,8 @@ static int performance_mode_acpi_set(struct samsung_g=
alaxybook *galaxybook,
>                                      const u8 performance_mode)
>  {
>         struct sawb buf =3D {};
> +       u8 current_mode;
> +       int err;
>
>         buf.safn =3D GB_SAFN;
>         buf.sasb =3D GB_SASB_PERFORMANCE_MODE;
> @@ -589,8 +606,30 @@ static int performance_mode_acpi_set(struct samsung_=
galaxybook *galaxybook,
>         buf.subn =3D GB_SUBN_PERFORMANCE_MODE_SET;
>         buf.iob0 =3D performance_mode;
>
> -       return galaxybook_acpi_method(galaxybook, GB_ACPI_METHOD_PERFORMA=
NCE_MODE,
> -                                     &buf, GB_SAWB_LEN_PERFORMANCE_MODE)=
;
> +       err =3D galaxybook_acpi_evaluate(galaxybook, GB_ACPI_METHOD_PERFO=
RMANCE_MODE,
> +                                      &buf, GB_SAWB_LEN_PERFORMANCE_MODE=
);
> +       if (err)
> +               return err;
> +
> +       if (buf.rflg =3D=3D GB_RFLG_SUCCESS)
> +               return 0;
> +
> +       /*
> +        * Some devices (e.g. Galaxy Book 750XDA) apply the new performan=
ce mode
> +        * but never set the success code in their response, so read the =
mode
> +        * back to check whether it was applied.
> +        */
> +       err =3D performance_mode_acpi_get(galaxybook, &current_mode);
> +       if (err)
> +               return err;
> +
> +       if (current_mode !=3D performance_mode) {
> +               dev_err(&galaxybook->platform->dev,
> +                       "failed to set performance mode 0x%x\n", performa=
nce_mode);
> +               return -ENXIO;
> +       }
> +
> +       return 0;
>  }
>
>  static int get_performance_mode_profile(struct samsung_galaxybook *galax=
ybook,
>
> ---
> base-commit: 9d3475065167197742b0882aff21cf8e78393277
> change-id: 20261026-galaxybook-perfmode-set-cb1b40c7025f
>
> Best regards,
> --
> Nicola Nicodemo <nicola084@gmail.com>
>
>
