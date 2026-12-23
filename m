Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024731;
	b=C/G80Lp25dXE7c2NHGiZ2djxAwdnC+25Kh97V3w48tppklOZHPQb+bA3lsi9DcBGu5Zk
	 qdXTfFI1axW+gtXuP/1k0150dGeextJKlvcgjATb/tcLKNGTy+UGOZ9BjfOzKZgCjD0pU
	 YpaOFx+Lnwola6os/pt0TtBtZ/LfH3EGsFtRcJ9OWtO0WvvU+Pd/5fMD7DWnAaOa2SyoQ
	 podq13nOY7oJMpqikT2PWPydpu3oxOCXeRDoMwx90zGAkVXziLh6dB6ldgf6bhLU1cMq2
	 W4o4mgdWGzIYb06Q+6CriATZPICOvFf80y2bLw0fjlpncWzHGkJJAneTlfF4k6rc8dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kJxvmi8v4/nxGOJRNBHOpExVpnPoPhlVwnnCpgC+P7w=;
	b=IiwW6yKg03tOTYZdS4irFjWBROyIOOdeusIh9YYvtf48Rn5VIGDIF9EZzYUjr89z0Ttg
	 uOBaAChb11Q+786A/H8Fjqjt7JnEpkheKA3trnKPJ+hX1hSxFurNUEpNNKft+Q46kSmXE
	 /w6T0V+IxSCXCaNYAz1hA800QgU+C1QOArOmTtO4NBOlz3WpRfny6KXxAbeQk4XQZigET
	 wREvGKvFeLfsFx8l1XF5kFMsRJpyGkH41F2FHAB0JdEpC8Df4m4E5BZFFsTBBldbW1kcM
	 mJmznLROdM4wq2jOCauT4zz2grH/q3FdWSN5M8tUSswoj7eAJ/HLRaksGL/rwaNbXDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfb9WqGL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55759606A333
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 11:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55759606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cfb9WqGL
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d4cc6a9bso648628d50.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 03:18:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798024730; cv=none;
        d=google.com; s=arc-20260327;
        b=Y5tnOKtjN6h/Kb15ZkWTq5xt4NHz7ZomeY6ktuIVMBSuE66NZnwQxpFNZsFBveajHV
         R92KWLIidAynysalz71C7gmugCEepkPtJaQSdghUiWUwggaAG9TRBLND/KvcY3F1yYto
         9nmD5hWnqdHgPgc1bkVuvskAk7BgKMxzPVUgcKx95dYVx4Jln3erPZej9hQ5SWvckWas
         ufKaZgMrz4i49CHZWecocPypcFc9mPJhPHtRbA+jMlwfHrh1Jixxn1ziHqqH2b9EM88a
         jO6RCTSXeIzokBpt0cREwh9Gqj4kcqngDuSuQcK/oPg+kKnWRe14nWVtLpYh4BStwiJa
         GbLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kJxvmi8v4/nxGOJRNBHOpExVpnPoPhlVwnnCpgC+P7w=;
        fh=4Av2nfk3m+GOOd6e76cZeFB2o835nI4LuA7iA/RV/14=;
        b=EDxc4LsFWOBQXQmRTZrE2ZQElpmhWqUjwKGIUC96Bwyfvn5nbzGP5SH1dgc8yOKW5r
         XXcbrHC081ehYwJna6R5Z4gOYs5dHfOASgjAbjze8UTh4iWOC863x+TpzJ+S3FAXI9Wn
         U/aeB5ZJFGtBzWLuQEOQSHxoe9quPeasamuYpG3kSw79fBYIGPBoBl/mfN2IDqUfa0XX
         QBjNtfpyWVV22pWR1382AEX9oqLi2DBUEUP4IV6lg8AIB+YAWt96NEsJvEKHjnrL/VP8
         p53ylh4l9G0GmnMUsB9AFNKHpQyxlr1BxzFAr4gCeNv2Xidhj371niXubrjz+ZxHD9q2
         bOGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024730; x=1798629530; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJxvmi8v4/nxGOJRNBHOpExVpnPoPhlVwnnCpgC+P7w=;
        b=Cfb9WqGLkDVHvWCgPPVXmGkClC2BrY0K+S0jGlNEMKCbBBuGDUqBc6OGqd5Fi9IzY8
         9L/DC0H0c+e4/CMjiNskOhRcuBMyv1GOR+eYRz7/ly6uUxCu0G5U8lm8SPyulkO+o4zm
         ax1Jt42dBmbs0PwL8BJdgKKy/fPAOvDHvPTsxeYbfKykP+RuwWSDHKVIicBlSSQZ7TrL
         wJ7ZSte28OHToipjGPpQHke3mb6TfC3oKJfMUNHiT2pUCnDUcK2qV0VYuruequmqfTfv
         j3hoYcfL6TFf67PSN6AWaKTw9Yl04iuiZNxWtwpb7UQ6qg3uayITYgMvPP7CRGM1yr6O
         kvXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024730; x=1798629530;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kJxvmi8v4/nxGOJRNBHOpExVpnPoPhlVwnnCpgC+P7w=;
        b=w/KJlFEdwnifIkXSpDyRRioRG2oOImOT8i+YvX0pmiprz/CIzfSGSc/LlT011AixuT
         +aiiGJD04+RlOvnx+Bl5mi2DTmcTDCBrMpyc7EztXPMzFsbB6q9RvnCaMBzW0qpp1m+M
         mpkSJ55/A9pPm3PIOvpEXgodfcMOuCOEotA0kx2rH1s4uFuzTyPkmmMgV3UJTwMUv7Bf
         FA4v3MYZXHlayAdvf+LOyOmdgbozJk/QV7tVNuYH03bBjnVQx+MzQr7zjwesfdDjw71W
         0ZWb/0bpk0h2JjNj0fkQF8GB2cZ0293jZlFZGFmQTKCC2jjrE7ZaquYd0ifyLpr4lJm6
         hpPQ==
X-Forwarded-Encrypted: i=1; AL+hErHxJ9rwQUXg03hOZFGVOlpkz/LoDEwKYuyWt0S7Lo2/igb4yieWqVDP1zbHNBo48xPLByock649W2nTqRBClAmAzCNB@vger.kernel.org
X-Gm-Message-State: AB4q+uFr1r9gQCHYFXZ3gKhcHlFb0NBlKeS7nVzq3N9juufFXneHPj9O
	sns/Rdy+Ho+NuZKxYGqhZoWWX7QBi9y6SyUQsuppJMyny88YuZ0GNgmLDpGWH/+aphbLASHbbhj
	jTo38oLpoDqvCbxPfRy+l7jod3fzGOFo=
X-Gm-Gg: AZFdTZf+GxvwmEeFhS2BEAZm+gwSfpWCjE/oMuEFkQ3OHku7gUcGGpcNa4nujpbFUAb
	EkNaCLro5D3rCGRbJDZ8/4H4wCWgW7Uuf5qrfRlMVhz8EVvY1vNLvZ92HQeGev5qf7uH9dyFpsv
	/OpuIms6r1wo5gIbkvGHEWbeKPG9V/2YSzqtNP0qcg0JJRE8hDH17KMEybSYE7zCmm3c1BKnq/M
	QtLW55TtbqEINcWyzSIA3K92SP9EUGH/YfRZjl4BAQwZm+49GvNYxdiv/cSk3has4pdT5l7V2Xy
	/yNUB+T8wCl2P5Ig//X4yqicLH1sJdU6mjk2cvTTsTI82B6foayGf2D+EGz7oXDakLrbieBco3M
	hXFHi6+Gxdg5DpFIxv3YQS0miIjUYR58c/4t7Oip2rwOl+ulPxmjzP4E1TK7mmagrg0fuErqvwa
	PtkrsK4EalRRMZ/2IYWHg1o36ej6umxBhwE3GtB1+aXKyzSqKp77kd/W2LCgt43JTmDjC8oaCr
X-Received: by 2002:a05:690e:4787:20b0:67d:e75f:1219 with SMTP id
 956f58d0204a3-6820eb7d3efmr1287936d50.87.1798024730366; Wed, 23 Dec 2026
 03:18:50 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
Date: Wed, 23 Dec 2026 12:18:39 +0100
X-Gm-Features: Aa3M54pJjf2TcCmbW2BazA-1b7s5YAcepxj3dmueboqJqDVkxdz2LMjTUScCtXc
Message-ID: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
Subject: Re: [ibm-acpi-devel] PrivacyGuard doesn't work even by sending ACPI
 commands directly
To: ibm-acpi-devel@lists.sourceforge.net
Cc: mpearson-lenovo@squebb.ca, nitjoshi@gmail.com, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark, Nitin, all,

I have the same problem as Pellaeon on a second model of the same firmware
family, and some new information that I think narrows it down to the BIOS.

Machine: ThinkPad T14s Gen 2a, 20XGS08D00, BIOS R1NET68W (1.38), EC R1NHT68W
Panel:   LEB14203N-WJ (14" FHD touch, PrivacyGuard)
OS:      Ubuntu 24.04.5, kernels 6.8.0-147 / -151 / -155, amdgpu

Symptoms (same as the original report):
- PrivacyGuard is physically ON under Linux and cannot be turned off.
- Fn+D does nothing. /proc/acpi/ibm/lcdshadow shows "status: 0", and
  /sys/class/drm/privacy_screen-thinkpad_acpi/{hw_state,sw_state} are both
  "Disabled", while the panel is in privacy mode.
- Writing 1 and then 0 to lcdshadow changes the reported state but not
the panel.

New finding: the firmware switches PrivacyGuard ON at the handoff to the OS.
- In UEFI setup and in Windows the filter is OFF, and Fn+D toggles it correctly.
- Booting Linux, it turns ON right after GRUB, while the kernel's one-line
  "EFI stub: ..." message is on screen, before the Lenovo logo reappears.
- This still happens with modprobe.blacklist=thinkpad_acpi, and also with
  nomodeset. So neither thinkpad_acpi nor amdgpu is involved: the firmware
  appears to enable PrivacyGuard around ExitBootServices, and after that the
  HKEY SSSS method has no effect on the panel.

So there seem to be two firmware problems on the R1N family (T14s Gen 2a,
X13 Gen 2a):
1. the PrivacyGuard state is forced ON when a non-Windows OS takes over;
2. SSSS updates the state that GSSS reports, but does not drive the panel.

BIOS 1.39 (R1NET69W, released 2026-11-20) lists only an Absolute-related fix
in its changelog, so I do not expect it to change this. I can retest on it if
that is useful.

Practical impact: with the filter stuck on, the panel is only readable at full
backlight, which costs a lot of battery life. For me this is the one thing
that makes the machine hard to use under Linux.

Nitin, you reproduced this in June 2025. Is there a Lenovo-internal ticket for
it, and is a BIOS fix planned for R1NET? I am happy to help: I can send an
acpidump, run a test BIOS, or try debug patches for thinkpad_acpi.

Related report: https://bugs.launchpad.net/bugs/2044377

Thanks,
Matteo Bulloni
