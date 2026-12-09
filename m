Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784568;
	b=x03mpcOlJEUDnijx643QV80T5ZBUvaaW8iTlc1uq8z4IYNobhbt06+tyzjNJ/Eb2VkOp
	 Ver2NQIxI7nhOoofLDJHElBYEngXlni26nE/AXtVjwScVFt8rbr4jd2cNhg3P32xMC9f+
	 CDB6f8l2yZ9iJQh8GUO14v6xWUVQbfzx1tnjbqqZmc28OPHdxnTspBCoUmmU7an7PUSxO
	 avTDAmwJ5hQxEA4SWgjQoJWMyRTKbq3qmIaxP7Smgy66paPhq3iYhfxD4zEOn4LBOhK11
	 Srbm1wJp2897aBjobVY0rAH/v6DPEm9tCWLlhq+xTzoZ+yf2STkbCsefL5i9xbAU9hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
	b=4q5+H+6b/3v51wlHhVgDzaLY1uh0Z2wZaCBMLzhE3mNUd7RBAYvCcEGZuEAJaWfm5piO
	 uMVPDO7/7vLWJnWIXAlYncJ1b6DBp8ps4gyct1CZV1coFdBTDOLdth0HSbW03+ZNAmYCF
	 m9nJZ6jARO7zqqlVORS33hI3NonliazfBxh7lksmbCbsh8GwqpYB9dF8bRq6VOb0lPu+0
	 ITWaJJmsGKRKzjKodIg3fybwBd/jzT3EfovJRjFDq4iNv3pM5fBPvbbeYhTMqJk/HQZ9L
	 kxBDPikNfDwKU8G2iJ/+P9rVRa8BZ0sXibNRjZJklV1R8GqCi5HoNB96xe1wIiMPBbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oc/xxhpw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D916606A320
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 02:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D916606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oc/xxhpw
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso873863eec.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 18:49:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796784567; cv=none;
        d=google.com; s=arc-20260327;
        b=lAORg1KDo12VQpF8CRAP9vLxhF/rzeaiT3y4jYq4u4aV3lVw/nvl1t/kOXb3f0zwav
         gQc2Vj4k0U5JWjP1wpe9zNNvZT6hoffqz7UqzzWwa3pwef5hN3moPXNfaE0jsikhoMuh
         tGCavHWwLOD1CYQ5YgiYg7wi4N2lri4OU8UudMVK8ql9A7SzG4DAASWnOrV6BaXOMEw7
         80uhqAUuo1WzfuDFLoLJUBHWCaoPUYFgfx5/MLs4YoUrEEV1ISz5hNjot7R/NWNObMvA
         OXpUKW+cOPpGhtb6pZGnAxi3oE6vvcRmG1jtmYyGTulW3VGZHpem3YmVrysEtvGHlHVg
         3Z2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        fh=f6yzELiE7EyyIKRPswVEu8dQBtRyJ+enHJWnJklgWn8=;
        b=Zx760iEgVs5dCnDBWAHJmkDhZqzJXmoE8gzoqPluLSQi9yNY6KcmC36tkI+EAVH50R
         qHCSmvhzpXrx7B5EG2IB+pkT5uAZyyF+tIGZYcEU1esWNpQDvnZ6cTHg0NnDVpqoRnEl
         wf6VQtk23WqdBbrBzVx+lP5qPWdy3LtWVbj+vldGMAm3zhYLEmtt+UVHz0nkye//WJ4F
         aCAle3LMuwa0mBsv1LSlRIPdtiPZgR4uoacV5hc682pdYtONKH4kqz5Tw/0jUSuC4QpR
         IHacT7uZtFe5t4e3DE5NmUlt9f11sAHlroytL5jgBe8KzrRsmS7VQW78KWq/A5cV82+V
         tzvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784567; x=1797389367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        b=oc/xxhpwOhc4y7ueO35fAzybL85yb7RYUGcw/TFmTGge8mO/62iKC0KPNypAQcxMRJ
         PKnEw7MKPc/TwOGBnr0aTnatSE1oN/738uXrEujTWbHjYM2hSTN4eVDbjx8if/wA/wtB
         nCrjbJe+gCjKC405KW1pnXkNrdS2gc409W5Rsz7DhG1LQwGFRLJ8sCMyLYTo2FyCpjSp
         d6TU9FrKWUOAvpGrx1sjaeMhrooOC/NlMDmhULT0owJvxF83O29AF6q32cqK//y1iPes
         GJnfEu5miBRrA+t/18eSF1Rn5Oze7Feimb4YCndC4noqCgImgN5JZI5CnLB5iHdWGXGJ
         PBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784567; x=1797389367;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dc/qz23pADcmFNM2zs1PlqFxFI8TxoXF6h3T6BfpvOE=;
        b=WC4FDun7IiE9AwzDZyyFL09Qx5E34j30Cfbk380pzeiCSvCggMbafvLI9kVh7dvT3M
         6vVcBJZv0MdJnSLeyZTNHi5N7Wgz5yvT4eDmfqAdN3bnwghl5xWogH/SsTg+fSwKQhoH
         undeLfEKpZQ956eZUDzdqUr6BV1E5gJ+01hrzTMidhjJw/fS9hM4ZT3gcBI5BmW2JFos
         krpz2nxgYUedXUMev42S/YnoE9X1Od4QZRsbXr1Zqb8mx/DjYLOkICQBqaanHjsb0jYW
         VxxhvDXNG2V1zxHja5CxIqIAa9hfya1XppWZ9/9I11nRw+rF3u6QWLpO30v3dCL6qR+D
         T/pA==
X-Forwarded-Encrypted: i=1; AL+hErF60zSCqQl+26C9pL0zlsTk3dDiXl9/rcbF+PSU7mGGzsuzvpmpD2fBHI5U6Og4KVQE4Fb/Vo8vYwT0g0/hXCThCvJY@vger.kernel.org
X-Gm-Message-State: AB4q+uEV6xJBZyLAykyZqYejZnB5SIQN5tethHR2mxZrEwKZTL7GkHVr
	pbaTH5hTcmWB2YU9j4TrxVcK7giiGB6KvlaXSzn/p3Jj42n4HO4nwTLtISikS9sqa2lxZo4y4t8
	Od71YfSRrCz1JPiOhMYYvDKPaLL3fsnc=
X-Gm-Gg: AZFdTZe9r+tn3JOO9FD6mW+YJUrZhSz0fuV6MI86jQBSKF7jKQhc4SgQkVcF6edHuQo
	/ubTBBKfucO75RMDRnCzmHfc01agCBiE5hUusjJsVhTYbFmbAdWKGTs3N3ClVruqTE4qhC6AQq5
	X88ARIcQZ1bRa1I8nCUCRwPwv/AvPQCt61xbpZLtQF7cQZIOcpzUZ+773ChijFaqDYbSVcPpeNZ
	T1KrBQVYUUAGNTmHT3N96hvK5Vb7soglUtHT8mcsPGQU4+hbz6QmJ1225MxvzZQ2MUGy43sh3UU
	RVrEQIzp63E0h4hiC6in8fimvp4gJSf8UDXsbqSKxeZ1Egxvj7hBkG9LLZZn9pOdm2F8MFbWBIM
	SrlM5TRnZDirZ0gFo0/xtTIPlCAVNDUeHcE7XVu3edTx6cSyb0xnARm0jwraKKye2BrVUzS2EsC
	qcWbpp3B8TKntYk4mp8iKU
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id
 5a478bee46e88-389bc42a672mr1950777eec.2.1796784566894; Tue, 08 Dec 2026
 18:49:26 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208213810.562280-1-dnlbtz@gmail.com>
In-Reply-To: <20261208213810.562280-1-dnlbtz@gmail.com>
From: Angel <angellindo@gmail.com>
Date: Tue, 8 Dec 2026 21:48:49 -0500
X-Gm-Features: Aa3M54r3VwODEcUvmxqw8yj4kJn06jGhHQm_I7DKGXQtXTa9b577E7u_kAssEhw
Message-ID: <CACiNov7VQb2XxEgX9U1XLcKtRvqs4-59XJn992LA=SP0U6evLA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86/intel/pmc: Add Sunrise Point-H support
To: Daniel Betz <dnlbtz@gmail.com>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, Xi Pardee <xi.pardee@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel, Xi,

Thanks for picking this up, applying Xi's comments and adding the tests
on a second MacBookPro14,3. Sorry for not sending the v2 myself after
the November review.

I re-tested the v2 on my MacBookPro14,3 with kernel 7.3.6: ltr_show and
pch_ip_power_gating_status now use the Sunrise Point map, and all 19 LTR
registers, PPFEAR and SLP_S0 match a direct read of PWRMBASE through
/dev/mem (59/59). No warnings on load.

The v2 looks good to me as is, and I'm fine with the commit message
changes under my Signed-off-by. Please go ahead with it; no need to
withdraw.

Angel


On Tue, Dec 8, 2026 at 4:38=E2=80=AFPM Daniel Betz <dnlbtz@gmail.com> wrote=
:
>
> From: Angel Lindo <angellindo@gmail.com>
>
> spt_core_init() decides between the Sunrise Point and Cannon Point
> register maps by looking for the Sunrise Point PMC PCI device, but only
> the SPT-LP ID (0x9d21) is listed. On Skylake-H/Kaby Lake-H systems with
> a Sunrise Point-H PCH (PMC 8086:a121), pci_dev_present() fails and the
> driver takes the Coffee Lake path, using cnp_pmc_dev. That map does not
> describe this PCH, so the debugfs output is wrong.
>
> Seen on a MacBookPro14,3 (i7-7820HQ, PCH-H, PMC 8086:a121). With the
> stock driver, ltr_show lists Cannon Point IP names (SOUTHPORT_A, CNV,
> EVA, ...) and every entry reads RAW 0xffffffff. I was debugging why
> the package never goes deeper than PC3 on this machine, and without a
> working PMC map there is no way to see which PCH IP blocks it.
>
> Add the SPT-H PMC ID to spt_pmc_pci_id[] so these systems use the
> Sunrise Point map.
>
> The PFEAR map is reused from SPT-LP as is. SPT-H has two more PCIe
> controllers (SPD and SPE) which spt_pfear_map does not cover, so
> pch_ip_power_gating_status is incomplete for them. Bits 13 and 21 are
> RSVD in the SPT map but SPD/SPE in the Cannon Point map; without
> documentation for PCH-H the map is left unchanged.
>
> Tested on MacBookPro14,3 (Apple firmware 529.140.2.0.0), kernel 7.2.5,
> with the module built with this ID:
> - ltr_show lists the Sunrise Point IP names, and the values match a
>   direct read of the PWRMBASE registers through /dev/mem bit for bit.
> - pch_ip_power_gating_status follows device state: LPSS reads On while
>   the Bluetooth UART (00:1e.0) is bound and turns Off once it is
>   unbound and the UART enters D3hot.
> - No warnings on load.
> - slp_s0_residency_usec reads 0 on this machine.
>
> Also tested on a second MacBookPro14,3, kernel 7.3.6: ltr_show,
> pch_ip_power_gating_status and slp_s0_residency_usec match the
> PWRMBASE registers read through /dev/mem; ltr_ignore and ltr_restore
> set and clear the IP's bit in LTR_IGNORE at 0x30c; after a hibernation
> the module is still loaded and LTR_IGNORE reads as before it.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Angel Lindo <angellindo@gmail.com>
> [Daniel: dropped the Fixes tag, stated that the PFEAR map does not
>  cover SPD and SPE, added the tests on a second machine]
> Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
> ---
> Changes in v2 (Daniel Betz):
> - Dropped the Fixes tag.
> - Stated that the PFEAR map does not cover SPD and SPE.
> - Added the tests on a second MacBookPro14,3.
>
> I sent a patch for the same bug on 2026-12-05 without having seen
> Angel's v1, and Xi asked us to coordinate. Since Angel's v1 got its
> review on 2026-11-16 and no v2 yet, this is his patch with Xi's
> comments applied, Angel kept as author. This replaces my patch. Its
> Union Point ID (0xa2a1) is left out until someone can test it on a
> 200 series system. Angel, if you would rather send v2 yourself, say
> so and I'll withdraw this one.
>
> v1 (Angel): https://lore.kernel.org/all/20261005-intel-pmc-spt-h-v1-1-78c=
98e4f4620@gmail.com/
> my patch: https://lore.kernel.org/all/CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=
=3DLuVfjWpVXK+Y_gV2Q@mail.gmail.com/
>
>  drivers/platform/x86/intel/pmc/core.h | 1 +
>  drivers/platform/x86/intel/pmc/spt.c  | 1 +
>  2 files changed, 2 insertions(+)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86=
/intel/pmc/core.h
> index e55164e58..7d3c4318c 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -36,6 +36,7 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T=
))
>
>  /* Sunrise Point Power Management Controller PCI Device ID */
>  #define SPT_PMC_PCI_DEVICE_ID                  0x9d21
> +#define SPT_H_PMC_PCI_DEVICE_ID                        0xa121
>  #define SPT_PMC_BASE_ADDR_OFFSET               0x48
>  #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET      0x13c
>  #define SPT_PMC_PM_CFG_OFFSET                  0x18
> diff --git a/drivers/platform/x86/intel/pmc/spt.c b/drivers/platform/x86/=
intel/pmc/spt.c
> index b50534aa2..5c4b8d536 100644
> --- a/drivers/platform/x86/intel/pmc/spt.c
> +++ b/drivers/platform/x86/intel/pmc/spt.c
> @@ -138,6 +138,7 @@ static const struct pmc_reg_map spt_reg_map =3D {
>
>  static const struct pci_device_id spt_pmc_pci_id[] =3D {
>         { PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
> +       { PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
>         { }
>  };
>
> --
> 2.43.0
>


--=20
Ing. Angel Lindo
Director de Operaciones @ Ultratech
+507 6326-1581
LinkedIn
