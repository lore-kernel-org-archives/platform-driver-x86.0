Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451089;
	b=wUbDtug0P3SjfhQ9CmWtg2LqRAj3pAAanBZgKeV90fTWvDul1CaY69oPgEt6g31Gr4Ri
	 qzk3YIuhbO5/vL9JBnObbnQqMnX4FGW7Ei7+P67k1EV5duDRTFf7moDRb+z5H9IU6bMVo
	 9FYFCAkbqOk9OZllH4f0EoAmV8SrH51lL3ceFEidkWvQW3VhJIrlfGoB2jx90v6jcBZu+
	 YacNBr/yqB2ZxBRF+p2gTsVbQLQn6ehoi+RTy60nbaloQV3YIhlkBiIyh4N+XWuusLiZi
	 fboJwCjqPsHGq43f0eqygm2jqZYKFPX6VCPoWKmMY3iSYK4KEdRLoZsTLw9XJMR9KAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UdN7MsNwqz+dIOj3fIfRwnMPzytLuoXY/XpXNkN6hMw=;
	b=LTfIPQmTzV5tItf6znZfNxhXHANcvvHOwLWQW14W278pCHxyHJqlUFL9Jo/4otnv1sij
	 7fhh0s6pHEBEqCxlO6o/1fTO+TRtJTlnsiL6yL6KbQKmhKQ641lCREyp//JMcM8hrZ2Ej
	 qqlH+j74rE5uzuKEffcOCTpj5w1RW3oWfVB7icSouuK/70ClC76uJAVX7Vm+6Kr+a0vvE
	 OfjsrDrTHyoFVlMm2wm0DkryBkYlH5Eb5TSNSDYA03WI0QGfuWZJqfZodVH7kmmfXyF4g
	 qCg4u5IqbYG3yS5LOvkJrTRxvzGoGBnuK8oUUz7+ZV9mDsdDwBIXsHdQOr6Ac35oWvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=c7HETppH;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF685606A32D;
	Sat,  5 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF685606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=c7HETppH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796451086; x=1796710286;
	bh=UdN7MsNwqz+dIOj3fIfRwnMPzytLuoXY/XpXNkN6hMw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=c7HETppHbZHCzV3Qm/BNlfeCO4vyO+3A3yUdHx2//j4FN/YFZIUrkQPlzZ4Yap0NY
	 96Kz4n8dVGGertQn9CRM9O+avUsR7os0qQPvjK98s8wPz0IQmKb7zaWMrz8z4UAh11
	 CUDl0y1zBPslH9RUxMWthhe4G11skyO+2clsBScvmmv6emLrCxTYmjt5hv9m/AKR0Y
	 Nd5ggCMQL93gyTXFghs45sJBuwi2sAsok1e1OyMwihJn6QeBmX/WvqIQDnOqL5E6Mq
	 thakyXfjdCjvXoqEDqxc9gmsRg4fOIQI57jeG7nex0XJbTcl/dzRGvOXtElNlA4+p+
	 VP4mPBsy2ISUQ==
Date: Sat, 05 Dec 2026 06:11:18 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Benjamin Mugnier <benjamin.mugnier@foss.st.com>, Sylvain Petinot <sylvain.petinot@foss.st.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Peter Marshall <pm@petermarshall.ca>, George Neacsu <geocausa@gmail.com>, Hao Yao <hao.yao@intel.com>, Fernando Rimoli <fernandorimoli11@gmail.com>, Emfox Zhou <emfox@debian.org>, "D. Manresa" <dmanresa@gmail.com>, Jizhou Tong <fqwqf@fqwqf.xyz>, linux-media@vger.kernel.org, platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Message-ID: <20261205061107.14640-1-lsa.uz@pm.me>
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 6a7000312595d9c8dec060c47dddde45db2e263a
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Sakari,

A gentle ping on v5. The fixup you asked for on 2/6 went out on 11-20;
there have been no other comments.

On media-committers next (fd568e1139cc), 2/6's MAINTAINERS hunk now
conflicts with the sony-starvis line from 371d2cfa918; the rest
applies. If a v6 with the fixup squashed in and that rebased is easier,
I'll send one.

Sergey

