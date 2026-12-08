Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758205;
	b=BdGwRKt7lvNtmHdzYE/AOMhvucosoaCsDNuVBOY1xfpnnGeoyJZp+rzpk6zLg8Zg4GNl
	 37iUdDDtPwtme90JUK+G8Pkdtd6dlDKQll930UPQaWYGBS8JP8fZ7IDz6E+pp2yAQ+Zfp
	 NfoGcBEkUoKHRqqU59uwDuhGZnjxnpOAZA7VSjmLMrv548IYyjdPcItoYDJSEweeCAOjT
	 F5/FL2Zv8lZIawuqMNFicBPdNWT6okGfdFbjsg9WsGTp/sJ6ACbeWGfULwCPLWI+Hmez9
	 BzlW2Ws9QTsS8SqgsPOhLRcB95cdt64ztgTjiGbQsIIFoTb0389gKkb/cgGHtuvKjDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
	b=nZ17VeUki5xKPCyBSYAtagVErBvcfBh5Lj32bU+mbBfJ2D+TisOfR9INA54CQIfkIgJl
	 6x2m2h09zIKGPIhgvFfQtR2NqHECMMvZxTLIkwAFTC4igoU+aG9mjWu3k/Eq4tX5q7uxn
	 9k1HjQJirwjTyFbigfUCwHhL9oOaJ6fvLeAROwGzK8ZR8LEjtURC1Co6BH+evEHuOhH9Q
	 Oqf3+KC7I7qjxtP8FikgDPGvKmocqxaEDRFlgV+PcdLNx2N11CzM19xM7mxq2blT4hi+T
	 WfMRYOg2ou3yGz93XNbB3YdtVHhla99UWXjYjwl1vvybi3hadjKPrjfR9/taox676Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aIZtFIx/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27063606A692
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 19:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27063606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIZtFIx/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqRiR239985
	for <platform-driver-x86@vger.kernel.org>; Tue, 8 Dec 2026 19:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=; b=fYADyrc7KyhBpX2J
	amqGDIliUDs52Ge3yNLj2Iiuhf8jqPVROR+EcpcMfj1pXOAFmYU4ajBpZasTTFiR
	cF83gM3RD/UjA8uvCF8xlnbMOJt73J9TazBRFa/mtOJB4PiJrzsI0+g0T+8cTPoT
	VgC4nSNRhP1eppvYJ6oBML13uNxV0gMV5EFonQuV98n/4JPSG2EUBWy/qDqZL2nK
	R21mNF2TJv68eMofmoKjlK9CxEs/tZ6NMv1TOIMWQibcx5OXUeTg+jj4LY0zypGL
	GDNFyUcfSft2pgIOuOGIZov7NPPalL/GHEtjyVqt9yGh0CuEaD4AIiomAXfWXv9/
	sAKFMg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j1r82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 19:30:03 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso50189241.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 11:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758202; x=1797363002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=aIZtFIx/8VJ/zIEiaqlQuRlvP7n4T3T9YU3GQac09LacfueNgCEb/oWNLtaUf1DuRS
         zhXwIGWoo+OTQEdg6WNBbDfNbcjoiJsJRQYPdW6kqSF9v+RDAtsmN5LKvH2vBNou7OOx
         w3P/BVtz9rlhJN1ZA3orRbDIDKFiPUKl8FlZA5QYrt3KmrW9t3GvpseYgLpiwbF/QEOj
         v991NTLItGmI2rzUkGbTnHFmQ/lUd3J4uHkwfGWHDXhnbiUAxRGpPg8zRO109Jz6ygkC
         RyWQOkyf5ynQtujpm8l0i2uRF9FbKzjN7HjNlpjk6uVeGlP8jO5pu8hDSphcEhW+Fp/+
         MB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758202; x=1797363002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=yQEWIvgYpoXsbyC3BykaavFZL86+GX8bV6AYy7C8yKqnQLEObF76+Ph7TCWVlm5omR
         WsaN/GuGwz2CZJhC24Ms+MOKI6HmQUzgl7nv0cOudoJECmJyDZ9h3g0RXgLzsllsjH3c
         yX3qMUXVTYXKK3380hcifihELbJQBM/iCWwY0h/73qAfKICCVcTwMQl2VW6P/3F8VYMN
         qZTsDkwP2jB9S3WyPMasBFk/s1Wqm0RlWl4bgIwFWiz9AOlJo/9Be3zMup7mHXM5MQMa
         zBhbtMRR+RnHE7x9fgXYmI2ZjhEXX+E4vA6PQk9Iol/Ku+8b6/IX+A7UzjBGyz4q2XcB
         CDpA==
X-Forwarded-Encrypted: i=1; AL+hErHvd9qzWZM7jLSMogvmCOX4aILHTeU2TfVU7DpqWaj6oMks4QVXqfNHPbpZggPxzNG0slJAvURBdpKye55lQpU+HfyR@vger.kernel.org
X-Gm-Message-State: AB4q+uFx1NzSzqMvJm9N3X8oPjxdcW5UVgfHZ5P7p+rg2XXg4UkOqV9d
	FgFpvXZ1SDtGZ5A6ocPABOt1ES/MAmXl5Uv15E3qP0WRhwdDrDK58kVxvadxLKQbx2ZlqKAbR3O
	8xFagnFZMf8Wod7XvIlk8++KgkmcPRti03s85nFMteeJAmzH0FZGwzH+cExse/zarohwaICH0w1
	ss
X-Gm-Gg: AZFdTZe0cDvAm6fiHBUXkdZBDdC6eGEmlARgC61N/n1F/TTl366DKmJZ4KIYBqhIOmO
	8t5hlDerxPdLKCDpVfxy1GKSCvgqnShWiOs2jK8TtUEs8DMvNKymAMdLSmdIQ12ISO7Y2Tu0V5n
	XQkM1wv6xHALOiLsHekdPY93ZcURts2pXMQUhROy/5CKGtc944Oj4G55jCDfVVyN13L5Tev+Mm2
	25XufxP+lpta2nUabpZ5modGTGaLutRZKku0ZC3CzgRX1Gbl2kUr5+5S0x0jZhLqQ4dSMRUzgXK
	sQHGwTkzNtfRzmUaMVFqapU179HFk8azDpz4H+Mb8uUsWjTZfjPRx+Y+cSLhw4hMu0JRndX+8Hw
	nif/uka1LyL8LfhP+9Nsh8ObRL/ZjLFXrr1CLtyTTAMp7si4MsLvpZHvh
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226870137.2.1796758201948;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226792137.2.1796758201081;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:00 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:47 +0200
Subject: [PATCH v3 1/4] dt-bindings: embedded-controller:
 lenovo,thinkpad-t14s-ec: Add Gen 7 support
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
Message-Id: <20261208-t14s-gen7-ec-v3-1-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=aW/Ws2tcO1sy5bYtB2QMD9F+QpXYhZTfqTiGgY5aZZw=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqxVPBHtCy0orzcSp8KxMuPs+un5CPqpnjSM
 SBYebf+HViJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasQAKCRAbX0TJAJUV
 VmwID/oCABPQsAjorUE7PwFwsT4bKtbNyvk7mwBEDBaTAv6/srU/i9/ddPdz2EP823xGDuFnKE7
 fCifpOy3t9JfIfLXfIBp9wm3U8gJKfdwXrYUl8MSlqXfjlBryG4QWacIUr94IXSIQj5CmpI9Xqz
 PIrId4vt6P3wch82GftBwuwI7Cgl4nGGM7c7Nf9ZTWeg+ybCpjEkyJJpWc5aYj5A7xqtMi1g7jm
 WQg0sq+XgG/hhEXlIAG6hqcpusrI8iVBBOT2+uOH61Uru/DnONbxX7K6KzhzgSgGvhsnAeN0vGB
 l5lFVOO5Cq3r+YAtFhGrnv0y3DmWqUmDsLMlbh/vp4JNNNRxxxXwRR8wKgQNTJHCg4+ZB/b8uAL
 NAiNArBlOfervFvM5VZxmFhNvEMrnrNyQn5847nc3xUpKzB2UHBo1EACDhcNf7qONoLqFos47zs
 UbAec8f7cAibZZI9L5EFIJT4Ra5B2/sytM0BzPzEp069DRWAfHjtf43A1ODC+E20/w+QqSCKreF
 g8yDe+B1QeHQ7lI5+ev3JnZgfBur0HF75A26pyM0sfzALbmLvL8DFtAJUPK7EKGcRg2AqalwYbE
 ZiLb22mwDKVZKXZbqM9UFlbWdm2IDazsbf5IbYMKfpZFGAnxd/z25h9hRbwFmERQQgzuKFIrUhU
 /gYi158gJcjrjtA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: r1WJmMvq9uVAo8CP6QxHlxPI-HqlMnIU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX48FOwL/5mNtH
 VZ14sob+3YPCsce/fucbP9Uauz+Tw2HzEjld7Sd1TfAL5VS6i28ZijRiocC8nhSPqO34VODFcDW
 te0ZOIu10vYQ1DUAO0NerAbV9dgf7eUhsFXn3xeYHYWn0voRwBqSSPb5UzTD6OjxFMou0rKB3Vq
 FnvSgHvktYOTQx3nON1m1y8TQ3RBqNWivh+VXAScfhgH1ZQyiFksq3q916SyVfQFJrCprNRQM45
 DrhpzkMIZco7qj3nUv3qwFtPX8Y5fAVzU7oTiX+A1YAt+Z9K+VzD/TRGU57c5EWK+F205ET4IML
 ZFDjGcqoyXhKBm7W4cQdM/JfI26gQgmlrhqfAQeXt/Q9QR5IX6hk1T6eWmxEk4qxuKGOsGBnFLf
 SzXjk8uQ3bfJrVIhjwY4826KKRtoGC7gXb3u1NU8s6PZoLfdg0Ut2kQXUSJgUjKyApjJ7Bz5fKI
 9Jt9FtqnD/nChoffNaA==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b185abb cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uZMt55wJAR8SEHwxpHMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: r1WJmMvq9uVAo8CP6QxHlxPI-HqlMnIU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX1wuwV6S6ki25
 RUeIg87xuAN/Bs8Lz2Fukh38W2Tppws0XUEgfm7AwkuddBCiWCOOlmuefhaJzrqYdWY5z2S5YwR
 8jjtLs0Oy0a6iBFPI+4YDOcVeq4A0Dk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The ThinkPad T14s Gen 7 (Snapdragon X2) has an embedded controller at
the same I2C address as the Gen 6 one and reports the same kind of
events, but it talks a different command protocol.

Add a compatible for it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
index c87ccb5b3086..99e5e7ae3cb6 100644
--- a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: lenovo,thinkpad-t14s-ec
+    enum:
+      - lenovo,thinkpad-t14s-ec
+      - lenovo,thinkpad-t14s-gen7-ec
 
   reg:
     const: 0x28

-- 
2.54.0

