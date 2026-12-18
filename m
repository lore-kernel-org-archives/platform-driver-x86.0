Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608917;
	b=QMx2+tQIVpYfD1LIQiEA35VntgUCEsInhaumc4YQH69OFIHjMw4RIDaHFBVWh4Q64yXK
	 4o5fkGWyhCnkudZoxrEzY6TX57jOjUNiTOV/1DUJKp+0s/2S7ycUmdq5jR6mF4F7yYFP0
	 RnrYbR+e9UIaXwYAYwa1af0zFIz27YkPtCDzyG0wG7VItv98XFWgvnKsDbVL8VnrJ+L0g
	 saPDB9bdhM+VWK0eOy7/X9bB/0cDR/LdsUUg9Dhknmik3Z5TBmKt7mxqlpCHFWKIqYbEY
	 d5mLn9L2rB8at5OAxKvZh+9EQi9IIzn14pvaULWcpanND99vWoEHKhEMMiXrhTpFGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e7+TOa1v6bCRgL4pG6wS7OR8OPw2qq+JI9zRwGG8RI8=;
	b=0LUDwow7qWkwsdO23e6fzXEvXGg3wGDilThaeR8F7m5goGaU7YNo8Jml188yl5GCxPjG
	 1wCBSYQHUtdPBnfPweRqYMNuiNS7fpe6PK9RIB7Aufw3mQgYoR3mEX1BdiWpyN0ux3LhX
	 QhHf8jxegvAt2BN6N1RV7gqf+Y7AK2WKdJxycfihxIWWo2pGTCtk4wYgDWa7wq06B2ECO
	 9txBkfWUtJeZ3vQknjKYpFWU9PjEojoC5k1umnLLgfO66pMlWqhBovSRU7ylcd42whSL+
	 W+b05K0lwtqYYI11ibSMjn2grJ+hA9mnE+yRZtfqCCWNLntNOliYSPYoLEhZ4Mqjj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QF9vIpHN;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9436F60A3831
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9436F60A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QF9vIpHN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so364217466b.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 07:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608915; x=1798213715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e7+TOa1v6bCRgL4pG6wS7OR8OPw2qq+JI9zRwGG8RI8=;
        b=QF9vIpHNZ5g9lKX0OTdwPinexLPROXF+4jj2eQWC7dp1Gv15C/T09AWIAyRo1iuec/
         9BvUPwfjixn//AW/CQ2HR5m2mu/v02DJQXI26dffMrUliKxPTFR4S7r5TGr5JfIJDRKW
         EnncyDFLl9imqF9WdeTrzwjM0C4fFQTjdWMuRGOtjYvrQoPoiIGDGfuqL9xcZLV3k8q5
         tN5h8uEHkMu75/gcgSo7WyPx6RttVRmH9/3H1aeTxkR2uyyBIObBNbA/jrGz7zNz98rF
         KsnuMah0rwW4fQWlDJrNH4PHmp8iMwuZYpz6Xkm8Ceu9w5zL3aVhCpbq0V+Cx7ZN8ety
         Z7nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608915; x=1798213715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7+TOa1v6bCRgL4pG6wS7OR8OPw2qq+JI9zRwGG8RI8=;
        b=2SUfCTTet2EEL64THD8esiBEyg0gjpA1VPQ4R4ZllVPGibB6PHlZepf0AqloOY6U7w
         GPLekXSCndLB1LD+6kxEwp//h/5VyPbb/cYaFFvfcirNnPUfapNBbgFfg9Kjyuk2XBAz
         vlOR2UN8QujKAo0AkDD32wToyqENGF6KfRBytN4vNdJKOurUHlAEjNy8FwH57G/9DdPW
         xC24nCcK1YcF7cnw5rF9CbUi4KfDjM/EKayKNmkE8hdNnJzQsoo0vv2TJYJq0InD46UJ
         G11bV5b11rbQgs2mlqBvouyD5iuCrn4vHNyMHnyDef/p8JaP5FYzTbx7JzDYzkOweUsa
         XKxA==
X-Forwarded-Encrypted: i=1; AL+hErF3JfCeiCciLtL2mHucelzcMZOhcTvviiw7jzVphsN8lTAlArwXjKKyyfHfcS4I1uB250BDMjDc7EWCT5VC/sUo0aNU@vger.kernel.org
X-Gm-Message-State: AB4q+uEqrDy+sA/zABE18y+VOAcYGWDgujxxiglWwUfVNVsyEbNOtBLX
	krD/ldIB+dKSAglGPuaovA6yhStCObZjEdSg5AencRuczXoPgWGoOnM1
X-Gm-Gg: AZFdTZc70QQ4ISsKYtJCEyFH4949s8XouZpIA89zSoK3ZlKywZUeQsTd45YYxKOlZwG
	M0OmIMTgvlmsFkWavLHP9l+IoGNfyKgm24HoBmMLr70sCTOJEeplF6QZtoFNkdlFGEWS5G+n2k/
	kWS5SfFiSJeqTztyCQMjS0wZOyJsW/dm7L7Iwgww1Jvmi3MdoEegxeneurV9EXN7y1rUveTfAWB
	vmzRa25H4UeFtPgeQEdcLc9CbXbYHTmi20VjSExdHXZcDPxsONEernwDnu2fkA82NTQYeIHlkR3
	ngjlp2aRVywVX4xnG4IN5n+NNnS3Yk2WeWHtpgNmCSp712MFkHhOLu5jpp8RXfgG/Sli93Rjb5u
	HxJXRHjbtBtVwvEvIAh+FDVxdOVBsDM6VU0MdWV8u1nc75te2s9/GjSCsFkF7YwwCOqkEpvPEzq
	bYTdv/mDCkzGqQtkKMWwwC1RSXdOYQsbRtoqUm8VQDEIbHAyc2JJPbx360MiNucrxK12N/9vMNZ
	z9Z3RWrMFMYdU9n3duqW+HskIHj9xft1dGdzn4ezU48mqyvNHsUClhm3WkEi2eDgDBL2b16dWRT
	y3NgKa6ZtGkMPu9g9xw8u/Y+L+8O8IhuslQL7ww7kUOvm/UkYgM8Kw0FUYq+1YJS3CkEUF1OA9q
	vwA==
X-Received: by 2002:a17:907:8dcd:b0:c56:42e0:c2db with SMTP id a640c23a62f3a-c56bfcb807cmr207440866b.44.1797608914723;
        Fri, 18 Dec 2026 07:48:34 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm271564766b.26.2026.12.18.07.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:48:34 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Aime?= <frederic.aime@gmail.com>,
	David Dietrich <d.dietrich@vortex2d.net>,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan via pwm1_enable
Date: Fri, 18 Dec 2026 16:48:20 +0100
Message-ID: <20261218154822.1756868-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAPb8o-Dcx2H8MYaUCytom6d4VCDMbmkX1YXaGKnfFD6zK4AjBQ@mail.gmail.com>
References: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com> <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev> <CAPb8o-Dcx2H8MYaUCytom6d4VCDMbmkX1YXaGKnfFD6zK4AjBQ@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jaroslav, Yaseen,

I have a data point from a different model that may help.

On Mon, 14 Dec 2026 12:06:10 +0000, Jaroslav Hejtmanek wrote:
> I did notice GQFS() returns different upper bits in a couple of dumps:
>   K6602VV (3 modes):       0x00030000 | (QFAN & 0x0F)
>   H7606WP (has Case 0x03): 0x0A070000 | mode
>   M1807HA (4 modes):       0x2A070000 | (CMMV & 0x0F)
>
> Both 4-mode models have bit 18 (0x00040000) and bits 25/27 set, though I
> haven't checked enough models to know if that's actually a capability
> flag or just firmware noise.

They are capability flags. ASUS's Windows service (AsusOptimization.exe,
installed with MyASUS) reads DSTS(0x00110019) and decides from it
which fan modes to offer:

  bit 16         Whisper (mode 1)
  bit 17         Performance (mode 2)
  bits 18 and 27 Full speed (mode 3), offered only if both are set
  bit 28         the low 16 bits hold the current mode

Other bits (20, 21, 24, 25, 29) gate features I haven't traced yet. This
fits all three of your dumps: K6602VV has only bits 16 and 17, and both
4-mode models have bits 18 and 27.

Bits 16 to 18 are also the generic presence, user and BIOS bits that
asus-wmi checks (ASUS_WMI_DSTS_PRESENCE_BIT and the next two), but for
this device the service reads them as mode flags. That fits Frédéric's
ProArt H7604JV (0x02060002) and David's UX582LR (0x00060000): the
device works on both, yet bit 16 is clear, which is why asus-wmi does
not detect it there today [1].

I found this while reverse engineering the firmware of an ASUS Zenbook
S 14 (UX5406SA, Lunar Lake). It uses the same device, so this is not
limited to Vivobooks. DSTS(0x00110019) reads 0x2a070000 here in
balanced mode (the DSDT returns 0x2A070000 | FANF), the same as your
M1807HA, and its BIOS does implement mode 3:

- Setting a mode goes through the ACPI method FANL. It passes the mode
  to Intel's thermal framework (DTT, via ODV0), saves it (in FANF), and
  then hands over to BIOS code that runs in System Management Mode
  (software SMI 0xA3). That code gives the EC one fan profile per mode,
  for modes 0 to 3. In the mode 3 profile the two fans go up to
  9000/9500 RPM, against 8000/8500 RPM in Performance.

- If the mode is 4 or higher, the SMM code rejects it and the fans stay
  as they were. But FANL has already saved the value, and the WMI call
  reports success anyway, so DSTS reads back 4 although nothing
  changed. Yaseen's concern applies here too: reading the mode back
  does not prove it exists. Only the capability bits do.

- On this machine DSTS reports the current mode as the same number
  that was written with DEVS, so it uses the Vivobook numbering (1 =
  Whisper, 2 = Performance). Your M1807HA reports it in the ROG
  numbering (1 = Performance, 2 = Whisper) instead. So the number read
  back means different things on different models, one more reason not
  to rely on it.

> So yeah, mode 3 does raise all four limits up to performance levels even
> from quiet. I agree pwm1_enable=0 is probably not the right place for it
> if it's changing power limits behind platform_profile's back.

It is the same on the Intel side, just by a different path. The EC
does not set the CPU limits here. The BIOS's DTT policy picks them from
ODV0, and on Linux thermald applies them. Mode 3 has its own entry in
that policy: PL1 28-33 W against 24-28 W for Performance, PL2 37 W for
both. So mode 3 is a power mode here as well, but also a fan setting.

> Would something like
> platform_profile (maybe max-power, though I'm not sure it fits the
> battery-draw wording in the docs), a separate attribute in asus-armoury,
> or just dropping mode 3 until cross-model detection is clearer make more
> sense to you?

Detection looks possible: offer mode 3 only when DSTS(0x00110019)
has bits 18 and 27 set, as the ASUS service does. Because the mode
changes both the fans and the power limits, max-power in
platform_profile seems a better fit to me than pwm1_enable. For
comparison, the Lenovo full-speed patch posted on Dec 18 [2] does use
pwm1_enable, but there the firmware switch only drives the fans. Either
way, that is for you and the maintainers to judge. I can test a patch
on the UX5406SA.

[1] https://lore.kernel.org/platform-driver-x86/20261123-proart-thermal-policy-v1-1-396374f9e1d8@gmail.com/
[2] https://lore.kernel.org/platform-driver-x86/20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com/

The BIOS SMM modules and the ASUS service were decompiled with Ghidra.
An AI coding assistant (Claude Code, Claude Opus 5.5) helped me with
the reverse engineering and with writing this summary.

Thanks,
Łukasz
