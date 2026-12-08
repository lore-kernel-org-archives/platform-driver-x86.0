Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747668;
	b=yhfsfMLLA1DQC2WS8BwDjD2u/sfOOrgvKA/ESTfMFmpDaoyjnTNrJxykl8CIExSblcpP
	 M1kiGE3sYG9EfRxHhAq91B/zHJYnLrjGE6GXkmpUDnZHrE+a8dAZ2yq9OEBqkR/f55PNf
	 w1oLIt/fgk76AnjAH7tqabZrKXza6GU+HUtwvaS6/pPpbUZADrNS/zKMGAfpKply7qtrp
	 67k98i15P+9JS0VR7LO5mwfSe2hgQ4ECAD1CmlIBAFOYYh98m+7oK+Pp33kMHt9BWC7xn
	 tnXswtRpi8XIxk7UmqQXgowI9IJbh0N3KiRdPWTUQHMnN6YTq/8+DFyy56KQaBROnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
	b=UNy2In6rD/xxyJXj1WwH1h1YqAEMpaW2YmtOMlHrLEFGqVpnKmEhzWD9ZcGWd7vHVREf
	 INACy2p9K0/aqPPQdu857GEHaDSZ1+cNvdv8SVbHwDS2r4ncYQrYpEh54IJxcNW4U66Sb
	 o16pfmR79lfVJtNhSIGXUOcysCCVZHB3IvduDQW8G6T/OkzpG/wJofPM/WkBPDpOgamuU
	 1tM3686LoInNFHtBzIa5uA9YVuiiWUpyIvpRCt9OUg4krAbIPYDEpwmK6L+kL56/t3qzO
	 RoD5ysJLE605H1/YHDLV+ss/kYfplYBa8eErELZjEdIE7aJX1wi/Xp9bOoSWddqTcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnD0fHCg;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25BC606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnD0fHCg
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce150734d53so1109385a12.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 08:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747667; x=1797352467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
        b=hnD0fHCg9pZufKYenuPGuhbj453oU+KAxBQZnMIMjM5Fz0Z3XGBiu+j8gCJrbm+bt0
         wM8XM5+otkc8chXD3CvVF0x8FqHtskpISP7fDcTDOF1ZRk+rM6IwaPksOg6DnIiGnRIb
         afe3rz8Vrm/SbhX25JrLF+6Kg59Upw3vwzRyDdxbKTC5g8ARZyi0LsLN+x+KxBvqcrrw
         DirBXyN1jchbIZjUVi/49oxm32ie0iTKnug0jy86kDpqdxzymzEiyXqJU/yDCGWGckeE
         SrW+wthPLoEdCyi1UCQ47Tc8ApDDp0yLFY0SWQ0Ibx/9A7u6omWWn+7Djz5vgI9pdKa7
         xRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747667; x=1797352467;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
        b=KWHqz5q2hRO23BdCruUfnOLQ8lGmW91yx+tu9pOe92lDtsitTJ/UJMA7TcPVx90ekc
         UvXZOUc2MVU3UIkrxOcLszbIT3XuXV0d/EbulJoFnG8bXVQ8i1MoVh9iVgw5YT9/Bc+U
         +fLL8PfqkHPwZ5f6XvYmgHwT61tjiV7Fs1u+zqp7IP3XzL8Gv3BpGpSNr1TFZ3CTYEw4
         Z5AWK/uxBZn/Adbh2j43sE7rAYRjQntL17/XlFI30Akz9h6uDUElQthgJhaj/p4fJu8K
         2FwkINUMb957XY5opkxcCOf4HTM4zEzdHjZ7fMbhpXMxtM6Hi+fSJWpJbHOO1RdgIsXm
         Cw7g==
X-Gm-Message-State: APuU4Z8TsGE9074MbpCjKY7AedNoHixgFvS61k/QeRJsohNixdn8zLqF
	eb2yrGHCOwQvOD+JY8FCySTnjJj0GbxIEmZXjoEF7jJSoyog0SsOLy1z
X-Gm-Gg: AZFdTZc0ik9JDBWYy8XcQlOQt+vxJMwv0MQHz4OWkdWaVO0d4oM4Qb5/19OQrS6psap
	QbtJ9G2PQKpLnWzALOi201wypUGwxkZlhRKjYosaZc2XTPuJ6MdYjh5LuuK/4uTrWqvUUXdniiw
	DFZWk5+rCknumLRrCSGUjiCBU1ZmAfdMk6jFy8icZ5Xj1pIcDilIn0Zn9Us78/pzJkqanzshwrf
	PObrhPf8lNhSiVccja0AHoHqkQ4lUZDhqcmeYVBUaUsiZ1p3SgJup4Vw8PVpyQVw4zexas4aJKj
	gEuqpnCkfVQFqSBG72jCgYEv1LwqeXQLfXdXQERTeVC5BpUS0On3HVXzt1wI/+Kvb1P7BnPpnzc
	7qEJa5+pJRj/3YBDedhWLS+90/l8Eo7qFX79WAdlOLxlOxI1pZcmgCENNDPJBgG6DUq/nomzlJR
	+rHVk/RAZxMp9R5i1SAFDeVdR9GIWAXCVemBg/QOaMm3DkxII/hxAvUEboxh0Ic09NIz5jXi8oZ
	4vslKlkInr/wq2KehXYOCgE6Xk3F5vKCIJsngTlM5AdSMoTCEOTw9thfIu5d6ZX/N7iuXzkzl2v
	BXVa3GFgTrnZpUNDVCz0gNtqX5SAyD4zGK29rLBX+uLuIOgNzfEaNpmW5+6dMlW/LVhwyJw6oMU
	6GN2UPk0=
X-Received: by 2002:a05:6372:a748:b0:3e2:a849:64c0 with SMTP id adf61e73a8af0-41562726ea9mr13001852637.51.1796747667371;
        Tue, 08 Dec 2026 08:34:27 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce169618699sm1166674a12.1.2026.12.08.08.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:34:26 -0800 (PST)
Message-ID: <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
Date: Tue, 8 Dec 2026 22:04:20 +0530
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
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Slex <alex22_7@hotmail.com>, Radhey Kalra <radheykalra901@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 9:45 PM, Slex wrote:
>
> On AC, reading EC offset 0x95 through ec_sys (read only) after each
> step:
>
> - stock module, platform_profile low-power, balanced and performance:
> 0x00, 0x00 and 0x01;
>
> - patched module (the three patches) loaded with the EC at 0x01, as
> the stock module had left it in "performance": platform_profile reads
> "low-power", and 0x95 is 0x03. Loaded again after "balanced"
> (0x00): the same, "low-power" and 0x03;
>
> - with the patched module, writing low-power, balanced and performance
> gives 0x03, 0x00 and 0x01. 
>
Hey Slex,

Thanks for testing, I have same board (8A3D) from your testing it seems
to be working correctly,
If there is any issue do report.

> So the patched module does not misread the profile: it sets low-power
> itself on every load. As far as I can see, hp_wmi_bios_setup() calls
> hp_wmi_hwmon_init() before thermal_profile_setup(), and with v4 2/2 the
> PWM_MODE_AUTO case of hp_wmi_apply_fan_settings(), which
> hp_wmi_hwmon_init() runs, calls
> platform_profile_victus_s_set_ec(active_platform_profile) while
> active_platform_profile is still 0, PLATFORM_PROFILE_LOW_POWER. That
> writes 0x03, and thermal_profile_setup() then reads 0x03 back as the
> current profile. I have not checked what happens on resume. 

Please do, i may revise it if required. Also judging from statement do
you mean it stays in user set platform profile even after reboot or gets
stuck after unplug then a replug of charger and reboot in low-power?
Do elaborate a bit, also do check if any other software like tlp are
being used.

Thanks, 
Sourav


