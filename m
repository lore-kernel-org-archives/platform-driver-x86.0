Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120075;
	b=ytN/bzKfkhVMEQmD3HM+ONUu3yRL6AhDdwoLsJ1h73EkQHJUvAFoH0RzO+wPBua7/j+Y
	 1V9x9C4r+6dwu5wAU08U4W6IMhT1ZHK+dKr3vQtURGzJ1z3Tz889jS3Es8gjBCar6lPFC
	 LnVHMAz1+5a942h52mIA+/UiwuQ6twmFTJTqQqVVo960kl5mAsXrD3+BJZrVOVZt7xqb2
	 H9A4BZgYBOuSbB9Cb+l1+2c5ldAJbhOPTeD6MD6H6jxQam6ODpDjrGYQIZVqIFyxeAvG3
	 ilFvIMTtrG5vWlqEBBfZYZBYwL6DD3IKaKBapLAXo+bVM7QffhV4sUAr60TRBdNKmMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Me0vkJd+YxVHsZzCGpw0IWaArUQcE2H5Yezw0jriHJk=;
	b=QJ0KU1Wd+OrMxvfJt793+1NFWtejY2pEx8supxfnS9hH49ENQn2u1gDZalr3OrtVVt6a
	 60kj4qHI/6ztyQXO47Qs4MNevuALcG35laS+pFo5aCOINVVaDtUduxjxcnEM9fqCHvNfk
	 3EOuOQf4j4b+BKWwH0VEc/NGgy4bRewWVBM+D6LUYkaUfIOiwpt/OirBzTHKQrAzUifRj
	 T8qbEHlWkDL+P21tMTVrPRhO9h5E18TSJUoXURXVqqCgz0MX6llcQFRwqesCa17j2+mVy
	 6imnx6+Z2da572iVtOkkfvhzaiV4y84gEMzYW0ilO8HQTvEwiRl8WqTlg67uzsLu5cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6aIve7x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43B1606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 00:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6aIve7x
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9906034086cso568023241.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 16:01:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120074; cv=none;
        d=google.com; s=arc-20260327;
        b=e6HGDIKglyV+AlfLv4ctijxxPeoDialYb3uB3Np/Ov85FB3izWjzsZbIMdEG31WEbc
         mLMcSkfBEllE1uO/fPjhppiS4hgkDsZ1GkOisb5vJy/3xq48nWuwqYI2MR8SekVHeV6E
         THlinImLS6UCWo/TjOv8yQNlfJCRo2L/WWiU15kZQLbX2OgwmKPzbUi0zqn/8Di9WQLs
         1iiMizW1BE4xMzvH/zpMT+fQMkHepAkTwm0pkO1C+qMkeXdh9ZJR+rdbrIUHWyvLtvud
         cmH0QOIixgNOlGCUtqZ9Dr6Wv6M2NizK+sULZTfLDgxp0ms8Sh8Pcje/H0t9Gughe0R0
         msNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Me0vkJd+YxVHsZzCGpw0IWaArUQcE2H5Yezw0jriHJk=;
        fh=55mWd6oD44zbkMDGy5gFe68hqvv/cqog7D7T9LCJsRg=;
        b=jGTlfw7KOGyXFwXZeUWkVBDwTjWErGc3ieNGmRCtZ+yV1j/O0VDcRoMXRgWov9uME9
         zWlpWLjFqruTQbIlF3K0vDiW4fPIwJLLK4ifGOgsfJSi17uDgKIIxPjewkt7mw0+Uly6
         nkcOpdpNyclrfgEus40HpcMsBKupLKwRWyAeBdtVibYA5IeTwDk8w7T1ugZRjTpZANmD
         V+hb2UXvctQZT9OLFaA6wcPTpzoT3ojyZKY8UgC3r13c5xPaX9RSkctEc7GdkjkxolQW
         hJnDI3h2v18if6wjuiwttzG9JiZknmPI0/Zk0XmvgfC8BLKCCCJ2hwuqlcyLubpJdY6P
         k4Ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120074; x=1797724874; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Me0vkJd+YxVHsZzCGpw0IWaArUQcE2H5Yezw0jriHJk=;
        b=K6aIve7x0d/un1bMSCzcVtsMCnSIP+E2RUMFHPKg66JzZPAi902WBMyyAJ4FL+l69D
         hGdv8A3alKLmPyB1fXodM9+3hhs9AiVTifPY2Do9pxxFaMmFud7AUKrIKQmXENW41vcv
         ZpjYpsP2suwaCBrMoLWQfPm/0r84dZArg+iaSXeZueQEupqnIeHpjbG6yfKqhGUcHKNR
         2pAZhoGqkzEZVKvTCZW7NWJ5UzTFQicEj0npvt2ge5lQiE82070M8oXF4rDU7nnJeEwU
         3B+beLueWaPlKzrHqlsSA8Q4vMgJ/AUUJ3KQxo9EPd2UyfXUzTEOxiq5Nbv9ILd6PZmp
         TpHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120074; x=1797724874;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Me0vkJd+YxVHsZzCGpw0IWaArUQcE2H5Yezw0jriHJk=;
        b=C1oPHl3B49XCfS995U8Vp0ZOGgak9s4/j81bqUFaVrfHUvZWsDd8GgXETTV1USaj9Z
         co9I/ICWQj5PR3h/VMTejMwh2dufgOcrhlFc27Q2TRHTpWsuZZZr9wUJjHHEcAr2zx6S
         hkbLu7QLVv2L5iMUD3SyIlUfkOpXLkup/0p3Ro7sjCrX8NGAlZsbKNVkmlYoWa8s6+xq
         m+Ochs/jB2BkVz4zM1pl9AAIXnDeI1F41krM79QR6N2cKcRsWKIR1X21h9QqXp8QZZWR
         D7AlCRVRR6ClfQ/MG6foq65yj4ypo4YcE2HVRWM93eItU5Wf8XVwecNiqtsxuL/dnaye
         Rj+g==
X-Gm-Message-State: AB4q+uGGORRFgFsR+XPJiwzyS5TQxiYSN38smlCxUxrA9shmWj9W8Im0
	Oa/aIeQgrJz4n2e/cinx2aPnjfSeliJpyJcIpkwNiCdOTthXRBrk7cneux5mx5BjwKYnidYCFKx
	GznRJ7w7MENlNw4rPz5VItAwpybC34ltwrpBa
X-Gm-Gg: AZFdTZdbuJgiN4ySOoDBrhD+GlD+DHNtayUKTMv0wWCmk0qHIFzqfnrFeqmDbvc+98V
	lPrZ6esfulZ61xX6bTHviSLCyx8BhTC5qAK+Ss14cXYzVI1+nXX5TEmBLzW/lEG+pruLvofVQ5Q
	UY3OtaPB8M6CvO2enZWYLoJUREy0iTw13Ej093oR2srat8+CRgyFcYMOOisAKFw0tWyNuWl69UB
	8+LvEFcGsRivWnbEoF/2YZqr1AqgrMa7MepkZIq1+6Kqd5iF1K6k/wLxSQFyh/8MTvoDjwEA7S8
	sKn8IbSP2jSPEZFJWHd5B4JC2GnbJhBFOprNJ/jZiyIOPs/RSTaahItgNIvNYtiMRuV8G+KFlLC
	W8NQ+0jAzQYht6OnsFgEWkhNIKtyzPZFoV4AX3CUHg0AESa9eZRZbN6xJOFxpVd62MEV4vLBKVw
	dn70DYvvLJiRn03VCurHFb69uMzo+zPaj+XxIAmu5OwQinsld4EJBPctj2xxOKBbqRT5EG7uCN
X-Received: by 2002:a05:6102:5490:b0:7da:daa1:48b5 with SMTP id
 ada2fe7eead31-7db8e1c7220mr1783209137.27.1797120073648; Sat, 12 Dec 2026
 16:01:13 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Samuel Cardoso <samuelparacontato@gmail.com>
Date: Sat, 12 Dec 2026 21:01:02 -0300
X-Gm-Features: Aa3M54oYsCeYw7dN-GLlgs-O0WGTReuQLS4JjGNbgdb-SKvIdt1uequC0-Nzz6o
Message-ID: <CABY2sFAZMZpQ4BO=JzsO0YS2QMfWmYTo1Cvktfny6hgCajFRPA@mail.gmail.com>
Subject: platform/x86: uniwill: Avell STORM 590 (RTX 5090) - Dynamic Boost
 never enabled on Linux, request for DMI entry
To: W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text: the list rejected my first copy because it
had an HTML part. Sorry for the duplicate.)

Hi Armin,

I have an Avell STORM 590, a Uniwill-based notebook sold in Brazil, and
I would like to ask whether it could be added to uniwill-laptop with
the cTGP feature, and how I can safely help test that.

Summary: the vendor advertises 150 W + 25 W Dynamic Boost = 175 W for
the GPU. On Linux the GPU power limit never goes above 150 W. From the
ACPI tables it looks like the Dynamic Boost window stays at 0 W until
something programs the EC registers that uniwill_nvidia_ctgp_init()
writes, and nothing does, because the board is not in the DMI table.

Hardware and software
---------------------
  sys_vendor     Avell
  product_name   590            (family "STORM", SKU NB005353)
  board_vendor   Avell
  board_name     STORM 590
  BIOS           AMI N.1.33AVE00, 07/06/2026, release 5.32
  EC firmware    2.9
  CPU            Intel Core Ultra 9 290HX Plus
  GPU            NVIDIA GeForce RTX 5090 Laptop [10de:2c18],
                 subsystem 1d05:60b7
  ACPI           INOU0000 at \_SB.INOU (_STA 11)
                 NVDA0820 at \_SB.NPCF (_STA 15)
  WMI            ABBC0F6A..ABBC0F72-8EA1-11D1-00A0-C90629100000
  Kernel         7.0.0-48-generic (Ubuntu 26.04.1), Secure Boot on
  NVIDIA driver  620.73.04 (open kernel module), nvidia-powerd 2.0

The DMI strings are vendor-customized, so they match none of the
existing entries. uniwill-laptop is present but not loaded.

What I measured
---------------
nvidia-smi -q -d POWER:

  Current Power Limit : 150.00 W
  Default Power Limit :  95.00 W
  Min Power Limit     :   5.00 W
  Max Power Limit     : 175.00 W

- /proc/driver/nvidia/gpus/.../power says
  "Notebook Dynamic Boost: Supported".
- nvidia-powerd runs and owns its D-Bus name. On every boot it logs
  "Client (presumably SBIOS) has requested to disable Dynamic Boost DC
  controller".
- Under a sustained 100% GPU load the card draws 149 W against the
  150 W limit. The limit stayed at 150 W whether the CPU was at ~70%
  or at 99% load. Over a few hours I only ever saw 145 W and 150 W.

What the ACPI tables say
------------------------
SSDT (OEM ID "OemNv2", table ID "OemNv2T"), Device (NPCF):

  Name (ACBT, Zero)
  Name (CTGP, One)
  Name (DBAC, Zero)
  Name (DBDC, One)
  Name (AMAT, Zero)
  Name (AMIT, 0xFF88)
  Name (ATPP, 0x0640)

  /* _DSM 36b49710-2483-11e7-9598-0800200c9a66, function 2 */
  If ((CTGP == One)) { TGPA = ACBT } Else { TGPA = Zero }
  PC02 = (DBAC | (DBDC << One))
  TPPA = ATPP
  MAGA = AMAT
  MIGA = AMIT

DSDT, \_SB.PC00.LPCB.EC0:

  Method (_Q83) { ^^^^NPCF.ACBT = (CTWA * 0x08)
                  ^^^^INOU.PWUP (OCPL) }
  Method (_Q84) { If ((DBEN == One)) {
                      ^^^^NPCF.DBAC = Zero
                      ^^^^NPCF.AMAT = (DBAP * 0x08) }
                  Else { ^^^^NPCF.DBAC = One }
                  ^^^^INOU.PWUP (OCPL) }
  Method (_Q9C) { If ((CUME == Zero)) {
                      ^^^^NPCF.ATPP = (ETPP * 0x08) }
                  ^^^^INOU.PWUP (OCPL) }

\_SB.INOU.PWUP does Notify (NPCF, 0xC0). INOU also has PWBT (Arg0),
which sets ACBT, and PWDB (Arg0), which sets DBAC/AMAT.

EC RAM fields (OperationRegion ECMG, SystemMemory) as named in the
DSDT:

  0x0741 bit 0   APPE
  0x0743 bit 0   GNEN
  0x0743 bit 1   ECDC
  0x0744         CTVA
  0x0745         DBCT
  0x0746         MXDB
  0x0747         MIDB
  0x0788         CTWA
  0x07C4 bit 3   DBEN
  0x07C4 bit 5   DBST
  0x07D5         DBAP
  0x07F7         ETPP

None of 0x0741 and 0x0743-0x0747 is read or written by AML; they are
only declared.

My reading (not verified)
-------------------------
- DBDC = 1 is static, which explains the nvidia-powerd message about
  the DC controller. That part looks intentional.
- AMAT (MAGA, the upper Dynamic Boost bound on AC) starts at 0 and is
  only filled from DBAP by _Q84, or through INOU.PWDB. With AMAT = 0
  and AMIT = -15 W the limit can only move between 135 W and 150 W,
  which matches what I see.
- 0x0741 and 0x0743-0x0746 are the registers uniwill-acpi.c writes
  (ENABLE_MANUAL_CTRL, CTGP_DB_CTRL, cTGP/TPP/DB offsets). So I assume
  the vendor's Windows tool programs them, the EC then raises
  _Q83/_Q84, and that is the step missing on Linux.

I could not read the live values of ACBT/AMAT or the EC registers:
the kernel is in lockdown (integrity), so acpidbg and the EC debugfs
are not usable.

What I have not done
--------------------
I have not loaded the driver with force=1 yet, for three reasons:

1. force sets features to UINT_MAX, so the lightbar, battery and
   keyboard code would also run, while the TUXEDO boards of this
   generation only get UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL.
2. uniwill_nvidia_ctgp_init() writes 0 to the cTGP offset. If today's
   150 W is 95 W plus a firmware default of 55 W, I expect the limit
   to drop to about 120 W until ctgp_offset is raised again, and the
   registers are not restored on unbind.
3. This DSDT names 0x0745/0x0746/0x0747 DBCT/MXDB/MIDB, not "TPP
   offset"/"DB offset". I do not know whether this EC generation
   interprets the values 255 and 25 the way the driver assumes.

Questions
---------
1. Would you take a DMI entry for this board that enables only the
   cTGP feature? Something like this (untested):

        {
                .ident = "Avell STORM 590",
                .matches = {
                        DMI_MATCH(DMI_SYS_VENDOR, "Avell"),
                        DMI_EXACT_MATCH(DMI_BOARD_NAME, "STORM 590"),
                },
                .driver_data = &tux_featureset_1_descriptor,
        },

2. Is force=1 reasonably safe on this EC as a first test, or would
   you rather I test a patch that enables only cTGP?
3. Do 0x0745-0x0747 on this EC match the driver's assumptions?
4. Is writing 0 to the cTGP offset at init expected to lower the
   limit on machines whose firmware default is already the maximum
   cTGP?

I can test patches and run whatever diagnostics you need. I have the
DSDT and all SSDTs and can send them, along with dmidecode output and
the EC project ID if you tell me how you would like it read.

Disclosure: I used an AI assistant to help decompile and read the
ACPI tables and to draft this message. The measurements were taken on
my machine.

Thanks,
Samuel
