Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841263;
	b=nQ6cxm4elAF59oBF4uF7tpHrTb45hc/HMBif/HXCw0WyxHlH0bAxNiAXxz3u6DVM6mqj
	 SKJZxeV6JJBfpB3LmYx8Tld510XDmJsLWpNQ9DRUFXA3QI5pwC4DL3/iMO52Ant6hetoB
	 LZM8fJ7Qcn+o7L22o0E+qRiM6gwz3SmNvN6rJbUm5ixzyfjy2D9PnKNGVIJTqZ4Fv1wlg
	 1BHmCOWbGbyFK/67JOHmxsRVtekItbhmGbypDJJ2CtINBM95XqSFRu2Pukzi6iAuDet7O
	 S2W8d2fGWd8P9jlC+fq94mYVJ5GnswNEUDqhK1Ulp6ioCGRtjnrRoS3jY16kDNcRPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
	b=4lrRs21TivEOgsbvHtd93ed/xpjvYL8dQ9f0Ilvhd5ElS6CrlJl/pyFFU8bYuIjIqTIX
	 XhHtieCMz5OQvaXVO2H+1vetlpbsKqIr+o5Q7DVrbFwmxGnmqkyXXqBv0U2MIp7e8PW3G
	 /kBv9yf9sc5f8dzdjqAFq9ZIbWBZCclLxFjnLZi3rO4L/dKGjYf7V6IgUYefMP6g5+X2L
	 F0HRkmDv/B6B9FBD4rbfyi9arkQXLWn81Kfud8wPOZPiIsr/j1CQJzRAtoqUM5cBjjygk
	 tCmNCAjtcaiwUqjZWrWgbbOBkTHzYcF5Ps5veB5emmz0zx3kdpmR0k3TfDhHBt/JYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i8yh/lIX";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E657606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 18:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E657606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8yh/lIX
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so12163515e9.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 10:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841261; x=1797446061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=i8yh/lIXQTfQg42R8SvGS+K/X5EjbuO+4d7syoOzXFzSm3RSaCmp9iTC2hCUf89PHt
         XsMrG7jIwAOLna35Jv5o1GSEWnqqn8+U916oxh6nbs8wqgpxZ70yMKmV8Iw5aGcN3BcI
         V17gJtjx6GwPj+G0RBBQOWvkNUDQ9rbq8UwupMp/IgKapz60301Ky7IixtjJtsPdnoZd
         doCgXqVApJNYHZZVZoSkltS5zxY1Lr2NkCvXBnf5j34bXiu0NAhWoocx5rnTPt/uN5zV
         JFZvEWgRG2iB87vBSg7RKzV5Snn5EW+bo/xFYafinNshCI880dyFVgK551i2Uen8plN4
         2Krw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841261; x=1797446061;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=ikvR+m0HCVSxipMdcDUP8IOJCBz0lNNP1D3lCdxwe6PuDfQV7sZZcbYX6tZvzZVXaC
         wGGSDtQf6B/bLOhk/KQuYJrpcNasZAX3amSbg1z9VAYNqTAh/k/TpzZ0pD2FAroh4HNF
         dPMZmAKf8yq7JiEnliJCjERncLrPG0iQ5sMWDvlzBh1IPjlEWlCGnkb2XTHT2t2qWxIL
         MFWAOoy1WQnlp2l8TE+2ymdu92qYbtlDcVXFYKsYSwQYAEvsWCzsnl0d/ifI7ujC9EJU
         bmXRfXLanEXvh7Qm+EUqnY191fsNOe44JhNyNEJBxImPvSCajRlnXonQLKUuPsdIhNmI
         2GGQ==
X-Forwarded-Encrypted: i=1; AL+hErHZFBz+qauWBX3dycshCBLRIjdvyKux794h73nhO2U1D11MpxAkhqYacXiN9n7k2YZejmF9Q0Iy6O3ZAXMerQiKuZSI@vger.kernel.org
X-Gm-Message-State: APuU4Z9pFfKeV2wy6DWNwfOY+ZMqQY8xtC7Y3me7Yn6jCiFYa1uAZw8b
	27saf3zljLa7Nysvbvh1AZd1svFYpcqqcWhhJEKE30DW8lk37vqsegE0
X-Gm-Gg: AZFdTZcJnDrcLfMSnLOVlo7jMtE5uZ5uqdzk3kt1QTF/BkcH0on9pnzDvLQgc1tZpHG
	i+3jCFIKmgPdGRqmpnBk673qYfX5XS1TGfvaqsn38kHQPNXdmDfmuBgrcBpcSl4GE05o4uFSzXp
	PinZVoGa87/QIIHPizBEAtQTCl61U7xB4+t0/2/0vVrJkH9DuCx+PDi3uMLcUoKBVRfelG9BNSP
	hY/NXTsfxrbHfCM+5+3T23sOvQ30sAGUj/vOKq8oX0KpwZ5KSr3fxHRVYNLNRczN1afTRF3y+SB
	FLcmoFbWuz+WVj7dHkfEsVVYJ8PIeI2VMq4rtBN+Kqm4Sc/FDl0MzCKRv6Llft9EeGg7xeTmi+F
	0h4V4CipusiqoeyUEGTPxZNj13wXu/kML9fITNu7J61bBO5qmjZOJU/FQz3C+6mFRL0xYRQ6RGV
	NESBMoEKB9bksJcypIaWK/uH4uKR/lE0n1LC2UiSMrRmbuJx0v1gOZyUdIJmS9qLuwBT5cTRI2a
	+Qy7NVWzy00a8eqRxR5zktpmqkxxAHhhfBmml2UzrufCTBqjrtC5zJSHrZzw1vRskRxMprSZy0X
	2sqZrj4zB7nuxMtBt6H0XPgJHYKIMuAzPdTrkLA5q5N8mtvZPP24jKMyR5TBfWdZjzvgncOSqO7
	QBULoesuj17mo5puo0deDQ6sd3v3chJgUGUhPz/3AIM353GbkxFdLnbRy6rM/5HyruA==
X-Received: by 2002:a05:600c:8b70:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bc0ecd648dmr70415745e9.2.1796841260786;
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm7979981f8f.44.2026.12.09.10.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: surface-hid: support keyboard backlight on Surface Pro Keyboard (045E:09AE)
Date: Wed,  9 Dec 2026 19:32:44 +0100
Message-ID: <20261209183246.316058-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
References: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> Should this whole thing not be an HID driver? I don't like the idea of
> hard-coding report parsing here.

Yes, agreed. The keyboard's report descriptor already describes the
backlight: feature report 0xd5 lists the levels, feature report 0xd6
holds the current one, output report 0xd5 sets it, and input report 0xd5
is the brightness key. A small HID driver bound to 045E:09AE can work
with those reports through the HID core, so surface-hid stays a plain
transport. I'll respin it that way as v2 and drop the changes to
surface_hid_core.

v2 will also address what the Sashiko review raised on this version:
locking around the cached level, not stepping the level when reading it
back fails, restoring it on resume, the LEDS_CLASS dependency, and the
teardown race.

Thanks,
Ramón
