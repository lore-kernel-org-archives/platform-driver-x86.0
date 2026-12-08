Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758202;
	b=zPPPM2kq9juW9u2PS7aLqxHnZeXqovjPkb0Or/PzK58NfBdFIvrv9vTJHSFwZ4+AsVWz
	 eDmaBTKs6ZJcT2aZSH0dgPhY6XzwD+hIqKrPmbBLcIGEc96aXm4P271JmmEr14+iFCUGn
	 vkZnGN24hl+z4zmpLaTPz8enKqsDOLznUTSIn6rHHawGGvQq48EDTWouhJ5wIBDH6+lzA
	 LS6+cc3d2YGrgctSdObmvZMCnagYPDAp37CVRdxSWHhkK1vEDUEZ7sn6IZyg6XBhwboCz
	 h+iQ4j6ZjZhHLcet5NhhVDVu53/+jEBAbgI3aUUV3r3i0/+2U22ReOSEN6Zf8UogpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
	b=49hj72gFE6tSOnZt7+ql7dkk7PW7lH+FPTuAL7Gq3O+oYA4Tacz+/n9rtnqJtvP8nHO0
	 4O9WKe0KcKPRX0PzgAI6ayqKPVlrvO76RHgAELOaVODiwJ5W4UgDn6A5+Dp003TJ5nVz8
	 ZFMTCuj4dUEcYsd9EluaD3LnOqysCclIa1U6TYcaIuw63lItVsVqKdqMFf0G6ER5RSkpt
	 paek/CWUJm3d72CoW4FS+llqHJ7WWYw/UZvsHqKVFmv6vnLfbKw0mqi09v8DVf/cQCjAX
	 QJz+OC7LvAqBgzgx6iJXK6iT6SmZIKmjp0VD5Jld+o3K8UNLyrUmT3R2Sv+Ic1sxkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZVE/8gyF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRLgdy0r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A9C606A33F
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 19:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A9C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVE/8gyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRLgdy0r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqNI12997708
	for <platform-driver-x86@vger.kernel.org>; Tue, 8 Dec 2026 19:30:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=toIOE5JUPtYrW71Q5Q9/OG
	7sMUkSHucTq5bAZbbVejQ=; b=ZVE/8gyFffupXOfl1gpVtC1VLxQ57mZXxX4ezL
	aAEqb+py2xILJKAcodRgFZ/Vs1q4GLPp/sPdzWv9H1rQq3Un5rn9WGvW0eQo0Jzr
	A2Q5SqAx6irASFFi/PqKIOdLZolplI9/CAFV4PI23hFzo4VR9QDrcB5tHgqnhPnM
	zwXo7TlcOKOYuCMoDJhthAWMJmCRUq/SYeyxO+m3PpLFrugfpysebJ0V680mhVg5
	adJ8K4oIu67AXQwXkn5cCp9XnVV+Zk4SrHMe+VITJESLQDtPlLfLZ51pE3IoBWRQ
	isKpUmh45UCz6L7EkfN2JDpL4sCASux+DGSPM2XV0/YQtNcg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpash9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 19:30:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990c957f129so1082626241.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 11:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758200; x=1797363000; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
        b=WRLgdy0rkQquCmvamFE5Eb/ftQ8b03MD+DM+EeRQfHuN6P9Mx2wJ54oxTkGRERzNNK
         KOBEYEA1o6TAvnT6OEOMDVPcO/Cs/HWK9G1bJ8wKrvd93BLgVr0AVJoOX2QKlOtnxNiI
         zJUUNxXDqTsloEKI74qhVh9XFqKw09kFSmPHo4Pmcr9xAD9gmZ8/vnractz1lWW4S/Ho
         x+e48t/zDIKXa9bZyqcaRdAm65bnrLoeZwe78dnH/KPScHSebNtVBforoBq0IYhGvj+C
         oSBDamU++y5nJ5KoMeDloZqiVun6C+AjfUxBAjgLiYQ+pjtyymMCLi09Bmn8KtUvYXjq
         mFHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758200; x=1797363000;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
        b=MplsmZPjam81xtfndXn8NuBe3wJirApIIKpxnSD7dWjLjB3rgv2l7a/zr/m990g9jR
         HLhB+GOSPNRgpBhBFsM6y9wJBrYysYfyoQ34ph9mC6t17YG5q7R3Y0MqTZzvoTtICpYy
         VNkmAhL5Q8Vt+WUdqmMgaVxIpNwpIn5wih0lzHBKK+dp3NlndRh7uRuT/epzzCExa+dx
         CA+/2689zgXaWWLpU7b4ZpIzgXscbV3gxIo72KO8h0UKiUII4gkaS+UbpmGyMYmLe+Ob
         EAdzF0sm3gf9D6vhMqIrBasPRpHOSDZL7e7dKQm3+zHtYFwjWN11vDZ41McI62iwcv6x
         zeXQ==
X-Forwarded-Encrypted: i=1; AL+hErHuKB+SqrZkPr1qeOutNGOoXyCWuMGDMbJ7C/HebbzMlt9AomtbI+6gliNxBDl6BMRsihwg2z/0gM7+wew5KsNJRScb@vger.kernel.org
X-Gm-Message-State: AB4q+uG8/QJtDfXYjneVLs2AqoXPGuw1aFH1ddsP6+UkAMVFRrvyUE16
	vDYgt83i5VQxXRBjqKFXeS7y+B0kJ4tdwhyuHX8xximt4wMCWLpWJPKLswQKp1A4LSGVIgceiZc
	rajiopEnc7NkD9DTFmx4Gd8jMF+wzTFlJDZdK8/O0B06NapFs2cEdipVmNAQVHeCCIHr+JsPL1F
	YfCetXSWy5
X-Gm-Gg: AZFdTZd2k/zFwEpJq0KtEcmxIYCAilWMudMtYHlNppF1rKybyLwQlsVTqsQsoP1IXEW
	YyV0zk+GbqXZORFRsAWoRxa8ixU6mCcyWV2uZuzKIFQ1EdtXFZyLoVthEKji2fNn+T8/w4du759
	Qjx/JJKiPQycL+nsN3MhanvCkSUqBenfJOrdif+sIrDet+ohI/K0oq1vIyFiKiod+6+wJOrNk46
	kRGhOP+kKOMoaULKC19loXSDoUAf5aT8v7ZRxfw+ZnxW8crfwc2JfzWxNt49kG5EqjmbB0KgD2j
	ZTlsGhhJmm2ODgjfjRleE8K+VjCwsQQMly4xL8LFepJuziwCFFT3GOxpg7FhFgq9B6q7vJNFj1o
	AqW9Tb4r8k07HBWQVZV1VgCH7ehR5AbEuvA1+gT7wrEm3nEgpnSVKL+z7
X-Received: by 2002:a05:6102:4427:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7db319397bemr2715234137.45.1796758199984;
        Tue, 08 Dec 2026 11:29:59 -0800 (PST)
X-Received: by 2002:a05:6102:4427:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7db319397bemr2715210137.45.1796758199298;
        Tue, 08 Dec 2026 11:29:59 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:29:58 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 0/4] platform: arm64: lenovo-thinkpad-t14s: Add support
 for the Gen 7 EC
Date: Tue, 08 Dec 2026 21:29:46 +0200
Message-Id: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ6CMBAF4KuQri3pn0VceQ/jopQBaoRqC42Gc
 HdbjIkaN5O85M33ZuTBGfBon83IQTDe2CEGvsmQ7tTQAjZ1zIgRJiklEo9UeNzCUGDQmJXFtuR
 VrUijUXy5OmjMfeWOp1f2U3UGPSYjNTrjR+se616gqfemi286UExwI9QOaqW0EMXBep/fJnXRt
 u/zeFBaCOzDYPzHYNHgghElY4FL+cdYluUJWCEajwUBAAA=
X-Change-ID: 20261106-t14s-gen7-ec-297593bda0fc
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3325;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=K7cssjFDu0XcfDL33o/02ss+NCyDmiNZEZOmyPJdiIs=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqwZVG1z6LNYYn52Ln1+u8pIijOwHUTePV1w
 ESt4A1v+USJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasAAKCRAbX0TJAJUV
 VsRKEACn8KrwzyWG9fBeP0nDG5Vgb0egcmq0IpMjMaaz3Xh+CoVNoP3GxzQ8mJlXInu0lRWKH7L
 gWhajK5xsGxULnduBcOjUYxLIUbuOkwz4HhjJLx5rVheFWtOl/q4jKuDj/R0PTaMdsBnGSGY/8x
 kEVhnL8wJgl3Cab0j3EjlehxvVVfMXnC/wkFnIFSAQELtb35Xdrjn1rPs7kEY3mJzkEhboqXNn0
 A9Dmd+6TgtbVH1jKNupJXNkMp4jMCv2MQITewasPj7zuv3GT+Nb5E8KEbjU94gjRxS8CQ3r1Kdh
 z4KJsG29g7kv+wantWgJbjJ12nlHTv47A61GbfpfiCiRtIyNboS1mZ1dh+/DHxcDvBmaexc/bbK
 B5u7d2VnQE+6HuY5445UzWY1FN1lkzMSPYB6Td/qq4irPP+SkCxVIwCGwYkCTaeR78HDT+ekW6c
 hIAN4C1ykCA3MiPOan+sm4K8mCgJEhFwSCJ+oAzRTIfmUmACNQrQyi4qdnRLkvpW6pPydIUefrm
 TMQMJyjMEzVrVkAKJqGLcrPGZkHZkeuVmuAtTf28q6e7hVhs/ZilcfxIcf6AcQVnMPSxQRudcJy
 vFeL+z8igKuTyqT1FFFssJg+jwI5A8vtrvPdpBjRgO5763pRgezsXFg4lr09s1SusBeT66h7Hnl
 id2V9rxbt7WZ/Rw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXxsRw/B2Ndi5z
 8WbqCHoTvjT+AR2y6Oqp6N/qPy1sGsCFII/hn0N8NNHkkMyLxT/0TE5ElkiwSr6mZntWH0o31O0
 u4o9qVrEB4Oq/Jt5qP1mZfc729x+3ak=
X-Proofpoint-GUID: 71HZ6zCT2H7Grp6q2aIeB0JzzhPXJnmc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXyoTcW2Wr63Ea
 NL95qx4mgoWulYbcYvLH23xcoU6qXEsqD0SCDWrHTq3pf5SWN7JYYVCSyLlF66Jtt9nVw+o5nQy
 wHkW+B20P6dgeUetStvQV+hjxhYRDw0Lsdqhn99hmnFJtz/9e/L0Hb2FZqePxazHfq85yDvQAzK
 SkQyfUoUbbjwPvkG4Yts+MNEH7/8Td4QvpuR/sl0r9lKp9WD25GUwaI9pgKzFRGJMVR24aZtb3k
 Cg/8bFkiKC3ir/ITKx+RCkGTxAPM88E2aZjt7zp3tVpR0Ds+oNJnkQCCv8SnHUrrZqnGzWo11Ox
 fZg/6Dpy9yahyzyMYdTp2282OFPJMYveN1KxRpYsB5WN0n8Jx8XlzvM/cSlLum+ylP9stkUOrNY
 1W3Yu4HLVOvoqNy/8G8HiPZpByCX+KFL5nhqaU4emEvgY2cdRKsYAIBokuHVjC7J3D6hHha/2u+
 FBLfGn64LRCkWI1xkOg==
X-Proofpoint-ORIG-GUID: 71HZ6zCT2H7Grp6q2aIeB0JzzhPXJnmc
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b185ab9 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=hVGkNeTf3oxAOp4CrzcA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The Lenovo ThinkPad T14s Gen 7 (Snapdragon X2, Mahua) has an embedded
controller at the same I2C address as the Gen 6 one, with the same
register layout and event codes, but it speaks a different command
protocol over I2C. With the existing driver the EC never reports any
event and the LED and keyboard backlight writes have no effect.

The Gen 7 protocol is taken from the ACPI EC accessors in the Gen 7
firmware (RDEC, WREC and QEVT): reads, writes and event reads use the
0x80, 0x81 and 0x84 commands. The firmware also describes the EC
interrupt as edge triggered, active low.

Patch 1 adds a Gen 7 compatible to the binding, patch 2 adds the Gen 7
variant to the driver, patch 3 sorts the TLMM states of the T14s Gen 7
by pin number and patch 4 describes the EC on the T14s Gen 7.

Tested on a ThinkPad T14s Gen 7 (LCD): the hotkeys handled by the EC
(mic mute, F10, F12) are reported, the duplicate EC events of the
volume and mute keys are ignored, the mic mute, speaker mute and lid
logo LEDs (including the hardware blinking) and the keyboard backlight
work, and Fn+Space changes are reported through the LED class.

Prepared with help from an LLM-based assistant.

---
Changes in v3:
- Rebased on next-20261208.
- Patch 2: pick up Hans' T-b. Kept the literal message counts in
  t14s_gen7_ec_cmd_read(), as discussed with Ilpo and Hans.
- Patch 3: also sort the TLMM states added since v2 (hdmi-hpd,
  wcd-reset-n), pick up Konrad's and Hans' R-b.
- Patch 4: pick up Hans' R-b.
- Link to v2: https://patch.msgid.link/20261123-t14s-gen7-ec-v2-0-3420a6202366@oss.qualcomm.com

Changes in v2:
- Patch 1: pick up Krzysztof's R-b.
- Squashed in Hans' fixups for patch 2 (added his Co-developed-by and
  Signed-off-by):
  - Gen 7 suspend/resume: set bit 5 of register 0xcf and make the
    power and lid logo LEDs glow while suspended
  - report Fn+F12 (event 0x19) as KEY_BOOKMARKS
  - ignore the EC events of hotkeys which also come in through the
    I2C-HID keyboard
  - check the variant directly instead of the two feature bools
  - lock the I2C bus around the Gen 7 reads instead of a driver mutex
    and drop the 5 ms delay between the transfers
- Patch 2: return -EIO instead of EIO on a short read.
- Patch 2: reword the commit message to match the above.
- New patch 3 sorting the TLMM states by pin number (Konrad).
- Patch 4: place the EC pin state by pin number and pick up Konrad's
  R-b.
- Link to v1: https://patch.msgid.link/20261107-t14s-gen7-ec-v1-0-f4a8edaac447@oss.qualcomm.com

---
Abel Vesa (4):
      dt-bindings: embedded-controller: lenovo,thinkpad-t14s-ec: Add Gen 7 support
      platform: arm64: lenovo-thinkpad-t14s: Add Gen 7 EC support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Sort the TLMM states by pin number
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the Embedded Controller

 .../lenovo,thinkpad-t14s-ec.yaml                   |   4 +-
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 130 ++++++++------
 drivers/platform/arm64/lenovo-thinkpad-t14s.c      | 197 +++++++++++++++++++--
 3 files changed, 266 insertions(+), 65 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261106-t14s-gen7-ec-297593bda0fc

Best regards,
-- 

Abel

