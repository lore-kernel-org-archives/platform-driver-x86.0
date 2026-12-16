Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431948;
	b=t36CcreBR7cVGbBsF5Z4Kyv5KP+WzjDz3cGYhHWSOn/1/rq6knispZHzEaPbR+vCg1BA
	 cUNljHf3VW4DxOqqliU6LdGU8QHlcoguKPeG3i7ZSpYRzUBK3urZY3uONqNRVdpjRaX7t
	 dwqRlWkTvK/3x3GooFhL8mwYDOG9VFa3oK7ELm7W6rfAlGTT1Vf+7igTeB8Tq75xnebHy
	 SbOCYDzutIUkQfO+l9WzHZtUYhRoUBbCrqy1pBKaWnRDndl15RZPfVXKGVkb1vt4xWSzb
	 HHiIlG0XWVhfRQ89N3IMiqRJqrQme3LvMnElUCH4sB9TPTACrQ2XEnIAB2vVwL82Vfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431948;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vnYKejeWv51Ljupo9dZxZkiJ2gt8oqVGAasgjETPpWY=;
	b=Km/LW+d8+dCAdDkMaBI/H+wlau8VU95cPSQKDHOVpnj4rWEBjHZY9Z54u30wTYHAXnGr
	 YkY5ZpNDKlcz3hddI70N1IP70MjqufVT7uFY+mk799f6b2onOc3LFxjzufXA3OIhxcOBJ
	 RFm6ukKF4zG9rdbzg6uCvg1jFv2jRh9lXOXepivDvGwqWI+SQW6KT8pojJh8luLAyOcbA
	 wrHMZ9E8K2z7sBgp697eJo3yiOv6qoh/G3eWP0belIzkKGd5IL3KZV6NFx6egUH84Xt/t
	 clJIUVsNWvPs0cW1/yQ8/a42ehiMfVC7qEomx25O7zpINJhg23qYvGknZH5HHOPIaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DWSVdzMf;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DE4606A31D;
	Wed, 16 Dec 2026 14:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DWSVdzMf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797431935; x=1797691135;
	bh=vnYKejeWv51Ljupo9dZxZkiJ2gt8oqVGAasgjETPpWY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DWSVdzMfHTDyIpFqbuVSMvu+2HHFY+ZV3im1ssLGtQSUyszVUHlX0LXDc7egeu9Bj
	 WWStraqWplsKrwiDMcCROOWtqOXr2rNZ/tOXFRBv6JNSEmxZMct4WLTRV3nThsYjJ4
	 z6UHKlznmYLD++2Wgy6QIq73Mw/Bfh76b5iUF7FJcREaO5MTvrSDfXyhLg7RQHyHQ8
	 5oCNO2lWNW7IjHmHk7Phx+sHKyIJ+cyq0SpvufwRqjHwoeiOFdGDybvQWqy3hQOEw4
	 lAVFfIiPh5YKAK1MqQ0ml4dmycT/k4bz0QxGeBBYUGHMbKOca4FfgdJfeg6oNK/6XP
	 s7xY0VBVlYrgQ==
Date: Wed, 16 Dec 2026 14:38:49 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: wizard28 <wiz28@protonmail.com>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Add IdeaPad 3 15ALC6 Ub to DYTC v4 list
Message-ID: <ClkMik76wDmymSTl0oibodd276A0smwnWo1CvxgwmI7iQxCbL1crRXr0gntc657Wy-3XKdW2CZpSpCAlzPRTcmmOhozY8cTICMNesCPdqX4=@protonmail.com>
In-Reply-To: <179743059626.6729.4980232458541905030.b4-ty@b4>
References: <20261215-ideapad-dytc-82ku-v1-1-5a52436d6cef@protonmail.com> <179743059626.6729.4980232458541905030.b4-ty@b4>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: dc98aff99dc0ba3c982565575e70d5b402914130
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

On Wednesday, December 16th, 2026 at 7:46 PM, Ilpo J=C3=A4rvinen <ilpo.jarv=
inen@linux.intel.com> wrote:

> On Tue, 15 Dec 2026 11:55:03 +0530, Sourajyoti Basak wrote:
>
> [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch.

Thanks for applying this, Ilpo.
