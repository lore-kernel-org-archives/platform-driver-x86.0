Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490011;
	b=C3Bxf+h+CaYLGRjW5KR3jCIjciqIkWsoM8N57mhVkEICu99msMzyBr2VnvsLoxC6WZpn
	 g2J2hSTjnWyS03hJMLvg5MZgGEUrT4WuDQDaVlbnxbErJxIhstC8GirZXRlU2oaWFzav2
	 M011E//y/xuxEGa6x1y+iAvytk6x4k2LtAX70Qu88yOHe6jvarAa6q+Ae0imesZlw7jml
	 Q4kZybTHABJJhXX1ZBgXbE1XwfLUTVxU8DMHDzFeedDNsk3IuwqygrixFNYTISBpCj1Cd
	 W26saUzsY7RDf42CRadcdzVIiJVdTqZCas+CJcoxb7pPCx6kRZubEesUHwdUrbwfppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490011;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Qsn1c3H2frbyJQyWj9ictBgDpN5haMLm8Madm/nGkwY=;
	b=XtvcZdQqMvIxkUFxigP/l4be8umWPGea4jwjDTB7cswjFbEhsxy+k7yCfdeYMqCXBBG2
	 W+5z7PkeCtD71iV/uUrH48yY49eKuFih66yurp+RoWsKnyQLc2IwJ2ABvCj9t0M0HmS67
	 qU9FHDDzyCLQLatf75NXGY9lg9Wa4vCK+5HFfCqKERjU05LQeifl4w4BnzcR65e1owrYS
	 WqkfXw2ve8VlqJm/Ez8vdc0Bi6bzADBQ1c4X9LjbvoaU1jD9X9qnQGAnm/solku1T5zQN
	 d2MQQFbxRoIB58GjyklyAanRVzSgIidfZWatiSZMp7isrqLfOoyb83B3KX6dE2g1dmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXOcl8hY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AE4606A31D;
	Thu, 17 Dec 2026 06:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXOcl8hY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC2C1F00936;
	Thu, 17 Dec 2026 06:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490011;
	bh=Qsn1c3H2frbyJQyWj9ictBgDpN5haMLm8Madm/nGkwY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bXOcl8hYMxyhdn8c5V0fgjNR2y7SVp3oGF0PnHPEwxMBQlSzOv0kFZUwTiXmcDH56
	 /Wv5DOy67JORZj8pOqQvUVIP+J6+YfGqFI8y1YASB0holkCTtqFYHNFZx0X1vnlvES
	 Rg+61zszaZIJFcO47NN+LJaTQS6g/eDQp01N2EwetrTGenkCsrtbyLXMjYoQZ7iiMZ
	 HKtey/bbNypUoOIBGA39OcJP8dvlkfl8aia+CZTZd6X9jI03wY4Q5x+HnIyZ8Zam7X
	 YnS8yAhWC9GdNF2KxchNhCD/X9zLsrJG6VE675EA9pVN1YB3QviGjlXJPWwW0jbKZp
	 aIdAA2JkiCYFw==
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
Subject: Re: [PATCH 1/3] dt-bindings: embedded-controller: Add ASUS Zenbook
 A14 UX3407QA EC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-1-54a0ac6944de@yahoo.com>
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-1-54a0ac6944de@yahoo.com>
Date: Thu, 17 Dec 2026 07:46:47 +0100
Message-Id: <179749000777.16237.12981980908799946980.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:37 +0100, Alexandru Marc Serdeliuc wrote:
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        embedded-controller@5b {
> +            compatible = "asus,zenbook-a14-ux3407qa-ec";
> +            reg = <0x5b>;
> +
> +            #thermal-sensor-cells = <1>;

Make the example complete - interripts and wakeup-source.
With that:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
