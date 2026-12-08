Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732660;
	b=rJmb9dhmzrLamWWlKdd5LESSlPQOl6HVD4nAeRcACB/0zPUm5vScsCB386gi4hDydt4m
	 BJNPVSu8tBLpSfXWz2XHhPWegs0zJc4x/BrEULY0fNw5EhYKQs21ETXDYo3vIuNXut7JB
	 cB0a5brYJRF8e9yzrFHg6Y1P98XD5qzQS2SPAalh/TWGKihuDZEZDmbtuRMjclkAiMUeP
	 58lzyN6VjNUI/lsKqcajvSyDyVP2kzCz3kAhfunRL+KvZX8KGLUwk4H68el69Ouagbj9f
	 hJbgQ7v7xO4m8r8NOkr9JyjjmPH45JF5L56UXRx5PokFM0l3llY0uTrKCYFO3Frbxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fvz65Dh0R1+szAO1Uk6pb2cXsZS1OS50mDQOaVx1sGw=;
	b=Nq/7R8MKEZTNLgi0/F0GF7Oy9h0lIXEExIp/dg2vHDkb1BsLLQzaVDGQC9cAwiIE84lm
	 2FZhWGrb59Qqx1ZDj+GkggOYxUJbQT34y02fAlBtrUZE8wlqMvjpB08ePH/ZSpGXLZTw9
	 HTUvJ4/eG6BrW/HBU9LKIIdi0xszNANUQzg79wo3g/uuG9MwkP91O6iavIti7bY1I2Sfb
	 dmmKKN4OJ7TUHlb6CQ+JDSVWDGs1n4akn4JULgUA95IFCnI++T1Bb3Sjz2syVy6ry1c5a
	 hN/lZjlQEUL6A7QH+NcwBDchMqTULzMQCOBWFQBCMIXKQOSYzbT56+At/aaipfF/tCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hzkYlJ/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A87606A684;
	Tue,  8 Dec 2026 12:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzkYlJ/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7D71F00A1A;
	Tue,  8 Dec 2026 12:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732660;
	bh=fvz65Dh0R1+szAO1Uk6pb2cXsZS1OS50mDQOaVx1sGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hzkYlJ/g/p3iqDPpVc0JhgoQI6fCKKqaFb21rHnOl9oAOSdmCBeVFvpg3yPE/fa5X
	 3D3afPlTNWRrnc5Gg8uKENnSD7F6Q2rH1NkKIUlEM/OVgmKzofNWB3ZacHc3FiAKAU
	 enCiDb+kFJGtb+xna1uvJNHBETv+ievnz5oqnyKLy8j0V1RyMixjRz93DNOcuBF+5i
	 MrxDjTga2gKak720lZQprgjQU+FSCbp8dEDJsTYOZl2Q0TQBohttai/Rw0ni7s+r87
	 sgTDlzvZOfJ5/+3QItKm4jBoWnNfwcDLNYLfduY2BY4IiLQWtXstjBKt9lm6HiHfrt
	 FAgVs1Fp1XLDg==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Xi Pardee <xi.pardee@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: tzungbi@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tfiga@chromium.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH v5 3/3] platform/x86/intel/pmc: Disable ACPI PM timer during suspend on Panther Lake
Date: Tue,  8 Dec 2026 12:22:18 +0000
Message-ID: <20261208122218.1180301-4-tzungbi@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208122218.1180301-1-tzungbi@kernel.org>
References: <20261208122218.1180301-1-tzungbi@kernel.org>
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

When the ACPI PM timer is enabled by firmware on Panther Lake to drive
wdat_wdt, leaving it running during s2idle prevents S0i2.2 entry
(staying in S0i2.1).

Populate acpi_pm_tmr_ctl_offset (PWRMBASE + 0x18fc) and
acpi_pm_tmr_disable_bit (BIT(1)) in ptl_pcdp_reg_map to disable the
timer during suspend.

Tested on a Panther Lake Android desktop device (coreboot with
CONFIG_USE_PM_ACPI_TIMER=y, kernel 6.18, wdat_wdt not active):

- CONFIG_X86_PM_TIMER=n:
  - Without patch: S0i2.1: 100.00% (345,382 ms), S0i2.2: 0.00% (0 ms)
  - With patch:    S0i2.1: 0.00% (11 ms), S0i2.2: 99.99% (343,699 ms)
- CONFIG_X86_PM_TIMER=y, CONFIG_PROVE_LOCKING=y:
  - available_clocksource: tsc acpi_pm
  - Without patch: S0i2.1: 100.00% (345,618 ms), S0i2.2: 0.00% (0 ms)
  - With patch:    S0i2.1: 0.00% (8 ms), S0i2.2: 100.00% (347,827 ms)
  No lockdep, wait-context, or clocksource warnings in dmesg.

Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
v5:
- Add s2idle residency results with CONFIG_X86_PM_TIMER=y and
  CONFIG_PROVE_LOCKING=y.

v4: https://lore.kernel.org/all/20261119030117.3943303-4-tzungbi@kernel.org
- Reduce to ptl_pcdp_reg_map opt-in using the common helper from patch 2.
- Add S0i2.1/S0i2.2 residency results to the commit message.
---
 drivers/platform/x86/intel/pmc/ptl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/intel/pmc/ptl.c b/drivers/platform/x86/intel/pmc/ptl.c
index a7d5d4f77934..a38b099679b3 100644
--- a/drivers/platform/x86/intel/pmc/ptl.c
+++ b/drivers/platform/x86/intel/pmc/ptl.c
@@ -529,6 +529,8 @@ static const struct pmc_reg_map ptl_pcdp_reg_map = {
 	.num_s0ix_blocker = PTL_NUM_S0IX_BLOCKER,
 	.blocker_req_offset = PTL_BLK_REQ_OFFSET,
 	.lpm_req_guid = PCDP_LPM_REQ_GUID,
+	.acpi_pm_tmr_ctl_offset = ACPI_TMR_CTL_OFFSET,
+	.acpi_pm_tmr_disable_bit = ACPI_TIM_DIS,
 };
 
 static struct pmc_info ptl_pmc_info_list[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

