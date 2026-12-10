Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.127.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908244;
	b=2E0fcsHh/MUQHeOmsHMW3ORz1P76fGqfkOfguJDNd3S8nojZEGoB9OiFRmibol3ifaUR
	 S/z+N8bdd7swt/xLoN+bW81whNBck2Ucl6HaIh4j8cie/5reMtWvmeDMuAl2NQiFlxqxl
	 oB3HfycbinKz8it/6Go19O0hc+zcQLtXwdKDY7A8r93wvQ5Yik2J/AIHQ7lsAcf4F6hcG
	 HpeZXEn1cPRTWT4foE0M3eYnSYnZ9YL5o1PUZ0dOQN+Fg4Vbee+tTtZJQBLpcOk3omKR+
	 IUSGCmdX9SCCatTuMeohAA1DsMqarJLnslRW+t+LsC1b52Ei8sUKefnm3Pb4HjKD9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908244;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
	b=Q5Avfa1bB2Pn14uT5D/PGv+dzFz0C26NcqGY8qRg4PtXC2dZWbC9JYKUVG7laPhpKJTz
	 FRRaUKaxW/+cgUilCABrS0A7F/LCICJSOxPziswLNuM/AiiSOj7nQK5pf7Cc6yU57B3lR
	 0uyrKfFNtdSDu5DBX0StFqIQ0j6W83/Lx6GM/6x8rqzlPAItgdjdJ6pizllvgk+SJxNfU
	 E8RHb3/ydoGCskP0aKQIzvXd03ttlZCrQHYS1fKYiyOM0NeQEmMxAf6zgTIOhpQkxFIPu
	 iTsVhTu0Mv7QzHaOtveM9jQFfCB2eYbbFCt8JwLcZlmcc6d5rTcGQYtlxU6hlj+NXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=XC6BPuwN;
	arc=none smtp.remote-ip=178.32.127.22
Received: from 1.mo550.mail-out.ovh.net (1.mo550.mail-out.ovh.net [178.32.127.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1633B606A325
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1633B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=XC6BPuwN
Received: from director8.ghost.mail-out.ovh.net (unknown [10.110.0.52])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3h6VXTz6117
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 33C6BC017D;
	Thu, 10 Dec 2026 13:10:40 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw:T2
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:40 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006643b47cb-c51a-497f-927a-0cde1053a734,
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
Subject: [PATCH v6 1/3] platform/x86: dasharo-acpi: Extract dasharo_call() from dasharo_read_channel()
Date: Thu, 10 Dec 2026 14:10:33 +0100
Message-ID: <20261210131035.1884261-2-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210131035.1884261-1-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
x-ovh-tracer-id: 11875992217983709167
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGRGWkZANpNyEzm/89FFX8xA3djtWW7P+q3N+prSkCWbzVWqRc+m3cHFHvaXu9qdSjfcQrReTUTOastOULab+kUh75cv5FevlNUbJBukJ6NCGGwMJpm4guLLzAOsoWL2RX0t1gID8WgtOLqIDBM9X/1R6RvAuQ4UrzFUji92jbSRtfHp89oGcaj2gEcmn2yufaC9f3Y3+X/9M3dtcDsjshsizBcRKTa3uoRq8gHUxAo6X8Pq4e9Z2rOks2/EKXANCFlnUUGGLvX/E2YnSBps+B/16Pcitepa79L5Y+hbLKwUxjkG8Acgq5IKAYn30GWS/3+gAtGqmTeeiRcVC+NX4T+iylllyHurLu2VgEtamA/20to825UQ/2FzF/EefmoQNKLA3TsRzVfc5l65gDv6JUoxCYIxgjMPXvb8PSc7yukmg1dfo/qcrYF6qpat5+rHNnmY7c0m5tAemHXPmc7UqcSNcmz7U+kE/G+smpsMPQY0Kn+SNQ7G0tmVoNobN2PSoTnBGTeSzGbbJGRJnObaw6n5n+NFQax/W/Os8W8kMkNSIwDlTfmJrfsIpirrhOvxNS8TFEe24MX2+pmPx8037L3WTHusLAXfPSPS1D6l+AJLyonfWkoGtackzvYt67hkJciE58Hl3maN4EE07TPA7gyuLM+mewGQ6apAw83+A98JA
DKIM-Signature: a=rsa-sha256; bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908240; v=1;
 b=XC6BPuwNxPWdy70NlOUPQb7Q48c2J8zPcl62in6goN/2cfhUBZeQIQjtSFVg2Dw+vGe0/Hh4
 2pN7yFqk/vNbDdWwAlJIr5E9geFXPZyB2M0SXJ95mYI8c5mO2fkfryH25xE9osLkNX5AupaYPGC
 68DKtsWFJmLNDI+P4IpzoPxXdK5V0dsZMDIxzjj0RIRW60RJK5MTwgp2GcRsAfu1VFIb0EfzYNw
 30Rp4NFkPMBZT31sHCeHJdtB8rY23xMeBd2SfjBhof1prBIAconl+MezdfcFXHLaa7oOPk0zZwg
 IUmMiUhgc9QoYv5TNlnVfCNp+us09R2gxhp5zA0U6dFfg==

Move the ACPI method evaluation out of dasharo_read_channel() into a new
dasharo_call() helper, which additionally accepts up to two extra integer
arguments after the channel's group and index. This allows the upcoming
write and fan curve support to reuse the same code path.

No functional change intended.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
 drivers/platform/x86/dasharo-acpi.c | 40 +++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index dfea00cdde18..13d97eb43511 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -93,13 +93,18 @@ static int dasharo_get_feature_cap_count(struct dasharo_data *data, enum dasharo
 	return count;
 }
 
-static int dasharo_read_channel(struct dasharo_data *data, char *method, enum dasharo_feature feat, int channel, long *value)
+/*
+ * Evaluate a DASH method taking the group and index of a channel, followed by
+ * up to two more integer arguments, and returning an integer.
+ */
+static int dasharo_call(struct dasharo_data *data, const char *method, enum dasharo_feature feat,
+			int channel, const u64 *args, unsigned int n_args, u64 *ret)
 {
 	struct acpi_object_list obj_list;
-	union acpi_object obj[2];
+	union acpi_object obj[4];
 	acpi_handle handle;
 	acpi_status status;
-	u64 val;
+	unsigned int i;
 
 	if (feat >= ARRAY_SIZE(data->capabilities))
 		return -EINVAL;
@@ -107,20 +112,35 @@ static int dasharo_read_channel(struct dasharo_data *data, char *method, enum da
 	if (channel >= data->caps_found[feat])
 		return -EINVAL;
 
+	if (n_args > ARRAY_SIZE(obj) - 2) // 2 fixed args always at obj[0] and obj[1]
+		return -EINVAL;
+
 	obj[0].type = ACPI_TYPE_INTEGER;
 	obj[0].integer.value = data->capabilities[feat][channel].group;
 	obj[1].type = ACPI_TYPE_INTEGER;
 	obj[1].integer.value = data->capabilities[feat][channel].index;
-	obj_list.count = 2;
-	obj_list.pointer = &obj[0];
+	for (i = 0; i < n_args; ++i) {
+		obj[2 + i].type = ACPI_TYPE_INTEGER;
+		obj[2 + i].integer.value = args[i];
+	}
+	obj_list.count = 2 + n_args;
+	obj_list.pointer = obj;
 
 	handle = ACPI_HANDLE(&data->pdev->dev);
-	status = acpi_evaluate_integer(handle, method, &obj_list, &val);
-	if (ACPI_FAILURE(status))
-		return -ENODEV;
+	status = acpi_evaluate_integer(handle, (acpi_string)method, &obj_list, ret);
+	return ACPI_FAILURE(status) ? -ENODEV : 0;
+}
 
-	*value = val;
-	return 0;
+static int dasharo_read_channel(struct dasharo_data *data, const char *method,
+				enum dasharo_feature feat, int channel, long *value)
+{
+	u64 val;
+	int ret;
+
+	ret = dasharo_call(data, method, feat, channel, NULL, 0, &val);
+	if (!ret)
+		*value = val;
+	return ret;
 }
 
 static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
-- 
2.56.1

