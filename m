Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812464;
	b=ZR+oIPFUpZ7oXBWbIM+E69YcID2q2KGCJ7+/fawUHHTm7TP0tZEo9J1rj306Csqt0D6/
	 +8TvS2FWLRCYEKDeXRiUWTe+xfSE1oXL56TNx5ZBj8hhisRtuLBxVi4i+6eIw5SoV5Ou+
	 XtZwXiYgan7SLPrZnfKz0ptcDpLJ2GpAE+SjB7YUXHAoGWjFuPemUYIC2LLYyYmhN6ArE
	 Sqk7+wvLelEXUNIuv6p5g/myldMJ/JwLVwawIr0o3+qe+28/5wyUQj69Ptmftxiknzyk8
	 tdgDS8RvpAmWZwnf6BVsik19I1vN+fAkkV1qhcwe9MDR8Jhxusj5/62+ySVu4X19bow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
	b=sZBZC11wk2QDGo+DyO6cYOZ89jYtLf+wqgOP0QVEER3+pgfbD+ZhWBJOMT2VgDPJ1EMF
	 avfMhWP5vnnG2ucl9BbSdGf+WU+sP+PLzpXxtJW66ZcaNyYKZLyRGAmii38Rt26Xg9RWe
	 sXfGoeX4FH+EQGF8/rDuAYu4rSyi2y83m7DtRwSEtCZQjwebhvUo9wQ8KbwlDa16zR2Jb
	 HnFMeW15WsR1adbl4z+SgOY6Jz/G+ty8xP3UFnjxHgPacMqxBacfHgFBbCV51ChewJqw+
	 bp2wtIsEHFtPDVfXuNqbqOAMO3a9eablUdZglvFCE4BCH/7HOwvXc5CWAtZyQvQbo3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvObG1aV;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B69606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvObG1aV
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5834771a91.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812463; x=1799417263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
        b=LvObG1aV30pPUMDNOjiWEMK5r4jVpJhn2OH6w3mY9Zni5mXypzBhCk1znU0n9nCEvd
         975o3O6R/DbuGvvh33FsqoaXpCVFTq39fDgG6jtd+4d5wgr83CabSgdWiDmGXKDpjgw5
         y7xSjqjRUKDUbQx6UDp3OikyyWJXxQAmHq49xAaEs3xhmfsHz40+FKIWa1UcJdqEZpc1
         Xghp7J6EjGjd0Vyb2RuMHlXLJs8EtK4jU1Bd7fI29wJUKH7soyaMfE7HWWW8LsbfS3Hk
         HQCEhHUxPnrcwCipfaapmLcuutNWCIzNB3pMLmgmK4xhrTRrTwoQJtVCNK297HDM0p8L
         5jCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812463; x=1799417263;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
        b=D3UHfyTMvy42PNSYdteFH5xrRi8CshWKCuWtNqjBxsLfE8bDi+Ix49v8K/RARLNUBr
         7GOeboc3JpyUVOGQ8qhwOFeVXt7LbSmVDsy/un+pQDUIFt/bNUAOWHCduZcSmb7P9o5t
         tMWD3m0luuKRMSWNtXzCGt45qQ378sjNae/adZMw530352fvDn2O7rzDQgNpS7+1eAjB
         8PNCSlSuqRgZHTu4J8mcr6KTAZS8UdQ99e121O+QPgR5vn3soTw8ZZMG1I4qa3eAQr4c
         upDY1CCMtCPn45d7PhLQNDbVHPI8Ntx6E5ISKzpvyhCqvr7aCaR+nCPfpU9crZzBxXCJ
         Zx4A==
X-Forwarded-Encrypted: i=1; AL+hErHXHQe84Y5R6VKp00aBnSE72i/vmGpTYK66VfZzjUhUIADiSKd+kkZC0yvA0iKQqc1wxPrkw9sJwKDSvgerf8MRDaBv@vger.kernel.org
X-Gm-Message-State: AB4q+uEeE11bkWMoPxwXXsJVhqGXvJ/xicqSncx7PikHfEI4dOVvvP2V
	7d3FL+coswg2Grg7j3RICP4AZ+lNtec01WHs3OvGlOpgkDp5xFHqD9XI
X-Gm-Gg: AZFdTZef6MfpXcuKWcJhJC1JZlObBTO1aUOAyUYEuzDrrVd2NwifjGQwr8nB2iVBvLN
	MB2hHtyyRMEZUAaZaWkxr7kcluDQs9NAmB6jrf4KVx2WxARoBs2oqdPf6bCqlX3k0hOaEOQifGs
	s1PyF8vSZ/7HdlID16TwustaL5jBjM0UI1nhaQOb7umS+5+1pnq0FVgvfOB4vXryxnBg545gNUy
	lv/UH3NdtODLZK7+WzfC8f4xh0ev9nONyPu2bqe8pLStUuB/X4fWkC8aRd7kMvH/KbyaWUscYhX
	dYsVB5u4B2CChxrCYpHc8m4kITVbVYwvi9j6zFsM4Ukd8715lmGZMt3tMi4fXdK82+ET8kSvXsr
	huuZiei0B9fTz5pAsxjsfzGfCZnnSEvaFhXVtj10cDVf3rCGGseCvS2q4P8VxtAIrUY8sXsYnex
	A6rDjhofdN2eNgISR4G3jlya780Vd4lnDrj1zivzZtUz4XlU9RkECKiJ6KhC6eJ7DkABCmETL5A
	8eX8SVOLfHxeDUUohhQ18d6yeRq90lyq6/Ng+6vLUqMA3Ap4XNs7SBNtR8Zcd7DAWUVaxvI1mPl
	MjxDAww2+5saxQdjxTPHUVYaWm6ElCz8L1+I0nVmqvuBzZ2YN4vtoW7yoykqfpcWUKRCwhGaLuR
	XB/wDQsya68kujC+1
X-Received: by 2002:a17:90b:17ca:b0:3bc:adaf:99e3 with SMTP id 98e67ed59e1d1-3bcadafa278mr8908354a91.60.1798812463005;
        Fri, 01 Jan 2027 06:07:43 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm45015481a91.9.2027.01.01.06.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:07:42 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Derek John Clark <derekjohn.clark@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	Jia Ston <ston.jia@outlook.com>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Fri,  1 Jan 2027 19:37:28 +0530
Message-ID: <20270101140728.500731-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAFqHKTmUAkzpexb9mbU75y8xEuMgLS+f6uo6wXkAfoxryyXcUQ@mail.gmail.com>
References: <CAFqHKTmUAkzpexb9mbU75y8xEuMgLS+f6uo6wXkAfoxryyXcUQ@mail.gmail.com>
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

Hi All,

Happy New Year!!

I did some holiday testing on my LOQ 15IRX10 (BIOS R3CN44WW) and some
research, and I have some more points to discuss, based on Derek's
comments.

On Thu, 2026-12-31 at 13:20 -0800, Derek John Clark wrote:
> It is unclear in the docs if the firmware will accept a new sensor
> ID, or if it only uses the sensor ID as some sort of
> validation/indexing for the EC memory location.

Neither one, the firmware just ignores the sensor ID. I checked the AML
of 45 dumps from my collection: 33 from Legion and LOQ laptops, 10 from
the Legion Go and 2 from the Legion Go S.

On all of them, Fan_Get_Table returns the same table, no matter which
fan ID or sensor ID you pass. Fan_Set_Table only uses the ten fan
levels, and on 12 dumps also the thermal mode. It ignores the IDs and
the temperatures, so they never get to the EC.

For example, SFAN (line 13183) and GFAN (line 13125) on the Legion Go
[1] and WMAB (line 49548) on the Legion Pro 7 16IRX8H [2] never use the
IDs.

Now coming to the tests on my LOQ: I read the fan table with 112
different pairs of fan ID and sensor ID, and it was always the same.
Then I wrote the same fan levels 16 times with different IDs and
temperatures, and the fan table in the EC didn't change. I also sent
20 C for all ten temperatures. The fans didn't speed up, so the EC on my
LOQ doesn't use the temperatures that I send.

> My concern is if some other piece of software has already set a
> non-standard sensor we will have no way to know about it [...]

On these dumps, that can't happen with these two methods. Other software
can set the fan levels with them, but it can't pick a sensor or set its
own temperatures.

> If it is the former I lean towards 3.

With option 3, I think writing to pwmX_auto_channels_temp would do
nothing in the firmware. It would only change which temperatures the
driver shows.

After my tests, I like option 2 more. pwmX_auto_pointY_temp would show
the temperatures of sensor 4. Fan 2 usually only has sensor 5, so if a
fan doesn't have sensor 4, the driver would show the first sensor it has
in Fan Table Data. Is that OK with everyone?

I also found two more things on my LOQ:

- A temperature is the end of its point, not the start. Points 3 and 4
  of sensor 4 are 64 and 71 C, and the fans only sped up after the CPU
  got hotter than that. The AML of the LOQ 15IRH8 [3] (line 138515) fits
  this, but the one of the LOQ 15AHP10 [4] doesn't seem to. So I won't
  put it in the documentation. Derek, do Lenovo's docs say anything
  about it?
- A fan can also follow a sensor that isn't listed for it. In Fan Table
  Data, fan 2 only has sensor 5. But when I heated up only the CPU, both
  fans sped up together, at the temperatures of sensor 4.

Derek, thanks for the sensor list! Btw, CPU power and GPU power (6 and
7) are swapped between your two lists, but no issue :) My dumps only use
1, 4 and 5 in Fan Table Data.

[1] https://github.com/hhd-dev/hwinfo/blob/master/devices/legion_go/acpi-N3CN39WW/decoded/dsdt.dsl
[2] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/Legion/Legion%20Pro%207%2016IRX8H%2082WQ/AD748CA8B13D
[3] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/LOQ/LOQ%2015IRH8%2082XV/2941E20C751F
[4] https://github.com/johnfanv2/LenovoLegionLinux/issues/650

Thanks,
Punnay ^.^
