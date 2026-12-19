Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687431;
	b=rjk+oF8hHJ3Dn6iYXhlDXOON/+crdhjGRIg4zcozO/5t5/FII0txZ6XDSCn61fjPiNw7
	 OesyyEmKD1wN6bMZplWIoW8bNLwnr3oDxG+BFUtPVFF/EbVw9JXV5mqYJZdc+67317UrA
	 XgYJ8coAtnyaXobv4ClssrDelTDLtcfc2+DCtCi+Ikjwugfk4cCSV0IYouVA1Y8lTSdt+
	 lSrQ4AFpZi9Ld53i0iEDIoVHFB9zPS2TQ1ciD+6knxUWGN4OY2RzZNcxudMx40luPLCad
	 O16EbwYSbJ+04QN7LITKgxfmLHVW4Fw2qeSQ3Ez1rMIAtyj26VhL45aebQpqox6aUIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
	b=frO6ITx2paw1zL3JNH/gnSoYo5W1Y+IqE2rqXts8vAoQxcNb6i2nCaE/wJjaoedfrqE7
	 z/J+BeyGhDmGtcMZ0Qb5mU024txqfD+m91J1YFC3y+qp3lJ/iJVQxHzs+VWQ9PO85gyca
	 8TWXRCFAM8VwHbS426zAujXlVKn4ZQGi3Ont0iKb/i5Dxu2Zaji1D/BWUTWxxu/abqH6b
	 56xwBn8LjTdOX9/G/pFqWWGNYUKPTpbaK6qy+tpmZ5WsG0dtuWdTfmMNmhKbXVCITWCtU
	 MqmCir2leTGjKQ4tkAtffL3E2loVjysIq/6ufyohe9RIzNdEdrL+dTSrTGcS8Z7eASw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg0s0g8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB866606A332
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB866606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg0s0g8Y
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db23d8892so2413578d50.2
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 05:37:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687430; cv=none;
        d=google.com; s=arc-20260327;
        b=Ci1kWM55mblZLKNviTha/GKeqCKQD5WYxSfcbS6BZuTfTf9qSKHwWqE/GFEeg02I/L
         FuRQhA8qd7maYLueMgBgkvsI9Cwp2hgkGR8IFIl/CgUamYyA8CRwU8HvU8GttZ8Zt3c3
         7mH/asKAHv6baNDdw/CpaTgvomExM0RpYgn0zghwUq3gv5tb0nyh5xXZtgTRUeekpMzl
         gxltL/5ffM9+/5JhDog05ric4SM+DIoSP+M/HoJ8bNQj984IGg1gfN8qiB9tU7kS3rp5
         M2qqBznrhubT1ZVkbTSmcXfi6FzIlr4FoMx+yp/tbyJGEIFLAg9UQ4TRhNb76arcqtxN
         DRWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        fh=AnExOQzr9T4lumQJiuiHab6UsNms6Pw0sOrFzu5iKvI=;
        b=r9iHb3rlFTm1TiCQsRCZEa75Rvg2ZxfZJrSGlcH6ZKc9AQI7O/yKMxI3UxqNrpWC87
         5K7kJdWeYTzq+VpGbTQGxfgFMQFOFd6OXfWN26oTo7tP4yIdzMN0LhPTi35S6R0NmkcG
         qgha/+F3Nkux3iyVLfo010VwFqteNvuj0bXpDLiDKUxuKHcQfPP1fe8PWnEX41H1I8f1
         YDDJdrTYFfzYPKCCA9oAcHvmbSk3E/51MZkig1iI/uI8WU0Dcpigs5+4oM+pPD8h75y9
         tmUBx9F/TeAkSmwe1YAcvnp0SDgO895Vm2OOKUhsgYqGXWhvspOZbLdnnSqB/wrDR5Hc
         wFqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687430; x=1798292230; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        b=sg0s0g8Y4VVRJEWBqh4R/F6WNwa6xNLBlU+ZfjBKXVSIfDeTXEt9IOd+QLkUns3lfZ
         afPoBgQpzT2RiI0JXtnzbFmCvrB7vtNxA2SCOe8X1+9blfATZ5oCPSKroKdDOgC8z+nO
         sjnKKClvQwCLS/U1PUNZC+nUqDtsaBRfAd3ZSsOvG1CEw1AdWQPebW9l0/eSBmpQkVFc
         N7FrWF3XJDrKzhbPhcWVBthMDejqqCtfqxV4lSaJKAAj0Ma11goKBVBTqqyZhGpVaACu
         UoFHK8jnkvrIRT1sUp6piHjnuzDzPrEmxd6L/XhzJTnn6NHAqY1RPg+n1qb8gktrnlrV
         KSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687430; x=1798292230;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        b=ZMxRteH4+p33NIOL5BYj5K+5eySnwjklyNwTG5d3xbo24A5YbXPbhiXaL8DFrl8PQC
         bLQTXERtTeUR065gUPR0791I4CYarig40J6op+beWtUF+Xg9yI4WSNC3ApqdXWzD+6KT
         WiVfTdLIua18HGtTDGPnsZ3ziC6EqSaEMlrpAV6wP5WgLKnEnTZ0Va+jOZBPrJA8hbdT
         Il0t1eWrZJ5o9L03U2v4qZVWDKzvdJk4cFi6cJ3Ovz+TWYxoeAjR3gr8KBmBJUSTCcBL
         2moe5Prt++pAkoO3ea6wJnJASKtqRLES8aCilBXoNDn5PX53+t6LA86AfJXq88d1a8mf
         7+2w==
X-Forwarded-Encrypted: i=1; AL+hErGDvC3huejVXdYcZO/9Oc61uwW9rnTxmUDFhCbSOh4hOS+BvU6XNxvyC8wETwumB/GAGXyOP4z7+pfEp1wIRplWMyoB@vger.kernel.org
X-Gm-Message-State: AB4q+uF9KEHeKzHWSaQTTNHSCvTHO9R4qLkAjJOwcTigbTnHUhBKGJG9
	tlkI49D7JSUTPYIwCkUdppJ4FMZEFL3lv3h1dViac5rUREKOLH+00xYl+arq5zsIAjNuMm32tAX
	x65z2uLfsUwqGSEvSLvxTJdawU74iH88=
X-Gm-Gg: AZFdTZdnvBHhIIXqbSOMqqe233WB/U+ly8unsJvH/WUYbzxT2AsVMFmzJc4OPsW1PoS
	/z2wDWX7FAWZ1ASIvIKvmEaRvital5FkvECovCT/RsSRIzZkZloTjDsfif+EQdjPJcAPE/vzaiV
	3su7yO1nVzUxJN5C3kOkD/tMBK0nV+eiqUHLHeZb9fGfk+dfsWYC8ma5Xw942GgMwpqR1pqlFgk
	HQKWqFhLQHdXRuU3NJGPO5LPG5/O/dwMLODUIA6jgwixi9swL7I30x0zMYZwn9y6Jde6HcFiNy4
	b0dGN61TAKx4kkCt6Rvb5Jffea8Pbdphh7R5GwRTEkdtAJ1V4jGROTCyD9wHF+ETPH54pwgU0xn
	hLkofQz/1rQSKo0EyRKF8gvCn5mYEkLtJrZlGYjD1tNfiWd3CQbc2roVaHa3vuO2gWzfzFoD6FA
	lQMxYUvB+4rligX/8FXWtfcJghdYwZ0yWplpNhq700ERpl9u4EsE6ce1ZkxucEAtkBvtm8
X-Received: by 2002:a05:690e:d55:b0:680:95b2:887a with SMTP id
 956f58d0204a3-681d9ed4720mr462404d50.53.1797687429896; Sat, 19 Dec 2026
 05:37:09 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179757393008.187073.10858116710642468145@outlook.com>
 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com>
 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
In-Reply-To: <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Sat, 19 Dec 2026 19:06:58 +0530
X-Gm-Features: Aa3M54r_xFvbB2u_v2PtCZMzJbLTr8x5-MSoJTIDmLE29ErVsbojhwpeNX874jY
Message-ID: <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
To: Rong Zhang <i@rong.moe>
Cc: Jia Ston <ston.jia@outlook.com>, 
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Aditya Dash <mradityadash@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
	"linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Rong,

On Sat, 2026-12-19 at 05:38 +0800, Rong Zhang wrote:
> Hmm, IIUC this implies that such devices do not provide per-fan control.
>
> In this case we should only expose pwm1_auto_point* and use it to control
> all fans, like Vladyslav's fan full speed patch does.
>
> We can calculate the mean of all fans' RPMs per-level and expose it to
> pwm1_auto_pointX_pwm.

OK, Sounds good. In the 35 ACPI dumps I collected, Fan_Get_Table never uses
the fan or sensor ID, so I'll always send zeros for both: {0, 0}

I still have some questions, and I think it is better to ask you:

1. The fans don't share one RPM range. e.g., On SMCN19WW, the
   custom ladder of the 3rd fan goes up to 6500 RPM and that of fan 1
   to 5200. Should the mean RPM of a level map onto the mean of the
   fans minimum and maximum, or onto pwm1's own range?
   In the two-fan tables I have, the ranges are equal,
   so both yield the same values there.

2. Which fans should be counted in the mean? I'd leave out a fan that has no
   pwmX because its limits are missing or bogus. Also, there are some
ladders that
   are not sorted. On NXCN19WW, the custom ladder of fan 3 is 0, 3000,
   2500, 2900, 0, 3600, 3800, 4100, 5200, 9000, so the speed drops at
   levels 3 and 5. Should such a fan be left out, or should the whole
   curve be hidden? If fan 1 has no pwm1, the curve stays hidden in any
   case.

3. In extreme mode, many firmware families return a fixed 1..10 table
   from Fan_Get_Table instead of the stored one. So that this isn't shown
   as the curve, I'd return -ENODATA from the auto points unless the
   current thermal mode is custom. lenovo-wmi-other already gets the
   thermal mode from lenovo-wmi-gamezone for its firmware attributes. Is
   that OK?

Thanks,
Punnay
