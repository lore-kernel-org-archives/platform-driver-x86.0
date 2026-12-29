Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553930;
	b=xxZEndiJTt538YhPF0FZxveC4xSQWVlpSS/PUfGsGIwFM03YD9c0O/SjARQ3qPiTHWQL
	 7osNANeK/gP2uZejiIn1rt3gbX8QSBkmOeVkLxNBljeKqQ2OCAt9vzPfmvNjbDGeI/DEg
	 rXo+/yctU6voRTibj5P0m+89FfZtF2DRjQWFQ1TrSAaOUcSQtf9USTg+VZCr9OVGTWL4J
	 gXacSI+p/zfFutz7OuF/vN/wcY7Rb+RmJwvpGPAGtNq8r0mo/n16Dy0dJHF6gRCkmdFOc
	 a6GLtJBe4jOiMzrPdwNL4AW7QKqJxib6brqUvLdPMF7ovSPEREkLAC4/5o4b8dkbs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
	b=a1XZGJbNy2mTjuILzjTBuTwBy//6liqcvVdFBwfXP3HPjQsMl/iZca3SRRR6jV+WiRMu
	 NfdxnLzKK8XjET/d+AEbRag4SW7AT8lqgg/P4PvD7YWgXrJupfZERzQZ4H4VOpfBeK8JV
	 8wi6W/64C3lx2mdn+gPBmyjeE9sXH3Vs5YT2zSVK9m4JnUeuZKFjdPafnWuKcILbuo6Hf
	 ava36Zile9tqdgtfTgpxEj/9u6feo52kFL/X/cRLuMv2bvbe1c51rqyCQGr2j4UyhSvkz
	 QN9nhuIuY9opXgcGEEY9Pt9NyV1hsnwkN0DaMTsX3zLtNoTAbjQgAWiIE8ukIBa+n0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eb42EbIN;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C59606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 14:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eb42EbIN
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3809564f8f.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553923; x=1799158723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
        b=eb42EbINp9JkYrif0D2lIy0qMfNc35+3X7axFttHmDtawbIYkuWgtfQGdnPQZ+YJzR
         vTwLDl7iNxwT+0T170M022bYGTX8g1681pEAsKlane7jmWEH7nMGZBddZJYNBMSUvgtr
         BRgF0oNCoFnteOselaVR+bodiYsI3WF0MHBJWtUv7FhPoUJj/WV0tR8IX3Edm2pYtWdw
         VHUBg0GnTmw/FTPW7o7cuDM07zI78dzT6V36TuS6qoOkoCfQUxGgm81YidVNcmbqzWNh
         kUxUwCoBFoEEFsqXqwA2tpy3wDmAqRyKjWSITk93PiOh4GCte7z5kC+wjSP3yrQwztYC
         AYMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553923; x=1799158723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxhBaWetmcpyB8diMsO7MAAdsVpvHIF3yF+lJK9Hht4=;
        b=dM5NtBpfjGTJQ5C9HS/8e5QTl1x+k93WwNqlHK8OJ/bib35800jZ48WcUedEvmn5NN
         j1MtHse2sL6i/M0AF43s0ny5gS0fESxPe3ePHIHq4fIMc0fbbf2AFIK2AipObhwZulZV
         /J2qiT8Y8XUKfHW1mv1W+NHk1XeLyHW+A8dgdVSSKz0e9nwh1iH2fuT94AKxkr9opngm
         AyNassW6o16JgOIRNqcw/UBVriKVkrRXz+t1bGwg/MJUGt6MXKZIykkW5NLith4yyUBA
         U36O0CDMXvtx+STJvHWoEl965fHHSxTMWT+QFjr+1/2+EWDwuNxuUUnEHK0sv1ez+QFP
         XtXw==
X-Forwarded-Encrypted: i=1; AL+hErFVvBFPMx3xSuwwxFbECeSZg2ZjZXbCTDlqPBevDfoGZ5SiKlYGAHU9bnXuBlDQ8cP/3axAhimUNc1WagA1rxIeJ+aR@vger.kernel.org
X-Gm-Message-State: AB4q+uGzjk521J0BDD1zyTPeb0Eh05M/PleP1qcL+JpPxMj32SoHdJjD
	W5ysKnDiGOisx8OHez9Y2ApFzyH++sXGtwKsmB1AjtDUL92ChWFqfoH/
X-Gm-Gg: AZFdTZcY3eE6TFJkW+of3mG9Ddmc2GkqMFWTzOXmT1VZkt8JUpPbAUlhTjAL845QN5A
	/69VQRtwD50KNQKE6k2FJI4dvMwVkVLJuVbh7aXm4jpFyNffgcZg4BU87XQCnAqNzHh0NoWfjr5
	pYWLGKokQfP3FsZj7gu+aYy7xPyIg61znyTFxfOMSwTuC7RG30f0hEfmfP5y8cCHLs4JJemKxrW
	tcdAuGQJ3zyiJMKNIK3pqszPUHpVzY3bkg+9OQj2QZ/gZth24f8UOuZ+gTZQ27qwtNBoeIw5qS+
	14a9SahKSFzhdz8m9KX8ITgLcEC74fBFZb5K2Cm5mQ8fisbZMS3ovNBVG8ifhbwoOEFNOPUX76P
	8c/DicEPDEusR2p3MLkavq0XSEmfj6FlDwy6VGD5JRelmeuLLM2afYNYP/kAO1A9PfQgM4YfaWi
	u9YXI0XZx7FhC4SxKtIdlv/6UTEzLMDAPp4g+Lsu2c1WZ/WMpdOjXPkwsIcEZ0XOa5sASJAzaS7
	jliglfEGrmX0D4vaWrqXBqIkk7yind7lcAV1YjSdWdkBR5brvdt6xci12K7WnnYXcKmlj3wlwlB
	2id2TBxoNAxwLzkuwC+k4pHEgBFu4Dbad2Z7ltpKvZQl1KG6bteYv1Vxg8KHJGv4JfmTthvf/aL
	6rpkd67eyPBJs0l7pNPTCHrHRMoOdrTD2l6JLO/ee7rtiy4ZWSfU1L09GQVuUsxA8Yi8lYmSOrp
	Cu63pK
X-Received: by 2002:a5d:5f56:0:b0:4f1:5523:1c3c with SMTP id ffacd0b85a97d-4f155231f33mr29852467f8f.53.1798553923174;
        Tue, 29 Dec 2026 06:18:43 -0800 (PST)
Received: from hp-omnibook-14t-fm000 (static.196.44.245.188.clients.your-server.de. [188.245.44.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm44915646f8f.41.2026.12.29.06.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:18:42 -0800 (PST)
From: Alireza Ahani <alirezaahani1386@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alireza Ahani <alirezaahani1386@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add HP OmniBook X Flip 14-fm0xxx and use SBCO mode 0x04 for auto
Date: Tue, 29 Dec 2026 17:48:40 +0330
Message-ID: <20261229141840.765861-1-alirezaahani1386@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e60cc9df-8cdd-435e-68f7-ede511a8b728@linux.intel.com>
References: <20261225204646.762103-1-alirezaahani1386@gmail.com> <e60cc9df-8cdd-435e-68f7-ede511a8b728@linux.intel.com>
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

On Tue, 29 Dec 2026 13:55:47 +0200, Ilpo Järvinen wrote:
> Can we just change it like this?? Won't it break things for some other
> device?

I only have the DSDT and hardware for 8D9F, so I don't know if 0x04 is
safe on the other boards in hp_wmi_charge_control_quirks, and I'm not
sure what the cleanest way to handle this is (e.g. scoping 0x04 to 8D9F
via .driver_data, or something else). Guidance would be appreciated.

Thanks,
Alireza
