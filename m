Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605715;
	b=ibXIXO8rthA5slperZ4wpJDdJWWr0VwkhQiF0rnDnxLoGOWbaUOLmwqdQ6jtuH8OZcIT
	 zJcyNFXsbhlZk3GSIiso9b1weaiF4XorkJ04ew6g6pyrP0M4McdV3PhxsaLGVF86CQN44
	 NAyxEP6fWXHcPaxJ3l0UhQU+TI5/y6xheUUU4dXD0+Z8jY8lLdzt/uZZ/unN1jBOPCD6T
	 aZDzNX3JX9SkF869n3f9lQ0B1TGWwxG0k68ibJtqq0MIjNQBIYy+pRj9UUs8VUeSMGgdJ
	 3bE1Fmy0n2iUMqEZg/LIH1cRnULPFjEWyfh8tb2rC32aEft2xPbK2KSOEQrdq33YVVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605715;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Subject:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j36GLU2vFxN9OQ+zyZvQGOc8FTbXiCYAdcywfKHbblk=;
	b=tYWamkf5ddOu7SKnwidRPmvjLb1FP5XIVRTXb0WQvoHo12QngssNK/SwVLRRpmAVzec+
	 mi/fub9TpNg8RBhW29DS1YqZT1WyI+VoyeBp18w9czzCZFthClSwg3CSW0xUvyoFKPpps
	 6T64FG/DEp4/yJD9U5Og7pzvPFnEJbEfukXrEM9pterRGyBeeZEBASHj+ArM4MrschmWY
	 7jwL7nLYr/ZkJU+d0XAPzt/5GIxYKaW6ZLM17/xxZmliD/6MMwNX9MEmcV4pHyC64kLfD
	 yMF98/Gu3O53j7GO1PX9U9eCC/rfA6k/2UFJhvc608zP3cuyjboxjOOqNX0sqOpWN2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vortex2d.net;
	spf=none smtp.mailfrom=vortex2d.net;
	dkim=pass header.d=vortex2d.net header.i=@vortex2d.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="s6Z4/RjC";
	dkim=pass header.d=vortex2d.net header.i=@vortex2d.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=72Y4pBdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EFF606A32D;
	Fri, 18 Dec 2026 14:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vortex2d.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=vortex2d.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vortex2d.net header.i=@vortex2d.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=s6Z4/RjC;
	dkim=pass header.d=vortex2d.net header.i=@vortex2d.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=72Y4pBdf
ARC-Seal: i=1; a=rsa-sha256; t=1797605698; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=DrydpsHUxxvD71TOn3+I8YHkzi16KyJf+77SbWIqgmErLr1MMevRexvZ4IjSdxEh0i
    xXfwUPTrrpf+dikEp80Vp/r4SIVvFxxs3npMK4BDWaFqoTRig1mwu+bjA2/XrakUlE2U
    ARFfpc4DwlBlaND+HI3z2H18e7AwFqtIAU3es2l4o4Uzau6wstc86c+crgWxQCo0uJxD
    xh6iYLkH3FGao2kNqZhd48TDz/ddnOZpSN9L5YzKNVAALLycmi5Y9aBVfRrqm7877axD
    wIX+GkQpWMZUw2+/nv5NiEuStBV7Q5i0rq5/SWubhYHX9QOBNhoaiZbdTxpGDd4KzndS
    uKiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797605698;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:Subject:References:Cc:To:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=j36GLU2vFxN9OQ+zyZvQGOc8FTbXiCYAdcywfKHbblk=;
    b=QOvLD1cQ0tBLT9HtvU1DYWxTmlB9rUu2OYVs+soiyKZ3ZYY7canJoumysAn64wShLV
    QpRTXcg+ZL2LPhRkBJzHtTFarhgochucYdVkRCfkP1Lk3oo2JuUaG6WCua9Z9VU1TFsh
    ooLcR1E7VvpxBImDNGsYhFc3qoYE+sj+qEP9w8jK9RWy6osX/747cjiQOY2rJCO441/B
    XGRhHZ4QSM/Yh7GOOk9V64KYH6mtQCxv9N9cgWx/DoFcF4cl2jScH7BxvZpCiV5xd7Bs
    BJG26plS+liNbqV8gk3hGurLywDg0Gp3hhG7L0aGO5v2181TmBSyg6r+DuBYgpTaSAUK
    Lx3Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797605698;
    s=strato-dkim-0002; d=vortex2d.net;
    h=In-Reply-To:From:Subject:References:Cc:To:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=j36GLU2vFxN9OQ+zyZvQGOc8FTbXiCYAdcywfKHbblk=;
    b=s6Z4/RjC6GFCXNtLKGpOgb181AvpiebsSM2d+JBs9q/MC7yy52zFLAMtoXALgjNhNp
    tswwBgiKIF5I56v9XBwRo7f5QWq2wFRwDSHodo7fAqmJNiRhXm3SoaKSm9nPwgPNvWV3
    c5jqlFU8i94ojj9F7mmr+6h6BKFVJwRo/Eizg5nRqFOoi6/vpaOPs2yTVm36rjWwPB/g
    GwUqNVq3V/GygFtTCb/PIhrwUvrOher9lpXiiCvDwYi3cmofFXXhcAfO4ViuXVMc8y1Y
    7qQmsAAU8c2fs4ZE9MJsaYyUyRqlv8bNwuacWPuSFY4FnQWS4qnntAFTjDG/Sfg/TvY5
    t3gA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797605698;
    s=strato-dkim-0003; d=vortex2d.net;
    h=In-Reply-To:From:Subject:References:Cc:To:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=j36GLU2vFxN9OQ+zyZvQGOc8FTbXiCYAdcywfKHbblk=;
    b=72Y4pBdfqJ6hlLFD0l/Ny17KoUQ8HuypQpm3jQ4wtUCXEbHNhbsTZ5lyHtQ8tmpplE
    G3tYjXj8lhdaQBxQM/Cg==
X-RZG-AUTH: ":KCIAfEW8afYfW22Wbx5CTDge+cEQ0plyV0FK1n4HUbQb+vMND0T1zpfAPCyYwzLn9YOYU+U="
Received: from [10.0.0.2]
    by smtp.strato.de (RZmta 55.6.3 DYNA|AUTH)
    with ESMTPSA id kb373b2BIEsvtGR
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 18 Dec 2026 15:54:57 +0100 (CET)
Message-ID: <b1a0be4d-5c20-4eb0-845f-95c897edb102@vortex2d.net>
Date: Fri, 18 Dec 2026 15:54:57 +0100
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
To: devnull+frederic.aime.gmail.com@kernel.org
Cc: corentin.chary@gmail.com, denis.benato@linux.dev,
 frederic.aime@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 linux-kernel@vger.kernel.org, luke@ljones.dev,
 platform-driver-x86@vger.kernel.org
References: <20261123-proart-thermal-policy-v1-1-396374f9e1d8@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-wmi: Detect Vivobook thermal policy
 without presence bit
From: David Dietrich <d.dietrich@vortex2d.net>
Content-Language: en-US
In-Reply-To: <20261123-proart-thermal-policy-v1-1-396374f9e1d8@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Frédéric,

I independently encountered the same firmware issue on my ASUS ZenBook 
Pro Duo UX582LR (BIOS UX582LR.305).

The DSTS response for device 0x00110019 is 0x00060000 in balanced mode, 
with the USER and BIOS bits set but the PRESENCE bit missing.

I tested your patch on Linux 6.18.68 (Gentoo), backported without 
functional changes.

The patch successfully registers all three platform profiles. Switching 
between balanced and performance through KDE Plasma works correctly, and 
the fans dynamically adjust their speed.

This confirms that the issue also affects the UX582LR and is not limited 
to the H7604JV.

Tested-by: David Dietrich <d.dietrich@vortex2d.net> 
<mailto:d.dietrich@vortex2d.net>

Best regards,
David Dietrich


