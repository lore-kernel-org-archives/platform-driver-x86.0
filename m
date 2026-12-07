Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666158;
	b=rSZ1Aprya2ZmlOn/kS0MClPfn1MnJZuEWYnCG+zU5Z8DKEmlEq420xYjEqYm1JJJGm3P
	 SfF1mNt2TWWY1NIYNkA+ZoFWVOj5ESlDcBoh66302F5Hoa0KGPUc0zb6TjG1zwAoxmAX6
	 RfxiMHSRFhgVJ5PDcusguGBaqk68aeOqNcelPbyRopKvqQT60ZZuZfd7Vu1LAgYCOlyaV
	 a6Q5EGLCe9PHopjnIjeRySlSYcHtYZQLi22P5R6uxrxdltRDAWSC8xPfVYEfnpBIhAw9B
	 70bhKM6kGFJlMhRCCrqdGbizocj7FP91dkFpZlkA4e86BRVy4gxb3QxLm1iyA0qDmOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xmW3mVh/hdpr64smqDjAupKAEI4wcRSRrK8xvTRVID0=;
	b=dkJIPbq7jmQxW4NtBNOAAm3cAqZgB/036bAVNJigp4Au1a/tNW8hkUiZi8F1aebmNH7J
	 KcSHgpvQUdb0WW4AFB5W5Wukq41b23JGSNjRoAl7YseOImAIsBYHlO4vY9NI/E/W9i72e
	 xSJYblKTiw4SWZ8ES1h/BZgq+/78NmzALChWBfkXV4aNmSERSvtpcGB38PD1B2wyokHAo
	 lpSKz7sNavTDIRs22CKMQnJ0dFsoSRrw/kjab204T/9xVCHQGqriv6W5mLJbeiv8o3rMp
	 bZ4YvASgj4xHmCNN9ebsFjJpaUKjZXPGR4k1yFml4FgFATH+M7gzLKxNF61nFUzgHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AV6X6E+e;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B22F606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 17:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B22F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AV6X6E+e
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso52779f8f.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 09:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796666156; x=1797270956; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmW3mVh/hdpr64smqDjAupKAEI4wcRSRrK8xvTRVID0=;
        b=AV6X6E+eWUtsDMb5OLh0CGBH/TPCMUcKILLNoMePpWufZCCiUaaWB0Fs7gpx+T9BUt
         EWi8V07oUwQXYMwv7sYTu/qtSp9krihk+Izl6sadu7uoRFQsHk+tgiuOc8hdWu8N4xZC
         ncdLPVWN+wvntjOoXVuVKFF0mnbRx8n2yVtDqb5meJjtAI5Q299XuAQYCT5SxWGSAahI
         nsrP6yHdNJTpNhcnrRcjlKwx4UH8BDpb7dV64APblWMIkkUg0/q/EK28tx42+dg6ICAZ
         IU2sjT6bgGWo7Gy2Fl3MudTYxBjLSA6355G2goEayg5vTRweEMGFuhR8rDN7Uy1QQjVA
         PLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666156; x=1797270956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmW3mVh/hdpr64smqDjAupKAEI4wcRSRrK8xvTRVID0=;
        b=1SxodLas5xlUC57gpFE2VHYWwkL/8iGvHNSgP+5kdd8/ZEj5J1+dEWHTtirjYXa1Sd
         UKpVPIPiGRvYDqr2ebnYJUUStN9xcDy8LjDnTym8LzeQMXCzaA4QVjIQnLIICTqpfwsZ
         Em1t5MGV495g0gMHEGdszYONesx6u+Y0jtgc1rSInZVvm2mN5ZyFVQ42kRQSDtmli691
         OkJgsALjT59NLgdWEOJVH5BQvUDu5GADXZl1fRIzEg1RcwiMKdPhfFxn+JLhcuAkQhnS
         XC+vsaeB6q7huUT9IgPZUWDMk01rNMiEe7LYYpskXGXDDhmeeNUwL2OWqE1vaw3x0LNY
         WICQ==
X-Gm-Message-State: AB4q+uHQHqm7oyMRCV+OtxI06Wpd2L4cGa3ckhYw/F/p5xhXs1XkJ3Lu
	TIzlLWJ2peqaT0qoy7ntYttUmszVvkc0yWOt/x3yU7jCqhPgnx4RZ3kmhlv/Pbwfz0k=
X-Gm-Gg: AZFdTZc0wKEXbIMSidQcFh4gYGkxakR/M86nGTN2y3HkdbsbJRj7Fy2Xb0HuQBEToON
	YyGBDatPiT/PLkmqh192FEeHmi794/tYDdcKBfzfrOXO7G+wccTZ+8/bh+DPlZiuqw+r/H1bbhm
	BHRi0cXRRVJY3S8+ucFA9T70717Dq053WSyi96GJwYgXzlG2/tJq3MMD/cbNVenXydwRBAlYA7P
	nrsOBRmFj/JSky0Dm6fK1ZBSoyVK/MvM2xU/4KVGfU8btXUbctaA6fPO+u/sw42NRapfYE+b1MK
	gBGtKDuFrxGsvLTe2Ft+1sRCbJRMPsqGMg1jjAdDizmemOzdNP3npGAkT6lD9r4qhRtpBFoyHfH
	SbRRAaQ2UgGHoMUQugD+p36xOOkJg/I2FDx2+yBbDdWdlLktYdMvRHKtKy7i9MZ9vnOT6B1ZNM6
	fRuMpRt2l+z6CXThOQGh3sR9lWQ4M+LWtlHEka34YLkaul5UnGt0YK+QzzQe3poC63ZFgUsFzm6
	GoHxmwhe/K0U/pzH1w/y7hhvtIUIqTgit/e3FCOjCeuwXQKer32crphzyGeHN/w4nxTTsEVFYOj
	lkTKy9OThjp5PLV8FWakHTH1YyRj1FHebwJusOolUgnPXkq+Ri2zyyJMXZWEVUdVLAzaNkM7/Sc
	=
X-Received: by 2002:a5d:5d0a:0:b0:4a7:9630:7b36 with SMTP id ffacd0b85a97d-4dd7cb8bdf2mr530824f8f.21.1796666155946;
        Mon, 07 Dec 2026 09:55:55 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17302b07dsm25015908f8f.30.2026.12.07.09.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:55:55 -0800 (PST)
Date: Mon, 7 Dec 2026 18:55:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: dell-smo8800: Don't include
 <linux/mod_devicetable.h>
Message-ID: <axby7rYuOOR3uH-C@monoceros>
References: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ahp4kpzq7qxksvlk"
Content-Disposition: inline
In-Reply-To: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>


--ahp4kpzq7qxksvlk
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] platform/x86: dell-smo8800: Don't include
 <linux/mod_devicetable.h>
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 06:32:55PM +0100, Uwe Kleine-K=F6nig wrote:
> The consumers of drivers/platform/x86/dell/dell-smo8800-ids.h only need
> two of the various *_device_id struct provided by
> <linux/mod_devicetable.h>:
>=20
> 	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" $(git grep -l dell-smo8800-ids.h) driv=
ers/platform/x86/dell/dell-smo8800-ids.h | sort -u
> 	drivers/platform/x86/dell/dell-lis3lv02d.c:dmi_system_id
> 	drivers/platform/x86/dell/dell-smo8800-ids.h:acpi_device_id
>=20
> The first file also includes <linux/dmi.h>, so it's enough to replace
> <linux/mod_devicetable.h> by <linux/device-id/acpi.h>.
>=20
> This changes brins us one step closer to the goal of removing
> <linux/mod_devicetable.h>.

Typo-alert. If you apply this patch, I'd appreciate a fixup for
s/changes/change/ and s/brins/brings/.

Best regards
Uwe

--ahp4kpzq7qxksvlk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsW8yYACgkQj4D7WH0S
/k6d4wf+J90Paw8D1bRnCUPLAQ+1ea+HVshh2G36Fg7qsWDU/7WPC47rxe5fn66D
wz//mJSTV9Qbh/M4B/U907cNqJUSxfQlgpnk0NXdIITb/RQXryGH1TooXTqIsdiO
Jelgr9iwGhgqK/UXTc8dh99l8aKyNSVsZB+kShGtPVHd26GOCrYNaCCGXwGWwkdz
/SuP2V6kelf/Kh4HtfGWRuDX7GliDHuHr7SeXjkQGUY506qZUN/eLJ4z47BgBKny
cUMbQSCtNmsmEwos25HZ6K/fGhuFPZ0bVpXUttI2GpfO3og7GIwqRqPP169I8H5t
gqhGgvqiRiYm4RhqmVRRItXs4Yo+8g==
=guCO
-----END PGP SIGNATURE-----

--ahp4kpzq7qxksvlk--
