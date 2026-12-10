Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.50.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908252;
	b=QcRpkm5ObCsdEeghpUdgd930+lT/L2BHry4UvYTLIiJsOkIK218W/Tj41awtkaCHRXYw
	 yjs3Vls+mW07p4iaVraH8txWcUodDyGhl4Eze9mmMjHM8Y2e9UnJQH+JkbzbdETggYByS
	 F2cwHDk0MDK1idjVO5LY8QbLp0ELkDa3vWrl+hUNovnwmLQeFNgshiDF+9BecLd84SE+d
	 PQYQnT02BtVsewYEw0gN4gzuWpmLdMH8T10TWnyaUcbxhbsMMX+XqvZBlxdS7STH5KaXm
	 6DnPSzhgHpJ7Uw16HEmU7JJqJHaTkBXJ/Nzjga5XH7UX/korg+Aq2g/i2H5Yrarxkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908252;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=mTqyZbewxzzOufuYVkkZvum8NT8MmMuODEqcR1sSH+Q=;
	b=qGv2oglAthLOJh+yrWLYd9oATboIRg9tPO3e3ffxgj4FDAC0lXxe1XrVVBDbb2HZuIZK
	 /RJniLiZGlFVftRqRzEMp6eRat8mCbHMsMG9LoWaCGI1EeEN++MktaY6tRY/Ll3VwjzqK
	 Jgu5mPZSxLLHbQp+x5M4bO6N0KHghsK42kz+UBO92vs7gF+1tKy7+kbInSgVJsPPGfY1+
	 TwKxslFs4CxBXxB2oTY6eT7i1Z6Xr+cGDlxbc1aqFOOpYiPDh9gAcdubEDsEyEOR0/gvu
	 bfXfLrshdLstEljD6rXxThF9KH42DIUpPQyHIoWXG9aJGawEtQu5KofOHmHxfY+FBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=YfmfjQ23;
	arc=none smtp.remote-ip=46.105.50.107
Received: from 6.mo576.mail-out.ovh.net (6.mo576.mail-out.ovh.net [46.105.50.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67127606A33C
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67127606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=YfmfjQ23
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.43.183])
	by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3h0MqPz5xkR
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 032F1C016A;
	Thu, 10 Dec 2026 13:10:38 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:38 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006589fee24-2389-4c46-888c-0c4ee9053ab5,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v6 0/3] platform/x86: dasharo-acpi: Add fan control
Date: Thu, 10 Dec 2026 14:10:32 +0100
Message-ID: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 11875992221210636271
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSCC7ANTNu7KA5X5xySGxBCteeaMLtpJflBKjzvs+EV0GF4huLQKuNnI5fgWuJyeEECduyHITb3Lf960BiatdQK3adQB7oX4QwB2A+7X+/RKZ8oCmxBUWtTW80aP9a81t70VgbZpV6HLNAOHmH0n01jNCqkznJS305RPw1NGWE2b5+lPbGrea4x8lQ3RviJtqn2iu9G4f/lNbqU26i4JX04r+IB1u13gBnBLjTDoYxBcKRQ4X0D+OLeSMn1DrlanIeTPxWJEjqC9jtG2Vd07WM9pS4PrWWsjJJNHukM3yeTLRPIQE9grGuVAHiEoxJeS5oZT+lz3jwyBTMS/lq65JvKDgd1ffqEEiZuXl8lEPjBIXR+ni1q81Z4mnTC9rW9QWF26+WQ/yIEgy5IaXdvQgWXivhoincFMjrPRw+FlxDzMtixtBuA4A2Zoa64wNh438wj7D4dIu1yNuZJMDqlGCzTTTwppDOlqWc3NMlLMMIx/LdHm99/XNsHUtTg3hRhIiSogLAXnwct6PUD4f+IMBvKxwCYRERvUI483j9zoTQt86I8CIingteZ7EtVwscBaLmGNah/f76FxqVzGxpL311NTvUpci/nlB4cXhYADJ+uTxTV0qTlqoHfYyx1mOEsxwM7lNZg3F/D+ParkPuxO57392OJaIvoByYaMcck5L1IA
DKIM-Signature: a=rsa-sha256; bh=mTqyZbewxzzOufuYVkkZvum8NT8MmMuODEqcR1sSH+Q=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908240; v=1;
 b=YfmfjQ23h9mJtJeM5S7zhZmApCc77FUrIej2XqamXMeqtxvuDOAcdRZJYj707CeupYsChLE+
 tPBijebC4lqnfnDfzzciciCqOhJR2lI915d9LQl4Iz1qrxzzA4u6pC17y6Ms6yPl+oU01W8XQR/
 dHobH5IBoas8XvUQCWNqNcG7d4z2D5Nb83/k12MvxLIYqaWivDH49vmmaKvaG62zZgxmuhQ0S1T
 UgWK31eu2t+6gjxJdBCRY6piYPXBNMqE+/gr16O0P5YaUXpSMvfzeCJUpWKB1Ap+y0z3mLhglQV
 d49fGThrTO8pUWNgoBrLUeIzgjxnC5IDJJJF4baxzRpFw==

Add the capability to directly control fan PWM and configure the fan
curves. The initial version of the driver only supported monitoring
the fans.

Tested on a NovaCustom V560TU laptop with a pre-release
Dasharo firmware implementing the relevant methods.

Link to v1: https://lore.kernel.org/platform-driver-x86/20261113074347.2301465-1-filip.golas@3mdeb.com/
Link to v2: https://lore.kernel.org/platform-driver-x86/20261123105821.305527-4-filip.golas@3mdeb.com/
Link to v3: https://lore.kernel.org/all/20261127074518.3244152-4-filip.golas@3mdeb.com/
Link to v4: https://lore.kernel.org/platform-driver-x86/20261127084910.3355833-1-filip.golas@3mdeb.com/
Link to v5: https://lore.kernel.org/all/20261207064819.1981211-1-filip.golas@3mdeb.com/

Filip Gołaś (3):
  platform/x86: dasharo-acpi: Extract dasharo_call() from
    dasharo_read_channel()
  platform/x86: dasharo-acpi: Add fan mode and PWM write support
  platform/x86: dasharo-acpi: Add EC fan curve support

 drivers/platform/x86/dasharo-acpi.c | 427 +++++++++++++++++++++++++---
 1 file changed, 386 insertions(+), 41 deletions(-)

--
2.56.1

