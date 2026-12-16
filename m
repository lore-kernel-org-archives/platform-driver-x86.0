Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.88.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424459;
	b=bATt4Tpp8OxKZcVLobglhlUmz4MzQsdNNNWl0yd2W/Bf6JIUJZNZxacxyJJJLcGqBwUb
	 UoTn8fOBUyK2YSXKma2gjGNM2VupMLTNkuzV93+eSK8pYTNplZozXWduUz32PFkHKIyJE
	 w2DPJ3nyu2HrKZP22y+7GXihdY4lvhA9CPOIeQh9U3rgxX9Dg5bdKoH5lLH0vy3xCNmJJ
	 TWDEAAUQnOvSd5L7wMLz5hF2Mhx97aW9yCWOo8hk7lY38XaWmAv80emP93L67RU++3U1F
	 aAW0sbijWO3WK1UKNd7CVkCT1v1isep6ymVT0qD/PQ21TuxGBs2wSm3ier0RBv42INg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424459;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=MYSTwtdfpPwSd6IZc4MU1fhgIssVM5fL4u9rGc6VRGU=;
	b=NuPkM3uqc0kUJ6keoQaFohK5nlxvr+mTYWuExtiw9iPzoh0ESOLTWDlQ38GBH5YqFY4/
	 WT424MJg7aDZL/g+hYR8hSPKJcN4OgyQrPHfYcq4DL67MgWNsvjkPBsk1dK2qYPMLeDPg
	 UVTsuN6+foAK2MMYWkMOb3PMtItGVvJgYXbR1MtyY5WqoGry3EQ20oOxN7shmyhsQLUS9
	 i2IysV0Kx6xkxfMmn7whG7emQJzPmBXXmjCodtVWv0rW/WvhH+f1Z8jYcz7w6B+AIlNpz
	 BDTtTk47xboznP+A7keBpQ0i9WfU31j4TxaGdOcbB58pQhRVW3lk+SNT7XXVgNZKY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	arc=none smtp.remote-ip=34.2.88.88
Received: from sonic.asd.mail.yahoo.com (sonic-euwe9-0089.asd.mail.yahoo.com [34.2.88.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3B2606A326
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 12:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3B2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797424457; bh=MYSTwtdfpPwSd6IZc4MU1fhgIssVM5fL4u9rGc6VRGU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Q7eptWulQ9H2oRUddn5lYfSIlxTg2mOBIijJSUZ7s4NkEt3FKIZ5hpsWyQQHQZyASFTBezotyeA
 QjbipjFM9zL7pHtnHI59UGZX6TvMq3yOObFc3HGCPeKR7i0yfMwzks79OaHlBdZV+WFQt8mOQInIL
 twuCOyaEnnh6T8X6ZFi47iSp/mrq6Bb0PL90ZJs09jmFO58ku/Ef1KZvO97gEmFqNtm1WlBGL/xk/
 wXtIkWnm15poyIoX4kxRSY1uxSKR2id7O3P4cdd1YZXpBTj+90uF1O0jxnwYp/AyMZB+/1kpTu/sn
 C5QXUfP3v5bwZOSjI3/5E3Y98yb3wCYd9zBw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797424457; bh=k4QwuabTq/9x/YNHuvZBNYylRYVBG51CRxWSnRAgPM3=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=jzLZSsT/UeSAepmP53dX+/3kjWV
 meEbcz0qkPgDGVRpfvlJrT2dJdO2Y5B76UOZNdQ/zhX3YrJepiG6xhCGxyTFI1M6wT7r5SXOhDTmA
 i+lfsNB+2qUzHSD/nOwpy2tMluNcPPBGDG+GLD6NCUrA7hBOmIXNXA4iD0qDBMS72ZuTX/VyaBdKf
 7t9hxAQYmBeMnvVZfs7ouaLpGAjawvx7LNZNrdsSQ73FMbW7RiCaT06ugV9rvToi5TeWpaBaDJUV0
 sfso13V5w+em1L+a5lkcZwCSh2VMgxOc3iC0VdUhvxXN7SqjWmiDwrg9qbCVchA2BN9DYYXjuqzU3
 VuD2/JA==
X-YMail-OSG: Ys2yISQVM1noc9tABpFejgqXVlTa7TjgHDOdvncKipa8d76IPR5Ql_Cd.SkpoUg
 WQ0j4SktGgeZAVEsbnu.n4sf7V1OOKq0g9uC2nWR0z4.n3cBCgdn80WpHFEzzWwZZ92x58APufjt
 Ahqgco3SfAPTRbH440vjuqhcPWX3Ju1X0ou8AY6TwkfdkLl5IktTJZ8D.VDeGyjeb2nZPVkJFOi.
 XuECFiPG646soHVX31AFBg0ZTzYMqv2THSwJUY21J5MvTPzna5dSh0YBrRfDBqUWXRNMOLqhuhNu
 YvWJ84CdLwqXpkYEIHjnanVJZRWm6GdJrEV1813OEA5OWA4uXQydKeQjYFIVevPj8DqdVH2XHB38
 YFpyEnRJKyl0soZQALZ2exAvZD0tGa6K_HoSStMU7lT697B0iZ._k1Ey6OkgKAN8ICJ6fKoNbRRL
 _NoyZ4.cOzGohmLnLDu6SHBvpmwn7K4bejtqbO0YP9a.DDU6lV0ZhadTKyMQRXNVGlZ4EnIHpGX1
 scGITgdsdc_T.NnS.8DxLCKoCKos1HrKF2PfR0GhSOjESzt9DHpM_7m8zzGgkS7t3_e2JKVnDv75
 qa_.2wsZAh1yLFDTSMYHBdJ_CAtRdiTuT9z7h0MudzQ0Q0CwBHcvd3zAXggyXKJvLtiuDbF_rGjv
 VoY5r5S0uPfSSkBeBGN7St_XSyD_tq6poRx9KDI7pvFopMgtICSiLHfuJ2SoUofRYhDV0KqNu19x
 WcP38fpMV8gdOtii9zpiuWcLG0_V0.HQ3CI1SOzjU8x7OrX54yt7S9pf8LlG9.OO7Ry9X6VKgjM7
 z7wPIi6kDWitRQ1_R1hMlhJl6A6x5PZ18eWUfSfswN2vgeEvTRLh5NUGOg799FRp4yp8zzqgef5U
 6pSxKFEHm4.rjRATCk5I6yaA_f.oHF8vr0Cpmu42doIfQNfuKDfyng1DF8Gr6PtZnwqYZiqxo1zl
 DFdbukyhtBuFE5G8y3DAHa.TRSm.2hkZ2pleZuMUB.6sVnz97_43u1nlmee95pWuPPfRfRavEuAZ
 FdXSgvadr4v7p1ec1jemxeo.kC86pRiOFnnsJW6ttunszMHRdfcGhy6QlAeDN0QZPIOHbY2TkHUC
 x62xJttab91yYJ3LbX4L5oU48Vh3t9yh74vGARaur2C1hejq0RZJ0oD37LMIV_5RcocmRcdmJK81
 I_ev7SjwtQd8x8bLDbylUND6y2UefxAnTzU.UJejJXBjJQEp10L2cmSKoPfYwKydoSfGWT_kJATH
 lAYfNNBMGOnHgHf37HIT5LU4PKIInaDHS42PVtYFxjJsOeb8emcxMYTNus86lUjN.hckIWgyUYEH
 RzJdLJwYQ_lo13IHnC5.x7OGCnPeb2lnBUWpbj4yO054APMDawvzwtJWOLi9Knj74hSvOP8AVaYx
 aoijsC1mr2JrYOppZ9FXDaP5hqdPdUYTQRWnSb8UwpWO2XqFdSplfjiUsZSMHWtk4C8zdp8IWQT5
 sXWwWYi_Hg7.YC90wCKcStp9Atgnj2C5sZiCiFwRjSihPELx4LqOpVdqeSi8glNqET90RVlnveWq
 omsNh717bQSgGWcheuMZGJz6Fzyff8.gWi9ffT2EXaXnv06roCkmogomHm2XW1dAds5EPW0NN0E.
 RcL2YujLTKSH_hGv9.Y4AVmx7wwOabHGMbLtpwwiryFm1tAPQsIfFz1WNSGft0De6Iu_GejdS4vx
 im7luRPwNpyK2nJjneIj7nuPti_HMDB_zL1Og7MHROx.aZPqrRQczA0_.foMkLuygztWMbiCsnO3
 CXyICM2Phms6efds3EgBgC97SzqAxuHuft4APjgFHwfYu9VZW5ZEiEQjH8leJgBFtFi_kNTYAZd1
 SskJZaCNuKprUOIyU_qEahl2QfiJjzOHcM4AHIb9fxsRaI0Yg9ISovw5zZ8rbdPuTuBNx2wscmjk
 rLM8_PMsVk6xA605CsNtxjUS7mtmY2jOleGpceu5mg9GjMPvnUbqXu_fzQ1MWYQ6.Cz92Aq1Lk9i
 USki5CkFBEef8QFZPKpTyXg--
X-Sonic-MF: <serdeliuk@yahoo.com>
X-Sonic-ID: a2fac144-5a62-4413-8449-2c1de0c2ada4
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe9-prod-sonicconsumer-svc-101 with HTTP; Wed, 16 Dec 2026 12:34:17 +0000
Received: from dip104.lsn.ir2.yahoo.com ([87.248.99.113])
          by hello (SMTP) with SMTP ID 29a77adcc9f21aececbfcf9e99c26ea7;
          Wed, 16 Dec 2026 12:32:15 +0000 (UTC)
Message-ID: <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Date: Wed, 16 Dec 2026 13:33:15 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
 <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Content-Language: en-US
From: Alexandru Serdeliuc <serdeliuk@yahoo.com>
In-Reply-To: <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo

Hi Konrad,

Thanks, that part of the commit message is wrong, the temperature page
is there with a different layout. This series only does the backlight
as the temperature part is not ready for submission, so in v2 I will
just say that 0x76 is missing.

Marc
On 12/16/26 12:50, Konrad Dybcio wrote:
> On 12/16/26 12:37 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
>> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
>>
>> The Zenbook A14 with a Snapdragon X1 (UX3407QA) has an ITE embedded
>> controller with ASUS firmware at 0x5b. It is the same custom ASUS
>> interface that asus-glymur-ec uses on the Snapdragon X2 models, but the
>> Qualcomm derived interface at 0x76 is missing. Its version, event, RAM
>> and temperature reads return 0xff or wrong values on this machine, so
>> asus-glymur-ec cannot be used.
> 
> Did you throw a clanker at the DSDT? The Hamoa ECs generally need
> a temperature *input* from the OS as they don't have a side channel
> (unless the manufacturer only relies on an external thermistor..)
> 
> Konrad

