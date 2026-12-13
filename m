Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178517;
	b=a+9yKFddKqx1UXTN7tw61/u5MnrPYL6sTGOTg7F7DthDvXZDR3S0JFG+5zwo+Gm8CypU
	 z0XW1Bbqwv2Hol2vHGxADqDAgbq+jBiip+UsCE1mBd+fbbPeYm7U2bUgMtuXaPvzGZUp7
	 hRWjqiJvtf+uhHZoskrIIqcYW8YXkQxhxpoBjYrs2p7l6HJXHBOyMSoBI+nEShpXjii/9
	 +WQ1BeT7kQqkdAhRU0/rCC/Q26iRw/1NIG1aXsN2LAP0ersErvpS9s/UzamcvpdptX23J
	 OADaXGEN2/m8B9+jUmpu9/lUYRs00w6Od9SU0AuiQYTtEReB+ksKcWxQMSHYHRvBsYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PecQ6L4SKzchw/a7jTomEir43qiCooS8frEB4dMZA0M=;
	b=ntxxH///MPtdRIUHisO9T/wbNcnzDYHCcOqJ96KOQJYTc0o1rbJhIb9D5Y7iqPVhsQ86
	 +7c7+HD5H89ki0fJBK2qB8NvvFNdti+8+Kjn0d+/xtit1qujlmJW9ik9Tmn14Tnbn0oi5
	 FZusWQ9G1nudmMst9KAzLWF3/HhSdMsX5TQIVonNn0IjhenFCcitiXvz4F7yR6ii8dCb6
	 yYFQE0a0y+YYAjH5uoJ4PPNSINbfaisaiJ5/PPRftR4n0W8BxLUXXcFhb/pmqWRv1Dk5o
	 ZbxTZDqmOQv/9QCoXxedZ5lM6DLQpoCXMlG/lW22N9ZCYT7l3rj/7VxPURs5UJbx2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirWj2eC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B875D606A69A;
	Sun, 13 Dec 2026 16:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirWj2eC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB4B1F00936;
	Sun, 13 Dec 2026 16:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178517;
	bh=PecQ6L4SKzchw/a7jTomEir43qiCooS8frEB4dMZA0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FirWj2eCMR9UvJGXmaqWdmEXaDPhX4tKLfEe2b6tmgg4naQZ221M6WL72KAUnkGgI
	 HfMcmsiKP4A4pbv5l3BkEO5UapQnSZ2kGMjl+KogGc7yv2ZpAzlwQ8zaByiKuxdjPj
	 v8VsjBREm81OFV5kXsAaaUgzUKBe5pMJ3USiI/+8zSCzbsGH2Tb6JjHp9zre7vY1HP
	 YBcWcFEd6/4jIup/XD87wUnQLqEDIpvILoReFLR5QC/x5bgXZ0PqE42180tBRyWUUG
	 ByB87bMT/QzeDHrjGnhnqhxnrLYifAOECLr5Bh8OPVQid/rhTYqWScsXBM1nz8LAFR
	 L9gQlpkIfYVSA==
From: Bjorn Andersson <andersson@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Oleg Keri <okerixx@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: (subset) [PATCH v6 0/3] platform/arm64: Lenovo Yoga Slim 7x Gen 11 embedded controller
Date: Sun, 13 Dec 2026 10:14:48 -0600
Message-ID: <179717849253.1234987.16791333777683901825.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261014132315.4659-1-okerixx@gmail.com>
References: <20261014132315.4659-1-okerixx@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 14 Oct 2026 15:23:12 +0200, Oleg Keri wrote:
> The Lenovo Yoga Slim 7x Gen 11 is a Qualcomm Snapdragon X2 Elite (glymur)
> laptop. It carries a Compal EF06 embedded controller on I2C at address
> 0x70, which is the only source on this machine for the board thermistors,
> the fan tachometer, the keyboard backlight, Fn-lock, and the mic-mute
> and airplane-mode keys.
> 
> Patch 1 documents the binding, patch 2 adds the driver, patch 3 adds the
> node to the board.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: glymur-lenovo-yoga-slim7x: add the embedded controller
      commit: b58098d4bf1f69d40452113c1c4743d7b23676e6

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
