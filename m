Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166051;
	b=gD0vimparWdGPrs8zjhLTshNybL+PQB6INvANIlxRzq6WGpFKrkIJb73Tc9miaV5BYHm
	 eg2wte5c5Nk/sp2HHV1ODMI+OX0SViY8wb4jOhxU0PU7dx6RBY6VY55s6RcTTYZ4jB73b
	 nbBMimv/ixvrF/cwvgwRP4yeTUc24THrXEGSRdRm0WaQ/MqAMwUV3l/INqdPTDpmpLocE
	 RZ64BserPyg/yTNVpz3cr68OPRUT1AsUxpawEm+gzdLent70FybNiR/7YxGbiknhR4dMQ
	 sKZrxy8kVdrSYRl6FxYv8Pl94Q8ccCjD81EIVqrfq5BZc2jsQjxsdurR/jQxSrKCN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
	b=g1GED9NtGRvD0H7fCCPWGftOdpyr/HLFAjCHP1VxWi/RYvSYHssrFbo116cYEYii5H7K
	 B0Np6HXpvzL8dASEF3y38Xii5BuFR8+g4VZfJ96C1OtxCtAFEYYW+1jTnuNURECytCW4s
	 T//DlcEA44Zt/EC91/G1lnEDOMGRPZLFYoRRscEv3W7F/fDNaeWjyFXYpIFFebsoZhbvd
	 2PiN0Uh9cV+jgisa9Zs8dY1ZjgNFMQ6/eMtj3lpx0Ig86B8VhpmPzVyQALBabRXNKyenv
	 Y9u2Bv1rRnu+2JRM9OT3ODUoAxEg05+tCnfHU6uGhXP7NHjK9Ahkp3dDAhTega3JoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56C6606A688
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 12:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso4216947c88.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 04:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166050; x=1797770850; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=JUI+TKCIWhZ8Oy8qGJKbtVowfUSqtn2/LTSyZIrMDEdZkEJ+RlOK5s/OGvSpNIIsRX
         6rh2IflpNJW6lZ35VFrzNGP3H4PKJdlaTCePBOWn0QacUO+8bCGGuT8ACaYDFq6ETUpP
         D1/cNY4mdsWBgZZNBOuH7Kbk60ejiWRmcduO0fljUJ1GaN+zGo72V7R9Godg2L8nt0Pp
         /1wniYJCGj1pUVtP6RkJEUYe46KLkaVq077ZgVEi5M3Zs4o5i57weDbhnEJU2I20jyPk
         x8ElwatTG+fGgmn2lcaiTNsmQZjSGD4v3EBZQJSDHDsw0Czid2shvRxQfqByUwVF0acz
         k5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166050; x=1797770850;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=fvqPhd59aVLHKGcF/KufeIzUf+CTR7RSYj4tJLR9hWA4RtjCqzRju6fDd64AkajN+8
         SS93Ud+2Qb3ge/RqTB61GqpQ93QHdDJT8uV4TSuQONiJGcpDbIqWUcZ/X5UyDE3vSgzz
         K9Hj0vhIzhxHmi+qaTYYMzscvdczrtQJksbYIsxJJ+T6aNVf8Z7ID2R/YwaXcO1ssOZ/
         jxEQTY0rKkGxfWD4b60Dc1SUiFDspldUvpWJVM35L0HMvDyAtrh0dJlkMkdGImkc7Kix
         2DqHEFxdWieU9PnQpWEpWnzoaTmZH2Bpk3pc48Hz67xQn6R6Ae+s8MTwe7XYZtTUDTWv
         TTuA==
X-Forwarded-Encrypted: i=1; AL+hErHdsNM/GjPt7Qd/8G0QyY19fs580wXQ9k7tAgItcEvHYt9x5+vlmWoN9JY820okkR9+NXa3AWtwVNzOh3dE5IvmXHsy@vger.kernel.org
X-Gm-Message-State: APuU4Z9tuG+OoCkDKcTFNb9rkpWRUGJjcvaQy9XlkesJYlihe9KaE5fq
	V5zLyCdPDVbRRYPDNKXt/MnKlPIIP8nPsrXs+xSGePxFq2sw+LIAooH71FrFEsuhS8k=
X-Gm-Gg: AZFdTZcHCW8LoDlg8Wniczb1LI/3plwnPutf4tIeUlBUhp8oNtZdUI74QTUu8AV5PzV
	Ic3ZutEjd22yrBxQ17/5LAEeW29d5t1eN2FtK2CmJO2DpvLohNBop8c6PeNHiP+/1jewSxg2h6O
	dVNYZkJNiK69xB+VKzYSN8y4tTqpejGJNVzynujX4bCpUfpjVgU/udnERgml/WuiFzUJrpr7yti
	98f5OnKlhK044iz2X0JymwGjVB1mV8NqYqKuXmZ2u0/WxlMRvRRzl0M0cuc0gNkXQ4/3W/0ic5O
	Kjy/PNNg2GqaIiQ+6P1mjoN6BnwNCCfb/KvtZYPZURPd12+UTr/njsPXVmbBKJvpy95nZ5V+tn2
	cuD2MKna1qpdKlUxsmmPfrd/Rri6FBsN+Bu9k1NECC1vw4/z+AH9hRpLjEaawCmv1O/8z4elakV
	VD/RqGIe9Qs/s8C2QpP3HxcsK7YylBhTgTYZt3YSJJGTjULeHxv4dpW4uE+js6H/5lxSiTT4IOS
	OqkfD4AOhyLbDtLIFM+zmHKG0vb3pP0ISGPUfPgjS0bCShMcdny9U1i5/wcC1m55XDq/sW4ztud
	JdjTwexPMiAANLvG3y4LhThBThIPt+iqNjFimZ/ujUytMmOxm8Sl/WXWUKd5QbMRfZoigrXZ7sV
	8NyXV2FCLk6jOguryGrrwAskGOSbDz/+dKEw=
X-Received: by 2002:a05:7022:92a:b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b621c1c62cmr5391060c88.41.1797166049894;
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates before acknowledging them
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.9488254643265236358@gmail.com>
In-Reply-To: <179708174100.96393.11764144456235713079.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-3-getfeus@gmail.com>
 <179708174100.96393.11764144456235713079.b4-review@b4>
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

The fallback passes the zero-based index of the port whose connector
change triggered it. It should only consume an update for that port.
The USB event path passes GAOKUN_UCSI_ANY_PORT and takes the first
set bit. I agree that expected_port_idx would be clearer than expected.

> As I said before, I hardly remember the hardware behavior. Is there
> a way we can observe the usb event with null updt bit?

I checked the I2C traces from my November tests on the MateBook E Go.
In 20 sequences where the same IRQ thread read event 0x22 and then
immediately read the EC registers (0xd3), port_updt was 0x01 ten times
and 0x02 ten times. I haven't observed a zero mask in that path.

My commit message was too strong in saying that the EC needs a zero
ACK. I was preserving the driver's handling of a successful read with
an empty mask while avoiding the shift by a negative port ID. I have
no evidence that the firmware requires that ACK. In v5 we skip the
ACK on a read error or an empty fallback read.

Best regards,
Lee Youngjoon
