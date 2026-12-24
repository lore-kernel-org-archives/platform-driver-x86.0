Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.172.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128503;
	b=ya9dWa6tlviPsuYf0Fx6C0e5bNT81bO8msBA7hJyvyHI7xMCzSIqoHMxNLnKWE9DwZkC
	 d31kf0aXT05+BTILapwAtByEgsTTDftdoYpzCWm1uZIPim32rtIMbn2mBzRiKzrGaPprX
	 tRmAQf1B42iZZfzKjCeFB+ery3tKTFmamc5NHHYmK1AGkUGJ6fxNc8rNphZOAGs/82BEq
	 3OjFLSgjkuKUIbu3e+EL2J6AE8KjIKE07wXfYt3AT6VXCT13MXvG8VxT1A8Kcpwzr6p9P
	 6YIaAL34wheJR17OfbOb1SKgkl3rWPc2ZtefCjJPdG/vyuw5Y2u5o1ErT6DsY3zRDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128503;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=pXmcFNRshcwVI/kYw9MB2tAvfZ6n3hF14rGYWdciJqw=;
	b=X2Sad+JX1Qd7jP50tKCRo/CU1OReg/LcrLbq3m9BmUOXKRJBV0+siiyMKfHlFmfAhv48
	 cyYVkwjztZoyc0iGcMYY/lZaYYxjOvRw7UgCliSRitQbV7rzCapAeMZ1iV6Zpk/nVnf0v
	 btSJlp1LDBikzpeVn8ExXz/Fn94Rf6RjG4Jk6CqusTDeyt+C7QbcI2yuzbYGz9TBRqle1
	 2Dr63CUa1BVcm07Zr8fE6siNks1O65tnYsjiCcaztDsSELRS1MF75hFKiKEvtlVObGBJ9
	 u9Ghz0lcNhzxFtQn4/+z7wnIgzE9F4JVB9I3G5oO9E9tWKPhCN7t/8toXEhF3DTOPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jcenatus.net;
	spf=pass smtp.mailfrom=jcenatus.net;
	dkim=pass header.d=jcenatus.net header.i=@jcenatus.net header.a=rsa-sha256 header.s=ovhmo3202708-selector1 header.b=r7QUa+Zn;
	arc=none smtp.remote-ip=87.98.172.75
Received: from 4.mo560.mail-out.ovh.net (4.mo560.mail-out.ovh.net [87.98.172.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDA9606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jcenatus.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jcenatus.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jcenatus.net header.i=@jcenatus.net header.a=rsa-sha256 header.s=ovhmo3202708-selector1 header.b=r7QUa+Zn
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.145])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4jwDL52wmsz9vRT
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 16:08:13 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-kdsz9 (unknown [10.110.54.131])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id A18EFC22B4;
	Thu, 24 Dec 2026 16:08:11 +0000 (UTC)
Received: from jcenatus.net ([37.59.142.111])
	by ghost-submission-7d56dd4568-kdsz9 with ESMTPSA
	id VWEDH2tDLWuO1gMAArzfgw
	(envelope-from <contact@jcenatus.net>); Thu, 24 Dec 2026 16:08:11 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-111S005d1dd019b-b8c6-4858-882d-5e9dbc5e20cc,
                    5EFE53F7A17260083C68D60E20EBCCFC64A050B2) smtp.auth=contact@jcenatus.net
X-OVh-ClientIp:80.215.83.61
Message-ID: <12b6193a-c0a8-40f7-a7f3-b6f5fea9a8e9@jcenatus.net>
Date: Thu, 24 Dec 2026 17:08:10 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Content-Language: en-MW
To: rafael@kernel.org, daniel.lezcano@kernel.org, linux-pm@vger.kernel.org
From: Jean-Luc Cenatus <contact@jcenatus.net>
Subject: [BUG] thermal: intel: SoC Power Slider masks OEM quiet platform
 profile on Panther Lake
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, josh@joshuagrisham.com,
 hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
 platform-driver-x86@vger.kernel.org, rafael.j.wysocki@intel.com
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 4858539577070313669
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGdyTMed/11N7GVH4ft1mGDH6vrHc4U3+R0okvbaTR1zEOYggyr7VCjMvs47cTBGexqrm3uc6nzf1sqxfAQBYzO0UuhmPcG/pwAKur9/wGTrZJSqrg8WUWPKdWLKd6dIJyAFoPymWwSnHQiVwjxGzBWgX+Mujiu7Zt3o2B9jGJEvCeVCfh4tE3skBbStgf/tj9m9E8pzRxSgjIqRbmFw3q18YvXyerCmt93OUJJKjpMSzFRre3NGr1alfVxzaG8W9YtzXdqDM127aADBCg+was5fosAWPL6gSvEwMASzgJoU6TUUtEzStvbjEa+IAylXbwrYco8+hJLk8ADxocre++tDB/eds1MMOi83M40FM0i4WxFkxoyyfF3jXmUtd+VA8pTf5M7a6yHVXzg6KrWkrs1EgbSSrIGekFzmpHU4xv8tVly9DhdWjke6CrlmYHpxXHpitbHmVLi8HVUKSInULXmLKxNw5APRWKtj6f1zs4d/v3PAjWQRkFhATtsRcbfCJ9bQayWFuIAYTwsQVo6IepnRmQ6hBicfM8F+q2ZfYvmQge+8HvIh89CmKswh9bC9tYiiVLBdJ3n2ijV+w2RAhfvBLpj2aX0vEhOTkIHq1RMkWA4QxQtSwQP5+kjIQsCcRhFsmg7KjOnkHNdydah7YG2Yb8kg0jBBTvwcAWqQxt7VQ
DKIM-Signature: a=rsa-sha256; bh=pXmcFNRshcwVI/kYw9MB2tAvfZ6n3hF14rGYWdciJqw=;
 c=relaxed/relaxed; d=jcenatus.net; h=From; s=ovhmo3202708-selector1;
 t=1798128493; v=1;
 b=r7QUa+ZnVDKCQwhIUjIiAXzV1j3FvMDX/QjnzkB6erlL+ENGTKT9TFGDtsmdlGTrP1eSrsot
 M6ZGtkQHiDes0P5ol5Npi5VhlZr9evgDXDSGa5FmpwlrNPYzdT+0B7b7h8JS+AOxyTc5ahV9PoA
 AyyUfwExaUD05RUmhfbQldfPBuGvWhFNagB2wd7DmDjUNrAJHjtLt2l0byhXv45oFH5Lk2Aqr7h
 NIwrN3ZtlqHJRtW98+263Ho5gl864MZBMvHuMQk2r317VS4kYD/2n2goEq14a0Rxygxykz/FD4S
 jSChGi1RwAwj2NvqBWSgJ0fpIEYhif8h1t7r12V45dVpw==

Hi,

I would like to report an interoperability issue between the Intel SoC 
Power Slider and the samsung-galaxybook platform profile driver on a 
Panther Lake-based laptop.

I have also reported this issue to the samsung-galaxybook driver maintainer:

https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/95

System information:

- Device: Samsung Galaxy Book6 Ultra
- CPU: Intel Core Ultra X7 358H (Panther Lake)
- ACPI HID: SAM0430
- Distribution: Fedora 45
- Kernel: 7.3.9-300.fc45.x86_64
- Power management: TuneD / tuned-ppd 2.29.0 (KDE Plasma)

Both drivers register a platform profile handler, but expose different 
sets of supported profiles:

```
$ grep -H . /sys/class/platform-profile/*/{name,choices}
/sys/class/platform-profile/platform-profile-0/name:samsung-galaxybook
/sys/class/platform-profile/platform-profile-1/name:SoC Power Slider
/sys/class/platform-profile/platform-profile-0/choices:low-power quiet 
balanced performance
/sys/class/platform-profile/platform-profile-1/choices:low-power 
balanced performance
```

As a result, the global platform profile interface exposes only:

```
$ cat /sys/firmware/acpi/platform_profile_choices
low-power balanced performance
```

While this is consistent with the platform profile framework's 
intersection semantics, it prevents userspace power management services 
from selecting the OEM-specific quiet profile through the global interface.

This issue appears to be related to the following commit enabling the 
SoC Power Slider on Panther Lake:

https://github.com/torvalds/linux/commit/018d046a1a

I have not performed a kernel bisect to confirm this.

The Intel handler is registered by proc_thermal_pci:

```
$ readlink -f /sys/class/platform-profile/platform-profile-1/device/driver
/sys/bus/pci/drivers/proc_thermal_pci
```

The processor_thermal_soc_slider module is a dependency of 
processor_thermal_device and does not appear to expose a parameter for 
selectively disabling its platform profile handler:

```
$ modinfo -p processor_thermal_soc_slider
slider_balance:Set slider default value for balance
slider_offset:Set slider offset
```

A possible userspace workaround is to configure TuneD to bypass the 
global platform profile interface and target the Samsung handler 
directly. However, this requires system-specific configuration and does 
not address the underlying interoperability issue.

Would it be appropriate to:

- Provide a mechanism to selectively disable the Intel SoC Power Slider 
platform profile handler while preserving the remaining Intel thermal 
management functionality?
- Allow OEM platform profile handlers to take precedence where appropriate?
- Address this through another mechanism in the platform profile framework?

I would appreciate your guidance on the intended coexistence of these 
handlers and the preferred upstream solution.

I am happy to provide additional diagnostic information or test patches.

Thanks!
