Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611252;
	b=cWIVPqQPdiiJJVnkE8zUdGQBqU2MFeElVBQVm1muCfE8Ri9ZEE97XJWd6W+q38RRlopu
	 cZbnfxhwZ4hPky5y3n1D4Y9C9p4n/CNRLNPrzbi01OcY2LfKJsaBqADcFneGEg5eC7F+j
	 KGl4ogTLte1dOhKCxjCA7DEyML9YXnpTTHz+Xf9G+5GMeXqlHLvhrU8K7wJk6yy/TprBo
	 XCSaajPGE7ZzoRjFzIFqySoymIYPfsVFsXrDOBRWN3p1Sq4lnNIixEQlNNBUAcDfO/Bnt
	 +Mfw3vcYpaTngTgBEYrJDmfP+p39B2SPtgGlzZOG2YCe3NiHokF4xqCjkJHjPlELIHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611252;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=S57vrf9fn6fRIxINAC65gDEvF4/pdsK50EFkxKZiz+k=;
	b=nIqEzGHoxuMOJEDlQrRoeL1bBrieIufqX4WrPqvqyDKGW8HrWIvNtrEZFhW24ldW3rxD
	 AE6v+fyznve0+dSOpt6z1qQHhl66B2ZIKRHN5oouTkhkvwaMLwH33vk0X+N9CR26mYrs9
	 srIbv4CFe7f4sQGrJJxRKdpBqCJNynjzNgE6hA20a3JA9Ux9NE3Y/YHvHl/x2cPPJmzki
	 0yMSnb+nSIh5pfUDXHs3tArxnBiwxTST3z6FNXrMNWLXwbjvvu2KWPBgeIJgixTBWjO6k
	 R46a0dszQG52vSqNJxIoSmZ0I+HyOuFWSXah0GBX2XPrEaipm3mIafxZfYZ8SCsSEpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=F9WUzt7E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47833606A683;
	Fri, 18 Dec 2026 16:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47833606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=F9WUzt7E
ARC-Seal: i=1; a=rsa-sha256; t=1797611240; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZbPtqRRW8+31oRVK5jy2Alpi1m1WKBYe1KHivzzUqoVfDV/0kv5tTyS45fRR3pyN90pLUy2ds0Y1Dp7m0UeT0vYca2u0vog5r59/Gpp0lKDFREz9J8HURaR1sbji/0L9tQrNZdc+hhdGTwOHsoNbisdwTOd/dUXeSwGsClOyohs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797611240; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=S57vrf9fn6fRIxINAC65gDEvF4/pdsK50EFkxKZiz+k=; 
	b=MGUgSVQEJ0aa5eCVjVpkVgzTnQRTzetlcM90PoruF2mofXoIVqvPj8jOB2QN/4zQBx8fs+ns3H6aJDZidYVj+5QWhyAql9mA2xKHMG3N+dPgxej5y97FH/HLTmGvYTQPzVCQJ0KpMNnb7XBytAI/7NZnnwe467WeSAS9JtMyNrM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=F9WUzt7EaSkPVZ8GDg4B6S8TZUUxITwSIPxnJIePn7329trkRbczxFVupJmEsZRC+KRih6uRtoLeiVbbLz5i+6Zw8gRy62WqT8RoA2TzyW8NTNsUpH/4yoxwYve711V2pDzIGTWlE155IiVwHcY7t6K5Jb57wS7qDLHr7e9HCbEX22J94MRjejGGnW3BwXCNCldrVDdZBKuNnkpGGX9WcjPIvqVt0RjI0VblS+qGKPMwZlNsdqTKX3NlPVI3gvsDVIgA230i0uVaBhX7okOEQO7sWWghp6XaAYrAaK3aZvoiJLc5Mp9FCeYR6n6oU7CuY5aPnNNyWw3V8J8JfKiYBA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=S57vrf9fn6fRIxINAC65gDEvF4/pdsK50EFkxKZiz+k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179761123990470.22389439180483;
	Fri, 18 Dec 2026 08:27:19 -0800 (PST)
Message-ID: <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Jia Ston <ston.jia@outlook.com>, Mark Pearson
 <mpearson-lenovo@squebb.ca>,  "Derek J.Clark" <derekjohn.clark@gmail.com>,
 Hans de Goede <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Punnay Sharma
	 <punnaysharma805@gmail.com>, Aditya Dash <mradityadash@gmail.com>, 
 "platform-driver-x86@vger.kernel.org"
	 <platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"
	 <linux-hwmon@vger.kernel.org>
In-Reply-To: <179757393008.187073.10858116710642468145@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 00:22:09 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Jia,

On Fri, 2026-12-18 at 06:05 +0000, Jia Ston wrote:
> Hi Mark, Derek, Rong, Hans, and Ilpo,
>=20
> We are working on transitioning LenovoLegionLinux (LLL) to use the
> mainline drivers/platform/x86/lenovo/wmi-* interfaces on modern WMI-based
> Legion laptops so that users on recent kernels no longer need an
> out-of-tree kernel module.
>=20
> Looking at pdx86 for-next, lenovo-wmi-gamezone, lenovo-wmi-other,
> lenovo-wmi-capdata, and lenovo-wmi-events already cover thermal profiles,
> CPU/GPU power limits (firmware-attributes), battery extensions, and
> per-fan RPM monitoring/targets (hwmon).
>=20
> The two remaining WMI features that still force Legion users to keep the
> out-of-tree legion-laptop module are:
>=20
>   1. Fan full-speed toggle via WMAE (DC2A8805-3A8C-41BA-A6F7-092E0089CD3B=
)

Please do not reference a WMI method with its ACPI object name. It's not
guaranteed to be the same on different firmware. Referencing them with
MOF class names is preferred.

>   2. Multi-point fan curve table via WMAB
>      (92549549-4bde-4f06-ac04-ce8bf898dbaa) paired with
>      LENOVO_FAN_TABLE_DATA (87FB2A6D-D802-48E7-9208-4576C5F5C8D8)

AFAIK, there is already ongoing work for them.

>=20
> Before preparing and testing patches against pdx86/for-next, we would
> appreciate your feedback on the preferred architecture and hwmon ABI:
>=20
> 1. Fan full-speed (WMAE feature 0x04020000)
> -------------------------------------------
> In drivers/platform/x86/lenovo/wmi-other.c, LWMI_DEVICE_ID_FAN (0x04)
> currently implements LWMI_FEATURE_ID_FAN_RPM (0x03). Many Legion firmware=
s
> (e.g. Q7CN, Q6CN, QNCN, S2CN, N0CN, NRCN, KWCN) also expose feature 0x02
> (attribute ID 0x04020000) via LENOVO_CAPABILITY_DATA_00 and WMAE methods
> 17/18 (GetFeatureValue / SetFeatureValue) to read and toggle EC full-spee=
d
> mode (EC FNST/FFON).
>=20
>   - Would exposing this in wmi-other.c via standard hwmon pwm1_enable
>     (0 =3D full-speed, 2 =3D automatic EC control), gated by
>     lwmi_cd00_get_data(cd00_list, 0x04020000), fit the existing hwmon
>     design?
>   - On several firmwares (e.g. NRCN20WW, Q7CN, QNCN), enabling full-speed
>     only takes effect in Custom mode (0xFF), while disabling works in all
>     modes. Should the driver reject enabling outside Custom mode (via the
>     lenovo-wmi-gamezone thermal mode notifier) while always allowing
>     disabling?

(+CC Vladyslav)

See the thread at
https://msgid.link/20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd=
16@gmail.com

>=20
> 2. Multi-point fan curve (LENOVO_FAN_TABLE_DATA + WMAB)
> -------------------------------------------------------
> Modern Legion Zone v3 firmwares expose:
>   - LENOVO_FAN_TABLE_DATA (GUID 87FB2A6D-D802-48E7-9208-4576C5F5C8D8):
>     per-(mode, fan_id, sensor_id) rows containing a 10-entry RPM ladder,
>     temperature axis, and current_fan_{min,max}_speed. Custom mode rows
>     use mode 0x100 (for GameZone 0xFF) and Extreme mode rows use 0xE1
>     (for GameZone 0xE0).
>   - LENOVO_FAN_METHOD / WMAB (GUID 92549549-4bde-4f06-ac04-ce8bf898dbaa):
>     Method 6 (Fan_Get_Table, taking two zero bytes) and Method 5
>     (Fan_Set_Table, 64-byte buffer with thermal mode at byte 0, FSID=3D0 =
at
>     byte 1, length at bytes 2..5, and 10 speed values at offsets 6+2*i).

(+CC Punnay, Aditya)

See the thread at
https://msgid.link/20261214044540.215275-1-punnaysharma805@gmail.com

>=20
> One critical safety detail observed on hardware (e.g. LPCN59WW, Q7CN):
> these firmwares interpret the 10 table entries as discrete level indices
> (1..10) into LENOVO_FAN_TABLE_DATA, NOT percentages (0..100). Writing a
> percentage value above 10 can trigger an immediate thermal power-off, and
> firmware enforces per-point minimum floors (1,1,1,1,1,1,1,1,3,5).

What about other devices? Do they expect percentage values?

>=20
> Questions on architecture and ABI:
>   - Should LENOVO_FAN_TABLE_DATA be added as a new component type in
>     wmi-capdata.c (alongside LENOVO_FAN_TEST_DATA)?

Yes. In this manner, it shares most infrastructures used to pair wmi-
capdata with wmi-other, many of which are necessary for faulty devices.

>   - Should WMAB (92549549-...) live as a separate WMI driver (e.g.
>     lenovo-wmi-fan) bound as a component, or extend wmi-other.c?

See my reply to the thread above.

>   - For userspace ABI, is hwmon pwm1_auto_point[1-10]_pwm (mapped safely
>     to levels 1..10, gated on Custom mode + valid LENOVO_FAN_TABLE_DATA)
>     acceptable, and is there a preferred way to expose the per-level RPM
>     ladder to userspace (or should hwmon expose RPM auto-points directly)=
?

It makes more sense to map the target RPM of each level, instead of each
level index, to pwm 0-255. See also my recent series
https://msgid.link/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe

Thanks,
Rong

>=20
> We are happy to implement, hardware-test, and submit the patches once we
> align on the direction.
>=20
> Best regards,
> Ston Jia
