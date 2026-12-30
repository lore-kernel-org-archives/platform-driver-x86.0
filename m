Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798674908;
	b=JFpFOyg4iGqZNCWJAirLDWv1dhMSsX0GTVaJq1mskAjS9YjEdeLD0FXbiuCCTbbzleRW
	 iITnatY+PnQRtrpan4Eft2cPxe7lcNX6gzkd2GPAwaUzGw3rb2SCW1xjX8aJpo9ugxTk9
	 YeV9aySMLShQEtzFqkv4tgyip90PW4YTR2co2MCD/YUYX7rKoccbXbtjuJIXMxYy/JCkw
	 bbQdZRsscUsQGitOuVrrqiN34NGuAjazNOGZ28oK17wwgTayf70HXRaMpl3nnBw0lyzwP
	 IUph4qpC16J/cVQrY9IUARSqChBS7MGQE8YQFQEt6Y29t7dRBd2OgoqM4lxuD9R50bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=TJI8PwcziKH9nrYq+wWCLvCPUAIxItjp8rrd9PTSuFI=;
	b=OKeTX7BkN5dNtH7cX5b8Z4BJBleQGyhRZE+XrMrYZnMuQ+48wGFuesgo+dds3Y2Vgd9g
	 +2YUyo4xlKvCQPBTQBkJXjWiH1Z6MXepVgG7GU7eNxy6t0wTnmW5Qth1m0ad71zM1p/79
	 c4HN9h5Qwgz5217F7DwerblK7OIhDWIjpfyPsgi3ZGRq1o0be9XfjH/NYzWYY6p9N5AZR
	 hT9gYS35/LxDe/OpCACw8nPjT6FFfPpMBKabkGd7S4NnaBG1G6Pkvynaz/8MtjTVuZ2PI
	 IftNH4yFD8a+Oc5dmrjwx6krB40q9dhsbpBpgac7TWHXt/ooo0QOyStn+NkmasNNyAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLONsuRH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5E9606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 23:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLONsuRH
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0394b923aso4114350e0c.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:55:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798674907; cv=none;
        d=google.com; s=arc-20260327;
        b=JFWxqwUGM82lW12IgWqwn3RbLLRWktQz4F8Lp4NJjAGHVD6AsFBicx565kb8Rpxk65
         B6Oe+ATQzohFDyDVYcmLE8llxqxqE7wq+oHk4u7qEQPYaw9Jctvsjs5tANGS8AAF++mg
         PEQtdCXNOz9FlYUVEZLgvAOSkgz5W2FcEfz/O8q9UXJsJlMzqxWAoPpuNh97rUVI9CXK
         omktGbn6ZhTMg4WD6NU5K1fqbPLgaeBKV026EFnEuH4SvJ7c/GUWTgn/rN38vAijiJ5H
         dxaCKBvi4XpI5e/mLhcmAXlFSrWdDspM4RuU0ar9KbqHclg4tuDdmva0U/27IRs1KAYh
         DFIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=TJI8PwcziKH9nrYq+wWCLvCPUAIxItjp8rrd9PTSuFI=;
        fh=55mWd6oD44zbkMDGy5gFe68hqvv/cqog7D7T9LCJsRg=;
        b=VhI70Wtj576oXjJuFM8TBj1vByKoNEZjYJJnfKNDW1Hgxtyt/ME0LwzyPaqMIQmFNY
         eishp7cMNScTaFyPoLRVwKeEOlAJvLkCFVq6D0DJxjsQ4wAIz+GgWkK7hMjo8R2lNvrE
         7M87SNqrMMXr3zCT9jKYT/A/Q12iG9Xfw60xINcTdHUzYzYGwnJSXUqNHGMIYKHhJ64t
         1OgpHqIJVvSBglN71l8CEZi3dU2C5GhRELCKml8rtMhArJLyXCxftmSgoq5TCT/ah7/u
         IMgK4iP4O/6utd0Szbi6RIVePMvcQ/YaFoXs/Rt2dUs1WUeFcfikK/3Vj8H2Lzr/OrPb
         zlug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798674907; x=1799279707; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TJI8PwcziKH9nrYq+wWCLvCPUAIxItjp8rrd9PTSuFI=;
        b=HLONsuRHzYDHWXDdQ0e+R9A2maBOEQeh3YE4dqcJhKHVznck/RAEi4hIfbD6zXUeXT
         XCvTH9+oxmPP/1FwldhGq3zIOeSNjFFFQah+2N0xvg7YMocAM0Ex12FVjtvYolgi9NRy
         p/crbQNnHme04JciUYD2KsAOS1bLY2ROsx0bQFYF0CxPyxJo9Hn2nV6wxQjLAWr1gkpC
         fo2uwRNYGKIVBEk+F/anOeOG8SLKIPR9xCKZFnBChyW1yzpkpus1WaKace1hNbOWOMtC
         FiEJ//Gc0kLwFhWQzU5GM8/6thv2b/AjACAxXgir+mfpvgoN7kD+ycXpHCgAZIoF0fVO
         w+ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674907; x=1799279707;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TJI8PwcziKH9nrYq+wWCLvCPUAIxItjp8rrd9PTSuFI=;
        b=ZEcYW9LmHmOj9nufIS+hp976Gv80hI3CwQgWdtdeAIluDFROxgIsCTp9vKLlOTYbH1
         GMisqc4t38hFBKPtfMj7nBlYMxI4yy66JsYNlXPF6LHvfE3avdQ42azzYdTzVVwQQoZT
         IiFxHiFCVAsW4Rtp3/+qAkxy2jjJOn3HOPEcEVnfo3AhfUn3N8oTsoOhtMjOPczU1XDM
         K2Bv8UxVYrodZcgfRUvKxRLKSJYrkyWZWiUwyB8Zww5q/6QzPj6guWOw/jqiQiWbC/LA
         pQMHXQNG9a4Fpe4EaK/2B7lGghKrV4iUTtfT7vGPnxTskldhJjN9gHFPEE/C2tX+RaIz
         ptPw==
X-Gm-Message-State: AB4q+uEdwpSyACfz2o1DLjgmyekhhCHE5d/uF0ip/+H8M40znYywkjdj
	jYhtTKEhBI/JB7kKcq9SNUtOOq9bxnUFH92+xZ6muFR/BofJQqpuS9TaAw8lHWH6sUq6t1kTMlT
	/S/KMuGYHaikI0Q5WV2bLKhJOhpCaHHXvcA==
X-Gm-Gg: AZFdTZcZEcwoap/9Pse9vuoDHZ/FG9Y/zosXbIPLm8ZznIwhWK6L4G8/QPut929JLIG
	R3M/7YHsfQ2zmE8IlYHrmCEu8Q2iH5SZfSn1ft7mHNzXt1VnWU3x6p/2DVn3Dw9ARx+jZ37N7OP
	P4B4DMse6SMcx/zRDENmdHBvSpKQlWg2MdDN/r0PIQn0L1glD77ZiyzIw6bUEj73zo4ml46QVv8
	uCc0vdXEEqA0mNJnAqUuCRntm5ZZ2dZFUs0D4/HbaDUXj4vZ9rDkXrhrJirYo1lG6Gf1N4/LH8b
	mhdsAibVp11vAVEge4yxpmvGwDagrpypFxBuQQjCm+o7pgIU/o2M5xuKNZxqR1qoqUI12EJsUSH
	ft7Pr/iVCDxVwn2LTJM3JVCNY+YKABQwlXE8QhWklVVu8wOyF54yFgF/7pycIlK16vFfsZ8FMH0
	uifezgaPu1pjxBaK9YTUYO17j9zBB4qR2xihm5MbAcRg==
X-Received: by 2002:a05:6123:14c:b0:5f1:7ddb:bebe with SMTP id
 71dfb90a1353d-5f1f4bcc7d5mr8847312e0c.7.1798674907247; Wed, 30 Dec 2026
 15:55:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 30 Dec 2026 15:55:06 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABY2sFAZMZpQ4BO=JzsO0YS2QMfWmYTo1Cvktfny6hgCajFRPA@mail.gmail.com>
References: <CABY2sFAZMZpQ4BO=JzsO0YS2QMfWmYTo1Cvktfny6hgCajFRPA@mail.gmail.com>
From: Samuel Cardoso <samuelparacontato@gmail.com>
Date: Wed, 30 Dec 2026 15:55:06 -0800
X-Gm-Features: Aa3M54o9sh4kJgAq-jvyxoeeVtI84d2a2bI8spDS-Mz6aGNo6NJx2lwEaQpQMQw
Message-ID: <CABY2sFCQMEzo2ZA60jBpi5O7QZwjZOabzU-m1zNyc2i9-B7W1Q@mail.gmail.com>
Subject: Re: platform/x86: uniwill: Avell STORM 590 (RTX 5090) - Dynamic Boost
 never enabled on Linux, request for DMI entry
To: W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Hi Armin and Werner,

Following up on my Dec 12 request for the Avell STORM 590 (NB005353).
Would a DMI match enabling only NVIDIA cTGP control be a reasonable
first test? I have not used force=1 or written to the EC.

I also observed a separate power limitation on Dec 30. I'm not sure
whether the two issues are related. The original question was about
the extra 25 W above 150 W. This time the GPU ceiling itself dropped
to 25 W and the CPU slowed down at the same time.

Ubuntu 26.04.1, 7.0.0-56-generic, NVIDIA open module 620.85.02,
BIOS N.1.33AVE00, EC 2.9. The uniwill-laptop module was not loaded.

During the slowdown on AC:
- AC0 online was 1, battery 99%, performance profile selected.
- CPU readings were around 350-400 MHz across the cores, with a
  package temperature around 52-53 C when checked.
- RTX 5090 Laptop was in P8 at 180 MHz, around 45 C. nvidia-smi -q
  showed Current Power Limit 25 W and SW Power Cap active.

After unplugging and reconnecting AC, the CPU reached 4.14 GHz
and the GPU reached P0 at 1897 MHz. The GPU ceiling was back at
150 W and SW Power Cap was inactive. No reboot or nvidia-powerd
restart was needed.

Around the AC transitions, the kernel logged several copies of:

  NVRM: nvAssertFailedNoLog: Assertion failed: 0 @ osapi.c:2221

This is in rm_acpi_notify() in 620.85.02. I also saw the warning at
boot, so I can't tell whether it is relevant to the slowdown.

Is there a read-only diagnostic you would recommend capturing on
this board if it happens again? Should I bring the AC transition
issue to NVIDIA separately? I'm happy to test a narrowly scoped
patch for the original cTGP question.

I used an AI assistant to review the logs and draft this follow-up.

Thanks,
Samuel

On Sat, 12 Dec 2026 21:01:02 -0300, Samuel Cardoso
<samuelparacontato@gmail.com> wrote:
> (Resending as plain text: the list rejected my first copy because it
> had an HTML part. Sorry for the duplicate.)
>
> Hi Armin,
>
> I have an Avell STORM 590, a Uniwill-based notebook sold in Brazil, and
> I would like to ask whether it could be added to uniwill-laptop with
> the cTGP feature, and how I can safely help test that.
>
> Summary: the vendor advertises 150 W + 25 W Dynamic Boost = 175 W for
> the GPU. On Linux the GPU power limit never goes above 150 W. From the
> ACPI tables it looks like the Dynamic Boost window stays at 0 W until
> something programs the EC registers that uniwill_nvidia_ctgp_init()
> writes, and nothing does, because the board is not in the DMI table.
>
> Hardware and software
> ---------------------
>   sys_vendor     Avell
>   product_name   590            (family "STORM", SKU NB005353)
>   board_vendor   Avell
>   board_name     STORM 590
>   BIOS           AMI N.1.33AVE00, 07/06/2026, release 5.32
>   EC firmware    2.9
>   CPU            Intel Core Ultra 9 290HX Plus
>   GPU            NVIDIA GeForce RTX 5090 Laptop [10de:2c18],
>                  subsystem 1d05:60b7
>   ACPI           INOU0000 at \_SB.INOU (_STA 11)
>                  NVDA0820 at \_SB.NPCF (_STA 15)
>   WMI            ABBC0F6A..ABBC0F72-8EA1-11D1-00A0-C90629100000
>   Kernel         7.0.0-48-generic (Ubuntu 26.04.1), Secure Boot on
>   NVIDIA driver  620.73.04 (open kernel module), nvidia-powerd 2.0
>
> The DMI strings are vendor-customized, so they match none of the
> existing entries. uniwill-laptop is present but not loaded.
>
> What I measured
> ---------------
> nvidia-smi -q -d POWER:
>
>   Current Power Limit : 150.00 W
>   Default Power Limit :  95.00 W
>   Min Power Limit     :   5.00 W
>   Max Power Limit     : 175.00 W
>
> - /proc/driver/nvidia/gpus/.../power says
>   "Notebook Dynamic Boost: Supported".
> - nvidia-powerd runs and owns its D-Bus name. On every boot it logs
>   "Client (presumably SBIOS) has requested to disable Dynamic Boost DC
>   controller".
> - Under a sustained 100% GPU load the card draws 149 W against the
>   150 W limit. The limit stayed at 150 W whether the CPU was at ~70%
>   or at 99% load. Over a few hours I only ever saw 145 W and 150 W.
>
> What the ACPI tables say
> ------------------------
> SSDT (OEM ID "OemNv2", table ID "OemNv2T"), Device (NPCF):
>
>   Name (ACBT, Zero)
>   Name (CTGP, One)
>   Name (DBAC, Zero)
>   Name (DBDC, One)
>   Name (AMAT, Zero)
>   Name (AMIT, 0xFF88)
>   Name (ATPP, 0x0640)
>
>   /* _DSM 36b49710-2483-11e7-9598-0800200c9a66, function 2 */
>   If ((CTGP == One)) { TGPA = ACBT } Else { TGPA = Zero }
>   PC02 = (DBAC | (DBDC << One))
>   TPPA = ATPP
>   MAGA = AMAT
>   MIGA = AMIT
>
> DSDT, \_SB.PC00.LPCB.EC0:
>
>   Method (_Q83) { ^^^^NPCF.ACBT = (CTWA * 0x08)
>                   ^^^^INOU.PWUP (OCPL) }
>   Method (_Q84) { If ((DBEN == One)) {
>                       ^^^^NPCF.DBAC = Zero
>                       ^^^^NPCF.AMAT = (DBAP * 0x08) }
>                   Else { ^^^^NPCF.DBAC = One }
>                   ^^^^INOU.PWUP (OCPL) }
>   Method (_Q9C) { If ((CUME == Zero)) {
>                       ^^^^NPCF.ATPP = (ETPP * 0x08) }
>                   ^^^^INOU.PWUP (OCPL) }
>
> \_SB.INOU.PWUP does Notify (NPCF, 0xC0). INOU also has PWBT (Arg0),
> which sets ACBT, and PWDB (Arg0), which sets DBAC/AMAT.
>
> EC RAM fields (OperationRegion ECMG, SystemMemory) as named in the
> DSDT:
>
>   0x0741 bit 0   APPE
>   0x0743 bit 0   GNEN
>   0x0743 bit 1   ECDC
>   0x0744         CTVA
>   0x0745         DBCT
>   0x0746         MXDB
>   0x0747         MIDB
>   0x0788         CTWA
>   0x07C4 bit 3   DBEN
>   0x07C4 bit 5   DBST
>   0x07D5         DBAP
>   0x07F7         ETPP
>
> None of 0x0741 and 0x0743-0x0747 is read or written by AML; they are
> only declared.
>
> My reading (not verified)
> -------------------------
> - DBDC = 1 is static, which explains the nvidia-powerd message about
>   the DC controller. That part looks intentional.
> - AMAT (MAGA, the upper Dynamic Boost bound on AC) starts at 0 and is
>   only filled from DBAP by _Q84, or through INOU.PWDB. With AMAT = 0
>   and AMIT = -15 W the limit can only move between 135 W and 150 W,
>   which matches what I see.
> - 0x0741 and 0x0743-0x0746 are the registers uniwill-acpi.c writes
>   (ENABLE_MANUAL_CTRL, CTGP_DB_CTRL, cTGP/TPP/DB offsets). So I assume
>   the vendor's Windows tool programs them, the EC then raises
>   _Q83/_Q84, and that is the step missing on Linux.
>
> I could not read the live values of ACBT/AMAT or the EC registers:
> the kernel is in lockdown (integrity), so acpidbg and the EC debugfs
> are not usable.
>
> What I have not done
> --------------------
> I have not loaded the driver with force=1 yet, for three reasons:
>
> 1. force sets features to UINT_MAX, so the lightbar, battery and
>    keyboard code would also run, while the TUXEDO boards of this
>    generation only get UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL.
> 2. uniwill_nvidia_ctgp_init() writes 0 to the cTGP offset. If today's
>    150 W is 95 W plus a firmware default of 55 W, I expect the limit
>    to drop to about 120 W until ctgp_offset is raised again, and the
>    registers are not restored on unbind.
> 3. This DSDT names 0x0745/0x0746/0x0747 DBCT/MXDB/MIDB, not "TPP
>    offset"/"DB offset". I do not know whether this EC generation
>    interprets the values 255 and 25 the way the driver assumes.
>
> Questions
> ---------
> 1. Would you take a DMI entry for this board that enables only the
>    cTGP feature? Something like this (untested):
>
>         {
>                 .ident = "Avell STORM 590",
>                 .matches = {
>                         DMI_MATCH(DMI_SYS_VENDOR, "Avell"),
>                         DMI_EXACT_MATCH(DMI_BOARD_NAME, "STORM 590"),
>                 },
>                 .driver_data = &tux_featureset_1_descriptor,
>         },
>
> 2. Is force=1 reasonably safe on this EC as a first test, or would
>    you rather I test a patch that enables only cTGP?
> 3. Do 0x0745-0x0747 on this EC match the driver's assumptions?
> 4. Is writing 0 to the cTGP offset at init expected to lower the
>    limit on machines whose firmware default is already the maximum
>    cTGP?
>
> I can test patches and run whatever diagnostics you need. I have the
> DSDT and all SSDTs and can send them, along with dmidecode output and
> the EC project ID if you tell me how you would like it read.
>
> Disclosure: I used an AI assistant to help decompile and read the
> ACPI tables and to draft this message. The measurements were taken on
> my machine.
>
> Thanks,
> Samuel
