Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758212;
	b=AXTE7etK+A12A2lmm6CTBrv3pe1ItDs6MzFz/CFNmEejYUJYMAWQxdIaF0yb9bkWkT9F
	 LzQCLY7HH+s+07sdmSVDIiCrvnvi11Ui7e0bTgkI4CA6y3yeHOUCVe4ZBpgHtPoLPu741
	 m7W+jdIWXoRnWgxMGjIjWiJ8aVcAO3HRJLS3yt/SDYGPcWgkMbSa2Zj59G3lw036DrcGl
	 l3jiNK0W3REeK76hTpMHh3j35sS3hkjmKBw5Ex5jVCuPIpM7okrA3WWlOjcnrPpG/QTiR
	 f8ICy8AgZom1YONPK9K9XD5d3i43H53yunA6q9DAjjCQHoNlLBHEhc9R2YGPpE5O3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
	b=OoxK8X/JJoJjRATUfoGjdwp0WAKABQL/jQTpfWSne7O/dWMmInQXm/hg7aBI2C82argB
	 z9s0NJJVerWtcys0sOK/j9P1BZJM9p/P+wmOiXj0aJqXIUf7irWtyElW7Ku40z4AQ71k9
	 hoMbSxdJk2FhMEePDsYqbid/lRZk4/GbXpH037y0IF/ggIm22He9+yoY31dSMkgCnJpoA
	 JTYgykMR8B5Vr+p1jfBu1kuqi2oYK8bHg/9plaHGoqQRCeioTplVIadyNnx7xqgj5KDjg
	 h+uDZl91TJIsRb/0TCLOs9rnSNgKqm/sP7s0Xc5KF6Fbopq0T5YTTv1tul64P0RMB+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/mnJl9O";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64003606A6B2
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 19:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64003606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/mnJl9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Imgk2Nx6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Is2Vj1579461
	for <platform-driver-x86@vger.kernel.org>; Tue, 8 Dec 2026 19:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=; b=n/mnJl9ORrC/qSqw
	/xENkJUZ4pRuJxTqpiPkNCaEBRfKETavnlR4ynwPzaoZSkPOmEY42agu0cKxVc6o
	AQyXWSDW2Qjj3Q1pzs+8DqNmmOkRhYXks377/urhtv71EohUx2AY6yRHHaDeSbHc
	DFYKGAhfYvOQodSLcJbOBJGT3FYPwIwFWRdJioNX8DDhF+i+uInrVjzxZ81GhFgf
	7m7XhRrQM8qNPqocZtN2v2IpZHmb21DW/cf0WFtA60Zghn2mrnuKoc6yicuD6xHm
	xsZwM3IHhtDgPQWvlKFo5kUq0TMuCDjhM8J0aDCqic5dnapZllyugenc2aBNncql
	94JdUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892q9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 19:30:10 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d8f1605f88so31487137.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 11:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758209; x=1797363009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=Imgk2Nx6Xrz4GHfG6BJEvJtR1oDMyWktzcEXTfCxG8JvZ+xY1O98XAhkccOdMUeGOF
         Qx+60EAvKPtByQw1Bf22dfmOWKCI//7t0GajfMuuSUp4N4JPgvMZ2TK45dEtkhuQwPKA
         a0ZCcZb4CsrX29Je27EGIJQFNpuOONTkxr3Ra9sgGs+JcZdNDW7Q+UzCi0rdZ/I8biPL
         TJxgw0bhxZ8xYx9Gmp9Q4Hr+73WYKQW8/6vah0alK2DXIkeXgy2+jouQ98bOnTLSxn3g
         NbJOalvKDujXhFI90DA8ck/m0ojYg6KGkHrLYLtR+RYJyFnhbhZi+32XCmRH0DSAocT/
         pSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758209; x=1797363009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=SY7KNRPV0ugAFpdv4yV9FNeeCrCWcbnIU6Vb4btOFrFFcpB/D736zJzwoQQR98xAPS
         DEPWkM2llUMDr1nW4Z81l1toKv/Ay0y3XbkgV8C/pSWSi1fblK0bIH4N2vfFejR8DrXx
         z8B8mPRjnfH7Jz5dZLHbN3P6NiV9pkjv3zfRwAjGd94epst5gltKio/2Tz9Oqg5DptK2
         mXtjC/PpsBeXBRNDeYsbOy1mOEHbhcXtmL8xx1YqWNZN5SxdyktcvzH+/2Z0CdMniFGU
         3bEnn1rteJ3hdxNs1gzsXf4ko/AxIis9PL7R1vPNvH7X1kL+y148MjsHcd4sVA/tDx7n
         Gh6g==
X-Forwarded-Encrypted: i=1; AL+hErG3yoTaKCLDU8Dd8b/cfXBgfGT8rvSTxZuPleevg0bS0YEOgojO37/JflrehdDQn4Dn+p0dQqdREZfEY8NfmpEofmIM@vger.kernel.org
X-Gm-Message-State: AB4q+uFLIKpRcw6LwgzXUeexS6iW7f37kkQzIr7ivaVS+c/bYNGA7cie
	qzJO3PrtvqGYki8SX0EpYDUunNWd0xyJyQWG+k5aXkzMzbAnVgwC1z2ZZtrONDrKaeS+qsM6E+S
	R/c+qLElFBhLXlPabYbiVoRAvU7hAz2G9xdAS2+urxYQkX3XyZw6KPi0UkcTIGug64wBedHWsRh
	wK
X-Gm-Gg: AZFdTZcJyHMjSn3+JhuuKNMcxjNcqwO/DjTKtitMdJaQVWyNLFXCoU2Ae4k6I5jV7PL
	KnDOR54Pf02zzzIi6PxK3APBeBsX6sseLzcgSRpttNhrEWgG4b1eJRQNemNAVL5p/Jq2qfenTvo
	4Pt4diLq1p9pe4ZBLC4P7Tagm5TaVOEwK71WISvWQGosNPO2MBVkhd28SuruNceMyimZcqTrD4J
	LL1spJ4eJPJriDl6EaA6yCU98ELsoeEu9anh7eXPyw8HoQqiGPRvHwmoadNVeTVPGmoJ73tIrg0
	3q/qZC6gsZzFUQnU4cJTNvA/1LdwLzku7gq+CmApb83HcNwzq9EJrdgQHWXgwceV4zHfY94WNjp
	ShJDIGrGH6RmzD8Wst9ghjUtb8qLS7ZUZ6zQh0+f7oiLgaFnqSewADgPV
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr144057137.29.1796758209195;
        Tue, 08 Dec 2026 11:30:09 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr143964137.29.1796758208106;
        Tue, 08 Dec 2026 11:30:08 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:50 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe the Embedded Controller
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
Message-Id: <20261208-t14s-gen7-ec-v3-4-1cd317a26c74@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=vPJYo6J+bT4TpxLqA3/Es0jINXmft0N8ccso7tuTlUQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFq0Mm8wLj2Z1PgBgLmpCigouFWXLlQLmdBjv
 oYsRlyKW6KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhatAAKCRAbX0TJAJUV
 Vqr/D/0QDfAyug2lhr5Ym2SjOYpuFuWTow7i0LmSH0Rr+xG7mT4aj/fvS3nboaWsY8nQERNXVRO
 uIpJZeH0G3xb35pOrxCT2WQ/PXqkmsiIZgvaClyzNodOmHdf4iihlCccJ8NGKJBYs/a3YrWrTeW
 dU2RJseCzK2dz5qnHmsGJUWrrkzsqAP8NrObQeITAY30SEkXthJ4lmTTiJVcfuWNKGzBQcoSAWj
 01EfFqRGkHSrGAxDL+mZ4liWIBxjvS7jKIkP8fRqYTlbdoUu/l3Qp1kVXJajBihTCPhTFtBPduF
 2gPMpsZoZbZiy/o/fYTJffjEnnlhjvbhSBISY+ElwIgvl/F0jlixZRTtyu4b5hNTI8Ruv1CL73+
 yaHjKxjXKfnIljlyohlqIeHq4V7gUxWtyXl0eGi7P19Olu04E9zlTMGftJ2vX2Qd7TaI4o35r/s
 PHVINtHJ8hylmogpQEmTPJ+Sr369eW/StqzRGDTvsmQtVB/0JYOEufXWvuoSNiUOXNEZdXJRWuQ
 jaEFXb/8cGpqKRZijo1Ebk+oAsKCEvhxs9e4OPvlyxydWPDkU0xilAMAjRi3m6KLylmRN1Yn2S6
 /Lz/hLpaPg9qXEftkFYkEpYaXzFosjdVhiADQb+28KfnqiQG1CSTC08NRJlaLyWbu1k8h9yRGZF
 0MKUgWn6OC/uUgw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: qI1fJ2t6pU13AWtJo-AJIoqQJXX4MeBa
X-Proofpoint-ORIG-GUID: qI1fJ2t6pU13AWtJo-AJIoqQJXX4MeBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX7Kg9Wt7WduKR
 8Lw0b5SLfdpnDSiUVS0cK0MX6WvefTPH5gKe7bjWQf6JcMFiMFUy7ma5b1IjX4EbrDR+BEvrstn
 SGH9actLnegZQbvouIkiV3Eqy6VYmTZ9uYAN0YvRlWKzO66MCgnN6MTJGIC+qp7q1pu27HG4Q7w
 JnR/f3SUpHiYGrlFgFhNoFftijfnXdEUXIH4n+lFHjqZyW2jBxH6WHtX5JWVwjqNB0CgGdT7/iT
 /qiBhxuCCSlVOnHwIcvPsfvOyQj4ILpEPwCriC9rUnWJoJLPFDBOP2HjkxoTJLhZ7HI4tvrHq49
 99pFkGVYHN2RLicFDBTTX3Z+ASOAfsbAK1+MSOkGbUGwvlzUO6jtF0mXtfOankKIkMf4mFtACrs
 oxsFNRfkM6jtuwjDiMCKMnj3ygPORM2RDG1xUdKZ8b7WNkVaTekJoe7PcXsGlv0BCvDAAjnipg1
 O/rXb5yseNasuutIf1Q==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b185ac2 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-ko0rdnKxUD0urDMsK4A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX5r1HAQk4p/at
 +lC0Rmv2GiuEb2DPT3U45SBG/uswg3p15jZbGaZ8pQ+yplvdvT7jtEib3NoYCsG9H8bEgb2d75P
 56Bb0F8XfUjcRfYgIdpla5utKdPguHI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

The ThinkPad T14s Gen 7 has its embedded controller at 0x28 on QUP
i2c9 (ACPI \_SB.IC10). It uses a different command protocol than the
Gen 6 one, so describe it with the Gen 7 compatible. Its interrupt is
GPIO 66, as on the Gen 6, but the firmware describes it as edge
triggered, active low. Using a level trigger makes the handler fire
continuously while the EC holds the line low, with no event pending.

This provides the EC hotkeys, LEDs and keyboard backlight.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index c4b4eddf5e4e..a5ebb0f3a5bc 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,24 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c9 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	embedded-controller@28 {
+		compatible = "lenovo,thinkpad-t14s-gen7-ec";
+		reg = <0x28>;
+
+		interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&ec_int_n_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -886,6 +904,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	ec_int_n_default: ec-int-n-state {
+		pins = "gpio66";
+		function = "gpio";
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";

-- 
2.54.0

