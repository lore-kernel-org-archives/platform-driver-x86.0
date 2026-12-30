Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798630904;
	b=zN41drXUDThqFbGtwMQ0yWKcSgwE1dCxTi1ZazjpySMP7KwSSrIBYDUdWKQUw0lXnw0+
	 QC6Cdtpr8UvJAu93kWHl+QGfExhga4aG26vMaBLl2h7G3wpO9B4cJyYhQcVYY6c5GxVge
	 vqRB9zvhsroU4yL7D9CHxjChdRrx+NUV9koocRTCrjhrtCJv8a29MwWIbBFSxlF3ZxFs2
	 Ou3pA2S7pqirrEA+X4GYfB9nc7FG3uq77+mQofFPvpgkEZrbRus6p4PMFm4u0Hb+DEQvf
	 eK7I4/f4r4Del9Y1+w8LnB9eWuskQcKZXuCM6UI1CKagyzxFqR6LXSGenFjjRZSAJww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
	b=rWLzxFIEoVhEhU0QM0zay+f1Byo9k56bOFn2/T9CrjgpTIUro02mNHqS/b5zNTSkVlHE
	 hv4LdFIpa/7XkCb9Q8ONuvHauZWsr21vk+dLjQcH8qzeJH+CPcq8nisXC679HTputI41z
	 R12yL1G4ZimNn638zeTGiwJxlNPefoe4kz6nOzIx2zuQRKTUdxU2tgsuMDnT7P6q2417+
	 N3dIlSVWsmhYnbD3M29JCu42vBJfvywCoKMqJjszw6fblPnFmb8Az5cDfwFaks4OqFWbq
	 7Bmnbl2oEH2mqHurqjJNPelO3+MA/nA3A1wHc/RiGlzdPJ/q+ugTz2zhbSfr65S/Mdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkRRCqgR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F48E606A335
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 11:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F48E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkRRCqgR
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a3aee48916so2655878241.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 03:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798630903; cv=none;
        d=google.com; s=arc-20260327;
        b=Bwpmblxs3DWkqjUcOcq5ufrM/zOxqHvZvSsOYcdwqlwlrbe/Wnhg1x+12E48Wn96Ts
         UmNY4omcd5qt/lU0IhaR4EWaWSbZJ0mclRXylYuSY0Tx0zmWIVn4K+BkzdjWECGRZMmc
         yba/tOfSA4BPpRZvhpgRassBM1krXqxBa19gStnQpvY9xnDjlmd0+Q9DOSoKaFL3VNAo
         gsvvz+hH2rerQPXTEsF6ugo4cpDfinCvg38mgT+k8DisQyLANTwfGeJqWxsTqRXO0i4M
         YXMF/8lombHW5i7k+zWiCDH+zFRjymemm0Vby3eV3by5dsa6heNA3ysyyHs30oa8qAzV
         s+Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        fh=pcBtimiqtJF+tWfHhtg4Tx0tv7wCOGnGXlt/Ea0qVBM=;
        b=d68T1VKn031mLetcBgaYLPfaDrKEpz/GNXNvU+0pts8H4tA5jTrb4F0H1ssXgqBDlL
         BRSomE+fXPthA1+1X1GsFn1BuY7iYpfa0fv+q8Hcspym/VjgdsM2C05/cRYKUVK0dACp
         MOGnccXlcuWoltTrz1Pt6YOQoTpmq2FVQNyRPqLL3VmP9cCMeV9pb49sU9g0MhjLrQAZ
         ++cVilFh9x8x0k9PJT+jYRKHSUA964lx3AFUkfYcu19qN0V619WQ676BDnLBFTS7E45/
         b66lUQPHwnJupUJe952RiNduAj1yQQRrmyUdCqCEIN4b89Wn35xQr9UiODE6EgHx41sF
         PUdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630903; x=1799235703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        b=AkRRCqgRpVOyKA8tN5AOyjEvXh8XVQWSFvk9F08D1qED3zIF3ebkVgAu+utXKKXAlz
         EqiHZNrXV2hKWodJolyuj8nQgyiFnY31lBOgxTIgHQd2pQX2zsGwsigexSzQLeiDbixS
         p6109mk8uKlkUNjPWEt/1Ee+T6mkempXEGFhVYFHZSTH/MMLL4tPWp4Z6j1I7mbjVuCe
         0/VPefM6ykR1+j2tGuiqajh3ZmUFCI4XrhomRfFEDMesMRv8OEN2H/JeyPydLr2XSu7O
         +RCPlLV4/8LBXC6n+cB75q2JIitIXNGj5Xyg/zcMIeqr0LEtinS7J8KqHkDQuEoaNgU2
         4qsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630903; x=1799235703;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zyE0NT+cVr5WX+7HCXZsvoQoANDYVu2X/Dr8/94iTg=;
        b=0+3PsG2c/R6GyViwzPPO5PtTquiChf9dE+3VmQz7JR/EGJK4KDKX4ZRZKOQtI5mHv5
         4695jauAbSX/wt7l0zEvXsBQvRoB1D42TdAcoiwZVGyp3B8IemANMgJQ/4bzAQR+2K6l
         En8WUYH4eA/vqqO0jmAsvJNf6NFJMSUTHKHXKnbvPKkxJ/nBZH4lOvDFYI/Y27i5tq7S
         seOJ/vKii0kXTtOE43EjFLrXjYRdJsobNmCG4dYpq59OZPqWW7nIxS1TS793M6uT6lwA
         ezYzfYeUhgkEWQGVkjW8PMu6F75d4mocDPb2k5cHSYJ9VNKLx54ycoGXhAItEiA/L83i
         xUbA==
X-Forwarded-Encrypted: i=1; AL+hErEGnS64C3NBgLmbRztibhxAIM6EXxEmgzn/tq/IecDfROOQkiHzYnxAL9Kfk/KlAXpkQTYZSHBVWIBZGcBX1Zq2qBQ+@vger.kernel.org
X-Gm-Message-State: AB4q+uHGT2xrujbUqs4kWStr9c9Zkbx168NXj+CJZ5hxR76XpxpkDDg6
	Ebda+s6b7vTEVvdaA4V1Cys/qMbvuyA/Ayeim29Ep9oc/dvggchL+4s0MtjLm8wyEhQ0YPPTph9
	cp5rks7LCTBkaz4oTPQt8bWp/tJpsEvI=
X-Gm-Gg: AZFdTZeGgQM60IOz+WmFXvebCljcJJ+KF1XRmD7ljCjf2s4E0qO1OUqRL8rAr69mORl
	uoh45g6m/Sx4ZDRcN6e2HnwfV/XnN50/PsFevraimb1vLSr0aHC4kR+TEhmPbbYFqrzJn0bqv9A
	S25wUclk3uS5FaAcSFSw0FYpCSbTQfj6M6QggSml/SHBDT8f/8smZKJ87mzo+U4tihwWQvrYgMc
	oqz1D+wCzX7BRGBV76nN7hOB+NSxy/Vp98nEHkikLuDJhy9lRr6IH8RaDPWZ33mPECJDzxvHHdi
	XFCP5UF7NlBqwHiY2kxR6PqgQmSBKcuj0gAqFXHcn6qCj37swtou1Kam91apeT6cXWQjF+A0GtY
	2/Dx7YmANOYUN1bRoq7B7sPJhNp/RLypXovP647MJu+yrPHBUZ6Hmzs61xHFfYFywO9FHCzjAby
	7Gu5HV1NLnokJjwDEu7GQ8GfH6ufO4DwS7sIcaJgPnCcmlV5XI9krxdH1cCw==
X-Received: by 2002:a05:6102:6444:b0:7db:1e51:2732 with SMTP id
 ada2fe7eead31-7ddc00a9852mr8066312137.27.1798630903181; Wed, 30 Dec 2026
 03:41:43 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 03:41:42 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com>
References: <20261229231729.1593026-5-mauriziocasciano7@gmail.com>
 <20261229231729.1593026-7-mauriziocasciano7@gmail.com> <a1cefdbb-e569-8a53-59d6-033046a884f6@linux.intel.com>
Date: Wed, 30 Dec 2026 03:41:42 -0800
X-Gm-Features: Aa3M54orNHBmDZwb3o4k55QVspKorn-pzY0iPqFmlp5cH9vkB33Tub6cJLGeLt0
Message-ID: <CAO7O_xiCNcSV_2xtG=SLiEp8a-wWjs=oMcX7=9_yDPruGdaiew@mail.gmail.com>
Subject: Re: [PATCH v9 2/3] ACPI: x86: Skip DRV2604 enumeration on Lenovo Yoga
 Book X91
To: ilpo.jarvinen@linux.intel.com
Cc: Hans de Goede <hansg@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-acpi@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, lenb@kernel.org, i@rong.moe, 
	dmitry.torokhov@gmail.com, jekhor@gmail.com, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, bartosz.golaszewski@oss.qualcomm.com, 
	dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

> Hardcoding these into an if condition doesn't seem the greatest idea.

Agreed. I propose using a dedicated DMI table with exact matches for
the X91F and X91L, storing the HID to skip in driver_data.

That would keep the model names and HID out of the helper and skip
only DRV2604 on those two models, leaving all other ACPI I2C clients
alone.

Would that address your concern?

With Best Regards,
Maurizio Casciano

On Wed, 30 Dec 2026 13:24:37 +0200, Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
> On Wed, 30 Dec 2026, Maurizio Casciano wrote:
>
> > The two keyboard actuators on the Yoga Book YB1-X91F/L lack the
> > properties needed by drv260x. The driver fails to probe the ACPI
> > clients because the mode is missing.
> >
> > Leave the I2C addresses free for x86-android-tablets to register
> > clients with the board properties. Skip only DRV2604 I2C enumeration
> > on these two models when tablet support is enabled. The X91L firmware
> > has empty _PS0 and _PS3 methods and no actuator power resources.
> >
> > Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > Link: https://lore.kernel.org/r/aae33d9b86ed44c6147cc178167e2459@gmail.=
com/
> > Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> > ---
> >
> > I asked OpenAI Codex to simplify the board changes following review,
> > verify firmware assumptions and test in KVM and on an X91L. It
> > helped write the code, tests and descriptions and analyze traces.
> >
> >  drivers/acpi/x86/utils.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >
> > diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
> > index b6ef5dfb662a6..183028a657851 100644
> > --- a/drivers/acpi/x86/utils.c
> > +++ b/drivers/acpi/x86/utils.c
> > @@ -478,6 +478,12 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct=
 acpi_device *adev)
> >  	const struct dmi_system_id *dmi_id;
> >  	long quirks;
> >
> > +	/* x86-android-tablets supplies the missing actuator properties. */
> > +	if (acpi_dev_hid_match(adev, "DRV2604") &&
> > +	    (dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91F") ||
> > +	     dmi_match(DMI_PRODUCT_NAME, "Lenovo YB1-X91L")))
> > +		return true;
> > +
>
> Hardcoding these into an if condition doesn't seem the greatest idea.
>
> >  	dmi_id =3D dmi_first_match(acpi_quirk_skip_dmi_ids);
> >  	if (!dmi_id)
> >  		return false;
> >
>
> --
>  i.
