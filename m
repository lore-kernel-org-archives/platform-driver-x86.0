Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288403;
	b=D4qNExsVYwcB7J5mKxxiRmc2OIw5O18z+/Zcx8OgzjNBRR05knS2NeEPzoSMS5Kf8Pia
	 YZPRiqaSFQi+ztkAZnya72xZ8kr3lLTySRKQx+G0stN0y/B9+zsD/IIyhNIuspFAdDqFq
	 MSrJcYgppxtKihX3UwNX9os77xDLy0YyUAI8uI5o9S2WncduMhT568xvuddy+R7r3unwu
	 BtOx8yrWqpMe6YPjnNbBFXTXjXXk5yAY/OIIMWFn0iNOnfPEygcNPop2j8JnQjB8hMURS
	 iesboP5AR/Me6M2sK9YzD3i3jqfWYjIc3bxV3MQSZ9M1GqVJoImZ0ylnFFbbpvVBbcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EReCOiYYecSqZ/590+WLX8okimeeffMnJWHkIpiAFkA=;
	b=SNjB6oOKUyrYpfyHzTUizC+S5fUz7y16Yjg8u6qaH4Eq5qEe2TW+C1AssoXve/W/t6ft
	 YUQh24w0pOLeA8FMogYqjVm8nJWGdBRTMoproFf1CFn5yf2Cl34ANLVdWJgPiS5OE5tzj
	 J/XaZleXt+dq+4H8HoDUgmTZF6g0Cz1+8Owt386hVDujHNspW4ELQOuaniqGhRKUfT4Ga
	 CAddzSifiJEuPqeAkMebCwXEk5Rw61QQcDAXk9oNhxFGoRa0rVfVTZTL1W5R3vV6XVA6Q
	 wI1mvLz64sFxd2O/iwt4NNwac1tUIVJzCCo7StNLvE3j09CoidnCHZM6n0bh2CmRWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHajMeM9;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4E3606A32F
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 09:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHajMeM9
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso81538495ad.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 01:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796288402; x=1796893202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EReCOiYYecSqZ/590+WLX8okimeeffMnJWHkIpiAFkA=;
        b=rHajMeM9+1T5cX3hbP70duYzrciiquOMQ5BVtfsMwfBD77BsHpe7SjviinS1LOgHry
         /wtJN4Kv1/i2Kl+fJbXzbAcyiybSvRo+orC++CLduUadPnaEkc3DTktt6rn61Ekd6bCe
         7axru8S7ta9IvXqgoYqpu5uk39mO7Pyb05V3BzF/WB4LYNl6+FJx0ZgUItK/FN/M72Ib
         lGgqn0ZWQ3t0PvNshcuOfOyEtbK9S8f2xsoeRdRZLKSfiFmSaz0lSfGhB+ximFRNkd8z
         i+u1YXk8OdGutifnmVVKqN0gE26Y0W13s1RoI2X5UVOkxsgXHqbLXwdLi4ThWO2L5z4+
         9cyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288402; x=1796893202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EReCOiYYecSqZ/590+WLX8okimeeffMnJWHkIpiAFkA=;
        b=AZOy5Cf0r0UB/bddeYnZQNk4SH7jAQxNWtedSjhcf0l9Yzplw9VdAqdkZUJoUZrrC1
         vfuCyMWEJLw0azCHBHwXPk0FSW7Oucyqa+oOhfdC2+KZwtNaiKsjNvsIy1F/QjbPAV+E
         iEHvkSAzBpQvOmNuAyNaf/4r0Y8ThZrJFIiflFzxcZPKqSm41gfZ2I3O2kgkNeutsXT2
         wWr+TYcAZpm8qXKHlfJZEjlghwciE7RguZw5Awl3+WrTYMZCDv/LkiWkc5sUNekQuxGD
         g0PYGx2nmUlaXaZO19k5oBa4dGK6az7ll/VXO9y81E5akcZ2N2gX9u/HXZIdZK5MuG7j
         9/qg==
X-Gm-Message-State: APuU4Z8bxKYtQ3a1YYdlUdZVBroPK2wXTEMbbQMY2xe+1rE/DAmEE9Df
	pPYhVynZzamHf8ZdbwMvJCaTRitz+sQ8qMYyjGSZHO6CDLIOVDATvgai307jzJYqJpgFSQ==
X-Gm-Gg: AZFdTZdA0Lh01xyK962WKDlhi2JJ86iX+B7f6v0RaQgxPm4puQ48VBcCfy2VGwaP1n9
	yOtjYB0aivtAakL8gynR+E2ZNXUJw/PAlejctBSJqnnir3rhhWg2ME2VMoAEBfAmGKWiIzz86j4
	Wo/kAGXaBHO8doTb8un72nTRN5iXTD3atzNh1OKbBTq7s8l1AcgxduQgzBxh64QLFXSpi4++7m3
	IQU6LJqaFxdb3SnTURpH+PaS1J0sGuS6PrmWGP2SgsZV5psknfUXzzfxkfQS/RfsnWKKh7c7rNo
	g+iE7SFYNtkgd89iNpSW12tfT2t7h78dOzI/0GVnqjzQgkR9UZ+N+C6k44MSFkRRRR8k/+9Pflp
	OYcMbzHIIkiGWQzm9YOBxaqP5rwp1c/ztL/wDDOewAqZgLjN1uFmwKx1E659Sz0ximlneLhXJKy
	Yx5Tcil3/JhtLoXGkdtrPTZv1vyWMG1hsd1BnreHWkMceN4WzD8FL7YLvbFS2et9bzQ3F4e7IBO
	cEFNGz0Bf4rLjIB1gRsTPD5YLY00Icj+nmBhcAYhMhikFhOqaDN0+PwgnnjN/Z1TmKmn1cb8zHE
	oJbWqABbNRnHQHON+Amsvm6YtrrfQXoAJFghw0gijPuNV/R5L9Sl6pOppZC6
X-Received: by 2002:a17:902:d2c6:b0:2ef:f312:b842 with SMTP id d9443c01a7336-2f03f1b426emr449729815ad.46.1796288402124;
        Thu, 03 Dec 2026 01:00:02 -0800 (PST)
Received: from localhost ([112.204.100.142])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm213845645ad.72.2026.12.03.00.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:00:01 -0800 (PST)
From: Alex Yeo <alexyeo362@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: alexyeo362@gmail.com,
	zepwu@foxmail.com,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kenneth Chan <kenneth.t.chan@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] platform/x86: panasonic-laptop: add platform_profile support
Date: Thu,  3 Dec 2026 16:58:53 +0800
Message-ID: <20261203085856.1005881-1-alexyeo362@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add platform_profile support for Panasonic Let's Note laptops.

Patch 1 maps the firmware fan mode and TDP limit onto
platform_profile for the models tested here. Patch 2, from Wu,
adds the CF-SV1-2 quirk.

Tested on CF-RZ6 (2016), CF-SV8 (2019), CF-QV9 (2020) and
CF-SR4 (2024). CF-SV1-2 was tested by Wu.

This patch series adds support for mapping firmware thermal and CPU power
operating policy to platform_profile for Panasonic Let's Note laptops.
This originally started as a hwmon and thermal patch, but further
analysis had revealed that these are firmware power and thermal
policies as opposed to fan control.

Panasonic firmware exposes firmware operating policy through two
methods:
 - Fan cooling policy (active/passive)
 - Processor TDP limit (capped/uncapped)

At boot, firmware defaults to an active cooling policy with the
CPU TDP capped. Vendor drivers / DPTF normally unlocks this on
Windows.

These 2 methods map to 4 possible distinct states. Only states that
correspond to the platform_profile ABI are mapped and exposed as
choices. Unmapped states will be returned as "custom" by the driver.

State to platform_profile mapping:

 Profile                         | Fan Mode  | TDP
+--------------------------------+-----------+------------+
 PLATFORM_PROFILE_COOL (SR4/SV1) | Active    | Locked
 PLATFORM_PROFILE_BALANCED       | Active    | Locked
 PLATFORM_PROFILE_QUIET          | Passive   | Locked
 PLATFORM_PROFILE_PERFORMANCE    | Active    | Unlocked
 CUSTOM (unmapped on all)        | Passive   | Unlocked

Across all of them, the fan and TDP modes are toggled by the same ACPI
methods. However, there is a slight variation in its interpretation based
on testing results.

These methods are normally called by the DPTF/IPF _OSC handshake.
Depending on the capability bits, the firmware will alter its thermal
and power policy.

\_SB.IETM Implementation A:
 - CF-RZ6 (2016)
 - CF-SV8 (2019)

\_SB.IETM Implementation B:
 - CF-QV9 (2020)
 - CF-SR4 (2024)

Models belonging to the same group share what appears to be identical
AML code for the _OSC.

This patch only exposes the ability to read and set these firmware
toggles. The get() callback queries current firmware state and returns
the mapped platform_profile. The set() callback sets the target state
regardless of current state.

Mappings in this patch are defined in the quirks struct.
Activation of platform_profile is gated by DMI checks.

By default, only balanced and performance profiles are defined.
This is because the aggressive fan paired with the locked TDP
on the SV1 and SR4 more appropriately correspond to the cool profile.

Test results for the mappings are below.

Test results:
================
(CPU PkgWatt: peak / sustained)
(Sysbench CPU: all available threads)

CF-RZ6: (i5-7Y57, Startup default: Balanced)

 Platform Profile |  CPU PkgWatt    |  Sysbench CPU  | Stress Temp (CPU)
+-----------------+-----------------+----------------+-------------------+
 BALANCED         |  10.0W / 9.0W   |    19712       |   57C
 PERFORMANCE      |  18.9W / 14.9W  |    29132       |   72C

CF-SV8: (i5-8365U, Startup default: Balanced)

 Platform Profile |  CPU PkgWatt     |  Sysbench CPU  | Stress Temp (CPU)
+-----------------+------------------+----------------+-------------------+
 BALANCED         |  9.9W  / 9.9W    |    44695       |   58C
 PERFORMANCE      |  29.0W / 19.9W   |    71747       |   81C

CF-QV9: (i5-10310U, Startup default: Balanced)

 Platform Profile |  CPU PkgWatt     |  Sysbench CPU  | Stress Temp (CPU)
+-----------------+------------------+----------------+-------------------+
 BALANCED         |  10.0W / 9.9W    |    46545       |   59C
 PERFORMANCE      |  18.9W / 14.9W   |    57416       |   70C

CF-SR4: (i5-1345U, Startup default: Cool)

 Platform Profile |  CPU PkgWatt     |  Sysbench CPU  | Stress Temp (CPU)
+-----------------+------------------+----------------+-------------------+
 COOL             |  12.0W / 12.0W   |    177139      |   66C
 QUIET            |  12.0W / 12.0W   |    176315      |   73C-75C
 PERFORMANCE      |  29.6W / 21.3W   |    247602      |   98C-100C

CF-SR4 Notes:
 - QUIET: downclock/throttle at 75C, no increase in package_throttle_count
 - PERFORMANCE: stable boost clock, package_throttle_count increase


Other notes:
===============

Additional notes about thermald:
During testing, I have observed that running thermald for the first time
since boot will trigger an _OSC negotiation that will unlock CPU TDP for
new models (IETM Implementation B). Once thermald is running, exits or
runs again, these bits were not observed to change again during testing.

Running thermald on older models (IETM Implementation A) does not touch
the fan curve or TDP mode setting.

Suspend: observed to not alter the values set prior to suspend

The SV1 (CF-SV1-2) was tested by Wu. More details and data:
https://github.com/numuly/cf-sv1-2-platform-profile-evidence

Alex Yeo (1):
  platform/x86: panasonic-laptop: add platform_profile support

Wu Zhipeng (1):
  platform/x86: panasonic-laptop: add CF-SV1-2 platform_profile entry

---
v5:
 - rewritten as a series
 - commit message reformatted
 - rebased onto platform-drivers-x86/for-next
 - dropped RFC
 - CF-SV1-2 added as a separate patch

v4: https://lore.kernel.org/platform-driver-x86/20261025191300.1259541-1-alexyeo362@gmail.com/
 - Consolidated separate quirk structs for the RZ6, QV9 and SV8 into a
   quirk_default struct.

v3: https://lore.kernel.org/platform-driver-x86/20261007190446.38862-1-alexyeo362@gmail.com/
 - Removed sysfs.h import
 - Refactored platform profile probe function to use a different pattern
   (check warn_on, continue on double unset, then set)

v2: https://lore.kernel.org/platform-driver-x86/20261006085021.853827-1-alexyeo362@gmail.com/
 - Refactored code to use its own platform_driver
 - Removed DEFINE_FREE and its corresponding __free as its addition
   in this module is inappropriate
 - Removed pr_fmt line as its addition to this patch is inappropriate
 - Added DMI check during __init to prevent attempt of platform profile
   device loading on unsupported hardware
 - Fixed use of enums as truth values by adding explicit comparisons
 - Added *profile_pdev to keep track of new platform_driver
 - Removed extra spaces in the quirk definitions
 - Added helper function for calling EC methods for simplicity
 - Use ARRAY_SIZE() for for loops and added include for array_size.h
 - Refactored pcc_profile to be a pointer in platform profile set
   function
 - Use WARN_ON() when a malformed quirk is detected in the platform
   profile probe function
 - Avoid use of status as variable name if not acpi_status
 - Added Kconfig line for ACPI_PLATFORM_PROFILE
 - Removed bool .use_platform_profiles from the quirks struct as it is
   no longer needed as a result of the platform_driver being separate.
 - Moved DMI quirk matching in probe function before devm_kzalloc of
   driver struct

v1: https://lore.kernel.org/platform-driver-x86/20260805180544.1134916-1-alexyeo362@gmail.com/

 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/panasonic-laptop.c | 381 +++++++++++++++++++++++-
 2 files changed, 381 insertions(+), 1 deletion(-)

-- 
2.56.1

