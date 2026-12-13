Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188804;
	b=uAD3x2xXLXMC0f3Y7+JXKeLOKXGF8rdY8d1lS6be9LeGjwspDf503lNiOVwZ1KusA83V
	 eFrgMOWIUZx5/GLSCNMxSg6lAfbcxkfEEyb2AcOdTPthyh6Jg+IpRizZCUiMbP/AAy2Lr
	 VKIHnpTgHv3FrXOoFylho88f6ConXQ7BnmuNfnKqTiI4VUQ6P0mBA2fQYVJxxLKp7X5rc
	 OWVxV7mUVEd4VexFepb575QissMtY9yb3kEdoMpvGrkcb3+qJVrrJXUiy4enxiaXy4/X9
	 uMfNu4SdW95tiYJ+rqh4MbNDgDxxv1dK1hE/zg72xBcY4wGtCza1wBGAg0+mx6QBXag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
	b=mtnPwHtNOjXtD5dTCIyc4Acw4auqmtfo39y+wTi4brmF7IrO4zQ82o9mDPuw+R94yMMu
	 5uyIHa0UUtuCbgxPT9vKgnhhRCCawCuOF/8cf86c1AY8YeDzuK0Dlr3njKwJDTGAD6YKG
	 8uaqgS2Q5RrveuMRG/GJ1PhdIVigUnaqDpMkO3rfdHYCl5xor03bJ+JH9EipGzNdvwOLH
	 KZIpm0O6x2yw30LpUuPQJp/WNP0hS4cpzZCAKb90nQk9An+439SCrjdTi9nEu8uxTfnVL
	 dLk4IotOkd3Xro73wCFzPQbT00qaVcsGZt5Q5rFyJvCQ4DzHJ7BufwZiDU8FRhW9r6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1cSuWuG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742E9606A329
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742E9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1cSuWuG
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3684748a12.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 11:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188802; cv=none;
        d=google.com; s=arc-20260327;
        b=cIi22cxALANU2e9htDYmylCHuwGX841O2anhP5ORoz8iInCS3lS6ka6lyfknaoDedt
         vVkxiPMMu6qlmLPbK9dS+vpVP2vrarX9iK5xz1dHTWj03H/hrGqjFUvBg/BXQfO5VxTg
         mY9F9C+Q7qqvFyIae+Ibp/x8bo82vVAizUmVjcRDBh8BC+o41MHkpWHbjurcSlpBVqpr
         JdNaNY1yAI6cT23FEkw15if14ujyjDgmBDl5RjBNm7cIy7H17AUo5qDl6x4CPx2zvkdO
         /poCKjiUBHtZhfS7C1tgfPOlvy54/T4h78NA0EJpc7tAnS8PPwiMx4229EuBbcOKRf8L
         rlGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        fh=H7b8zhoBs0V2GNsZKI409Vpv1rzRxb5j9r02K2m6jLs=;
        b=PDU2um7h2yneVnLDdB3gy3xq2WrQxO5WWP2NXl4H+TEV6grTUsnZB4ZwFgbiTZIkiP
         05HeIMwlWT0jAKNcVGRkccUkL27kAnKJhOs1/uPwpa6ymjfNlfLkiJCBG6K0XVoMUi3p
         hVsnxFCIA4/ikvWQoc+JWvgx37pIce90xb23/eXcQrlqT7bx3CdkkiFulmWI85iDrG0u
         AIHtY2rKg0Ac0tMvW5Fq4aAbjX45I1EtiilyJ942KbLeGeQT1ZrAYP71ReTOgdwX2XxK
         7tNlTyVhJ2ZcdbcuRt5ijdt5+0wO7PgDfRzwk7NTadW8RkUVqyVmSGSFkEMwHW7uT6q+
         6GEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188802; x=1797793602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=z1cSuWuGw+ymt75MeB3RPS1FFHGtTW6nmyZqB44ow+EaOCgsJESaTMLLL3W4GLR5gW
         hRZXTNJ0t+Qbv3pXHD3ZpFJjEqbTgXOZqcERpRSSBaFLHyJjqd1N8L4EggERzq0G3KQf
         MZh2sHMyFRKRXc6QjSegpPzG189PUCvoXmkSfFDll8/bxPh43vJhSStpEgWZJjtez9/L
         IM2ZmTbl5tsPm0lQZida9Z/rR8rPRDe1SF7d+nX4OhxyItmw6suCehq6n+o+n/Kx5rLp
         Fg6kH7p4nPOX3JVdQ54if/GXKJIB5t537HDBtErfRUnLLFzpCwpekIaCZNVRFPoGBUbp
         aEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188802; x=1797793602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qchQnVCJZcDLbSMB/I0VJ3XEyoQ59cdcnuQ/chtQIIA=;
        b=QisN/miyW+UKm5l20f9FrAUPnwBoSzjVALQPl4KG83TwxWOtHnMG9ATHgHYb0D50cK
         NpMRqOWq+ukYII3YZ4tbno0vfMLHoaTOl/vPL3tOxW0OMkiDUwGkspFBkfuBJUmPbWEQ
         hGMhbX9AdAx1PuJ2mk2N9mRb9MjfSLwHvyCYAvUUXYPB9JPuZqAL+tNEdPB0CqQlBIeq
         VMiRVVOibj6nGq6hoBnczLFqgA/68qDu5QhWqVnR6qdd3BUUWDqREsxPGjPhC227zeYZ
         VXqHh11jPnvgQRzky/8B72ph53OLyBABxpr/hpg8tHpu3ZlkBHuREM+ovn3cqHNZSED7
         dQOA==
X-Forwarded-Encrypted: i=1; AL+hErHyGdZW/3xVLUBK63MW9tYhpYfohvWqYk9Thvp8nzuJmjYKOnmOZeOvM8N7fFhq5KGeRCgTS+accFGZJITuj024iViS@vger.kernel.org
X-Gm-Message-State: AB4q+uGO3rFSx0X7W9CtBJZQM10CDfp57FYFRjb2ywQx325IUhzwljCr
	SO4cxV3oeUl/3i6fdhosCABM4POD9UMJuCZK2zEVE+uqJvWE9hGr10GXaRCU0889aesOmx4HxaZ
	nUapmDA1KYSNE6yRzEHwPM/Wh/FWdWTs=
X-Gm-Gg: AZFdTZfn5xRH4CUItJM5OPTeft0ykeegXXOMmxvvvq9asfNeFSw2EmY8QqsGY5S+lLD
	qDYjPpmqKtRscdp3kbUZngRzG3bdYfUQX0kNTEXgGVfg8y//xOq0iUkQZNU3lEHX9RGS1z7hUpa
	CSVZFbfcfVg9xXdflrb5YGee1P+3CDlWLrLUhpzDelQpRFAZzU6l0nqKyNUrJvLI5CFOOkBV1uQ
	DW3itHjhH4sV0Qn1ojjOXjPCDel4HzsqOx07Em10vknOJpQGagaumiuXdxqADt/2strgb7feyqu
	c6wZZobADispDxEuwPX/zpMC6CCg3CaI6woMYpjkfr1ceJ7iG8ZOnyA2dX1p0+SeDe4v8KFhY9a
	9FJXAzRZjxfUPGfvCPo/WWZaauQ35eJ2KuKbJt6FdmoBomnUx91g2IUu8cyv0Tr5UZAeu3emcxQ
	J4QZjmYfWAdkqqa2lrFLCI
X-Received: by 2002:a05:6402:c217:b0:6bd:73e8:e040 with SMTP id
 4fb4d7f45d1cf-6c30825636bmr1968481a12.20.1797188802401; Sun, 13 Dec 2026
 11:06:42 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
In-Reply-To: <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 14 Dec 2026 00:06:29 +0500
X-Gm-Features: Aa3M54qfSop9USjLG3yZebsCiXQzx46LXmiQJuSUWSvuQmcfEolx-ZcMYwtAbTE
Message-ID: <CADqcGBmLJFj-Gd_icgHbE8oUNtO2gvN3iBGaGKJNRLEL4afGNw@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
To: Rong Zhang <i@rong.moe>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
	Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Mario Limonciello <mario.limonciello@amd.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, platform-driver-x86@vger.kernel.org, 
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
