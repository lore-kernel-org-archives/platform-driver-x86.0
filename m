Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672060;
	b=rO1Whm5WsmpFqrmAh0UIlzcgb59/vrxzLmWHKiognnbYN6wNMYKwTG6Zjc/jLog/bme/
	 4z94Oyg0CIlBecvHbcj5fU3QDohBVkPVImH9vG29+Stu/x21EPd+J7VeD+ZRG40ikYpBy
	 X5Ix0ZvIQnH2++7Nnlmx6bBKpGwLL+a/kz5g1Y+T6kxsHh+lBh48CeJribN6vYTYJ5SRD
	 kV0TGOZUdF6K4v3Ejr+87sm2/x8fxp+l/NLooNLfFn/C7EKeJVyY8HCZ8tG//YJziGGIn
	 LT+EzoTl8DDlLAqy8mwlDpecLpx4iU1NGdaI7+RWqtaJH/QfcsjQK1wDQ5/RDuYdoow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672060;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=kpiNSz+5mhaONYGKudPPs3Jc1ztW3vWJfZ5GWMIkz84=;
	b=Utv0Po/76g8uvU6sfCbl2v5R+vytdJmS3DltmHLxFLcyIeqXSKtoVc80rPOKqu0+Q53k
	 +DHAxoi8+Fg0TgIEnZSIYaRmgtSxRcmDUEH2xWeD77a8ZGJKF58BfZveIUBsi39siAKQB
	 VN1xqZUkTzFOuITbjiGVkgYgoU5uyxj+OwNBlJv4/vZuO30tGRTzwLh0DIvyxUxtjwBdQ
	 oZIVZHgvfrSCqmPV1KT+FuG4CeSWbyncW0FdaQ3aU2BpretXB5UqSJ21qTsIxlJIO/PDO
	 TCBilWTYc2lcbaTqdmZlB/91Ywj2XdEbyWs9xpCUQ7JWLpqCUkZNVZ32I91Lse0/93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ebj799Ni;
	arc=none smtp.remote-ip=95.215.58.65
Received: from out-65.mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E080606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 23:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E080606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ebj799Ni
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kpiNSz+5mhaONYGKudPPs3Jc1ztW3vWJfZ5GWMIkz84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798672057; v=1; x=1799276857;
 b=Ebj799Niwtmzjq0xaoBwWGNsjQ8cnmt4J1yfR/q1Cezv8tncxKEC2Gu+QHDLh2yEjLgk9NuB
 Nxlhc4ymfu8hQgYU1jcd9SJaqFUBVh7MB/iuzUe1GSuRTHwd9s5y3KTfeieZoHlS2BftOfYHVze
 34fZOcuTGLj3YfgMEdnc2cMM=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 286b5354d597fb3e;
	Wed, 30 Dec 2026 23:07:37 +0000
X-Mizu-Trace-ID: 286b5354d597fb3e
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 00:07:31 +0100
From: Denis Benato <denis.benato@linux.dev>
To: Bashar Haitham Antwan <bashar.bh32@gmail.com>
Cc: corentin.chary@gmail.com, luke@ljones.dev, yaseen@ghoul.dev,
	hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org
Message-ID: <30ab44d9-6734-405e-afdc-e7603bd08e2d@linux.dev>
In-Reply-To: <20261230221906.7937-1-bashar.bh32@gmail.com>
References: <20261230221906.7937-1-bashar.bh32@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-wmi: Fix keyboard LED
 brightness-down key
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <30ab44d9-6734-405e-afdc-e7603bd08e2d@linux.dev>

30 dic 2026 23:20:22 Bashar Haitham Antwan <bashar.bh32@gmail.com>:

> When repeatedly pressing the brightness-down key on ASUS TUF A16
> (FA608UM) the keyboard LED turns off, requiring an equivalent
> amount of brightness-up key presses to turn it back on.
>
> Also cycle the keyboard brightness levels on repeated presses so both
> keys loop around.
>
> Tested on ASUS TUF A16 (FA608UM) running versions 7.3.11 and 7.4.
>

Hi!

I think this has been already solved, no? In PD/x86 at least...

Either way this lacks the Fixes tag, bit please wait to hear about the curr=
ent status from Bartuv or Ilpo... Or try that branch yourself and check.

> Signed-off-by: Bashar Haitham Antwan <bashar.bh32@gmail.com>
> ---
> drivers/platform/asus/asus-wmi.c | 10 ++++++++--
> 1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asu=
s-wmi.c
> index d116b607792f..2789431d75b9 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -4741,11 +4741,17 @@ static void asus_wmi_handle_event_code(int code, =
struct asus_wmi *asus)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 led_value =3D asus->kbd_led_wk=
;
>
> =C2=A0=C2=A0=C2=A0 if (code =3D=3D NOTIFY_KBD_BRTUP) {
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set_by_kbd(asus, led_value =
+ 1);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (led_value >=3D ASUS_EV_MAX_BRIG=
HTNESS)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set=
_by_kbd(asus, 0);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set=
_by_kbd(asus, led_value + 1);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
> =C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0 if (code =3D=3D NOTIFY_KBD_BRTDWN) {
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set_by_kbd(asus, led_value =
- 1);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (led_value <=3D 0)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set=
_by_kbd(asus, ASUS_EV_MAX_BRIGHTNESS);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 else
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kbd_led_set=
_by_kbd(asus, led_value - 1);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
> =C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0 if (code =3D=3D NOTIFY_KBD_BRTTOGGLE) {
> --
> 2.98.0

