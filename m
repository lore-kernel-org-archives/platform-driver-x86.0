Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797827228;
	b=LlEkeZoNuIxmD0TXkWB5Z/McQWCfdxFICC9dfyQfI6qwnChWwp0RXhklcq8drK3movrn
	 Xz5XyN2fCo7O4qoCKx1AsS4ATmW4xqYDIClv5YDyTiBqpqyvhvk1VN1/D9TxDQobKZOVJ
	 xju8mpNjphCA5LzHJo5h4A+lvCxm1+1kXIJfYiBBSs/J1gFph+g2+7o6qsYqQpVCybg9l
	 EyO8UkZq2kjRokViEzQfikfCnorSXnKQF9BGs5MSHfG1s4Uctwkglle8EI6Ln1ZorCBnm
	 ZzisM5h22E7KVWLEB8oiwdsDaJ7uPfm74mRBQl5QfGttvIMgB5+oVstc4rHXmwMtaVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YaFptceP8Uqqn90/itL7fNY+9pnpyxUVOtkzLotCqn4=;
	b=mF5JQlFp3dx+KJquX1sm5JG6V43vyqUQNC2K7mFO0WQRhY/0tvlgB3l4MDrUKocx8Ohh
	 iZGCEbXlAnNsLZND1XEs7bJsjcPLr2IPUzTYT5du63vsFKybQ2vTllBvI0hhWzrHF5WxF
	 dzZRO3lK1PYQIRz9dlzXMTsKMu2PPkaAEQHP0MX4DfCLWtjjbKwJgS5FEHXdKiHr1I0l9
	 mRusWiQHi92/JVabTGXmlhf0L+Hec0O1zNpJ7yADNcCZjIcUspqUu1wHhm7X35T+HPktd
	 oss1diaiBTduqtsv+ILXJLiv9EVcQpm/E76H20qAs1q60THB8SUW3BRRhp6AsPeT8HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBg4c8qM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3B3606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 04:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBg4c8qM
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f6f6b224so6176637b3.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 20:27:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797827226; cv=none;
        d=google.com; s=arc-20260327;
        b=FsvrLqksy+GIJfE7G3KU6nTQ3ynV+r3FNiTshmupu2rwd8lo3dATeZSvkT94Nwyeyc
         eckLbpaC2oxlJR+B4ewqAF4fGS+0fu3X5TrEH0XBcPcrakBcnH2BML46YDni9w8MRf5s
         EntqZ1X1j9hEIrq9xHctMHQraB6HHQ+c0r0/KT2CCDbXYl4y5cZOawaGY2NRpcuQyJFe
         nEXrV1xBDyrUKh0h2bm1dHZ8flsQAUHa+O7vCPfYmcszMEOcelmutuxY5dyBxVI37yK9
         rGwuVB2N2Pmps5qysmK+kguKEGIQz0kNUn4oy4PRxPV23G3V0P6Gb3NYts42VrVT/CXB
         O6Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YaFptceP8Uqqn90/itL7fNY+9pnpyxUVOtkzLotCqn4=;
        fh=LHf4Y2bEmYjOB9QePMXbMTpgRBDNSB4uvtAGLkBlfD4=;
        b=YTtakc3cpCQTPOSrnbuE2VvJaiCVVNxzpOGnNlgODBUsGE3kBrDWVNV9iD+rxosrD9
         mpUFXiPx2JTTMb3rJqMOSQJmHLxdLiXxnpP8An3akYrp0z3hwFnU2MiA1ib45NaN+/Pm
         tE7+xkda0VfqpUuBlF/ggMVcTM7SyUdh8F2ymdoBgI9sVgj4LB6t07ps8OgnUP4fWStw
         FRrYlGuzw98R5WF/lR08ZELBpgvgp2NCFO73cASO42+eu6o21ILP9PDj34R9kPayCCUy
         x56leRfJcpVsIbZHIy6H6doWXfN5GUK7+9wNiKcvGtHcd+1LNsEoRsYARXSXvjIH19dC
         d/zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797827226; x=1798432026; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YaFptceP8Uqqn90/itL7fNY+9pnpyxUVOtkzLotCqn4=;
        b=kBg4c8qMJM6y1nCx9MOGL6jqMSkZ056hwWjavBX94iNU02ckjkl00EFtT1yyzQL4xl
         scQ44t1f3eUH9RFMD1qxoQdYDa+06LWUd8Kd4e2KrzYl+ETFdBhO+HZ9Ow6kjZWUKLV7
         oQG6hyU1m6TtWjodArhYJB+usr4+LBFBl45DVMZyX8hJWSqW0yulv+SEgW4sl9Aet3y3
         D39lusMc6Ev79rlcchBTyTzW4UDZ6R6k8CscH41fJtMCbQrF1JniUOLZfJUKCnEPnlS/
         /i98HPqrZdj4/BtLJj2ORKxQMxsjpE8RuD8aXCxxQcOuAGkCnbmWkexWtZE83TZ+iK/Q
         Vt0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797827226; x=1798432026;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YaFptceP8Uqqn90/itL7fNY+9pnpyxUVOtkzLotCqn4=;
        b=IQv5t84ZLpTyMB4fDCw+0QsNNd9VgHOYVZNSsac2T0bcZy0VZ1kWMJnS6dJZ3h5EPR
         9FAobQK6hiV+9Qx+J2t+tifvOUfCHnkMhQL0qVye+7WFd6mOXPVPAGrHeUPN6QsnFqrA
         PR3pTgBMYV59TBYrNP0+Sj2dR+N8hELdQ7mZd4fXJUFnYRhDGlLavpLBRV9nVwiOcPwZ
         OqjG1xv4cZEH9alHnI74ZJKSkZlBdJ1258+RJzGhX1Bv3KLEYt55L7DSxgNUafk9FiR9
         mc6/mYJmCQusWGbenzidpMK3MBUMU+lxneF5qY0XjzUrrUVV/ZH2t57qfO8EIiY4Ckgn
         NTMw==
X-Gm-Message-State: AB4q+uG53pSama3X4Li8eCX5dS5RZC5gNkThZNC6xxqUxwWoWild288g
	r1GjLhnmZdAzncpD6xCxd3ZP+Kb5rboOv/AHqrGWq7gsfLvjTnZBP+gGtefD6IeJW7PnxUY3RIL
	bm9kC57PW2orrSSKtqXZe6/3jxLcsC/PHOA==
X-Gm-Gg: AZFdTZd+XbtoG4orCI3A+hbfOZmeHdZ3Rv1gZalae5Ji7md7w497zv77R6ckaBqD/P1
	MdgyslCAMZZfod07yWpnB2m59o3aksv7nZEAkh0/wfJYGxoNbOEa0AVqm8WRBJoDxplwsAHFCYe
	EHbxahxc6ANnp3imwoOvo1fTF11c6h6GcjeN1oCp/a6Ryu1QkeBUL/v5WAXJE/dpwpEfQtGpklu
	tRR6bHEEfHrFJG7HQo3OEEYJf93cHL322SBSTZyemaWZMiTQATshKH3z6gOM9eOd803DJU0KnDZ
	Wji446w+XfTphICCQAG4eUnPBnFzP8BBzL2xkVTKOykUj/YYhuyb678WpXD+e6k7bgCl0h8K8Jv
	gHZ8GYaLL6qp5v2fTy403GPrUoTVWAfQqHGFWpopQJeH9R5NnvA7i9+0d5LfzNbIEk19RXbzgSI
	cbKdGzeNnreQvdKdy7bMrm8tdXJhH2W/SDpsgMJw523txf8ENcs61vVGl54kPrtAO5I1qaVGOfJ
	05D+bfYS7WBllrR+y/GK1gS4w==
X-Received: by 2002:a05:690c:c604:b0:8b5:f6a2:3b9a with SMTP id
 00721157ae682-8b8e32115fbmr10074117b3.15.1797827226395; Sun, 20 Dec 2026
 20:27:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 23:27:06 -0500
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Kyle Jones <kyle.jones4949@gmail.com>
Date: Sun, 20 Dec 2026 23:27:06 -0500
X-Gm-Features: Aa3M54qFY0kZxVFvolpSjVbbkus-doby6f97EsGOFZ3HBDb_gS2-OVVb_7jdbJw
Message-ID: <CAMH0RYhF0j3du0PfhA_1dE8Nm+T7q1WdJ8EdTKWn=d8yQ50=dg@mail.gmail.com>
Subject: [BUG] platform/x86: asus-wmi: FA617NS BIOS 419 hides working TUF RGB
 power control
To: platform-driver-x86@vger.kernel.org
Cc: corentin.chary@gmail.com, luke@ljones.dev, denis.benato@linux.dev, 
	yaseen@ghoul.dev
Content-Type: text/plain; charset="UTF-8"

On an ASUS TUF Gaming A16 FA617NS, the built-in keyboard stayed dark
even in setup, while typing worked. Linux exposed kbd_rgb_mode but
no kbd_rgb_state. A single DEVS write to the unadvertised device
restored light immediately. Is this a candidate for the same approach
discussed for FA401 [1], or is there a preferred capability check?

Tested on one machine
  DMI vendor ASUSTeK COMPUTER INC., board FA617NS, BIOS FA617NS.419
  Fedora 45 KDE, 7.3.8-300.fc45.x86_64, asusctl 6.3.8, Secure Boot on

The original trigger is unknown. I cannot reproduce the transition to
dark on demand. The missing interface remains observable after recovery:

  ls /sys/class/leds/asus::kbd_backlight/
  # brightness, max_brightness and kbd_rgb_mode present
  # kbd_rgb_state absent

Before recovery, brightness changed in sysfs from 0 to 3. Selecting
solid white and an EC reset did not restore light. asusd logged:
  Asus Platform error: kbd_rgb_state No such file or directory (os error 2)

In the decompiled DSDT, WMNB's DSTS branch returns 0xfffffffe for
0x00100057 and 0x00010000 for 0x0010005a. The DEVS branch for
0x00100057 instead calls TU57(IIA0, IIA1). TU57 writes MC58 and MC5C,
sets MC7D to 5 and MC7C to 1, then returns One unconditionally.
These are static observations, not a live WMI trace.

A signed, out-of-tree test module gated on vendor, board and BIOS used
asus_wmi_set_devstate(0x00100057, 0x000c00bd, &reply) once, following
G-Helper's awake mask without the save flag [2]. The kernel logged:
  fa617_awake: status=0 reply=0x1

I saw the keyboard light immediately and verified brightness adjustment.
It stayed lit across one warm reboot. The module was absent afterward.
No boot hook was installed. Cold power-on remains untested.

One complication for a potential fix: kbd_rgb_state_store() [3] uses
BIT(3) for awake, yielding 0x000800bd for awake alone without save.
I only tested 0x000c00bd. I don't know whether bit 2 in that flags
byte matters. Would you want a comparison before considering a
board-specific exception? I can provide selected ASL and test source.

[1] https://lore-kernel.gnuweeb.org/platform-driver-x86/3e0e1a74-b6bf-426c-9248-4debddb15e70@linux.dev/T/
[2] https://github.com/seerge/g-helper/blob/main/app/AsusACPI.cs
[3] https://github.com/torvalds/linux/blob/master/drivers/platform/x86/asus-wmi.c
