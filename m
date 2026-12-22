Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952583;
	b=Vo+dBFqmsEIZeesxrkscnrB5pKMV0vooLSCGsvN/9C/uIqP/EkvjukXoC73PF9ThFVzk
	 7LgGqW2wyfqVi2fCPmqp1ALeK/b7yoaKpfNZci0WVMJIzjaqsJ0VohvgGkB2jo4+mQg56
	 wLS8jLNjxkftRG91I0TbEL7MWPapl4rV4NjmkZW3TH6bjtNAsHip0HvP3h+ZcYMfiHdP9
	 z2UVn4wp9/upNBoIv9bgILTUkRrugXSD8+PDla2Oep3otyG87C0Iy9zmW1sVRSmlB/+NG
	 DeDXqpTaT77cw8Nw+5Rg+N9goHcBKe0TjZWju5QM9NaceTCfVGwvOw6/cu4rKfXmHbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952583;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=HkZZhrauTVJa6S2pvdMH8xQf2tWJArz3HoqKNlv8W4Q=;
	b=Gtc//PmdRzzOF0M8/JlPZ5i3fUNwvq0b8ohNZY3+ysSw+PJLKydSOzwKXtOXaUatJ7/O
	 4oHZk0stu22ZMuKeXUf0ZpH638gDbQupY36xH3piRADkgB3RuODnU0AXKIbn4nn43b0Qg
	 n9c50PWEymilg1o04KA6+JdlDOHW5nxTfcBOWfRuOVOtTiJLCFnO58lXdUWC3GNht1dd2
	 rAp3AvNDUIISM3+ltlWmmWR+4aHvmsZUku3TosFzJtr2yYlOmnHc5An3PmVv8Jz+ayX4+
	 i467LOdNY+yg84WUFXWRhzuSMuPV3H08umkmCv1myqdQZ4P9i4/81WEQo1dDURsGaHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lLWGuAmK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
Received: from sender6-op-o10.zoho.com (sender6-op-o10.zoho.com [165.173.180.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68EF606A33D;
	Tue, 22 Dec 2026 15:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68EF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=lLWGuAmK
ARC-Seal: i=1; a=rsa-sha256; t=1797952566; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LkC4IQJqIYqvhjCraqS8p/10mbZnWo37BAnpdmxKxUhddkq68chlaBlFdbUK62I8qcMVPc/EuLFQmBV7K2vuBx8n2WUgAS6a48b7XsefZKqwLdMs6bieGdVTZM9zAd69lmDVN3sPq4tEp165G3lXPMufeq6BVCXXiddR8W0y7QY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797952566; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HkZZhrauTVJa6S2pvdMH8xQf2tWJArz3HoqKNlv8W4Q=; 
	b=NAyEG1OQuxG7NESpMXiPfE1fpWgLzpJWwh6dRlDZuWL/WnLwrAtUHBjb5hyKPNvJyNscoQI8Qg6YqCkfHDib/APbdaBaLLeuPyaMm1uNC03HiYaxej9gU4f+VdUFD66Fgi5FhwaaZ8XiV7XC9ALIFLJAMIznKuCGH3O9N2cyS9w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=lLWGuAmKraw6CLdCXAATqWXke8qKHBOV5d9Yr2lGD/eGhIIMPcN202Fmb24N8KYre9MFEfe6c/+6MiyUdo/YDzxJlUJNM7SgZNRJUVBSYSKw7ZXfQvB74niH3H8OLCcge1f/OW/I3gLQ15xJ+mNWI0qRmnYmHTUIO5e9Ny66+sQ8oF1eveCXd2szY9aWbVtB1YbXV1B3ksoExOr3zz7cIkLyD+78h1kuj41dDFQZVCX8M26q0KAC/gb2qoj9z1/BcFMET8dUtF/pUpiL97yPp5hU9gK9Lqj7zQMPWkqLwIxldlTciU3ovdLk2MQ9SiH649XmzL/kwN26zrNbv3WUOw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=HkZZhrauTVJa6S2pvdMH8xQf2tWJArz3HoqKNlv8W4Q=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797952561405385.19016783739926;
	Tue, 22 Dec 2026 07:16:01 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-hotkey-utilities: Add
 quirk for 83AY mic-mute LED
From: Rong Zhang <i@rong.moe>
To: Kristian Pios <kristianism@pm.me>
Cc: Jackie Dong <xy-jackie@139.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-yoga-13irp8-micmute-led-v2-1-c99ac79ae83b@pm.me>
References: <20261222-yoga-13irp8-micmute-led-v2-1-c99ac79ae83b@pm.me>
Date: Tue, 22 Dec 2026 23:15:53 +0800
Message-Id: <179795255338.180946.15191041197677202098.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Kristian,

Thanks for working on this.

On Tue, 22 Dec 2026 01:33:56 +0800, Kristian Pios wrote:
> The Lenovo Yoga Slim 7 Carbon 13IRP8 (DMI product name 83AY) has a
> microphone mute LED controlled through the Lenovo Utility Data WMI
> SET_FEATURE command. The ACPI WMSK method implements SET_FEATURE ids
> 1 and 2 as SGOV(0x09070015, 0) and SGOV(0x09070015, 1), which drive
> PCH GPIO line 661 (pin IMGCLKOUT_2, active low).
> 
> However, the firmware's GET_SUPPORT response for the mic-mute LED
> version query (20) is 0, so the driver treats the LED as unsupported
> and does not register platform::micmute. Toggling the GPIO directly
> confirms that it drives the mic-mute LED.
> 
> Add a DMI quirk for 83AY to register the mic-mute LED despite the
> zero version response. The existing SET_FEATURE path then lets the
> audio-micmute LED trigger control the hardware.
> 
> Co-developed-by: Rong Zhang <i@rong.moe>
> Signed-off-by: Rong Zhang <i@rong.moe>
> Signed-off-by: Kristian Pios <kristianism@pm.me>

sashiko.dev said:

    [Severity: High]
    Was Signed-off-by: Rong Zhang <i@rong.moe> explicitly provided?

    In the v1 review, Rong Zhang offered Co-developed-by without providing a
    Signed-off-by tag.  Per Documentation/process/submitting-patches.rst, a
    Signed-off-by is a personal Developer's Certificate of Origin and cannot
    be added without the named person's explicit permission.

    Either Rong Zhang needs to reply on the list with a Signed-off-by tag, or
    the Co-developed-by and Signed-off-by pair should be replaced with
    Suggested-by: Rong Zhang <i@rong.moe>.

Sashiko, shut up! A Signed-off-by tag was obviously implied, or else I
offered nothing.

Please ignore the Sashiko slop. The patch looks good to me.

-- 
Thanks,
Rong

