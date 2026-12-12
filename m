Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108938;
	b=mJJKv43okahMbJBMA3VXLUQHSad+hiL0uiC9LE643adASaBkASS8AOtPfffx32Ea3SZa
	 fI2xTt5Cm21j8Qk2GWMGPfWT89m1K+zN7d0uZaG6Em7lTVQuuEZNshB7c7odO/0zMGHye
	 sO8Mhowts2ct7FFGV5po3SA2b2Elg+WUyCJnX17u5WZJ9cOKpAy3wQ6rdNEDi832PJ6mi
	 Es9Hn1bO7G+Qh59XmkGK9MyeQo+yvAyoFgHkTQI9RJXsFt0FKUkFqKQLRxf2udD/0NFAn
	 hImQ/ze+n6NOtyyGGYzKJp2Cb7teFlp/dPsfKV1IMtYpYSCyFens+1Jih03c8rTlztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108938;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=wdzOQ0E2rTw2xC+zaFaKGX51+cog8JZ+l0fEKwVv17I=;
	b=hchTIEwUQ0SxisoFMRVpLZmUYpZy0QkMLUMpcZ4HW9Ide9OgL81aDZOsGddfB6RI8nju
	 BNTasbatevna97tylUKgEBRDkYbdATphsyA89AIcGImVIkc10biR99A/zcxLnVqq4vkte
	 w8HO+lubHK53VfDefcQuPIalh6hYETqf2ffi+Pxo18GfLmqysb1qusoos8u+OhVZRxDAx
	 TinAs+Z1E0s1LxGEa/TX0c1tP7szTiz2/8syc0/xg2DXuXlOGGPke6PzW6lSh2PbE8zyt
	 FLFXXTCmV74IJ5QGQPw68JJSC9hzXyEnxHitkxkyLZsi05RCdFQ4UkLUm30eTscfAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=A6HFcDcC;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F96606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 20:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=A6HFcDcC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797108932; x=1797368132;
	bh=wdzOQ0E2rTw2xC+zaFaKGX51+cog8JZ+l0fEKwVv17I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=A6HFcDcCJofmgrXhjuRz8xab9WaCTeuqErJLdl6zDFWgaaPLDNnqI+fWpC1qgzVKv
	 bCFfpELwvzf5Vym/4aULhjz41hFUPBAL5uRE5hbAPr6YlM8mi2rfCvyP0zbGtbp0gs
	 5XkNV+aNHPoXLl8WZNhCpY3HLVWsZhKZEEMQgg6feKOLt7ze39Ocdtx8utPsZMz7Vl
	 e04F5XCIva5zPFHqJa0dWtZsYvSylMC6epm20SXUefZnXoMVncw4Xj9czZaBS/dCwf
	 wnTgzUPse6fntle0Kn3IXyxAI0JN6h+K39ZGJ+IaYmM7iHtyASh7GfkrqqJg673iW9
	 BYKOnM0ghAm2Q==
Date: Sat, 12 Dec 2026 20:55:25 +0000
To: hejtmanek.jaroslav@gmail.com, Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan via pwm1_enable
Message-ID: <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev>
In-Reply-To: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com>
References: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: e0999e221d27eeb67bcd62137530c69f04def0bb
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------9e37b2592344575408c5b32b6afc923fed17f4bb6549e486a28c52729159847c"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------9e37b2592344575408c5b32b6afc923fed17f4bb6549e486a28c52729159847c
Content-Type: multipart/mixed;
 boundary=dbb7ee614dd2851c25aea5f04279d2f1ebdb1ad7dcaa16d02e2a3f2333f4
Message-ID: <7e8b178e-64c7-47ff-b91e-2446bf5b96f9@ghoul.dev>
Date: Sun, 13 Dec 2026 01:55:17 +0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86: asus-wmi: support Vivobook full-speed fan
 via pwm1_enable
To: hejtmanek.jaroslav@gmail.com, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
References: <qsCQw_FYrjnmJdsLJUZtsj2_hlnm0s1rElMwCO-y054EE6-G3Z-rSs8Pl-ljolLii0U0j0V7ZKWo2PoHCugwxA==@protonmail.internalid>
 <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com>
Content-Language: en-US
From: Ahmed Yaseen <yaseen@ghoul.dev>
In-Reply-To: <20261210-asus-wmi-vivo-fullspeed-v1-1-e637b66da9ee@gmail.com>

--dbb7ee614dd2851c25aea5f04279d2f1ebdb1ad7dcaa16d02e2a3f2333f4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jaroslav,

Thanks for the patch. I have a few questions I'd like to go over first.

On 12/10/26 17:30, Jaroslav Hejtmanek via B4 Relay wrote:
> From: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
> 
> On ASUS Vivobook 18 M1807HA, DSTS(0x00110013) reports CPU_FAN_CTRL as
> present so fan_type is FAN_TYPE_SPEC83 and hwmon exposes pwm1_enable,
> but DEVS(0x00110013) returns ASUS_WMI_UNSUPPORTED_METHOD (-ENODEV) for
> both FULLSPEED (0) and AUTO (2) writes.
> 
> Meanwhile, the Vivobook throttle thermal policy device (0x00110019)
> accepts a fourth mode 3 ("Full-Speed") in addition to 0/1/2:
> DEVS(0x00110019, 3) succeeds, DSTS(0x00110019) latches 0x03
> (0x2a070003), and fan1_input ramps past both the balanced (3600 RPM)
> and performance (4200 RPM) ceilings to 4900+ RPM.

I'm curious how you stumbled upon this. Where did you find that writing
3 has a Full-Speed mode for this device? And can we be confident that
this would be the case for all Vivobook devices?


I looked at a Vivobook ACPI dump from our reverse-engineering repo [1]
and according to the Vivobook model we have there (K6602VU/VV), I can't
tell if the EC does any sort of validation for this value. I can see
that it writes the byte to EC and then reads it back, so the read-back
may succeed for any out-of-range value (and it may not necessarily be
working the same for every Vivobook). I don't have a Vivobook and I
can't test this myself, but you could see what read-back returns if you
attempt to write a number greater than 3.

1: https://gitlab.com/asus-linux/reverse-engineering

> 
> In pwm1_enable_store(), when DEVS(CPU_FAN_CTRL) returns -ENODEV on a
> machine using THROTTLE_THERMAL_POLICY_VIVO, fall back to:
> - writing mode 3 and verifying the low byte via DSTS read-back for
>   ASUS_FAN_CTRL_FULLSPEED (0), protecting older Vivobooks that ignore
>   or coerce mode 3;
> - re-applying throttle_thermal_policy_write() to restore the active
>   platform_profile mod
e for ASUS_FAN_CTRL_AUTO (2).
> 
> Reset the cached fan_pwm_mode from FULLSPEED back to AUTO whenever
> throttle_thermal_policy_write() runs so platform_profile switches stay
> in sync. Existing ROG and Vivobook machines with working CPU_FAN_CTRL
> writes keep the exact previous path unchanged.

From what I'm understanding here, ASUS is sharing the same firmware
value for both the fan setting and the power profile. So by setting
pwm1_enable=0 I'd also replace the active profile, and vice versa. So
you make up for this by changing one when the other changes, so that the
values agree.

I'm not sure how I feel about pwm settings affecting the active power
profile. It's not good behavior from the userspace perspective as I see
it, and if ASUS is sharing the same firmware value for these, then the
fan setting is tied to the power profile, and the kernel should not
present them as 2 things that secretly change one another. I'm not sure
if that fourth Full-Speed mode affects
 power in any way. Could you check
if mode 3 affects CPU power limits and compare it against other modes?

Best Regards,
Yaseen


--dbb7ee614dd2851c25aea5f04279d2f1ebdb1ad7dcaa16d02e2a3f2333f4
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - yaseen@ghoul.dev -
 0xDFDE6725.asc"; name="publickey - yaseen@ghoul.dev - 0xDFDE6725.asc"
Content-Type: application/pgp-keys; filename="publickey - yaseen@ghoul.dev -
 0xDFDE6725.asc"; name="publickey - yaseen@ghoul.dev - 0xDFDE6725.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0dHBzOi8vZ29w
ZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuMTAuMAoKeGpNRWFYTGVBaFlKS3dZQkJBSGFS
dzhCQVFkQUNHWXFjVVhwVExIbXRQYnh0cDVpalJKUk9CMXdUMnJjd25mNwpNaVhESWZUTkkzbGhj
MlZsYmtCbmFHOTFiQzVrWlhZZ1BIbGhjMlZsYmtCbmFHOTFiQzVrWlhZK3dzQVJCQk1XCkNnQ0RC
WUpwY3Q0Q0F3c0pCd2tRTzdpQjNmRXl2MlZGRkFBQUFBQUFIQUFnYzJGc2RFQnViM1JoZEdsdmJu
TXUKYjNCbGJuQm5jR3B6TG05eVo2S1F6VTl2RENrcE9xSEpXVnpUYkgvRTdNaERoeW1qL2VPUUpl
Mkgxdk9tQXhVSwpDQVFXQUFJQkFoa0JBcHNEQWg0QkZpRUUzOTVuSmFpZU9qM0NHbXhNTzdpQjNm
RXl2MlVBQUZSa0FQOU05TDM1Ck05c3l1UExMNlBac0Y1djB3UWNCVnkwblZJYlpqbWduSlMzL2R3
RC9WUWtsUTRCNkd1VGw0VnlKaDVmS2U1TEUKZjJ6R3FGNkxMRkpmeUw3MDZBWE9PQVJwY3Q0Q0Vn
b3JCZ0VFQVpkVkFRVUJBUWRBNGZZR1BYTnhmMEpMUnJPYgo4ZVcwU2N6Mjc2aU5aYTZmeENkV1dB
YXdQMFVEQVFnSHdyNEVHQllLQUhBRmdtbHkzZ0lKRUR1NGdkM3hNcjlsClJSUUFBQUFBQUJ3QUlI
TmhiSFJBYm05MFlYUnBiMjV6TG05d1pXNXdaM0JxY3k1dmNtYzBERFB5aFduMC80T2QKVlFxb25L
K2cyaE5KL1NyVVFVbW4zZHp5VFprRThBS2JEQlloQk4vZVp5V29uam85d2hwc1REdTRnZDN4TXI5
bApBQUJYUEFFQXFOTGI4SFR0VnFBYk0xSUpCdm1jdVdOTHR0cmpHMVpacG5ScWd4YTI0L0FCQU9M
dTFxc2ZOWVdXCjZUQkFNcFhUdmJaNVlSYjNzaXluR21XeUJuR29KZElKCj1MelFFCi0tLS0tRU5E
IFBHUCBQVUJMSUMgS0VZIEJMT0NLLS0tLS0=
--dbb7ee614dd2851c25aea5f04279d2f1ebdb1ad7dcaa16d02e2a3f2333f4--

--------9e37b2592344575408c5b32b6afc923fed17f4bb6549e486a28c52729159847c
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsdtLsJEDu4gd3xMr9lNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmfxd/1Vz6fW6oUZqIOri4khFiEE395nJaieOj3C
GmxMO7iB3fEyv2UAAMfXAP4mOjb1T6TUmz4UJIXEdTgNK580NfiNIsVH/ANQ
LTvadQEA8Ce+PgkPMjmLh9xRD0JYIkx/POOcWbNqAHSTRxHDswE=
=ps/k
-----END PGP SIGNATURE-----


--------9e37b2592344575408c5b32b6afc923fed17f4bb6549e486a28c52729159847c--

