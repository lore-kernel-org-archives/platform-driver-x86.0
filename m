Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953238;
	b=C5Ddi09UltShpKN7n7EKLY9oaAAn4NXCOmz2Q66QpCOVyanOaYNuji3DWBk6CQqCH0ls
	 Ho1RAPDxpTT6CAjkOtEtaYZKANpjet3hiLt84JYw3tmBTGHTfA/UwS7qGktOWH85XFvth
	 AYDTCfPxRsyOMbhEZIEssnV+5HO92IagMnwGCk/RqhJoWR5ObrPYMm6R8ECFq3rLiXi8E
	 W2RlSRf598hrmo9rg4bQvhDXHTz2+SQvLOX0NXwS988U4YziFUjD6S+SPAvRgBXgiFO4p
	 k3NtHX3fDeb1kMkpGAngcjauO6J3nVgYmcCmZ30wYRscpP/p8hUkyX9h5KVrYiMLm8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zoULC0I5Sf8GLPj2oIR8sn5E+QabECAWMcirpedEs/o=;
	b=gqvTgjt73j05WoJbTX/3HBmIF5ZiWejb1qN/XoMa5i0G3UNKfR29HnHT1urJFGdcpwA6
	 LizRSPfftOhochDbIUBu/3UdNDqjp7Xvifac0XxMGbypJF5vVJIEdTmK1yCho2YkreaTq
	 ZLx07L5BcX/cw5Vfzwfxka0laGBv9C8YY5qjZQP2vdMvtGlAS5J21wGq8jF06859lNJkB
	 e3B8yL2c9D3EGdKmyrJKslwguHv3Kb3CIFIychlNy5qQv9Ur0tfhpXmDzTeIR/GrBiyJR
	 m51DmFlE6QAB9dSf/T6SZepy/TP4UUxl/XDsbDSo3CqfgbXbktiPrDS9OgA/T2bJJHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11Abm7F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E857606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 15:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z11Abm7F
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86621a2b4b8so436693a34.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 07:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797953237; cv=none;
        d=google.com; s=arc-20260327;
        b=grRCmkOQqLUtmW19VzrCyvOK8QRMYbSocT362cprJjA/avjyWYk7MRE3PetITiBjlQ
         pI2zfa4BcwPrEeaHuuHD4BoiuYyjZVUAbRUcOfjK0cmlL6bvMGh5JX8d8VlGJWDjf6m8
         5YummakrMrdqmBdBfxbgetTAg1W17Q4mFAd0IMKrLaNXwFal5RtsVpA67cOdE9NIcRIc
         KCREJ1O+c2dFWKKppszMDa1QCIY0WSc6LObDlQwIA/cTXXIyymF+91KDih6i5zpra/8O
         AcuK26hj6v6DZaLuY3DxKaOeSL1qRmtcjXB9tp3pN/UI4y5zoQ/q7c/gGQlCb0CaY4/x
         A9jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=zoULC0I5Sf8GLPj2oIR8sn5E+QabECAWMcirpedEs/o=;
        fh=LAtpHtVR30q6rinFeyskR7Ff9QyURHB8q3bpp5R7hcA=;
        b=JyTn+6PG+d++xXWYk0Kjx8Ykce9OTZMfWm7nyAyQP4I8NlTlVqY+2zc39QlKcO15SU
         yFHKvVPHiwvyRPyh1VrN4pVjMZjtPyyXbDZasIXQmOTitagvinHKgh/iVT/Qp94ljfC1
         UWGhsEbeFWZzqQlTlrisL5kyRjNvfhGAe9lHjTsRX7ckn3gRLWK6+BDwXkfKdJ/+d+/4
         sNu1d70Z0ymIqiWlPW7+W/swaM0K/a86+bbtYgOaTvrzhm8zREebc5hRkSX4Xn4p4gvF
         RJ5INaQkdlgEKjXiraWc3OFOiRncfey+nmmIq8/h7qSNXjN059bO8LZ26roEBNre5NaK
         LzTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953237; x=1798558037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zoULC0I5Sf8GLPj2oIR8sn5E+QabECAWMcirpedEs/o=;
        b=Z11Abm7FpBig+cgsYLu6NjpGNZHRXCFu+peScCcxurBoSW3GiSTfycDM2slzVZ3h5Y
         louX2aeSu/z1NHtun8YA7XdEAvRbaCnN3VHnXvCKqZTQESFART28myFozz6NG4n6WbGr
         DAjKQFGuP3RuQNX38mv9UXB3SZ+f6kL66lGHeECWPy7XubMf2I38gtcWYcRm+ZMZdfdP
         UhJcPz782ht46pEgJ10w26VC78p4W7K303W6CjXwybMMiQrsv+YnaXrXoN+jSO5+i60l
         pQtZG0NGIEqYZT661R8Pmoe0OZ17U7b6Ih7gVTfu+dTqUA+GINv6Ibk8miLNWJ1oeLuK
         WBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953237; x=1798558037;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zoULC0I5Sf8GLPj2oIR8sn5E+QabECAWMcirpedEs/o=;
        b=cGGrowCb2DhA5j9JW2/KN2+b45o8sl0Kt4XOwS+8v6XzUVg6uO8oc7ybNJxQsCE2kR
         1MZhOnpvybSSzbakYmp6TJwFGUD2ahU0AdlY3f+RFtxWT7yHr40v91zOQCg32LPxFFqV
         /q79ZLv2iTibxp+24SheJ0I9GgIFVcSQF0GPvBtCXZvmeg9kbOXZJFP+hGGkhMbxE4YK
         uw9nIKqApnzGvz1UTtre+wz1+ffnwyCYV2K86F59Zy2oXKRqgO+VNMGH18A/+Z4Lnib8
         94vkMPjSO1z8RTqZZkFL355SwGAl4dOtLcSMYtkgrctx3QpYD0281UqJ9s8kaE6Hvhh8
         D7xg==
X-Gm-Message-State: AB4q+uHGHNqQT+2tiH091XjgH7jj97fzsIojA3Y91Htq+3Kq1PVbncIi
	OmT7qj1hBATD3Oo2e+dzX76Y1Trk9f3kSIPFGS+Ktyw8dJz9KNy8Jdfpmb8sX3T0nuVjJcU+sx3
	y/QU6pWply4qypRTnAGd6M3iAAepioiqyNTpV
X-Gm-Gg: AZFdTZe1LJUse9DPAbVNxITj9xfY7NLPnvcxW8bLw+RI1pLCZvT29MhBqZN5gN8EMSI
	6HjU7vakoCFezhN+dMkFhw1RJoUPx03IrvrBsZdWn/70YAXtZ8oLKDrRFZSi8hyEp9BYKOIUthM
	2WNZsDfIGGQRCSTkPAfTV2pk3gyUQK6QbufYBAhCRyzVgs1Gp+211q0TGvKacW+9lN/fXT4r+vy
	d3inHAE2NmLQsj6kYHDl0HrVmgWFDURSOSgnqhdYgb0LuPq8t3iDkmL8+CKFvkVB0xqOKry4mmc
	Rd4AEiS77tR0k6WrV+9edgu/Zz44Z02BnkvDvJx+0jbNcWm+SvjwTzNBGh9ZxVrM/oDnoqIb/G8
	J5GYhiKbf4iOgeehtT9ughFCaG2hrdt3r4hZ+mi+HjX5TMievWgbyb43E23x3PWeaa29h1m26kj
	pMRRy43gLZj4hSMcw=
X-Received: by 2002:a05:6820:200a:b0:726:321a:886c with SMTP id
 006d021491bc7-73ac505db92mr1710591eaf.17.1797953237197; Tue, 22 Dec 2026
 07:27:17 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yong Dong Yi Cat <yongdongyicat@gmail.com>
Date: Tue, 22 Dec 2026 23:27:05 +0800
X-Gm-Features: Aa3M54qD3quQES8xEEkaw1dhmdRbTQfEHpgRYMIYbqJxWGzJSuhhtJLqzGDTAbg
Message-ID: <CAOq1fN2wO=RZnDnP5q-Df93nCJyFGYqBKZSE2w38v=M_UrDP3A@mail.gmail.com>
Subject: acer-wmi:no fan control on Aspire 7 A715-59G (RTX 4050)
To: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Model: Acer Aspire 7 A715-59G/RTH, BIOS V1.16

CPU/GPU: Core 5 210H, RTX 4050 Laptop

Distro: Arch Linux, kernel 7.3.9-arch-1

Problem: fan stays quiet with no airflow at 90=C2=B0C.

sensors shows no fan readings. Workaround: setting fan to max in Acer
Control Center

on Windows, then restarting into Arch, keeps it on max.

With the fan on max, CPU still reaches 93=C2=B0C in Roblox (Sober) at about=
 22% load.

Same game on Windows:about 77 C.
Loading acer_wmi with predator_v4=3D1 fails:
"No such device".

I can test patches.

Thanks
