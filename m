Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166049;
	b=ICluRrl0Wcjp5qZ++YGOx4MZBCGSOXa2/eGUI0b8qXqS4PvStlvB/M9z2EVGLH1/ZiKn
	 20dKYxXBzYeUNn3I7vlaAJn5cnYo21hZhzPYtYYtXcaQgMz5oO2dJch8mWo3KWi5jfvTO
	 fWW1XSqqTdI9QOQ5d0D3Yf+TJi3l3QhB4SekclEW74THTpaz5QG3Uo1mS66BPmEwH9s1w
	 PQLIP80OWQoxOUnl6poZZI3uAfktIc65YWZaxTz1yQ46nS9deocbLvY/oxPD5jucScfpA
	 myAM9Z+CwLxfpnfWxUVRCeb2X+44VFInBWJX+k5pmFMxEHEnWNN6u1kuXcEMyWbU7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
	b=CBPotRlagpjp98ChsfqkL0HeKGMrFRsUvkxOR0zNsY6c5e3wcu6vwzCY4DGvUDenp3Gc
	 Unq5pOpRDEBWnOCBr+qBWBvLKvleff5UpfkjH8wD5tkCGFHRDhorjHXbcTpJBdTorlWxS
	 tk46NYHX+kGbDurKLSzoUhAJV33pq7kRvBAFM2oqQbmaZ81LM/7K62I1SGpie9oWeH92a
	 +R6hFiLo6+qgyGY80LAZ5szxfFhigEUjZ8PNVns+HIQ55TwqB//9PoQT7/beDp1TSO0pD
	 mpWp8TlmA3T5YX/WArZIQpCHnSxZVGISiwvDhUFXQTqFD9ikU39pgeTBBXxyXHk/HpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C77606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so3854623eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 04:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166048; x=1797770848; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=FtwVacdLBvi9E0pOSGZxGrPXI8wBQKq4xgKaOFUcrcMgJLaB15E546kDRz4w+uxbUT
         J2YqSQ/qPX6jYEbDPuvHWexODCJSx1y8Y1dD4zkkLZv4FBFg4TAusGfwzxwlHxKX3HiG
         pAcwfeeWtybBL5lVwXfEl8rylyZHDcGk5vJxDuzBrqjVwD5NIA54pRyUq+jH73yRdU1K
         oZoyLNHEtVNN3oin7xOalmZ3Y/6XE63FMbaKR++HFgxd8GigPvk+qceYYoov19sucopH
         RIrvP4cHwQLohOE0YaAEld2TN5JcobboydYxWrajgoqKl6vofp4CM6Xi4sgwH99aA8FQ
         SlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166048; x=1797770848;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=VnhRvrUbg0kv58/sTBzaiZ0Jy4UIY83YuFLN/LG6zmDjslnSAi+7ynJuOBlMJGF3Kk
         teCrKxJceEreDoL20eXOPXAKrDj/oyVwtKN/jvrPr4Pc2Q1gN0p30QPGPtKcTa1ZtH9v
         sFOtaFpGUSLUJOdbumT1ohqV6wzsqb0HmRvZTHLcpAre8LOfc+2HXvfY50nfB6qFf6LZ
         tWR2A4jh78aNdhpRvJZChMaXr7t/GDQWR4p1lHodcZ5udh1KU+g7YORWguNfO6Md0a1T
         nqbRrGpucTy4wOKP/3VLRrGUIrH2NBb8hXUkWnictPGK1gsEOca3iyVmAf++y4oCPxxa
         v3nw==
X-Forwarded-Encrypted: i=1; AL+hErFn8eBdzZhiKcgfgknDrWBGCdf6RfMWMTiRUxW7uzTmxu+gg9CvX61ike0/X4p+ERdDxd971Qq0LGvZNVGVwdt+NILS@vger.kernel.org
X-Gm-Message-State: AB4q+uGyX/DL+r9N75x6ohj27cQaHQwEGuEy8FNyKEmOYkXSgmXF/+AV
	h3hm2wQIDgpS2FTBJK+2syZCq/2dFyRx937fU0NKD27NUdwzwCMV11Nq
X-Gm-Gg: AZFdTZeyux7nhzNVwpMvFFxYDVCUF1IKoQmhnjlVUICFxbmZakZRrICgjaezH3NFsFj
	TmeFKbBDST611noBwkbTWVaWOc272Gj42cZD1P5q4k2RB6GiR5UwBv0F/8kUoYdjMw5YUqia9oM
	lRJ1H9TsExujB25C1fTPYqg9krGC/ssZjkMAJ0M4AlQzr8bcdKzcO9m9FV2wlbRraYxyxkBDE48
	zjzlbHENOgRBut7qzsC05PWGQ4LF887VAH+v58G+T4rcsvGcMTwgRRZvHTIBTjJxkhhI4OH3fQj
	ShZSLVglSsTpGkJre8romxY+I0zxKP9+ZZGm77twM7NSLDX31q0DinR4KwbqXzIVHL9ZiPdyqvg
	8f7I5n7wlneRkdwIDs5VE26hROynSrtG3xrLvB6BgnqCAWL1OwlADfZOh2jkZi3Iftblt1PZLPK
	tCrz0aCvODzzXljfB1wWQOIVBUohGERPR17tTGwtyZ+Xl6KV5otu5vH4sKuOcFYogK6HQwYtzWD
	b5e7bG2kKMrUV/3bwW06vQl0B/ex5mLg3n3KCN5uG0SWJn8/laotfT3kRzbeBM7U9sBHjpm669Z
	9uRq6KBAkoc4upTA2kLe16jr9amEn3q/COy+JPCtmoiathXSMZYuaCQL9YUnoC4a/LjSw88RHvb
	zSp/aCbks9jQylptnPLREA6AynFR/9gu9qe85
X-Received: by 2002:a05:7300:7313:b0:367:185e:867a with SMTP id 5a478bee46e88-389fc9a0d99mr4763651eec.38.1797166047758;
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector numbers from refresh
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602066.49732.534304374389854273@gmail.com>
In-Reply-To: <179708174099.96393.9216386841992281434.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-2-getfeus@gmail.com>
 <179708174099.96393.9216386841992281434.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

I agree. port_num makes it clear that this is the one-based connector
number. I'll use port_idx for the zero-based array index.

Greg picked up v5 in usb-testing on December 11 and it's now in
usb-next. Would a small follow-up on top of usb-next covering the
naming here and in 2/3, along with the fallback comment you suggested
in 3/3, work for you?

Thanks for reviewing the series.

Best regards,
Lee Youngjoon
