Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598184;
	b=zP4n0NuoaGNthLYmkaOd89iFuNXDG2X1Dl4zjLOxIcd77iUSiP4ZQ31EO55mfHgCB8gF
	 iWHYdFGkGE4EeDxxjseb+oAbiekxRk0Ml3UEpjbWZq5OE/qTNqsrsbtL4eTc2oTn4BrjH
	 av40sJ2jJEuyAMC60qU78JEsIhhplUBFrT4c/MHOX8LtTV8uKI2V0BXh3cKV9PWUUztDN
	 5zAHZxvFIz6w73GuOJQ5+ToPA89+g+DaxCpFaDJf5CkZTBGpdeumfEWXNieVEqDCNXigc
	 GjupkFkGIxDlcGaXQvSHI6fKhfIV7EoYUWyVOWfwFgm6WUntVCXmuR31yn//7zAOHew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
	b=iNc2ejQvjmyJjVf6+Hujw7F99vA1yS5pPZxCW4aGQyc91i3n8r+OElJn//Fm1mSf2L3S
	 we80Hlh/8RT/I97RdW6dq1lV08ac1o+E7Gv6nWnaOAHNmCpzznlAbv8ENtq45b2pjU2NN
	 kxLec/pKxe3ddDu30EbJlp2X/bizWYT6t99ZUhM5acmoI4slJxk0o9vFkoYP77oIXntlt
	 fWyQcS3KI+8gD795ouip2Q754eX7oILCIUuGM9876dN/a5rP7PoUmcGx4IbNaovuYP3Rx
	 w77uoyaL8vm3TwIL0BpOhYlpKror+PXLi0BojSHlPgMeZPuAnZkcnEukMSPHVjzS2VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BED0606A6B3
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 12:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BED0606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680abc553baso529292d50.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 04:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598183; cv=none;
        d=google.com; s=arc-20260327;
        b=TQ8BcxdDCoQmAS118jqOyJyZh0jQ9bNgMg3T3sIyB4McyXZV92rM+C9VTZpC99iHSx
         xQHmTAVVYG9nioGM55IKG+b/YPlI4+uf/xYuRgZ0l7UqUng33BpD4G/Pp1LKTY9Qdwr3
         WkuZiZx7yUB6mdTbekZGTed+vy6SDXaBvyhkz3igO0Sy5mWIJyPoCI6rmW+bNvnzOM3f
         e1bfeX7QUHXbZOwzEBMvmqISSq4O+JmM+M6viSLedNj55TWaG4vLUrhi9Koln/xGekym
         Go10an4SFPmvihjHtHiNpVPT/VPkcbZRqs0KiiR69hqmy8WYVRevnFt+Kuw9sYWMjxJ1
         unjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        fh=fS9MAS5Eeb3IsQyI71xM0sGBRNkjQICdT1esqK8i0GE=;
        b=QfNzsj8KckoEjB5z2Gx9LBA99DL03NPpieGFzYC6Kwgo+/wNaqhMJxid87mkAGiRfC
         fZ1i6jWzzAyXO4aAEzmI/tsvQhUsKke379r5wSLAX+ksOLuslSmWMGI3AD/QOkD+pCK4
         GYq5F7MwC7MM3ue/9Yg/Fd+Vhp2FZITakQ2+acgOqApppXhA3bRhQiRHu7hWs4xv8CYB
         A2Se+AP9/wlUDcj5Y67HuvfeiNJlRwRzCKkLihbwtWwvbfasjrYDaolmW592c0A++xmp
         1qYB/Q4P9TIbbZg6zbHPSyLmcg1CBpKlsk2UJAB1URMkKNMT2xzMjdCnK6rUBFGl2m3h
         +bNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598183; x=1798202983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=pp034pkVK8Dyen1qWmdleDR3sTHyUcW8YUK1XlKJvz3pnm3V3SxsYE9zu8OLdQ5bgF
         PEESHq4+uQp/qzaQOJwu7JHlcfq4GOWJqDv+8F//Pr4CpOjLSevraBkBEk1vicR5U7PJ
         5ALdnMEa6OLvIMrKXj55zVQBfX1UJ4tYn+UESH2lWGoMN504OOE0JK4WFnx6QT0dEPMW
         cpIA+4rYPFHWdzC809PHCNPx0IezjHEStmMex50ZeyjmXSEf9GTO+0qmB+90nsmosrVE
         AClAMbb3GCSeO8Oo54l3DjuOS9fFaPTEZaZ2Fcu57k3L/ZVgpCqXccXmovJbNwVMgRsE
         5t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598183; x=1798202983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=UpUMgDyKykPNcxoTk375S8UDQO42FfNFB+Ed3rKer2T1s6OUWMOMIf/XNfxeGdBZOA
         JSAV7RaXT4fByR/76CoN5gW5fdwpgM/oSl5QyIazhStIQNV2hQ1qMDcwPITHsHku2Gyq
         6X0XkkIuadOUUffYN0Y39ftXWJBRKShe9JkhNGsyl2njlc4MEZWP2OxLRURIwovpzWLb
         ged7BZurANItiEN+P0irF0+rFq90DnfeQnX05kd2N9QgZ3l/23t7JKrEC1Y9gc4Jl1fo
         7ABMtqUYaeYFQZ63g29YyXmDOb3BSD1fFzGShEvG/PYR2jnNOCoZfY+LNmqczAznq5QE
         KBOw==
X-Forwarded-Encrypted: i=1; AL+hErFcNXmmwGDEOf0mUhcCswCs95rYsq6rxK+edWIAO9N5Lba4tcKlVXTfQG+f97FD26EQmd9a+fJbfHRyzRyECAtR9ETr@vger.kernel.org
X-Gm-Message-State: AB4q+uFZkFTaCSlo2fdbpM+5yfsRdSST/ERmYVjlgYSPAW8yHfis+u/N
	HZvlMMVuHMY34rlX6XhzM+ZCqOlU3Ws5xMhVBsujbloSXxJ7+QMxV2PHxmmtlEi0ARRBPxDdWoI
	cechaACE53VWw2dK1N4I7F7IOQ6PL7cY=
X-Gm-Gg: AZFdTZcPwSNT7GJjBfjJaILkab4A2Vyoyc+MNH7y9ktSqXb5eo8BKvm7/cKAPlDx9SM
	3TJ1zVIr6gmAHMjKoVpvgJWIhkuB8gtK5y0TMcYZ5rASXT6O2544eNUTqWPVLNnBtlCeljFAz30
	YkUVXmNAUZaAupynpxxIIT6l7QAy/i0++m/fUQU1RoHvABwuky8l3ON4jgBpwY19oRKgWsE3N42
	ZjIZmQjqDnsYFLWGhkroqTM9gR5GN1Zdq+faSw8+G/9omkJ1IloFRFaEqPOA/YFuqzUfSyyKb61
	bdrXBr0FeoT7Ctpc9ziEA7xPdzkEVnuAnkXa1E8st3fYmTjDMsLQxDc8/nk0EKKV/6MPCxLJPjh
	G1DjpFv9c0gDNUWz6BnJj05tKmLRHBEK03Yu1QF610msWaORqubSlm7OCaMP5sQOxiCws6LF22t
	ohHoITZWZ1hkAYC4JINfd+k8BOjZ+jocnRFN2Ftfv3S5kg2cUA
X-Received: by 2002:a05:690e:1aa8:b0:679:2d53:618f with SMTP id
 956f58d0204a3-680bd5e67ffmr1603219d50.36.1797598182917; Fri, 18 Dec 2026
 04:49:42 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
 <179752762327.969794.12324754289861664185.b4-review@b4> <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Fri, 18 Dec 2026 18:19:31 +0530
X-Gm-Features: Aa3M54rUhRrSgaKEoXhPJ_pU87j-sGROE5DxZXZPBlPArDokMx042uuce8GEuns
Message-ID: <CANw-i3mLu6eA-aRGSh7skx8m0Z_-SKxhtw9a=B-6skOrC4Ni5A@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, Dec 17, 2026 at 05:31:52PM +0000, Vladyslav Karpenko wrote:
> Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
> devices (without Fan Test Data), so I can test your series on it as
> well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
> and send it for you to carry in your series, or post it on top of yours,
> whichever you prefer.

I prefer you send it to me and I'll carry it in my series.

Rong's v2 is out now, so you can go ahead. I'd also recommend using
b4 and setting Rong's v2 as the dependency, so the base commit and
the prerequisite are recorded:

  change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
  base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5

I'd be more than happy if you test and review the series as well.

Considering the current cycle timing I'm thinking of posting it after
v7.5-rc1, so there's no rush.

Thanks,
Punnay
