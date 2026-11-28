Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907562;
	b=YBoMPe36NSIh0Hzs3A3aRwdAC6XLhTfdixHvjbwe8NUIaOC2KiXzYtaWAClg5c0NCi2t
	 i1Q/twFJrFY1kQmQ761Zr+NLJ7l3OSgE4287hEYEStHf0wLpraTTs7ojwJE2e1Im4i+YH
	 0KVKD62sV2+8cF7F8+H/6FKicGvnXoXA81jSlk6fLJrT0IK8RWfOq1cm450GJz+8zLzMh
	 2sijAPZqbfnpDelLWsB/IAoFT9SJAgpBe6nc4ebWO82V0wr7EACwNmYO4nZtQ2he8v01x
	 wNQ8RjUL13RTUO+SAnyiJEjhyPE7z9nXd983KA03rJbyY50DF4QODT1TVMfIuhQ8/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iEMjeRrRpG9k73SrE+SAZT1XWT4qyvhtnjB6t0HVU6o=;
	b=qUuiuBmpdaW1R+gJYSTYANHoxDnCZhIM8olzYfxNaFZliERGNzWb2fnFXvf/J0enbeU7
	 rhNboFvMNisLVngosf7B5/DoCmWwhrE4oNzSZ4dMuBZ+XioapXoCG7X7JRiy/bc9KbTtD
	 syWhKkYmRvxSrTkYmuBh8IKPNePAcGVhjEHRxfj3FCm4tNioj2pFXn/kpxQV4cdPf9rrQ
	 P756goAl538WiTGGycR4cnQ6W5NEnIu3UuXVUDLyb7XjDX92ylZRuA93tGhb5E8MkpGw4
	 z0POyOhFnb5hdwpg0LK0CZ/Mq6z80A7CoXP1/Y6VOpIxrHbRWlRBB3WlL1WKwF/wyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca50VId4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14321606A31C
	for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 23:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14321606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ca50VId4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so8563534eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 15:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795907561; x=1796512361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEMjeRrRpG9k73SrE+SAZT1XWT4qyvhtnjB6t0HVU6o=;
        b=Ca50VId4EjeUnOiEzhkF76suaxaCmGsK7IvRPBcboKfTP2ximsez8iL1l8IH4iPxYc
         lQSksO2/EOt3zGXo2aZy++8QYCJ7aV2N7g8DK8CP/rm6KZ6CfLIhT2XwwAUjTPFxnx3f
         HVqFjmI53WwXZTQrkc3oCbRboLp2XqYBgpGeZjPMjKmC8HWAs7GSJg0WnhAq7Ao9hhRe
         lKiunZrbGsJxnLOAahtUUzn1kuRAd19bL8giN4bLnqu1KY6k6yeaKQSiNY1kbLee6aHR
         Rqy23Ri12c0k30MNxK8oZvvDyazXo+Bii0/jKGVn3Dow02+sig77jzjZiX0vzeRLmQZb
         xzDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795907561; x=1796512361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEMjeRrRpG9k73SrE+SAZT1XWT4qyvhtnjB6t0HVU6o=;
        b=RooyHpzr0ysPKEUWPvD/mq9HqJ6dzWKq5wrtMj1c2zd3Bkkq197uC+1NYmtQkVbe4/
         B8vuc0FDNAaKw6kzHTvO9H6GIEqa8iW/Pxm1ILyb08hn8f7qFUSMyiNXVYxVagIgtMaT
         TLo5J9TEARo1twVC3Py8rSuOHR+0c1U0pZHTdfQ5dtHlYMQFrkgEar6YeaN2xHK8ZuUK
         5s+0HVc39k0gBSkg+RSy5uQQx7+H6jRjCJb+g7c+iq3jUSbhZ4gLdzSLDipjpHJY+8jZ
         qtpXIhyQqZi4EF1jSTXyYcSdLly3EG8HchkoDwIAMyc0QCR3MV9a/lGVZP0HY1Nn9CM6
         j94g==
X-Forwarded-Encrypted: i=1; AL+hErEFidUDJ+K5G9eUxXb9TmW53TlLC5GplEMCVfx+BWVyur0M+Mr+JO0Zz+Er+7YAFQjOOJWKdZETXjoUK5KxV4tBa3/W@vger.kernel.org
X-Gm-Message-State: APuU4Z/IO0nDMFGA8konJ0YCEl1RVvw4KsVd38rw6CwtnO9KmFHpZLG3
	Ukql3dBeitgyKC6hr0eUNhw4CLUaa3y/g4Od2ajtGXskm26O5j/nDX8J
X-Gm-Gg: AZFdTZfAvbiYMr0u2OdP2WWMhT9IPB0OzFqLeNmXKIDbJ2CJaOfehKllxai7v1fVtwx
	DGsJAtUNdTih0YJ8cxnX5NyUEbAD/aQEe5RkkAdw9d+UhrN1ROV0HqegrxjkyTmQR9KrBHd1h30
	IvgkyetliJQtzmvlXNiff4UVMlTSsTSSowu/5HPNOZ7fHXmKGa8+qfQG9gAGhcFm2zpfyisPFRb
	77ZS2DKp4jtP8ytajb1aKeTEnN+EkISAxweGzlFRlPoBTtNg/083Tmu36LOr+jOJl6yaANUUrz3
	TMJzECSH8aNR0yQXxMagNye2O4qP973yqdCqNX3HtaJbVK0hvRpV6WK5yNiJ4rDdC7L9SqxWu3p
	96+6ql6zB077XYKjlFr1DgiFALNP58Bwzu4JJ+fpVet5CQHGxW3pX1Ga7txD9wdGfd6M9trh+6g
	dNpPFObcrNTk66w8JY7LizN4RIwGC8Z8RO5TfxITqBeXguA+MogLXf5mGApq7FRKh1NWSwPDu4b
	GZ2lvfV8AlxcQC/Hrx72tnHTOVskaSFpHBQKx5kp0iBBHvXeWOcK9g1PSxQ19bGUqm0sGvDiz8M
	1Io266kVcA60HXBz+LPFoRY+b8XT
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr25542860eec.23.1795907561034;
        Sat, 28 Nov 2026 15:12:41 -0800 (PST)
Received: from Machine ([2601:204:cd80:e00::ff4c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm80456994eec.13.2026.11.28.15.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:12:40 -0800 (PST)
From: Cymirk <cymirk874@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2] platform/asus: asus-nb-wmi: Ignore GX651AR event 0x5e
Date: Sat, 28 Nov 2026 15:12:27 -0800
Message-ID: <20261128231227.10616-1-cymirk874@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221454.6749-1-cymirk874@gmail.com>
References: <20261128221454.6749-1-cymirk874@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ilpo,

I realized I accidentally omitted you from the recipients of my v2 submission. Adding you here for visibility.

I also wanted to share the successful hardware testing results.

Hardware testing:
- ASUS ROG Zephyrus Duo GX651AR.
- Fedora 45, kernel 7.3.6-300.fc45.x86_64.
- Built and loaded a modified asus-nb-wmi module using Fedora's matching 7.3.6 driver source.
- Keyboard detach/reattach and typing work correctly.
- Wi-Fi remains enabled and is no longer accidentally toggled.
- Restored the original Fedora driver after testing.

For clarity, this test used the equivalent GX651AR-specific fix adapted to Fedora's 7.3.6 driver source, rather than the newer upstream-tree module.

Thanks,

Cymirk
