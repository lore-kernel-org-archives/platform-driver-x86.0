Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413362;
	b=RbY67ofww4QFgG5k9OB8CcIPR3fr3vrnxAZGGbTEhvMaGRlTteo0eZjX5KNwlXJZMJI5
	 QDgdhA4H6sS1aXTJImvyLtQVDaJc3OS4u/pFBaRF3h6FxCCEJt5DTkxo9MhG2GSvdflO+
	 AHqguL5+ONLYovl5CgRM9tASgXC5DTa43lTNFyJzrlLNwkHoxw1TvmDxu099/u4VS2hmM
	 V5o9o1vmrl13QXDE0KltetxfySu/s0XvHTP8dJmaLaHMl2bG7879idITziDNLND/UCj4W
	 scnzd2Ab1HJlXENr2obLAvWk89H6zbPlH+Q4asZiF4NESZCuWvo9v/LuxsKSMlPe4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ukx0wwo0XU5qnPh4iw7p67xeZFJu9T7Fqp5m7EvXkw0=;
	b=1aeW10QZsQXdLQWRIkfO9cMC6jRJ7qn2iMw3gwXcrABNhNx6b4flzVwaxdfIJmcpFaHo
	 Vk1xzNPLLCvj59KdTzo+v/k3ayipj/5ROY5YNJDh9zhcEeAjYmO6VDcQfQC+SasCB2IB9
	 HBjKWdZ4XAOBB2wqfi6hi8+OalE5zAKVu/PomYOLSwywp/AaA0VNtC72KkH7NoQ57uLGM
	 t+qLbMCZzWQF9Igj2VyqPD7IAWRHL9KQnDrGkJVWqx0DgS6popglLVinHwYA+2RtQqU1s
	 gDXLZX09suGkpekA0QXmMwS7RlaPa/f/GkmlnSQksruuOOS6Q57wUhHpdxuJpJ7jiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZzvpTFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E4B606A69B;
	Fri,  4 Dec 2026 19:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZzvpTFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E42C1F00ACC;
	Fri,  4 Dec 2026 19:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413362;
	bh=ukx0wwo0XU5qnPh4iw7p67xeZFJu9T7Fqp5m7EvXkw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JZzvpTFKiyvq1roVWjJajha1eLd/q/jQFNy1aHs7AD5cfrwf0fT2A37COIRXdYnDu
	 oVUTC+sHWoHGCQ12hirO8s4QvjIoOAaUI8CSb8+ZL6x3IpBj4fBn+vS5Vz70MfKu1q
	 o+QJbM8fRZrhohhtSXe+C5380Bs7HD1VCS3MaG9WGW0oRcyyC5rM1/kkPjgOgmTshP
	 MPjMXEdBtSNf0F0qss51VOCr0VqCv0bkchG9S61ppVbG9SjVUC2PFD9J1Pn4uDB4c8
	 kIl2872gMZaa297BxhRsLzoaF8HZ3AYv1vaa2MqLGv/F4T7S7UuFbEzeuQx4Jc5CG3
	 yLhy7aI4KwraQ==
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
Date: Fri,  4 Dec 2026 13:42:16 -0600
Message-ID: <179641334349.1124094.4075417436736073389.b4-ty@b4>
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

[1/3] dt-bindings: embedded-controller: add Lenovo Yoga Slim 7x Gen 11 EC
      commit: 97b5b2c776723035ccca2b0d9f7132428a46376a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
