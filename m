Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349420;
	b=wMDr2fPTuACoyAlNlE3g1Smpah5OLR0BrKCiCx3rPYNANLeqVTX9nPhzsWYojVgUpXCW
	 GgQi2I6f6GEIONOx/peoI8rraWYlbJ+Gzftk0CwBX/1A0/BsdIIoyG0YczYEVSoFOZ2mU
	 z3Ur1/x+jdQ9M1uDwrOPwboNZrGQSKKU/o4s1L9PDMNf/GX1Ur2RBD0tHMZ8ibpOn78gz
	 PI7V1l9O08f0wLbDcJMf8XYt7JwaRuwe2Bzo4fb1dQhf04Ll+Pmar6tScz+MhJHwGT+Tq
	 rTZDOnhS6Ol1lMHiPuxtaL8exUiAxxc44QdY/GDuPvIN//bdtcz2s6fG5YlrqlPA3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349420;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=4GtHQASxiV3mWt4fZe7zgu3b0o59M0vz4ywkwoAbMOk=;
	b=cKF6r16yH5fxTjTM7DvJ17ACKpkmatEq0vEtzEYjpjR734Wi5gJpRbhvpdd640uDVlFU
	 29zj9ELNfM8O3NtCdJeZ1Mklts8j5h2MRT4wNaV9M6JKP03lTOKycv/yD4aQe/Dd8QLnt
	 c/kxp7a57Xk6jD1laksi14FEsiIP8SNSfLj/wez4jY4xIf3X1ClKOkYOvJ4TfN69v6bxg
	 3u8CaNTvWl4SnkqezpUZxuihK76o+2onoPGTF1zVUr0utqtCHvFbeCiqmQBaIMMxYxLqL
	 FCSu3dnuesPzk2RZXyr0aPkDpOlx4iv24b4dfatRiBfecHgAUCAS2sZJg5PvkHBKvaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=iAPfEEHM;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33406606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33406606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=iAPfEEHM
DKIM2-Signature:  i=1; m=1; t=1797349417;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:a4PhwgyYkzcK1x2jtkAqGnBCDio6
   fABK8PwXEM1gx/g4t9z2XpZqZyXqyTVvJ/v82MrpZdWD8+nMBoqJu9VHaUqBuDIgbrvdCYHwTlt
   71/uJ8BouMQvNFFrNywiXSDNmUkEWkQ7UYG2cpM+Q/rloMBL9rlL4UcWd0GVV+1Er4OVZzY4QxA
   saLYdqx77DnCjKSdK1GDNhK6HFa/EXfCCa6IuPVAl61ZC3Jyq5P8IWYK+qnzyrZVhfBqhcz9Feu
   RqtROSIh+lhpqvzlL3rp1Ax5xJyXevXBNPlhbJrEvFYjvG+PrPtYLqio7AwMOQdDzVLXRhgt2wl
   3WF6nrGlup4ydw==;
Message-Instance:  m=1;
 h=sha256:
   Jy0RUhpJ+JfMFGnuhufCnuIawaCe/2vVoVAzowK5rnI=:
   RC1eHswOUiUxENa5aVlzoi1eTFJGuR67EPRRmQgEOTI=,
  sha512:
   ZpChGs8Jg5uUhzW1hXIALhPYOll6Q+aBmifOROXPeHHniZYiHHmDsCf1/7ZI7/scArjtcO5UI7CucIIufe98rw==:
   4EZ7BCQs54fd2lBlLR2Sh/nwK2iUnV+iQkc2fmfRz+sFhI4f/4Y5sjjm9f3QoGRGQbw7D4lRU2KWKVlHZZ7SSA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797349399; x=1797954199; i=w_armin@gmx.de;
	bh=4GtHQASxiV3mWt4fZe7zgu3b0o59M0vz4ywkwoAbMOk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=iAPfEEHMi37D2oqVGONPGx9/jBYA5dSlFv/gUBw0+ZQEp1sU/OjqZ21KWPjctBfr
	 CfnBtXflT2h6nnO7yGzNSuX6fk+QGZattqts0TlaXa5F3kOv7vyR3Y+ZcyvnOBBei
	 ZZK0jDJrxPxwMlA4fcbwg2AETE7F8xfcGkssD7EwwCgBn4LfBbs/MT90NCanHZawV
	 zIZrp40lfcyrQkkBHxoTx9kQQ9MwAjngxjevA2bbYWVi7OMhZdEJmhoEUHzBW9hEJ
	 7kKl0MPZhNs5Qor73E/I+rp18t0FH54TSiMsOqtqlb3o0Xa1SBrhzxdRHl0MGsGsk
	 YmKV5XuMJ1Onmqks5g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MysRu-1yZKSa2Pti-015chs; Tue, 15
 Dec 2026 16:43:18 +0100
Message-ID: <e0d4bb6f-d801-480b-819f-5eb7af3c0f6b@gmx.de>
Date: Tue, 15 Dec 2026 16:43:11 +0100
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
Subject: Re: [RFC 0/1] hwmon: (hp-wmi-sensors) Support autoloading
To: Sebastian Englbrecht <sebastian.englbrecht@kabelmail.de>, james@equiv.tech
Cc: linux@roeck-us.net, linux-hwmon@vger.kernel.org,
 platform-driver-x86@vger.kernel.org
References: <20240318215732.322798-1-W_Armin@gmx.de>
 <d1437585-659e-444d-b395-ea3f4c48918d@kabelmail.de>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <d1437585-659e-444d-b395-ea3f4c48918d@kabelmail.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:aCx811rA0am+Q/GLQR6QUQN7bpRHd9PyyU6p0Y47YcydlHAaXVQ
 5boJHQpUKq/eelehaODUsQyltWAJiTBv9hUN0gIxhi5Fq/7R9zjeF1dzQuSJmRhm6hsVicX
 F4f4geInKi1a+sDbTK1ZiljKxGAKB+wv1GYKDqoqjy7yiWRAeZYH9j1orMLQS06esZZVQla
 szVcnjX1cdJn+Dei3mpEg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3oWC3klvnNk=;pO8cMFA8BLDEZABvsJMroswc+28
 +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

Am 12.12.26 um 22:19 schrieb Sebastian Englbrecht:
> Hi James, Armin,
>=20
> replying to this old thread with a data point, in case the event GUID
> handling in hp-wmi-sensors gets revisited.
>=20
> Machine: HP EliteDesk 805 G6 Small Form Factor PC (board 872B, AMD
> Renoir), BIOS S09 Ver. 02.19.00 (07/03/2025), kernel 7.3.4.
>=20
> The firmware exposes two separate PNP0C14 devices:
>=20
>  =C2=A0 \_SB.WMIV
>  =C2=A0 =C2=A0 5FB7F034-2C63-45E9-BE91-3D44E2C707E4=C2=A0 "PV"
>  =C2=A0 =C2=A0 95F24279-4D7B-4334-9387-ACCDC67EF61C=C2=A0 event, notify =
0x81 (hpqBEvnt)
>=20
>  =C2=A0 \_SB.WMIS (_UID 3)
>  =C2=A0 =C2=A0 8F1F6435-9F42-42C8-BADC-0E9424F20C9A=C2=A0 "AE", 6 instan=
ces
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (HPBIOS_BIOSNumericSensor)
>  =C2=A0 =C2=A0 2B814318-4BE8-4707-9D84-A190A859B5D0=C2=A0 event, notify =
0xA0
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (HPBIOS_BIOSEvent)
>  =C2=A0 =C2=A0 41227C2D-80E1-423F-8B8E-87E32755A0EB=C2=A0 "BC", 8 instan=
ces
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (HPBIOS_PlatformEvents)
>=20
> The _WED of \_SB.WMIS returns entries from EVNT, which contains
> "Thermal Caution", "Thermal Critical", "Hood Intrusion" and fan
> "Speed"/"Stall" events, and WQBC (HPBIOS_PlatformEvents) dereferences
> into the same EVNT package. So, like the ProDesk 405 G6 from
> lm-sensors issue #471, this machine reports sensor events through
> 2B814318-4BE8-4707-9D84-A190A859B5D0 and not through
> 95F24279-4D7B-4334-9387-ACCDC67EF61C. Since hp-wmi-sensors only installs
> its notify handler on the latter, alarm and intrusion events would
> never be seen here, even with the driver loaded manually.
>=20
> The six numeric sensors are four tachometers (RPM), "CPU Temperature"
> and "Chassis Temperature". WQAE obtains the values through a software
> SMI (GSWS 0x5E).
>=20
> Out of the box, hp-wmi is autoloaded on this machine and
> hp-wmi-sensors is not, so no fan or temperature readings are
> available.
>=20
> The DSDT is attached (xz-compressed binary, "iasl -d" to decompile);
> everything above is in there. I can't test patches on this machine,
> but the DSDT should be enough to check the GUID layout.
>=20
> Thanks,
> Sebastian

Hi,

the fact that HPBIOS_BIOSEvent uses a different GUID on your device is=20
interesting, unfortunately this implies that we will need support for=20
decoding BMOF data inside the kernel for properly supporting this :(

Maybe we can sidestep this fundamental problem for now by bundling both
GUIDs and determine the actual event type by looking at the event=20
payload (ACPI buffer vs ACPI integer).

Can you test patches?

Thanks,
Armin Wolf

