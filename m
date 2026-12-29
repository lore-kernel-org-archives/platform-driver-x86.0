Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556647;
	b=i96crWMBsFJlgkyxzRRvfFgXTkLTF0CgTRx2sVm7DgRrx6pRNhx6t2buTJbR+uUU4iRc
	 I1YTFXyJ2juKZA6Edp3HOKKqCJOLysWhbq1QrMpuNruk4Wj8hVH3sRrWNN7c+lnFEk/ZS
	 +LcYbhXkQmjgGnwgvBtYKNnopwBHTh1fy2Tx3643eVpiKmlQUG8/ho8e5p06KXk5ENv6C
	 OIIF/06wd084x9v6T67/Vww/TN6xFaqhcs6PQbkhHhaNMKARLWXHER2e9U74o31EKGXFy
	 DA4jHhLO9BmA/kOUcP/uW8dPwPFcyeTRpqlib92VeqM2MKP+X0aGpa1URNeTSEPSGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556647;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=bfJ2eAIIDpk9SRBdq16Fz9AnD9TPzqezRohzMTiikeU=;
	b=lmet1JzycniAY0LFV5oMB1PpmJGmGdKGUapRE3Q62ActdVTbKP93lUWrbw548BPif7zo
	 lIWjvStJIdPBPZF0G6aQSHqbYwxc7wDNwddNWFxcGs2qC/syteNjHd2Qz7ZxfNeYEotSy
	 3/KL1O/exIOciXa/ZqyQW7QeSWsvc4gM12MVjufO11C0UechCMcS202HFIo8QrJILAeqt
	 0+wJqBK4Nkzw5QS9WNAL9rdupU8edga2tI3IlLYW5/VkQSa/QGmMITc3J/XCbY89YXrEn
	 2Yfkyyam79bXLAOC1Lxkrqci7c5dPMaKDq6EGajUS56kvBw8ut5ZqmzHVXHRvlu60CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EqCicaPy;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B19606A335
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B19606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EqCicaPy
DKIM2-Signature:  i=1; m=1; t=1798556644;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:sLROtXbfUASE5bgfr8gQKt5br0CY
   d/jirQvW0C2bprbFcUEdC8JBn3aKo+r23c2EMdFRWsZ1GM+xFiJ4L8zIHmvyXbyP1lYU+DyzMNb
   UmoudmMBPIYIJdV525CYY1dO714ixUz0EYwPl7zNJEja8m6AvMUvYK83QnSSWg0LP+NUQRBnWOI
   /My05bPuBoJrBY5wk4lwmGmpewmYDbw7Yz7pp//RsqkWjDsZ+bKveWwm7ZZgKv+kvWA7hT8UG5C
   GNquLCDGeapKmY/CgNblasnc3/B9Ni+2eYZIWdjNUpvixwKLaFqcyeTrU8V4Kjb2b0TJdf5NEA9
   WQYc6ZGBp7mFkQ==;
Message-Instance:  m=1;
 h=sha256:
   drAuTr87u/FN2rD5LBmT/oPYy5OONF282s6q+NwqSqc=:
   ZEcnIk7lm1Du1VsD7o3J/fMg3KURy3fk9/YXYRaT92M=,
  sha512:
   4v3GIMrquWbPb0RBV8HOiz9af3ARHeqb9v87FY6GynTwn37ixS0rgfQx5bbFmF/0zYJKtqtLVng/FF3dJSuvDA==:
   peaToJZj15Q4Yg/eOEp2/+V+HFbpaVn+oUBOAo5/7qT1/WbNvoAU1iBbclGQEItRCIQRYq+bgImul2U8x+gOpQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798556624; x=1799161424; i=w_armin@gmx.de;
	bh=bfJ2eAIIDpk9SRBdq16Fz9AnD9TPzqezRohzMTiikeU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=EqCicaPyXjTUa6LhYVW15hXWPmckuI6hwjUL2W0NaCuempfg/gjnLIRgP8jyjUgM
	 lT9pRSnC1rPSYGUKHhgow7ZLojyxUCA7BMkLJpprMUKLGiAH/crw/2Xu4ITkIpLos
	 4EzADmNwj92Ed1vyeMpYhDM31DpuIJ1wFX+5mI0/H/t6R0zV/PxoFQ71Dl7Zi0482
	 2FyLRqlthoZiELQ/gAYZcKMUGWXw+9qJ56m3ZrFEzH0Hx3XmwxwPaulDw4yK7bL3r
	 umorK59x58wnlagg6x8EszujXxXi1mzLZD+DeZsEG19rtgXPkKe2iiNDSCCIAd1xE
	 pb4b+paDr4LpJ7DPRg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MgNh7-1yFhhI2z79-00ps9S; Tue, 29
 Dec 2026 16:03:43 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v3 2/2] hwmon: (hp-wmi-sensors) Enable support for autoloading
Date: Tue, 29 Dec 2026 16:02:17 +0100
Message-ID: <20261229150337.21311-3-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229150337.21311-1-W_Armin@gmx.de>
References: <20261229150337.21311-1-W_Armin@gmx.de>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6WpfAS5xqAYZeDY2GxakApj8k6yeFwkotdP7oJ1P+9pgGWQQeWm
 sBlh7N+nsR3C+5zk8ie7ZRd253GQ8vxCCWjLNTTC9WXCm6d1fBmpai9NeS8fzUsMdSiPX3z
 fJt6zllTRghwRK0prSlflRG9AlWgCUC7qvEBu2zZ8l/sgfVhRzvekGDK7QVk/iqF+efSir8
 AsnB/3A4N0/XHL6H5cVGg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:N7aUucNOhp8=;lpuAzQL3qpkX1DKjhhZ5f9Lqb/u
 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

Register the WMI id table with MODULE_DEVICE_TABLE() to that
the driver can be automatically loaded on supported devices.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/hwmon/hp-wmi-sensors.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors=
.c
index 3a97b054994f..85f955c42890 100644
=2D-- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -2050,6 +2050,7 @@ static const struct wmi_device_id hp_wmi_sensors_id_=
table[] =3D {
 	{ HP_WMI_NUMERIC_SENSOR_GUID, NULL },
 	{},
 };
+MODULE_DEVICE_TABLE(wmi, hp_wmi_sensors_id_table);
=20
 static struct wmi_driver hp_wmi_sensors_driver =3D {
 	.driver   =3D { .name =3D "hp-wmi-sensors" },
=2D-=20
2.98.0

