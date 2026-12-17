Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490613;
	b=KhDGJcn2ODqtpXGEPigQnJ439nFUVfqLVQkR6A9t/inlW4yjguIUcASp3taktrlxssCS
	 rNSKQ5ZUI+cfLQweQ4DoB8aGe/csFCAPkodTj9CJRW0kAvUdNV+UDRCVMvfzBWju/qi6f
	 vD95cWHNaMpKbVSmQpBQg2IcwNJs0VYDg9VZ0DwxA/QAxTNkcincrWd03Pl1cZVo5Jd4p
	 FJsqsK75x4Ni4uDO2jMgB6nvr2mqeyB+b+6cW29oJNYeIoDDhi5iyHaIPCB1KMYeLdSvw
	 95ftK09V8Mr36OR6p72vlUm45yy6ABDhynlnOknqokGuuL7zzjiStx5BNVSjX5jO+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490613;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=+AqX2FCPBIDyCo/TSG1bjxw637gj6ABOIk4uc6ZdQ3g=;
	b=IDw4pCmOSCYwPwAi8s//J7QhqbFjmZaF/wLehKLKa/puh9hwo3AyVimQyIg9jaGfCT0A
	 XKLEWpW/zd6pJ2TcSmNKRu/FmjJC7bbvXv0agdHaB78NhN3bMAsGkVAGe+y1/4DG715kY
	 iMW9POS/DZWvXDB4Q5ZpXinDS3+e/akroTa/97u/eeOyo81UXlfYJm8N/xGA4+affZc7I
	 +UfLM964aTUob5TxC59Paxfe+SvH+lD2rCEk2W6Z2CClf1+NGgwLjWlB5/sE2/8Tlr6sz
	 cLxaTS3iWLgQwaVcVhjF/ZV8qwDsc2zGytaoiv191kQeViz7S4ErFefop9NUq2AQ6cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQtHhLBc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A0E606A32C;
	Thu, 17 Dec 2026 06:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQtHhLBc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4305C1F00936;
	Thu, 17 Dec 2026 06:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490613;
	bh=+AqX2FCPBIDyCo/TSG1bjxw637gj6ABOIk4uc6ZdQ3g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dQtHhLBcQhW77uE1N1HmQ6YP5NYJOVvM3emnFUCdRd4//9SDupVGifpWWvaKTpnWg
	 IA3Xd9eAHH4CYMp80PhgP19M3oHTLVm6Wb/mNM3O2knDAa+M/s8N/IpXSMhgVJaePk
	 vJmpdLVSiWvVj+8i8wgWXgGXRYLCJjdBZpCUPvkIkZ19EAKGTs98TilgTx22G08q2p
	 HoEnHxJIU0311UGFdQHkiDwkTIWu+LiadAilASEnCeCBncsxlsIbYLmCIPHnsmxPwm
	 aX5UotpBArhuq9DUc5BCYjGzj+3q+8DfF7a5X6iqIV330Pay6jbuPbuPpodV0JcQsm
	 APgENOH97acmQ==
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP
 OmniBook 5 16 EC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rahul Pon <theflyingrahul@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216215233.1962-2-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
 <20261216215233.1962-2-theflyingrahul@gmail.com>
Date: Thu, 17 Dec 2026 07:56:49 +0100
Message-Id: <179749060962.16237.11869016435096360229.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 03:22 +0530, Rahul Pon wrote:
> The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
> at address 0x76. It runs the fan and the keyboard backlight, reports the
> fan speed and its thermistor temperatures, and signals hotkeys and
> backlight changes on an interrupt line.
> 
> Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
> ---
>  .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
>  1 file changed, 54 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
