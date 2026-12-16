Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449316;
	b=GWPEMFoi8GwSEMeysYyyCpPfqVMiPXnlKTZfirHkU8kki8i+H6HPPxJ5BqQyWVnWmVuM
	 kKz+8Af58+S0no3QAjE2AxR/rAjNuVfYrxIdmV4DHrPizelyWTdjr1/xBCdnX9rZoKZCD
	 7nkuzStUOrHJthrEjNOPlIZfMvH/IpsjzX500BPPGhXoegkvILlD8Q4J/sRKQkc5D/EY8
	 2821xiGh0XCgDdH34KD4d0p2XtpmmW6SCvBg82DMykmSR7CxO5I3bt+MCz3VRBj6PNClM
	 /YBngV1NWMcSIap6Mr1eYAwYeBwyKs+Sk/lP828Ly9p+17P2H0CKx8S96/4JX4L1jhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449316;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=A5D+VpoexA4sN33lO+haPH8YpruV5wA2dXMB09WjbY4=;
	b=fTW209v2Z4nzs1WwK9P/53jbnLJEmeGu/OUGd+E36FDCPJbN0kfyaPWWw5qeFslvZAYl
	 KyOrdougawI8AJbP4b+mpaNO9B/tuzsU30QnakBkGtdYy8W7wxcp6pAt5vaR+C8eBsrtz
	 9iBIG7+SLQ1IX4d1UAylKUsWgWRClzb73lSdY3hEIrFTSM03Y+y27Ex0ahaL2ymmzebP2
	 l5CpvKgh/A70WYJE5sd+f4qemOUE+GJRs0rdWu8WCX6B/xzGg9d3TYXXHTEBZy61NrY6c
	 QA/9UikQsmg11IOFKbJZdSevhZBk445e9+XFZWOBRGcvPT+BvbEDIz0P4zUoMrhjgSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=AV4JZcjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7719606A321;
	Wed, 16 Dec 2026 19:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7719606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=AV4JZcjk
ARC-Seal: i=1; a=rsa-sha256; t=1797449286; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=QXdDcwlqIYagar4QLI1fiBcIGTkeFlHeXDufCqNSm3PBAwp7R0GB+iALZqxYWb4H745xN0e102S8fBknVrgUWIw5XJybO555oefi+DwcAgJZXmd5q7fqfqXkHjxrL3Fx0MrbYj4dID90xGdxW3b3/gYdG2xZhzyh0sUhgh/9p3A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797449286; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=A5D+VpoexA4sN33lO+haPH8YpruV5wA2dXMB09WjbY4=; 
	b=EE/+2W7evpCzoK/JZaiL2AIAsciJ5WSM0SoSZJbKa5QL2Rr0eweMKBDgN7/5eRGQRQ7cZ0cumXUxKOFTrW3tOMzZoYjWVImbX+gkttXkoTs8iPoHEUOWxsubQzrIpYqVWIM7JaWzkL6KWS/xlWWmucDrUClsPbKEX0Cq9nrJB+8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=AV4JZcjkcSwbuDDRVcmy4V6KHGtvpP9pUSxPkZFg55o0xJKJMHe/w8fRgOlQkZ9RZFfGObpxqEhyt2obxRX0qlln29P1o+ajQXwuOOlS77r2z16k5DqKlcFudOEmK1N84v+sXs311sFoXHYX2ZhRCWAotggNQQVm3We3wMNlxsb4BcoOsA2x5feD3TnBJ1A4wZYE61xiZyKN82RS1+ixuNWLSSH6CSRj13jPWFGiXMcDeHJeblb57//h21AKI42FqFi/XVG12SXsS3wZbeRHN/8vx3LOT5xeDhbkVNaMerFdG+NDfZ+/8oMYvl1DXTqGKcO0sFS5vXFxCBV2cfyahQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=A5D+VpoexA4sN33lO+haPH8YpruV5wA2dXMB09WjbY4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797449285153838.3661149666247;
	Wed, 16 Dec 2026 11:28:05 -0800 (PST)
Message-ID: <0cc77016c10761c7c007507eaf996df4b8a6a669.camel@rong.moe>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan
 reporting and add simulated PWM control
From: Rong Zhang <i@rong.moe>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"	
 <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Armin Wolf
 <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan	
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
 platform-driver-x86@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Gabriele	 <rocchiagabriele@proton.me>, Aditya
 Dash <mradityadash@gmail.com>, Antheas Kapenekakis <lkml@antheas.dev>
In-Reply-To: <20261214044540.215275-1-punnaysharma805@gmail.com>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
	 <20261214044540.215275-1-punnaysharma805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 03:22:58 +0800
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

Hi Punnay,

Thanks for working on this.

On Mon, 2026-12-14 at 10:15 +0530, Punnay Sharma wrote:
> Hi Rong,
>=20
> I'm working on read-only custom fan curve support for Legion/LOQ
> machines. Your series overlaps with it, so I'd like your input before
> sending mine.
>=20
> My series is based on review-ilpo-next (98cb5733b225). It adds
> lenovo-wmi-fan, bound to the Fan Method GUID
> 92549549-4BDE-4F06-AC04-CE8BF898DBAA. It only reads the curve:
> temperatures from Fan Table Data (87FB2A6D-D802-48E7-9208-4576C5F5C8D8),
> fan levels from Fan Method method 5 (Fan_Get_Table), and the active
> thermal mode from GameZone method 55.
>=20
> The series modifies wmi-capdata.[ch], wmi-gamezone.c, wmi-helpers.[ch],
> lenovo-wmi-gamezone.rst and lenovo-wmi-other.rst, and adds wmi-fan.c
> and lenovo-wmi-fan.rst, along with the build and maintainer files. It
> doesn't touch wmi-other.c.
>=20
> The overlap is with your patch 6/6. My driver exposes read-only
> pwm1_auto_point*_pwm and tempN_auto_point*_temp on its own hwmon
> device, while yours exposes pwm1 and pwm1_enable for the same fan
> through lenovo_wmi_other.
>=20
> This causes three issues: the curve points and their PWM controls end
> up on different hwmon devices; your PWM scale (0-255 mapped to
> fanX_min..fanX_max from Fan Test Data) isn't available to my driver
> because Fan Test Data belongs to lenovo-wmi-other's aggregate, giving
> the same fan two PWM scales; and in your manual mode, the curve is
> inactive but a separate driver can't see that state.
>=20
> Derek suggested putting curve support in lenovo-wmi-other:
> https://lore.kernel.org/all/CAFqHKT=3Dozs1i1GwTwhh_A3DQauvn78cL8GHvJJGz+a=
rRsZ=3D1Vg@mail.gmail.com/
>=20
> I chose a separate driver because the Other Mode dumps I checked
> expose no Fan_Get_Table method (newer ones handle at most 17, 18, 19
> and 99; on older ones, id 5 is a different function). So something
> needs to bind the Fan Method device either way. Antheas also suggested
> a standalone driver:
> https://lore.kernel.org/all/CAGwozwFNanrMj4TG1LuxQmRzVXfqc-3Veridf_Xy73De=
OO8k8g@mail.gmail.com/
>=20
> I see two options:
>=20
> (a) Keep lenovo-wmi-fan standalone, with its own hwmon device and no
>     pwm1_enable.

It can't be standalone from the very beginning. Two separate drivers
controlling the same thing are by no mean standalone. It's mandatory to
deconflict them in this case.

OTOH, supporting pwmX_auto_point* with no pwmX[_enable] channels is very
weird, so I believe my series should also help the driver achieve better
semantics.

>=20
> (b) Expose the curve as auto points on your lenovo_wmi_other pwm1.
>     lenovo-wmi-fan would read method 5 and pass the levels to your
>     driver through a notifier (like the thermal-mode path) or a
>     component. Fan Table Data would join your aggregate too.

Hence, I prefer this approach.

I believe it's not viable to implement it as a notifier, as doing so
prevents us from testing the sanity of the fan curve before hwmon
registration.

With wmidev_exists(), we can get rid of the DMI quirk table and register
lenovo-wmi-fan as a component. In this manner, lenovo-wmi-other can call
lwmi_fan_method_get_curve() to determine the sanity of the fan curve
before exposing relevant attributes.

>=20
> I'm fine with either. If you prefer (b), should I wait for your series
> to land and base mine on it?

Yes, you'll need to rebase yours on top of mine.

Note that you don't need to wait for mine to *land* as long as yours
properly declares mine as a prerequisite. You may want to use `b4' for
this use case.

Thanks,
Rong

>=20
> The work builds on Aditya's RFC:
> https://lore.kernel.org/all/20260821214728.87773-1-mradityadash@gmail.com=
/
>=20
> Aditya's family survey:
> https://lore.kernel.org/all/53842308-7AA5-4885-94D9-527F6140CA6C@gmail.co=
m/
>=20
> Rodrigo's method 6 capture on a LOQ 15IAX9:
> https://lore.kernel.org/all/DS0PR18MB5477DEB7537E814909B41586DBB22@DS0PR1=
8MB5477.namprd18.prod.outlook.com/
>=20
> Your RFC reviews:
> https://lore.kernel.org/all/f0a05df88c4e0ea2f9b7680b24a94c227e5375e1.came=
l@rong.moe/
> https://lore.kernel.org/all/3dca1e1efa285d8644b8ac681a5fb41742ce06a6.came=
l@rong.moe/
>=20
> Vladyslav's series:
> https://lore.kernel.org/all/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99=
106e414897@gmail.com/
>=20
> Thanks,
> Punnay
