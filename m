Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980666;
	b=i77QWXrCRYVnjGVjKAoABJQxj+LVsi3+5CZiqzZXQELDD2mMEe4m3E9UBwS0udEAATwp
	 mcmm3JkYzgqGgdTfA+KMcr46/xIA/y9jvE0jpbPkX96qWW/50v+dr4IzY7n3QpxXi+nTn
	 8X3S/aBeH6pKfqy88TewRiYqvzDRzjlkxQOi7+Wo22Gv420cXu+xy9sS81SNsl7afXkbE
	 i7sEn90JhD8dlbMIhv0c2X+sU91wXqjSgu43ubwlKavWDIEKkHe2YW4s7qJ26ez0RjNOi
	 M+zD2kZ4qiXlI+vmlTQx3eIJkDlIfNO6pEti25PMGzYt0k2giNZfQv0wBMY5+b+bpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980666;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vwLMTQ+dXrHU6oMX7i5F4z8v2ZmCPLIgfTAHLH9eTYY=;
	b=aV1nio+sNYWjbPcVB9z45RGfyDcA1tgWjFesluMnkQgEICV0EP2+4yFrXjUIrNJ32gr5
	 ZYRwrMX63vt9/VhZtwhjWuQqkHy8D19DA/ot0gYrR9urIrpSzpcS3aCSS0rkfUaa7lkeA
	 So1TbcOld8dqBGJuLpeIlZG+pZLsh8fVBu5/9VBHsOYfL1p9/rh4OO2ekXk3x1WsNM/wG
	 3Uq9dNOWATV+5ZFZXxpPqKpOjrNdhQxa5m/JVyMXZ2HaS5oeBIFwoiddx7alBiMqvECNA
	 61ukCZIvFX40Sl/f8N1WoIs2sCHTerTfF3p+tneIImA6ti5Yuy8vfAVMrxkvmQAXr4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cuzRacYO;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71D1606A32E;
	Fri, 11 Dec 2026 09:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71D1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cuzRacYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796980663; x=1797239863;
	bh=vwLMTQ+dXrHU6oMX7i5F4z8v2ZmCPLIgfTAHLH9eTYY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cuzRacYOhsyNBSqGyT7MEt63mFIKubJWXwT2IrFZMzty42Wf900YavGrQJr9KwR8S
	 tY4spGN+MIhbO5Xz1O2gPzAu1AGl4uUOGBZ5Rmr7JqOMWV3VkVtASJyZfr1q5VpouQ
	 6fkQeKPa8HCxj5IStMpibP0LyZMQnGjyJoO/a0X4EKy3+d1mNxYkNckQLZiJUkSuDD
	 03pVarT1GYULLuyVZIi1k1EoIvRiqxEUXdmoFkZl10tD5MF9TL+3Ur8IQzjkDCDs0p
	 xkXlCIUh/UcH5r021hbZP/I+unMx4eao4szmRR4p8c9eYRIEnx6nnGDxGHX1u/5rcl
	 eET5PA63CXGAQ==
Date: Fri, 11 Dec 2026 09:17:37 +0000
To: Denis Yakovlev <mfthesun@vivaldi.net>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Message-ID: <Gu_DmyqhmfnERRuJ2SwNCaHUwZW03BUB62Gn1RizLNuCQgYphLDCkvq82MSnOSpL1IZbPe3uRBqs7DxGE1IfRDO9INw6LbSw6h1vW94V9Fs=@protonmail.com>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 7fbd03636d2ee41696934be278b5519bfe14f7fa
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

Hi Denis,

Two notes on overlap with work that is already on the list, in case
it was missed. I have added Fuwei Xie to Cc.

Patch 5/5 (platform_profile) uses the same firmware interface as
Fuwei's series, which is now at v5:

  [PATCH v5 0/3] platform/x86: huawei-wmi: expose native firmware
  power profiles
  https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-1231=
3607@mail.sustech.edu.cn/

It uses the same 0x0E04/0x0F04 commands and the same Fn+P events
0x2a0/0x2a1, and it has been tested on a HONOR MagicBook Pro 14
(FMB-P) and a HUAWEI MateBook 16 (CREM-WXX9). It would be good to end
up with one implementation; a test of v5 on the DRA-XX would be useful
in that thread.

Patch 4/5 (hwmon): I have a similar \GFNS patch for huawei-wmi that I
have not posted yet, tested on a MateBook 16 (CREM-WXX9, BIOS 2.32).
There, \GFNS returns both EC fan speeds with the same argument layout
(fan index in byte 2, RPM in bytes 1-2), so the method is not specific
to HONOR models. My  version probes each fan index at probe time and
only exposes the ones that \GFNS accepts, which is what the Sashiko
review of 4/5 asks for. As that review also notes,
drivers/hwmon/honor-fmi.c already reads \GFNS on the FMI-XX, so it
would help to hear from Guenter and Ilpo where \GFNS fan reporting
should live before either version goes further.

I can test 4/5 on the MateBook 16 if that is  useful.

Thanks,
Eren

