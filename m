Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592439;
	b=uKIyhWjRiJu46RAZjTOrrW4Gsly2ycCns2Z3+elZLsIsosmLE1mdX5zPnJ5kvDBzZ9ub
	 P7KdmBlspM2qSb1iL19cDGBxz1z7amv8avyVj5JowxwKRjBGW1E+nFxp32MK98h9zJQWA
	 x6vUiJ+a7t4xc9bobDQHHf7dlYQPOhPusWz7VluHFUXDRDXPizouut8CKdW98GNjlW9gT
	 W5CLtrkesYp9pxLSO2b6UE0kySnNf7ds0By4VRM9WoHq0pLZnouWnZwTy9hzPkzHcekL2
	 cj9XBk8aqnuGwvygjw6BUsqH1kmFQSVtDZzW1sDEBxFiGIUPNpzZDbDtnOhEHpKj+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592439;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Cc:Message-ID:In-Reply-To:References:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=m0UZ6b/SFOy2hhntwiHMvrblo3wizLQS9DlRJWlqC9o=;
	b=S0IruJI46H1bGVwvYD0NJOi7E0PEduw7AWQv3UArFOUiDY4Zbjoqv79Y+HPBkbuz8Nl0
	 M0+IEiC/y4z9LbW/YQWju8dQ9i3I70KLKLexY++0gpjyOWKCAGmojbEVmjsmaLr+++0bO
	 UnA4O/hrSo9+5ZROJtmJVAd/eJMXahNDtFC4qACuPUAsMBAvo45gnkN4WpKY09nYzbJ4S
	 FFfdsrEZiHPRzOdsHezqpkvXs4JUKCg9GGrzDCiEKIuRG9e3xIbTz/mWj8FMQv5Rb6RjH
	 P882ChtTYMcESrYNeJ4rIitShbqiqBcQqcHgI1L677pIlyysGdcJDKBhrDlYiTE0Liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=CTXjyvbT;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E033606A32E
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 11:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E033606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=CTXjyvbT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797592437; bh=m0UZ6b/SFOy2hhntwiHMvrblo3wizLQS9DlRJWlqC9o=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type;
 b=CTXjyvbTy+O+sHhVJ7KeYK/00g1h04utxLaFzyNI4vndJwP8lICevu2MjQD3fWbnJj7e3wn6gdB
 IueVsRKhN9TNwitEbsaJXvQjVqbUBzJfbd/hANgNVRX0wP4ePyJDRx3dAixWoAxZJ3trAEcbQxLu5
 B0uzjuN6lMdL8wOUG9xgmYIiJFZGBqab9l81ITqIvx75tpAi62vvpgacnp1Uoz2yxmUSFhbkJr81g
 6OricmXLJhsvMxS9BFlfIyFy7CIhcneTrolWuCWq/DMJ/Acssg7qXqgbRMm8VbvtinW4tcfQ30b1T
 z6IAVr5DQPUiZsP+galgoB/5TFwgXcA8Uvaw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797592437; bh=14I9l++S8vMm8/VAW+d9rG1m1aIvuf1nt8c3Y0iA7E5=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=XPNiPvxv39djxNjgbVsYoOR3pAC
 bkKRDULLFkCehjZ5GVZpIoV5tzn6zGxiTYvpefVCcEEIUZnRLeYL1ciFdqI1AS2hndpG0Waf6KtZD
 GnGATy1RxoF4OPyTNTW32PnG6As48N+CefHzje6hZclQGBfV1obBftcnX/XyRYERIwrU1TO+F82Sa
 x5au4/JeGTMkWlBJHZk8hGV8sNk7moc3KkDjX7xLno+aSPKHT7YLAYPsLieOf4s57uJ1mnD2BtBKs
 hEgF1qnrkve5Chr1cqDHrTzEu8eqHuSulM4fbKDsteX7NpwIWmBZTM+9G3H0QIGNjPnP0b5882kle
 WvCCg/A==
X-YMail-OSG: v2W.WnwVM1lsgygjfV.s7gsfOPf7Ijrg_zPBQzsAgxykui9nScD0T2XI3V.sD_H
 JLCuk2HHZTLeXRR0oPxSkkvKQhgCkVu8eyJD51_I98lomThjzylLmWLsjPht4.Ph5Cv653JSDnys
 D1cYLf2xeN4dSPt1go6TQKoVsSzOvsTjA59nFjTSSXkKVihClpPBo_sQmRxj4rfQXNS86yk_KuSg
 eZi3YWrtA1Q3MHW_IoZBGeou2ty8ghdpYc0Ie5P2xlhaIWooDlw5.brt7cZEbX84s_f47_OGiMYQ
 O3241grDnz.qTeLOhiDxQwsWAmkN5DqKN_VQEuTGDzEzi3t.7_1f_oI2fXH0aWVOWsp559qWEloU
 tYITb0aDcLi4X_hF9I0xqX9yWyymZX46FaKLTWYI2wULzoiShqPoBOdIZndFeNI8QMmbBVl1dPIN
 d1zJpFkZYndM0AGMqPtOlgxGILjVCSVHn.96fKc.GSPrKULZ_hs8wBnSIY6M3QOOxeE8qC4UWavu
 greg8N0OS0E7qQDBczg3qWmPAg_MjrwsOeHnHayjWU6jP8xR.67jH.igH9xNw1.D_e0TstXfUVkT
 GXWPaYR7KFDzywdkzxbi3umXlrxDnLJCkuKq3z0vmsJg1uQX4MbTWkimQbOx_FfWTQaRyfTEOjmZ
 dnFRgQQC.5lM7hTeb7TeTfSztZknaRdblGefFDwWK11lqjq0cbZHGJeR3szDB6gbkaJ8kEi1okeh
 3i4.4knMhEweXKyEWbhPiSxRdZV6gcThTgKhW7B.n1.emx8WQNXQ4A9q2aPBp4Md1dIMxoo9cjqc
 m0eELk3H_r0Bt6mXJ_KgSSQJyJNFXgaedb1IOvlG60FQR8_NxRreZBQfz.c47F4TuQ6tCzlUCqj8
 9EmLkXIsfWex1qHbrup1dDgbZvtzdzuem8k0fVHVP6PXq0eJHZFMnz9GsX3Cscbh0sYlkFx7sGfp
 WnB9VHCm9JKSXL.a0XVKnBBSoytLF3nKfC8Q7hlmdo3pW17ZE4ux1KMpbTL0ozDCP__tjyD0DRUY
 rTuR7VnIR3DFKPzV6512jypTJfbL.jdBf0fKUPPk7.hxe60NZmdNyAb4vbRJ9f54sPv5RZbQvt9K
 aHfOQavXQJFXj9G8doW3MUkMG0CFiKU.j_UFUFeTsgP1a5ZpsVwVZ6spP73Dk_FnWjj6J8K.0.oO
 dNnhjnzRVxTIYSwPBj5ACDmmOh9FTLXUnPLL6gvK3AkKYhwkLFjqONk26qyqCgVMTDhwIHwy36PC
 kUSYwUQxggfUjhr9e7Gko10bA3YgU16HW51RO_wQ84IWXT.XO4hCEnUawAwM_ErC8FGA4n9VzwnB
 NtvkxgMAUJbKbiraBFFgtJQA9c0SaiJp.PkyfNHUnnIyuEjSajYrVJOE1TGfpsYnxVPJqvnipjYm
 x.0UxFb82hao0..CAI0KIP3NUBPFnSofpsv3uZkziQ40rXUVs37yh2kizyr6QOapeWn026mz.8r3
 g5tPbV9jowV1c7Yta8UXDuAPQe51NnXZKiyjoHFS3LbPwrNO5j4ee9trQBECMO2Qra2Toa7M9vwI
 1TSc5w1C_wDla_cSBfR5ve2aOhJulFj3lc1myW0EMCZCxr9fRYoIKPUVDyqhwSA0SEreN2aOwLGq
 zyYXVYnVzEVzICdbZm5UmqI7cSZ8mfwaIWoWCHxOjR4zabgtbinr7_.3N.TvlLoi2WjkrI2.Cs78
 uiyUI6Fm281lm3gj5Ql9K3nyNNYGLekMMNOVVHe5pguHAauSmI6Fx5tykHbuWYbDP.dZGj0J_a7u
 5BBLMabLVy2gZKvcRBvyAh.G2PmNTFqbVwyVQMPcS2XalYaBdMPMj0i3_oLXb49xWiGVLY5pltL_
 HTZaybpOT4r2LRc4haJjPViMO2estBa_Zuv.XYHQWtrG5sxPfZvM92b.QRCJiWt04NihtM5gPz_P
 S1qOd0vTEayRg6ur_2tccTRSCxS9RAwYlg0Fpx14dzBRlIVgXoP7RR.zHPy042t403T3s2lEBKzO
 QgL2N4yd9OxpPllEC_oyGwxS4oVIk5vBEFlnan3hfcSg7L3YRylcAiNMvYAJuyTWygVcusGEhFHm
 _3mp4B8dhB138cA--
X-Sonic-MF: <erfan659-github@yahoo.com>
X-Sonic-ID: 0c9ad579-6d95-4f4c-8ec3-b4dc6f72713f
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-106 with HTTP; Fri, 18 Dec 2026 11:13:57 +0000
Date: Fri, 18 Dec 2026 11:13:48 +0000 (UTC)
From: "erfan659-github@yahoo.com" <erfan659-github@yahoo.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Message-ID: <360498910.1646039.1797592428391@mail.yahoo.com>
In-Reply-To: <axxAzny-YygRUlMP@wunner.de>
References: <915727986.416542.1797012730568.ref@mail.yahoo.com> <915727986.416542.1797012730568@mail.yahoo.com> <axxAzny-YygRUlMP@wunner.de>
Subject: Re: Audio on/off toggled by rfkill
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
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 YMailCLDNovation

For your reference, the rejected message follows below.

"Issues like this are typically caused by shared power resources or GPIOs"

What can I do with this info? How this info helps?

From PorteuX it was advised to report you this ("Since this is a Lenovo firmware bug, the proper fix belongs in the kernel. Please report it to platform-driver-x86@vger.kernel.org: they can add a fix for your model (83J3) to the ideapad_laptop driver." - https://github.com/porteux/porteux/issues/133#issuecomment-7552881276)

I visited the link proposed by you, but there is very highly technical info for me, so I really do not understand anything from it. I am just a simple linux user. I will pass it to PorteuX developers, but this is not a PorteuX-specific problem, but a LINUX problem. There is not any distro which works correctly. I have tried a trillion different ones.

Shared power resource means that if the command cuts the power for wifi, cuts the power for speakers too?

If this would be the case, then the next ones would not work too:

1. I discovered later, after I sent my previous mail, that running from commandline 'rfkill toggle wifi' command works correctly - it turns on/off the wlan, so if you have sound, leaves it untouched or set's it back (sometime with a very short audio off time)

2. Repeatedly running the same command, for example 'rfkill block wifi', which supposedly cuts the power for speakers too, will never power on wifi, but will toggle the speakers on/off. Oppositely, if 'rfkill unblock wifi' is run repeatedly, then wifi will not be turned off ever, but sound will be toggled on/off.

3. Headphones are always working.

4. If you press/click a correct wifi on/off + airplane mode on/off sequence (the presented ones are using plasma6 desktop)

a. if wifi is ON and sound is ON too, then:

i. manual adjusting using gui and keyboard

Step 1. turn OFF wifi with desktop switch --> OFF sound ('rfkill block wifi' - runs in the background for the FIRST time, turning OFF sound)

Step 2. press airplane mode laptop keyboard button - wifi will stay OFF, holded by the previously turned off desktop switch --> ('rfkill block wifi' - runs in the background for the SECOND time, turning ON the sound)


b. if wifi is ON but there is no sound, it is OFF, then there are three ways to get to the previous, 'a' variant (wifi ON and sound ON)

i. press sequence

Step 1. turn OFF wifi with desktop switch --> sound ON ('rfkill block wifi' - runs in the background for the FIRST time, turning ON the sound)

Step 2. press airplane mode laptop keyboard button (or run 'rfkill block wifi' from commandline) --> sound OFF ('rfkill block wifi' - runs in the background for the SECOND time, turning OFF the sound)

Step 3. turn ON wifi with desktop switch --> sound ON ('rfkill unblock wifi' - runs in the background for the first time, but like command sequence it is the THIRD from the block/unblock series, therefore turning ON the sound)

ii. making a sleep/wake up cycle of the laptop


Thanks,

erfan659
