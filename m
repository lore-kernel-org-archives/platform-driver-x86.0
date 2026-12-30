Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673413;
	b=jkUQCMKKbO1L3JO/FiuB0cxWitnqOQV2w6qoP8ElPpWSkC5eo9lq6YPA7UojxD0KU4Tm
	 CLy2tzMq1Kae69imbYWIYzjvIiSV7a4KUh7P3zBg9r0WgaOBfLv5lXxb6FF6vexFis4cx
	 nKcUegFfkp5b1UODM+aG0KzQJG3jNznX1E7cK7ELmd0m405svZC098KWOxcfOMGHEPlRj
	 UPlHS5mJ6jx9pxuE/Vm92ffQWpu75JUkA7LZogcwYAHQSfK80z93CxaSJvCRuIGRvqhWu
	 8/o6+xd/syQiAL3uVkFvhfsMFXxtSlD5a3gR999le3fZfrjblWx3zFCBXPIuPyOmFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673413;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=jOILxImB7Ri43DwFBS0b8RWKTe7ZeXodP6IdZK1VVtM=;
	b=faccFmRCSs3n06zjstzkKFIt9xrxWr3joxPk0kTrDV4Ur9X00nQSATvqcDXmQ7q36OsT
	 h62Zw3SV2z7WNU4W7VywzBOs+bcCyoOaPH0tN8KkEYkB0VE1NiAe//wf5PxNOe5+bEfl/
	 i7VZb73tOshwYo8TDUcUaPmw8ETu6Z37sVBPtMy8ZLILss+TDYFxlPFfytxt6QDkiq75G
	 UToAZBeiq7T7CCHNaI8tcWRRsTFdPZaist5iiFE5FLXXlLFOw03Nd8rzQg+YdPXxmAfE2
	 mSJ8SppXYibN42YMjLCoALE2B1GZ8fNXqFxrktbgGKPGnhTLIqoCVfluoMSrTgnicUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HIKw7SJz;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4632A606A68E
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 23:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4632A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HIKw7SJz
DKIM2-Signature:  i=1; m=1; t=1798673410;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:khq3VFdZf+5S9fTKw1gj9VtkninS
   bTC85n9aalurbfuMLBLs5utpUuqp6Fy+dzGzD9cSFyBr2FLiwwfBeZPVvno4eE3w2r8hg0v2Shm
   fdRv6MPggQBB80fqLYQdc4xGFDhymHVxBKDFdcQNAV6Lv7Gg7pm8XySdM+no34qdopbbTc+WrFK
   yJwTFF0436ZIs6d+Fc7/pGv7hyKDOn7ynd+Le80a3dsU2RQ9pOyaCJX2FVlqYFZ3rRkggF/XY/j
   GL8tEGLfnaquCETHblRWOy2Trp3T4zH4P83SvEtX06fsqpKR2lIMQ+1zHfWypVgKUnYI/2pEvbg
   vtWN7sKG4i52mA==;
Message-Instance:  m=1;
 h=sha256:
   JFh+haXHsfKmCcDj2B/2PuWT5+bY2uV0UNSGQ51QbvE=:
   jOILxImB7Ri43DwFBS0b8RWKTe7ZeXodP6IdZK1VVtM=,
  sha512:
   vDGR/ItAZgPo3uyQ5Q/LdowtLqvK79R4+SaM0ELhwoxPo8VvaFx/iev4VQgePsKbyuNrYgxbsBBicpiTIPqZfQ==:
   ETId7iuPQZsYYEcH5Y/WJ02r8RoV7oSRlUEIbmlcvqJTHC5FcILAGAdWXKAQD07UTGCb6RE6N5TVy+isSfrShQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798673395; x=1799278195; i=w_armin@gmx.de;
	bh=jOILxImB7Ri43DwFBS0b8RWKTe7ZeXodP6IdZK1VVtM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=HIKw7SJzncrwQRPSNOxnOt28WcGe60JJC5LDWlLnoPnkBpTgWrZD7H5gRBdPBYRy
	 +iI7tLoP1puQWu8YzgxhguSMOeQWgjM/V2tHchDkJFdNJ6eiRebkGPhwmEpXpAf5q
	 aIZ+w06blecIyw2tuvOiFlyG0DMY+kpQQqlF4ZAk3vTr+AxeC9rDfhb0zbFJNvr8Q
	 8YzikMa2PzYlteg5Gf6REV6O3w5EQYv0c0o8oz47JuGJyItBRbnK4SrHeLFfimAwf
	 e9Z6IhnrT8DASQOkH66oMumSHgvTgRSmDahgfnkutiZZXQ7YbGEWa05rn4m7FK84B
	 H7aRyKuslP+gvAgD7Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MeU0k-1yH0tC2Iom-00k8ql; Thu, 31
 Dec 2026 00:29:54 +0100
Message-ID: <42f7ce5f-71b5-4ca2-9ff5-9d9d3e76a491@gmx.de>
Date: Thu, 31 Dec 2026 00:29:53 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] platform/x86: lg-laptop: KEY_UNKNOWN on Caps Lock
 LED changes since native ACPI events
To: =?UTF-8?Q?Jes=C3=BAs_Rodr=C3=ADguez_Gonz=C3=A1lez-Cuadros?=
 <jesus.rguezglezcuadros@gmail.com>, matan@svgalib.org
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <CALLhKK=PUxo4ByfM4f+C2HHdcP2qJLKZsiDPzjx0kRPSTjpGmg@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CALLhKK=PUxo4ByfM4f+C2HHdcP2qJLKZsiDPzjx0kRPSTjpGmg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kObsmc3fe+fcazDVHNbd7DlUl80vXAAtyAAIGB3uz8W3KL7kX/g
 drnUDYDR/BjDeBZyNoq0crUhNMMH14JtcdG8i6H0I7ZE2fZmaUq2Nyad8hckeQDtsGxoMKn
 fGS1KtM0hV/wlG/g5iNXdYek+ltSCaCwKDfUs2aICfn1AVCu3xWD9QAzhwbC1yduuE5jiA6
 Vw2qt/tE2KM2j/BAtPwkw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Bd52iv3Rr3g=;9IzSqzPItRdxprABwpB+LADcK86
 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
 Qb6Lxv

Am 26.12.26 um 12:44 schrieb Jes=C3=BAs Rodr=C3=ADguez Gonz=C3=A1lez-Cuadr=
os:

> Hello,
>
> Since Linux 7.3, lg-laptop reports KEY_UNKNOWN each time the Caps Lock L=
ED
> changes on LG gram laptops, which makes the LED flicker and end up off.
>
> The firmware sends an event when the keyboard lock LEDs change. The driv=
er
> has no keymap entry for it, so userspace gets a stray KEY_UNKNOWN press
> from "LG WMI hotkeys". On Hyprland this starts a loop: the compositor
> switches to that "keyboard", whose Caps Lock is off, and clears the LED
> again. Caps Lock stays active, but the LED says it is off. On another LG
> gram the same events also break Korean input while Caps Lock is on [1].
>
> This looks like the same root cause as the Super key problem fixed by
> 9e60bf3fb734 ("platform/x86: lg-laptop: Fix input of super key"). That f=
ix
> does not cover these scancodes, and mainline as of a79543c10b20 has no
> entry for them.
>
> Hardware: LG gram 14Z90P-G.AA89B (2021), BIOS T2ZF0360, x86_64
> Distribution: Omarchy (Arch Linux based)
> Kernel: 7.3.10-6-omarchy, gcc 16.2.1
> Driver: also reproduced with lg-laptop.c from mainline a79543c10b20,
> built as a module for that kernel
>
> How to reproduce:
>
> 1. Run evtest on the "LG WMI hotkeys" device.
> 2. Press Caps Lock twice.
>
> Result with the mainline driver (only the scancode and key press lines,
> Num Lock was on):
>
> Caps Lock on:
> type 4 (EV_MSC), code 4 (MSC_SCAN), value d000006
> type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1
>
> Caps Lock off:
> type 4 (EV_MSC), code 4 (MSC_SCAN), value d000002
> type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1
>
> Expected: no key event, because no hotkey was pressed.
>
> The owner of an LG gram 14ZD90R (BIOS R0ZH0330) sees the same two
> scancodes. According to the ACPI tables of that machine, the event is
> 0xd000000 plus a 3-bit LED state, so 0xd000000 to 0xd000007 are possible
> [1]. Only 0xd000002 and 0xd000006 have been seen so far.
>
> Why I think it is a regression: up to 7.2, wmi_notify() reported an even=
t
> only if the keymap had a KE_KEY entry for it, so unknown codes were
> dropped. Since ad873d634095 ("platform/x86: lg-laptop: Add support for
> native ACPI events") the driver calls sparse_keymap_report_event(), whic=
h
> sends KEY_UNKNOWN for unknown codes. This comes from reading the code. I
> have not bisected it or tested 7.2 on this machine.
>
> Possible fix: ignore the eight codes in wmi_keymap, like the Super key
> codes:
>
> /* Lock LEDs changed, low 3 bits are the new LED state */
> { KE_IGNORE, 0xd000000, { KEY_UNKNOWN }},
> ... same for 0xd000001 to 0xd000007
>
> I tested this on top of the same mainline driver: Caps Lock no longer
> produces any event on "LG WMI hotkeys", and the touchpad toggle key stil=
l
> sends KEY_F21.
>
> Limits of this report: only the driver was from mainline. The kernel is =
a
> distribution kernel, not a vanilla one, and it was tainted by the
> VirtualBox modules.
>
> I can test patches on this laptop and send dmesg or the kernel config if
> they help.

Hi,

can you please share the output of acpidump? Additionally, could you pleas=
e
check if any other normal keyboard keys also send some kind of WMI hotkey =
events?

Thanks,
Armin Wolf

> I used an AI assistant (Claude Opus 5.6 in Claude Code) to analyse the
> driver, prepare the possible fix and write this report. I recorded the
> evtest output myself with real key presses.
>
> [1] https://www.google.com/url?q=3Dhttps://github.com/omacom/omarchy/iss=
ues/22824&source=3Dgmail&ust=3D1798371771759000&sa=3DE
>
> #regzbot introduced: ad873d634095
>
> Thanks,
> Jesus Rodriguez (GitHub: 5d0tal1gat0r)
>
