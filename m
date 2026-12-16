Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427677;
	b=GoMM0lRyQlvl5ROioE0w4AoPb27TXCftg/6uyUnxwfd591kXiykosriuioRzeP6jDHWK
	 CF9RVrlWFQO1ZMQcyZBKK3f5a5BbJ8VXZym4ZsST527xhY452b20z9Nnc7t0TBaouDkk/
	 KuPt7FklOxNvt/fx6AwDsufbToe1tHE0md8Y0RJwODvEiwV1j8FnZZDXnZQIkLjQ3bglC
	 TVuFoLMTkcTrqUgFkhyC4usFdnQC4DDngS1v86OSpIPNngyPZmbqeUgzLo9Xix+optHQn
	 qm7XgC312asbXSBYnDZQpdH9aMFdsENZL5FXYukuXzNcllC0POxkucE96XJvS+XUsKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427677;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dnK/3fB/HBdoCa87sHSow3Egv/iEjU+DtCvuC7IySCE=;
	b=Uhg4XHajBF0F+qhWl0vHdBS5AD6+6ExTBr4m2HyiRyT9+GBbKgMkysFW+vGJUZYIIetA
	 ODGTs7NDiyhbHkIB+bxzQBlGsOJLl9zdLLFTZiw88i/b4+Xu0NoBzKZOI2uKuxsUgUrNA
	 EPEKajncNLU6Geo0qv6KepSFrkLuRsSS2TG5b1XyJrMUBFkzIOQE+tylQiYeCKIkj0J97
	 9I3j03jGakm55mis3AiIyujbiGRo6nFWF67gQJCtT8Pvy8rTAz+rORwZZH4604AbTWfLD
	 hS0FgZIZenLXhO7j6QfQ6aHc9kq6F9tAQuGVmSP0/kDeG0b9c3wPib9zSZWeGRbSq0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JntVm2H2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D5F606A320;
	Wed, 16 Dec 2026 13:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JntVm2H2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427677;
	b=Bd2HX0d0nJtviLbt6XXwuaCyJUypvfDG/d4un6c/rvu39s8l3rA1/Fb9flQPO0Na3CoY
	 02IWLzvWXV9tGQ7BcBily0FaAjTMxb401hD6FuYlPkzFN+cvPVhjSvAIqIa9YJn4Ky1A3
	 LIlDhiVKRCHTwz8n+Zh/06V/F7aAI4AJn/tvIz2fFf+ZY6yOg+aYTTSCRsqtTdDlpYnts
	 huH+IZ/+DIu+RQaT1okMP24VRfL1VihHR5+BkIgK+Wjwg0/HUruEeKUCNvnFON8oxW2PM
	 8Bx1xDMCEQlLvuGZpEBDiB9CEz5iaVEmPCTgy+TaXeQ6IdVJzGbjTi743+jWrO18JyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427677;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dnK/3fB/HBdoCa87sHSow3Egv/iEjU+DtCvuC7IySCE=;
	b=0UGaI/mZlW+nPMOw9JXsLCAW5nrkMm3ke9aaF/YWsb0sIfDhZ1Ad1WqtVAOMgJ3I/8rT
	 ib0HG+4aAzOw6SDWHmzx7weViEMsiN5qEArnHHSWM/hx2KQcmvGRT1/qROwvRTfCio/KR
	 Q0ETr8JsZM9BC8G7WFgVlPbOYaULBQR4kS9GlIPpiRsjqk739nb1hLP7mVuWF6JZqKo2j
	 0aXsOmIKuNdJDhhDERoVQXu4Bi7/d4x7g81CgZ4BQ29YaFYjYx4loDREwjyWrrG/IVS88
	 B+zElPyz9DVJR9y94CPJctTMrSQfcLK1V8HMRvIVjqxeU9P1sVAJntKu1kWVz1rWkGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 771011F01562;
	Wed, 16 Dec 2026 13:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427676;
	bh=dnK/3fB/HBdoCa87sHSow3Egv/iEjU+DtCvuC7IySCE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JntVm2H2YBKRZlklNAtGrNaN1PNAKf/BzD4oMUXAFj/QD4iBViWJ96+3Qc91mrmpF
	 nevdig2kYw6KKmAGXJYU678nWrNMMehIzX4vnBNBuygHnZ8722ATJICJqeIFd6RKy7
	 BDeKyhURRFxEFmLTV4ZA8/Aj/W1leIbQ3nw5VZfM8evi0JMC3DvvHWw4myuobHjWT6
	 uvOOLR8x8f/eIanu2PD4HEKWjILHhM2w8otvZiYegELB02okfRnz/eA9xuEHbIN54V
	 xx7MsctwoSzI+UlXtnEfIg7N9oos64lrzv1YewA+ESxakQs8oLGF/KSi+T0BuOINWc
	 9JfUI8SaX2J+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0377154702;
	Wed, 16 Dec 2026 13:27:56 +0000 (UTC)
From: Ziqiang Xia via B4 Relay <devnull+xiazq123666.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 05:27:54 -0800
Subject: [PATCH v5 1/2] Documentation: ABI: testing: Add emdoor-intel-wmi
 sysfs ABI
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
Message-Id: <20261216-emdoor-intel-wmi-rfc-v5-1-a1d558db9ee1@gmail.com>
References: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
In-Reply-To: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, Ziqiang Xia <xiazq123666@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427674; l=1525;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=nHYtohGBe9nxmsgvK9U2Av1QrikVU8y4eaNFPeYolLk=;
 b=BQdi19xjhvFMr4Sdr5RgVUpLTdM/tBODbjKT6/F73tk43gZfPyGtCKPuCuZhouxzkqVpCL/EC
 X2210nD6EmFDggOiNg2rz2ywU/OaHe/oZIipnGry+9r9dQ9Tzqg8nI+
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=
X-Endpoint-Received: by B4 Relay for xiazq123666@gmail.com/20261113 with
 auth_id=1513
X-Original-From: Ziqiang Xia <xiazq123666@gmail.com>
Reply-To: xiazq123666@gmail.com
Content-Transfer-Encoding: 7bit

From: Ziqiang Xia <xiazq123666@gmail.com>

Document the read-only touchpad_enabled sysfs attribute exposed by
the Emdoor Intel EWMI platform driver.

Signed-off-by: Ziqiang Xia <xiazq123666@gmail.com>
---
 Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi | 7 +++++++
 MAINTAINERS                                                 | 6 ++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
new file mode 100644
index 000000000..66b9455ff
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
@@ -0,0 +1,7 @@
+What:		/sys/bus/wmi/devices/0B30FD67-1B62-4FCA-B10B-50DC7ADE6A39[-X]/touchpad_enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		(RO) Firmware touchpad enable state ("0" or "1") queried via
+		WMCD GTPS (0x03/0x07).
diff --git a/MAINTAINERS b/MAINTAINERS
index 981eb3fdb..70c976ffe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9848,6 +9848,12 @@ T:	git git://linuxtv.org/media.git
 F:	Documentation/admin-guide/media/em28xx*
 F:	drivers/media/usb/em28xx/
 
+EMDOOR INTEL EWMI DRIVER
+M:	Ziqiang Xia <xiazq123666@gmail.com>
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
+
 EMMC CMDQ HOST CONTROLLER INTERFACE (CQHCI) DRIVER
 M:	Adrian Hunter <adrian.hunter@intel.com>
 M:	Asutosh Das <quic_asutoshd@quicinc.com>

-- 
2.56.1


