Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647588;
	b=Twyi2AgqOBJvm42GoeBxONODeAzS2Beo5aXSsiWR52pixC411mM31qPrd/Ku0gtPz5NO
	 IbC2AHUmnfY8pYB11AkbFJmm5psVKHI1p1zn5PFXgEX2OHUUNJGWgwyFsIDSODAAt5fNe
	 Jc7dLjxk54G+Oc9hwpebuJoatVhTW8Tpk1djnCo8yIgO/ZWEPyilox10L81rG0p7tKZRy
	 l7FEyP1t7noK/m33378eel2j2t31vT/HIsA/7VGsdRhswDfya9O+8S1tUkaE63lUncfyR
	 +hhVhb9oIoRld+Ct0PXtqmEksllavMPaUnA3jyGv8IcQfEVm7PqSBAvtwjeBIdazong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
	b=uaTtOBpQW9gQcAAatz7ihvBu/UA76Wv2WCXOA3wLirB2JucAL2X6X/eHiUxiXgZvICax
	 1qMiG+EO7Ov4yUCT/i0EmKPJ92zqT1G2ZfFfcUEdcJyliLtg/LLAx3lWJF4xUX3xykQFW
	 H4pWh0hFGYsH47e53MvWA1z4gulMXjwPvlqpJQoUBjtPNMskwnkoov404RFYhDgzyv7Gk
	 cV0L14+kS4GeRoDxn8mw/c7Je+WZz7epmBBKpKbNz2Scpt1uo6kYLi0JpjGpSEpouJCob
	 6ZloeguxhZeQU/iOWYUVSkP3bRbze37qTuyMY2levVooFd6UW7YrouEcERQfZioR5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS8BGAzf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C3F606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS8BGAzf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso16160283eec.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 08:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647587; x=1799252387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
        b=rS8BGAzf88HPBzA9ypxNhZ/c1I4KwbrGcJ3V9cp80kIc8xXc+YC6O0D/vroXRgBKea
         mr2MU0O8Psxyi1tRUwLp1EYJxw+BKjz8RPVbQs5MU5xAf9gdgGpMRFWiSe9CZGCQzGxu
         1vI2mh09ibHnJ8aMoCbH2Sd8zbQBon4WCeIAsmoFKBbSULU4QzOdJrhG9j1F2XpSJcbP
         S7JYk3m+EcLXZuY4u4g/CM2X31aBQQoHhi0lvcOSBSg36XHd2EJ8JypcI+VHv87+KAxq
         f5zDWnah3vKY/9hnNS7dtDlx2XIBUjNCb5q0rfwr1i7TmP9uocZ4zvplOrg7AFL0jPGA
         XyqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647587; x=1799252387;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qy4Etwzn/9OfciMCHlK8qnwehi1zajBBuAO9HQWQRxY=;
        b=OWWqgqhEjfMyKNKtLLWUZEtF2ODRWUQeGSF/0ZBZLZCUqbtUWoRcK/zIwrwauq8Y87
         cHmhV9Sy+1I/26cH6fMxeiLwmSA3c7A23bOjhOVaml0Sgm1d+2eUDf9IeXaGBibohDVT
         EWmzICF0PL3YH/r6JMJgfvrK9vRix0h2dJ1Xq8jvy34MILNdBUNh/FQzLXLSBk7uTXNv
         l2+yvMgFUum8GfuCQp0u/djsLo9FXl5LAK7IdMIY4OJBKDwxX/bYK9LeTviIw9rnaAJ/
         uOIZ7pTKCShFJO1oj96ZQnMYqWWHlHhvnfTLbCxKJDgvK/ywHK7aDSpGVw38+DLuLbfz
         T4hg==
X-Forwarded-Encrypted: i=1; AL+hErEYx0ynhIvQdLmuD774jI/pF2mHzkAlg8jETSNPltBHoQRIaFgCDikhUqkI0zqubgHZ3oiqcV0L+atVkw+4vSSOLnq6@vger.kernel.org
X-Gm-Message-State: AB4q+uGDaEAyS53Ic0FlTUe1c22zzo1R8/dTlIXxXEVTCNg5vUoTDUiv
	N9tFTPSqH79sJyCJdNy8tcICoDzUcEfTlrCp07O7YV1jWSdrr+vX20LE
X-Gm-Gg: AZFdTZcgSr60TgnPwVv0GOZZovzWeLM9mluR+kf4JspTSUEgxE1D1JdyD/hE0vbuq3x
	GznMewf7sWNZZ4DTmeMXx7KyouXVAxdAAFgz8s5O0FqQ8qUnaEE2S70BzyhAwaOWTFyCmKJC7AL
	Zqx3EA2WCSgrg5pWpdJyTw2CMMnaB+op2L7l9d79XKJnBIcd5FkJiTGJELjqhBVUVvx6QjlLX9w
	VyYNKOtUteX3hDv5Rg1cBElsCK3Hqjfi7jn1LRXJoQvKJVJqMU+UR/bm+2JOvinUv2o9XbjlZr/
	xSdIy6z3D1BBeP9k/swTZGnQj5AOGzCksS+qbGasBz0hBVzsHcJIhlyCgUl0v85XtNfc8W4NhKM
	ta52Oq/yB6hi1LNPZ/xcxmTbNn11TUFy6qfnL5N22ER2qdsCwA6bQbgzikJWjmJTnnT0sm+j5R9
	0XN3C3VHjnE+JPwUYouopUQRIkA6XUSiXO4VfhwG0Yx7jNz879JFyGMU4a4Mrr34JD1ozYVCXcc
	uEGNrVvnsQW8FOFxN7HHGZ2Pj+/ddngc9Ie741D/D078GySgtkO0u9D475Eaol4ZcFAAFS1imdm
	8gZ5A7SND70QBTkHxurdlHxdF2j9pn3ShdzHu2C7pB3vqTdXsyYG2Mahz5Ar/oisydf9vo7ernJ
	Fl823DPZ0CyShblUImLDgUvEPmXBO51MlMvWq8zqvFSvJ
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr40498334eec.0.1798647587457;
        Wed, 30 Dec 2026 08:19:47 -0800 (PST)
Received: from ehlo.thunderbird.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm57175008eec.14.2026.12.30.08.19.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:19:47 -0800 (PST)
Date: Wed, 30 Dec 2026 08:19:45 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>, Hans de Goede <hansg@kernel.org>,
 =?ISO-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
CC: Mark Pearson <mpearson-lenovo@squebb.ca>, Rong Zhang <i@rong.moe>,
 Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_2/2=5D_platform/x86=3A_lenovo-wmi?=
 =?US-ASCII?Q?-gamezone=3A_Serialize_thermal_mode_updates?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com> <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
Message-ID: <1546EE07-F1FA-4C52-968B-5C29DBE10618@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 30, 2026 7:42:57 AM PST, Punnay Sharma <punnaysharma805@gmail=
=2Ecom> wrote:
>The driver first reads or sets the thermal mode in the firmware and then
>saves it in current_mode=2E If an event comes in between, the old mode ca=
n
>overwrite the new one, and then a power limit write is refused or accepte=
d
>by mistake=2E
>
>Hold a mutex over both steps=2E Keep the spinlock for current_mode, so
>lenovo-wmi-other doesn't have to wait for the firmware=2E
>
>Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
>Signed-off-by: Punnay Sharma <punnaysharma805@gmail=2Ecom>
>---
>I only hit this in QEMU with an added 10 ms delay=2E My laptop runs these
>WMI calls one at a time, so it's probably very hard to hit there=2E The
>Legion Pro 5 16IRX9 [1] doesn't do that, so maybe it can happen there whe=
n
>Fn+Q comes within a few ms of a profile write=2E
>
>Fn+Q while the driver is still loading gets lost, same as before=2E
>
>[1] https://github=2Ecom/hhd-dev/hwinfo/tree/master/devices/Legion_Pro_5_=
16IRX9
>
> drivers/platform/x86/lenovo/wmi-gamezone=2Ec | 13 ++++++++++++-
> 1 file changed, 12 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec b/drivers/platf=
orm/x86/lenovo/wmi-gamezone=2Ec
>index 644410ce279a=2E=2E843faf017090 100644
>--- a/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>+++ b/drivers/platform/x86/lenovo/wmi-gamezone=2Ec
>@@ -13,6 +13,7 @@
> #include <linux/export=2Eh>
> #include <linux/list=2Eh>
> #include <linux/module=2Eh>
>+#include <linux/mutex=2Eh>
> #include <linux/notifier=2Eh>
> #include <linux/platform_profile=2Eh>
> #include <linux/spinlock=2Eh>
>@@ -34,6 +35,7 @@ struct lwmi_gz_priv {
> 	struct notifier_block event_nb;
> 	struct notifier_block mode_nb;
> 	spinlock_t gz_mode_lock; /* current_mode lock */
>+	struct mutex gz_wmi_lock; /* Keeps a mode call and its current_mode upd=
ate together */

This is a bit longer than the line above it, please preserve reverse Xmas =
tree order=2E=20

 - Derek

> 	struct wmi_device *wdev;
> 	int extreme_supported;
> 	struct device *ppdev;
>@@ -160,6 +162,8 @@ static int lwmi_gz_profile_get(struct device *dev,
> 	enum thermal_mode mode;
> 	int ret;
>=20
>+	guard(mutex)(&priv->gz_wmi_lock);
>+
> 	ret =3D lwmi_gz_thermal_mode_get(priv->wdev, &mode);
> 	if (ret)
> 		return ret;
>@@ -230,6 +234,8 @@ static int lwmi_gz_profile_set(struct device *dev,
>=20
> 	args=2Earg0 =3D mode;
>=20
>+	guard(mutex)(&priv->gz_wmi_lock);
>+
> 	ret =3D lwmi_dev_evaluate_int(priv->wdev, 0x0,
> 				    LWMI_GZ_METHOD_ID_SMARTFAN_SET,
> 				    (u8 *)&args, sizeof(args), NULL);
>@@ -370,12 +376,17 @@ static int lwmi_gz_probe(struct wmi_device *wdev, c=
onst void *context)
> 	dev_set_drvdata(&wdev->dev, priv);
> 	spin_lock_init(&priv->gz_mode_lock);
>=20
>+	ret =3D devm_mutex_init(&wdev->dev, &priv->gz_wmi_lock);
>+	if (ret)
>+		return ret;
>+
> 	priv->ppdev =3D devm_platform_profile_register(&wdev->dev, "lenovo-wmi-=
gamezone",
> 						     priv, &lwmi_gz_platform_profile_ops);
> 	if (IS_ERR(priv->ppdev))
> 		return -ENODEV;
>=20
>-	ret =3D lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
>+	scoped_guard(mutex, &priv->gz_wmi_lock)
>+		ret =3D lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
> 	if (ret)
> 		return ret;
>=20
>

