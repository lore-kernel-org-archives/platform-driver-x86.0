Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798338121;
	b=pijhg+04vfPs1iPk99xwXb6/ylgGkE7lxAokCMCyKHc5qfI4h+OjojG6P1VbmI1YVE4f
	 /jK5g0OLJA2iYLA/W1ezpIKmNF1cf9CjA9KcuFqWJW9KxZMpdt1/wh+o6W6vx8SqBOm7w
	 un2kHK/PuYVNezj/2qz5wt94DYz6t23ED4sMOc6Zk/lv/1t2DbamQqgSy1GTSE7bAVQVq
	 QE4BSnL5r132z/ZGUi+oBgzFQxMdioYW1hdWBoSKM80+ckJSvnl/poNA14H75I/Bzo+wd
	 wG35HT5yb2bJTDg0mmk4nAG/mZVKP22jtnNpk7gaksPG3Twaqsq2WXbmB6/9ekbF6oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ee3efiFFKTiAbA8iXagbh0W5ANN7H1zma9RxpYjHTLo=;
	b=sANz0msMHjGjnJTtvYppUb3VQd9G7j15Nkgap6Vl1xxxwqHZuAULPwTxh17UPGKS2L1z
	 daEDiD0AQO3fTHrU4VkJ1iEnMsX1LnHMkWDqbmIXW+/t4SztCM4sbTbsIgyP3z/ugNFnY
	 bAaiXxW7Enkh+tIqFQi2SyYuUv1U4WwPHGKoLVBYz9IhB+K4Fh8tH4IOFKGtRTDl8fje+
	 abW4b9KAlQY8FxfkUFg5eECODa/JggeYMeK80R/VKk/mqtHktUR3OIN/iratghjdcy4kJ
	 yC6TKm8q3VaTJXnx+Ajwz/pW7kM24lHbXlgOB5gdLV7ppYUrmZlS1h3P7Zm4VTvK6jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sjRFNx/c";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C46606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 02:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjRFNx/c
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso3774858eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 18:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798338120; cv=none;
        d=google.com; s=arc-20260327;
        b=Os9w2GkI9k2CXRhvCeWMrjicuVtXs0gQfPyBj6xMDmLAKg7+CqD0ZXLSh1mFl8YCAC
         NWVMaiuX9Aw4pfRz87MsbeCmJCMZ6VaTZTRhbKNz7sotX9oC9RXtFQ1g1j1zd7r8uZXE
         jagKMj48PFWbqfdh34JmwKJO/RP0uh6bjwd9QnQtA78iWHS/8cMjJ1giDumo1IUVXHZc
         +Z34TGyk2V5ZCD2eD00eBJu1IxEQxGlIiphrlhyLdlmT+zm+EOy5Qfuk40fzyCUcy1e5
         8Y1GlEAlsUEYjwp6QJ/8wHLboSSgcdoLkIhaege0k7aeMeuASBON6ulnGpWhkAo1y5BD
         vk1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ee3efiFFKTiAbA8iXagbh0W5ANN7H1zma9RxpYjHTLo=;
        fh=+8/DZkTEBS63oIvnIquvcB1r/23r4X+hCU1qZALOeuk=;
        b=jMg97d6fEBbZUS4RQ1Y2XDw8IkiyrCAFpsrRnVGnFF0zRKrkkiV6WtVP+dpP1SlpU6
         uOt38xfqD3uK9djk9BMkKPpPohNb2fe3pA1gRxpMgLlHe3TIx32vDurBLBBY8Z8c/4JB
         8pjy505r4MJQIe3ocCIvPQhAcgrQaN45imydcYBFWLt/szgEpJ8SR4a42ZOAjyoj3gJV
         E07W40Unky42CHG+eW30tgeWq2x+czaivrb/nFVSdJHSzONR1kIFt2x3mq09i+LaW4oo
         RwDKuGRLI85f4CH/v9lbjnmZZ9SNKgS3bm5h7frPx2+mqZfLBnrzkNEMATX3Yhp/+jvr
         5mSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338120; x=1798942920; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ee3efiFFKTiAbA8iXagbh0W5ANN7H1zma9RxpYjHTLo=;
        b=sjRFNx/c/a6faYeJ4bOI7r0LIXWDzYTMWgx1pzXe7A8qBej9T6uoFZRqbxD52SXVUj
         kjHZTGtQRecnpOrj64YxrSp5E44dPti7GASHw6JpkA5/LExe7zEvjw3xyk7RwO7YnQ9t
         Jc9OTQGsTyDg09VeUk5RW2cmODJFJqGneeeUNuo24O4hMg7Ne+A84KfxinWxLhC0NAHH
         IvAToPmR3dRAB62XwHNqZVbwok63ExG6CGXCjy0H5bS1S0kaaDEO6YaBmSXUYtu0cqSi
         /0C1r1uUDaeMwOVK24M+DlJze06NGoyaPz7CvP6K50qLvhIXuWygpnYB/IF3YtqSq6TG
         x1WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338120; x=1798942920;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ee3efiFFKTiAbA8iXagbh0W5ANN7H1zma9RxpYjHTLo=;
        b=GuD3Mn26aUR+c1aP81bDODq5jknTbSSrpoeA5WVCslAUfBaIq8GLj//w65QidAgOyx
         xGvNyWRHxMagDf4NKckRLFY5sLvMtZDJds+DQfan7vdGsKiag12bL76XoYhWSXTUoawx
         w0zLKFS3RgoZ5JKeO6zJRFOfGq7t1Hkm3izCUqjV4LZAuKHBnoBCU+EjLqNIlYNSVqga
         LoHPi73lJNkdqgRcXlCznF7VZkd8RTuRclCdXWNLlLN8KWSmSSiI5AWEfqfF1Es9tN5a
         9fQZtDGqRSlf3/4Xjckvb26qbmAo9Awi7WXgnvltK1xZgZMd2sK1u2L40rd8b4S5Pgt0
         mIZA==
X-Gm-Message-State: AB4q+uE43Vt8Bavk1Yi2oBOFcXW0X6Rv0Xel5Ccma2fhdEpJqhfrYh4p
	+dzI/TfNYrljBW5BJqU4wVAYEiotZX0kD4qiGbDS85PwVXhTxROfW5PStXmO7/5y3kixblIZP4c
	Cw9p58dHNN0R16T0bMmZcGuTk+GKwtOrv4hltFu0=
X-Gm-Gg: AZFdTZdkMK9e7YRjhQmkC7qLXVnaXSztsVzboUOUTKKLOVsG7fdHfLh+/PkFgqrTz3C
	ztFAzX5pyS4nrdrgTbgevl/qfJQQqRO+d22Exte76SHkIuCEUX6Z+WpAVHnRu4sP32OYdQZnC3Q
	fuoibGHLXKA7ulB9hlEhzyH6OoXF+aXXMPVK6IZ3gV8FinpDAbP+3CV8BJEJL+N50ZibHJR0QO3
	OAzBAwwHFnKXTNQa4N6nLgg6EluHaiCT+5p0adZ9jiirEsOaZMX3jRF+zJlzxSpIkfcp/R7x+PA
	N32YVaV1oTPgCqVYWiNWn9PpaYSFgITKVcfUJkgs9q+4hniHTMGo7qVADD/9uzzpNKAg5sgOFO9
	i0Ftwf8pczMy2co4gonIfy9o+jWPtZyzug5u0pmiidCZVwHNYVzZFloFjE4ke3GJbs4lW8FUgRV
	X/g4Yj3IxMS9oxZH6fidRLuL54/LyFb4EM31/FQ3eAockl5WfQALay2vKoLLosNIIHnQU8o4HM/
	4PGfy6soyiKH/84BOLXn3dzZzBTLqYTOlI7ufCKZFYVHspfry+YZRGEzA==
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id
 a92af1059eb24-1c9b731ba07mr16020901c88.12.1798338120262; Sat, 26 Dec 2026
 18:22:00 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Bruno_Nicol=C3=A1s_Villoria?= <b.n.v.m.94@gmail.com>
Date: Sat, 26 Dec 2026 23:17:34 -0300
X-Gm-Features: Aa3M54odcWIVxHDP1GlAMhoQ9z0dNzmWjvLgwc4rFk1P-38FlTlZPgcIkxf4eUg
Message-ID: <CAEGd9T7TU3jMmf8qgQ46xEtSwcNK=a8ZAyrS2DVjAEfhjc8SUQ@mail.gmail.com>
Subject: latform/x86: hp-wmi: Victus 15-fb2xxx (board 8D07) missing
 platform_profile and post-s2idle GPU power drop
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi maintainers, I am reporting a missing board entry in
drivers/platform/x86/hp/hp-wmi.c for the Victus by HP Gaming Laptop
15-fb2xxx (DMI board_name 8D07). System details: - Distribution:
Debian Trixie - Kernel: 7.3.4+deb13-amd64 - sys_vendor: HP -
product_name: Victus by HP Gaming Laptop 15-fb2xxx - board_name: 8D07
- bios_version: F.09 - dGPU: AMD Radeon RX 6550M (amdgpu) Observed
behavior: 1. hp_wmi is loaded (hp-wmi.ko.xz, bound to WMI GUID
5FB7F034-2C63-45E9-BE91-3D44E2C707E4), but
/sys/firmware/acpi/platform_profile and
/sys/firmware/acpi/platform_profile_choices are not created
(/sys/firmware/acpi only contains bgrt, hotplug, interrupts,
pm_profile, and tables). 2. After resuming from s2idle while plugged
into AC power, the RX 6550M sometimes remains stuck at reduced power
during intensive workloads such as gaming, even though amdgpu's hwmon
power1_cap, power1_cap_default, and power1_cap_max all remain at
50000000 (50 W) before and after suspend. This looks closely related
to the December 14, 2026 patch series "[PATCH v6 0/4] platform/x86:
hp-wmi: fix platform profile and s2idle handling on Victus 15-fb0xxx
(8A3D)". Could board 8D07 be evaluated for addition to the Victus S
board table in hp-wmi.c as well? I have a copy of
/sys/firmware/acpi/tables/DSDT saved locally and can share it or run
any EC/WMI test commands needed to verify the thermal offset and
profile values on 8D07. Thanks, Bruno
