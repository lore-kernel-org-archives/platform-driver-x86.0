Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496450;
	b=tVfuhB4T5kh6bhIwi5HlxAOwasTyheu+4Dg8V87RgBX1toE44w0FnVE14Z0wHQPVcjZ+
	 qsYuY6+P9sVWmxAXfY2R/VfKFo2YjO9jVwVoe4q6/GY8Pw/Ta2AHrkhW4jeLPdxGldaKK
	 t6YdS24ENgQVilxWxTr4A1cBca/wFaDQ303aw3LDlyou7PIhCx1gyMH7Y2N2x6pWEm3CE
	 mCgpwE1LmT4Tsy5eyRbW082wpd5axO34YbD/qvena0/mEO+uPSbANI0a01GuP9tTbtUG5
	 BubEPCJ4BwaSSz99WTSfmvpiViSO2caVCLelq6O71UcefPa2FdKqHo6bFCdUG+lXZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496450;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=r1VWOO9C+RqIb2YEX81I1SeuUzLr8/9GlX+d3lGC9u8=;
	b=D9vLgeAqEfnjHrMksV8HZy87uRqrDV5t03BHuNzkATYAVHsOJ2L9LyzPYmksEWlYCtaP
	 O4OpaN+C5dJ1HWQ1IJ1UQFjQafsIk+h0eew6zrPnVLVC7FX7SMersN7GllvApWLXow25O
	 DMt2YcSPIipK6T/6Y5sCm+h3VeNWuZA6rdfHx9rl4dJcGshdDkZPVwDWGUD3adg7yVHYO
	 nbvBWWfAUsMdfyiagZyo0vJ+D76IG7soicYra4Imgg/2VUNdAyb4BovrUdjbMbFx2lCXu
	 vmEZX6WFwx9U8j/PrhiQwXzxAHxjKrgEW9Ixe+aq3nTElWSx27EltXEHjgUOFAN12hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=XcaL1H5V;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDF8606A688
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 18:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDF8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=XcaL1H5V
DKIM2-Signature:  i=1; m=1; t=1796496443;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:RTfc6pONUmhPXC1+Dcyi9F+mStak
   x6vC2J2Lopa6fV/bN6WUYe9VtC0DDzpMKGXOsKChtBGW1emdOkptWANye2OBeW+P3JBUTLPS0AH
   XuWQlX27U+9U6DBYpde0PlCco6n4RQjW3HZdxCyfVOpiKkyk45N3I52PGMDdT/Q1NyewPEcvW9Q
   mCqc7rGVRrqUm4KwakWjLMhHI2btLry7zRXVdmHtcYcVdLgCs5C686ALOC6465p1ZYVlb+12MwS
   aUh/g/ezCMFDkIwQ2xa0M3kYEiOL7od1B+sL3QyjMCkkXVuKuNXS8O0DcePGYXMlRU8muMibolm
   h02aJuCAvpNW8Q==;
Message-Instance:  m=1;
 h=sha256:
   Iazgp/YZmzIk5kGRlrMRK7vRhD7t7F9yWCL2f9cCjYk=:
   jIawgaQeeD51Pj1yH6MR/Mar/OklH0Wj3kBth2yyrB4=,
  sha512:
   ThSUcKW8UKLQQWYjBn7ITFQoe8wmC4kkvfQaycCvm6sME1V7iULqVyVg4mppTWOwmwz+Rv1WlxkQI/tH5b7jUA==:
   jyu9egwbSaqVMgJCKJo/AfnpnUcTRKDeYZiMrsnAyNbEVwr25tuCDIfD3zt+o4Nqbu/cjWBxYDr5NE3A+h9LzQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796496419; x=1797101219;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=r1VWOO9C+RqIb2YEX81I1SeuUzLr8/9GlX+d3lGC9u8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XcaL1H5VFQIl6qCjkWxh0ZllqCetP9xE+5DLJSijbZ6h68Uikmp90yxfgsMnjiBe
	 U0h6V651QWldaAPX5bSqtYcmma7AtLZV7Y7LqLcfFG6M0nRTdkzdUxqAVlyZV3e+B
	 ntohmHUdsR+ggy3is7baia7er4uqet4Osdn4PpSkNAKtAWP/QK94BEbuajdytY/fk
	 WBHhCAq5jtqLJPyToMuQr16rx9/1GKfe1/YD0MAjKHkSqW2/2l/s7nDGQIDdlybbI
	 Pn9eEJLJDFmWLQZPOJQVbbAVRa0pczMO+B6tsWn8Pff3PyA2QmqkevqC/lA4F6Y3H
	 8D046e/RUTjCU2SKKg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1MBBCI-1xkO6P2mEQ-002B4q; Sat, 05
 Dec 2026 19:46:59 +0100
Message-ID: <e6fb09e3-ade3-435f-80e3-41381030e9a1@oldschoolsolutions.biz>
Date: Sat, 5 Dec 2026 19:46:57 +0100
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
Subject: Re: [PATCH v6 0/3] Lenovo ThinkPad X13s embedded controller support
To: Alex Robinson <alex@ironrobin.net>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Steev Klimaszewski <threeway@gmail.com>,
 platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261010145519.8370-1-alex@ironrobin.net>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <20261010145519.8370-1-alex@ironrobin.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kqN3LA9NF/oOsDubKINdZX4pvM2lwNhyXy7qn+HY7bT28vuzz4w
 5oE1FJ7+ap6I8MFSNbzZfBOQiHCGRoDyQVyiD/wpdpFO4iJVAzXC/2suyXclbYWAK38rSlZ
 OIqDrhJVgtNCW1967dQ8WtdK+Om1vcomOEeGJyXjvbm3V0EUhN6OiVFRfF7kdUjn7kid/jd
 Fm7zWf8X95xZjUVch7qpw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:2Ec98qF+2Js=;gUHI/SStTsvqxod1aatZpgEgdkE
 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

Hi Alex,

thank you for this effort.

On 10.10.26 16:55, Alex Robinson wrote:
> Add Device Tree support for the ThinkPad X13s embedded controller,
> providing keyboard-backlight control and firmware-driven brightness
> notifications. Its event, backlight and power-management interfaces
> differ from the T14s EC and require a separate driver.
>
> EC wakeup remains disabled by default because lid closure can trigger
> an unwanted wakeup and no selective event mask is known. Other EC event
> mappings remain outside the scope of this series.
[...]
> Alex Robinson (3):
>    dt-bindings: embedded-controller: Add Lenovo ThinkPad X13s EC
>    platform: arm64: Add Lenovo ThinkPad X13s EC driver
>    arm64: dts: qcom: sc8280xp-x13s: Add embedded controller
>
> base-commit: 93f51579e7df248780214094418f205253383cc5
I added the series onto my LLM-assisted experiment [1] on bringing down=20
sc8280xp sleep power draw, and it works well. It about halves the power=20
consumption from 1.78W to 0.89W which is good. I haven't seen other=20
negative effects on the Fn key, other than that Fn key lock actually=20
does that (function keys first), which is sorta the other way round on=20
X1 laptops. But since Fn and Ctrl are switched on the X13s, too, thats=20
only fair.

[1]:=20
https://github.com/jglathe/linux_ms_dev_kit/tree/jg/sc8280xp_sleep_clean

Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

with best regards

Jens

