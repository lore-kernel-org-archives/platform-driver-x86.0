Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416799;
	b=4BS9EgzvqdOMnMi69xk8fT5TEMcKwsC6w4fsVztR/RODnzYfrUu/L3G/dKwg85KVji3p
	 TEAAT5hVAeLWsJc17at7RqdTGaiLLuTmu98/Wkp5IMGMwBfq+sn0VoSWAC1auvGv7Z7rd
	 EL3NsbAzAYzVcL2iEo7xI9xw9hJ3u6QE/8EGEqMF961VMtDaMGF3uazN4NZm4FEpQrLOz
	 UELa+pFUi3+fc8gSq0lrN39sxWp2AgNrnQjMjD0YoRotsA75Hu97E2C+F5yq9kFX6y1v2
	 LWdNKqoxXES+fN/0Za0ETk1KCg92gJgr0UAKM1UweczhGmeOAkWATYbUZtM52scnzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416799;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Yig4db4uKOpyQD/riF0tOnZsfRoDwPu0x/bxRimGAuc=;
	b=PL4tok7vNULZhuqKqU3x1vsOJkDJzllCRaMyj0m8fT0R9jrrCH5JyD4jE6DpN9CpeRUM
	 7tcNVzpAoczUp0AW5wmG5GhiegKJzA62eKjw9Fdsyr/TKfVV+srsIcX1IExnGbAA5Xh1m
	 G8amX/hlfjv+BDvAIrREvXu8HFPNvLpSm8fFbWbX/eRJoad5CiyXQ1gUcl44AE03QvuMw
	 sPe5xEpX1KsrAK/oRTWthXsx4d3Wkh2Pf0vR4NAdlVfjDXC0sL0X8TRek5An+WKfOYqs3
	 qXsB8tzF/AoxUKNe54eTgslB/QBswIhtZJ/sdwS7v4fvG7hpWO29kDiMPiK+aJjxsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="iv0//VTI";
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE6D606A334
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 20:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE6D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=iv0//VTI
DKIM2-Signature:  i=1; m=1; t=1796416796;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:BO2CNyGLrQl3AXLDRxPo7A5057ju
   fq74fqP6MtuA1UKvlucfAA3ZtJyQkMrRDPnJniuqiVdszrr+2xJlobWPQpFHqyOqvXjpcaC6zKQ
   jYdUeZUt1xi+8oPOt7L+9xmQk+qvNY/+mXG2aP2QHWzr7xObF05nb6P54npFmnW5DA3A+yE1pe8
   iO97WwFXCS9YKP27i06d4NWA2kCJFkeowCiizSqjxD9yNI8EYJvM3pYstPGzCpVeD3PojXQaCdk
   LETBQV7mO83NwHll1wCI6ty/+gn8hRrJ5kUFf8eZyOWA5kI43zZUWE06RLU6UYeFwq7ypZW/j7V
   9YGiH+/ZgP/R4w==;
Message-Instance:  m=1;
 h=sha256:
   b3h2wkmpA8XV2O1cb2CuNoelNWXA+QFYRIKB5a+BNAo=:
   cBp3u6yUUP2vhqN8TBm7+l0AAQP0OLVwjF/mUiVhcEA=,
  sha512:
   If+z1QmZNGXLZjNeMBKd/A4nuneLmJm0Fls0KgLXqt96Zee4ZSxg5xK7NK1jWivUThT2q9gOlykj/t8ujpEhWA==:
   XTA8PZucMCN27Emi+jkH9ugMieUWuKPDtUHELkuXpo0UQZoy0kE55vYIEyimHRxZppmDnh+iZ06JmO6Att83Bg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796416792; x=1797021592; i=w_armin@gmx.de;
	bh=Yig4db4uKOpyQD/riF0tOnZsfRoDwPu0x/bxRimGAuc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=iv0//VTIMito2NuvU8pAK45DVlwHRGlRWNZuK+QG6kI2rBMWwO4SyKK+YMRfoYRG
	 7nHNUjAo4YYfeaGV9czvG0GKL2XYs/YLA4YgWbyw8NmQmX5lkw1Zkc2r010YbWNHd
	 8L1BO8DuRB78+xTBh1yUoAsKJeEsI6DqstXi4UUo0k8OkcC1gEouiXm0vfodDVNPL
	 MTJ9wUFo4c9czsrIrGuaFPUeH/IQbWMmsLdIT+p4DoyyF/7n0mKQztfMYbutdYmlO
	 BHkMu9tPaiCQXb4YLgQ7kcUfOclB4MrYiAJ1Z3MJYA0CK7GwHBs7gdqfAaZR5cwdX
	 /iOOk0QKsf/lz6d0yw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N1fmq-1ybYf221Oa-0142IU; Fri, 04
 Dec 2026 21:39:52 +0100
Message-ID: <11d93fba-fa2a-4526-ab57-c2af38917235@gmx.de>
Date: Fri, 4 Dec 2026 21:39:51 +0100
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
Subject: Re: [PATCH 0/2] platform/x86: uniwill: add read-only WMI EC backend
To: Renan Biegelmeyer <renan.biegel@gmail.com>,
 platform-driver-x86@vger.kernel.org
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-kernel@vger.kernel.org
References: <20261123210554.3357528-1-renan.biegel@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261123210554.3357528-1-renan.biegel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:P0JCGS0y+4uJC9tGQCRnzB6cJTHtqcXNiC5rro2ATLQOBW9+YmU
 b6IKLLFRGb1lnKVCRCzsSuul5Cp1NjKGrqOzau4/0GZ4I4BRF+8mR+vf026pqmaIrqcCLfP
 G/t1Pxqb1j6ZZHyzsDpQi3OVaqBE6WJ7V4SMzCm4SwkJcQm+B7Rq7UvxJe7MFrVy+1+RKIs
 r6wssBg4oFgIRIVGPwE2g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Xk+wQOJugig=;cYttm1axKGDILLNdepU3a4omL1p
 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

Am 23.11.26 um 22:05 schrieb Renan Biegelmeyer:
> Some Uniwill-based devices do not expose the INOU0000 ACPI device, so th=
e
> in-tree driver cannot bind even though the EC is still reachable through=
 the
> AcpiTest_MULong WMI interface. This is the case on the Avell A62 LIV use=
d for
> testing.
>=20
> Patch 1 adds a read-only regmap backend over that WMI interface, makes t=
he WMI
> driver instantiate the platform device when INOU0000 is absent and the E=
C
> answers a test read, and restricts the WMI path to the hwmon sensors (CP=
U/GPU
> temperature, fan speed and PWM). All write-oriented features are skipped=
; the
> WMI backend intentionally has no write callback.
>=20
> Patch 2 documents the fallback.
>=20
> The series is based on platform-drivers-x86/for-next at 2268d837d and is
> compile-tested with W=3D1 and checkpatch --strict. Runtime-tested on an =
Avell
> A62 LIV (i7-10750H, BIOS N.1.02) with the same change backported to 7.3.=
5:
> the driver exposes fan1/fan2, temp1/temp2 and pwm1/pwm2, with values mat=
ching
> coretemp/nvidia-smi (3157/3084 RPM, 60/56 =C2=B0C, PWM 102).
>=20
> Tested-by: Renan Biegelmeyer <renan.biegel@gmail.com>

Hi,

Werner Sembach from Tuxedo is already working for full support for the=20
WMI EC backend, so i suggest you drop this series and instead wait till
Werners series appears on the mailing list. This way we can enable full
support for your device.

Thanks,
Armin Wolf

> Renan Biegelmeyer (2):
>    platform/x86: uniwill: add read-only WMI EC backend
>    platform/x86: uniwill: document the WMI EC fallback
>=20
>   Documentation/wmi/devices/uniwill-laptop.rst |   8 ++
>   drivers/platform/x86/uniwill/uniwill-acpi.c  | 138 +++++++++++++++++--
>   drivers/platform/x86/uniwill/uniwill-wmi.c   |  76 ++++++++++
>   drivers/platform/x86/uniwill/uniwill-wmi.h   |  12 ++
>   4 files changed, 225 insertions(+), 9 deletions(-)
>=20
>=20
> base-commit: 2268d837dea13a78639fa3dad60472bb67478709

