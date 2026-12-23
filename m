Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798030006;
	b=lXnFzafWOwIshlIAnEMeufqp0NXPyVpIzL9mXENblSDenIcN0c9hzGVJLW5cnfISHfUV
	 /BZ3LN4bd7XFSj53nHEVD55/0Qrq7zZfgsbgrVX38lJtHwRI1JQk2KIDjdE+xC4R3E5db
	 BeYfqpMcKQWfUfH0WYhVhZRb4hpLHS6QOR8ifWr3X19a3KyJ3arREG3WZQ8QPpQE6e+T3
	 v0jTxkN1478CeajSFntDPzVcF45j6lB1tlQbLoggCRqgYEcxm0tFcCf7L5bbt3vsWyKiB
	 ySQqSVqR4b3fT0TiaVjuMkrJBjGgrQu1Nxryy2v8C7TZySCZN8Hc3ctr1IIUeNpBOMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NvMJzHFJaAV3cbuUEW0ThzgJE0b0YN9t9yiT+v+/H08=;
	b=hz/Ninfu7cWOZnKGmbfX25qPTKYM8Xu1sM2R5N4gcz6eEMuyH1xE4NJEYD7dMGtQ3kfs
	 K977NKovgtBV6sNL61FpRhpPGovop9Fl/SDDM5eJBy2PbffUwv6cgbJ4B8yN7cSMu5+y+
	 1WicA0wBNReN+thGOf9gK8xvh4G8QTODa4W9+Sz3wGtfEKUI3jCdkX7nizt8EedGsCgwP
	 foNDm5OxyE/WG94+stndiaE8uMTENad/B/gC/0ZUiPN7ngZIT/Q/AUPt92lPuaFr8/fQx
	 T7TcZs/SCJQXEl7Ji35in92TBHaWJ2UuXytjnwTYmR36RHITGUMD2Uqq+1I2etQCirA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gB1qTUoX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C093606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 12:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C093606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gB1qTUoX
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-6808b23cbd4so650009d50.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 04:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798030004; cv=none;
        d=google.com; s=arc-20260327;
        b=Csb4vcNKhKc0oHlA3EO3Xh+TE06S458+HnJCIvXOFTwJ3N1AuQWH9Fg7Zp7i3HdjX5
         V7NyORtKrGMXMS93+ctl0r5U+5U9g/GNSJukuvaW+tNoo4SkbEkTpxyMbh9IM57L/n+/
         XDUNzJd9wBCbSvtHnVhvY1vB17lUT+s33FkWyMobQN98ZqInl0akS74rpaxLnfPTzJxV
         FnPwQqnAIGvU/RvKWP/tAADjE2A16xMbnp8hCX6/zDZAv/VomwhKr876NooAcc5F/paC
         o2QG7EFjaWCykolhDIFvCTxyLjBLebTb6eYqJQQ0zwGLu2Bebkn/OQ8P1cChdqKKuuWj
         K8/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NvMJzHFJaAV3cbuUEW0ThzgJE0b0YN9t9yiT+v+/H08=;
        fh=bZTV/VIg8oZDKQNI6NMGygRs3mqAq6JOsA881pgdHK4=;
        b=DoTRDlG8X9GIR1oK7ZauIG7hyW4JK2R3G94gOqj9OvRaQK0yo7PoCp0J4dgu3CURqB
         SKy1aZIxKS2ATNzp1faFedPQok8HrHM+dn8L/WAMjM3FQWnNhouUjrUQ40ar55ov3aPx
         tWz//aKLnM7gFHxLQBd8GeBkQw9X7U2JXTdbpSNV+JUjlHgfDoKwXzuOPzrMKHYb6vte
         C3on3lNccsyWNSKpoYl7PpDkj2RAPOONoXdOJcDAi1LVRAWLL50ubPI3WjbKpTLiyd+E
         YmEtCIrX4048JnF2QTfoEL35LEFaQATMM98vrnIiMaNVyUKBFxr22Lf7XQDet29sSzpG
         33aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030004; x=1798634804; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NvMJzHFJaAV3cbuUEW0ThzgJE0b0YN9t9yiT+v+/H08=;
        b=gB1qTUoXhbAHy00CQK1C848r/rinlZF+pRBL9A8xRbjqkfmhDdX9uWy+U40wLUpnp6
         fBJd232uZlCZCUlqYsUQWI8MqyQy/4bzy0ROKTm2kwbf2iwhqOyef5WnR8IMCsas5NLe
         BcSJnZfe9P6l56ULWA+cZhOKJuygBrY/oIzU43Nxh1Amuk8dxuHuPaR0fU8fFAPFkvDF
         nHAo8qtmfbCCGWfXDcppdPfUFNmJEWTDCpITc2BGVNeE20uzHRVUAPZio6yh6xBNQiGn
         U2wiFQBAHJcI/a1wSaP49GcIgyX16M6WJ3tF+Pae4df68VjN9EP4aLdEcNNbmA7PyIMC
         yBSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030004; x=1798634804;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NvMJzHFJaAV3cbuUEW0ThzgJE0b0YN9t9yiT+v+/H08=;
        b=0mWB0CLFL/g/mbDgNyVxnVHJvEBJ7lladGLO5h0V2eblXklyl8e4QqBeeCE9/cJlV/
         3dePzfUnHvNyTG0aODyt7HK9FLA3CczXopyf5hWoQA5p0kEHky76h9zQXsqpvw/cZvZV
         uBUY5QdxwfJbtNCIDUzt1SNTKmZ0b5owi5AMnuyLU+jTeuSQ2sB/1S1lv//e7H2+zcob
         AgsKng63p9NWII+2tuzJzR3l0JuKR0eDwWrQFSNy+G40Rwfo365hWPiHYNFOaz4cLQuw
         4DZytqkYgkGnVRCm9qMx3RqBcf5KuLaGUrYH0R+3YTr3Xb1GoR3EUN5NUHqK0Ve3Yy7Z
         QrUQ==
X-Forwarded-Encrypted: i=1; AL+hErGxdO1D2vexLCOi/jHXsZa7wpeFX5WRXK5F+HpWKmpUvta3VSdYSk8KgMMRjR+MT4OL52fG/qxlO1SunHLw76ESSnan@vger.kernel.org
X-Gm-Message-State: AB4q+uHCYTtvPKSI8sucoqfSBXPqiBAPSBQO1hf8OmdlYG2Qg1UHNjSq
	OdYWCfXCwN0K0l/rW4Ocjcx9xLmSQs9ZvAC9VKrO0iwWlPqC8uU+o+0VkJTqDwjgmKFEs7ctozg
	RP6VyhFPFe2v2ilJ2RfBk3hdpNzeF+Gg=
X-Gm-Gg: AZFdTZdrtE77ZQHvLChl6lQgRkOCDRK5sRuMzgghpJoojvlkU+ZBOHlai+VXTVnFXkn
	FeZO51hPTCXDlETlfSzMtrL8mdNsm2atNc+1HDFHuxsVFx6Zoy8ztGdD5m+fw0mYiSjgJRSIJ1s
	/xoiC6PNtcw8xno5PuVTLih4teo86mSZ7aibSIVBng6lrZYfTAnGpK4vktmKHu8exGjxrldV4wf
	HXV5m33//gNpN/gM6+3s9BcjfEzDotUKQht7ELmd4g+HJ4fnbCTU3CkFDMnIxk4NqPO4sO/wyd0
	VvbBmVL6VHGBJdYEaVK9Ud6ZDbqZeZhVelZz2spelZI8vE500tsL7ucR2fK3AtS6+ylB9AmQwef
	jDNbX8SOh692jStXag91H5nzo6reBNiinFeKMpN0F8aUIbP+Ink3vbe3ck05ALPMD4NZuiApbjj
	b4ZCWiNnEtZIetl04ngKHkRJ6VOrPAyb/vLSzvz57Ikqu/jC5SpGWyRoVi7o58YKGccw1Mt8J6q
	e5GD8EF6jRFRxxi1C2I0Q==
X-Received: by 2002:a05:690e:14c9:b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-6820eb7d9fdmr1924104d50.88.1798030004398; Wed, 23 Dec 2026
 04:46:44 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
In-Reply-To: <CAH1PsxP8ySSetep31tBoVb-njzGJpStpZ64mnc84shn3TJMZPw@mail.gmail.com>
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
Date: Wed, 23 Dec 2026 13:46:33 +0100
X-Gm-Features: Aa3M54plm4shb05yfv50teMrF9H-qZHaqtEwjy0qipZqrFUJdY6nriRdbesQhaA
Message-ID: <CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com>
Subject: Re: [ibm-acpi-devel] PrivacyGuard doesn't work even by sending ACPI
 commands directly
To: ibm-acpi-devel@lists.sourceforge.net
Cc: mpearson-lenovo@squebb.ca, nitjoshi@gmail.com, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

A correction to my mail from this morning: I found the cause, and it is
not what I wrote. The firmware does not force PrivacyGuard on at the
handoff. Linux itself disables the pin that drives it, because of a
stale _AEI entry in the BIOS.

From the ACPI tables of the T14s Gen 2a (20XG, R1NET68W):

- HKEY.SSSS switches PrivacyGuard by writing \_SB.PCI0.SMB.PLEN, which is
  bit 22 at 0xFED81500 + 0x110, i.e. the output value of FCH GPIO 68.
  GSSS only reports the NVS variable SHDW and never reads the pin, which
  is why the reported state changes while the panel does not.

- The SSDT "TP-R1N" lists the same pin in \_SB.GPIO._AEI:

    GpioInt (Edge, ActiveHigh, ExclusiveAndWake, PullNone, 0x0000,
        "\\_SB.GPIO", 0x00, ResourceConsumer, , ) { 0x0044 }

  and _EVT case 0x44 does Notify (\_SB.PCI0.GPP0, 0x00). This looks like
  a leftover from the AMD reference design.

- gpiolib-acpi therefore requests GPIO 68 as an ACPI event interrupt
  ("amd_gpio 68 ACPI:Event" in /proc/interrupts), which switches the pin
  to input. After that the PLEN write no longer reaches the panel and
  the filter stays on.

Booting with

    gpiolib_acpi.ignore_interrupt=AMDI0030:00@68

fixes it here on 6.8.0-155: the kernel logs "amd_gpio AMDI0030:00:
Ignoring interrupt on pin 68", PrivacyGuard stays off after boot, and
Fn+D toggles it.

Pellaeon, could you try the same parameter on your X13 Gen 2a?

I see two possible fixes:

- BIOS: drop pin 0x44 from _AEI on the R1N machines (Mark, Nitin).
- Kernel: a DMI quirk in the gpiolib-acpi quirk table with
  .ignore_interrupt = "AMDI0030:00@68" for the T14s Gen 2a (20XF/20XG)
  and, if Pellaeon confirms, the X13 Gen 2a (20XH/20XJ). I can send a
  patch for that if you agree it is the right approach.

Sorry for the misleading analysis in my first mail.

Thanks,
Matteo Bulloni
