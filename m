Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.76.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927757;
	b=hBBMELSrQBcgvzPq+g+Eu051UQoUnoMmLZ3mLloIwrI+8BFTksFx5L9yZo6BzPkC517W
	 jLEWynHgokku/+DuTJWZo7AAzTnMvBIhdWIF5tWOp8DkIWL9aoberS+Ov4OvvrXQTbJEK
	 2ohOd34jeB5GvN2cLgo95vQV30bDfgyTmLA+8s0n2sRhPOr26Ss2FjxDzT7yRk0NV8tdJ
	 Xp30HXaGmlLWISReU9r1llYLTYO6yN5o3j1M0XbiZGDzjMsdIUhwZvsmhPUJgUXQbeMUI
	 0HLsi/Ze0Vb0eLk384W5h4c7Jj/GuPQ0FDPEk9cRBWi3YE+yTaXr5WGLBYvsHd4odWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927757;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-JNJ;
	bh=I9hPc+IVqLokzKXSrXHUsyX0w099iZZK/e0HY+bm0+Y=;
	b=q2MOECh5nnsLUCrBTtj9w7tXOHpXjePsK5QCDS0sUK84WG2+gTUNBqTOOlBIZ6Zk1urM
	 Eh8Jpw8qye+NlRE/LJqelhxGnOZtRwnJDVzjS8CH7a5y6cOLkwjikP2oyug2tFpTO0pKJ
	 XMxHG6tH3eiyF598ZdGKs7OV6QUAE7MalM/K7zqYfUX40w60dW/jWXtLH3UpysAXkXCPL
	 frRFRhh/FAi7uAXxV6lS7zz5aBglVoMGaJ/GKWhXXBptjJchRTlwK9mD+B3onsLEaQPgu
	 n5YATIdF8wlV4nu/DOJuaquw0o2F+uhEkyFL+Y0tN9C2g4wleQrqE2kneWpUqdvZeZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asifazam.com;
	spf=pass smtp.mailfrom=asifazam.com;
	arc=none smtp.remote-ip=57.103.76.191
Received: from outbound.st.icloud.com (st-2006b-snip4-11.eps.apple.com [57.103.76.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD234606A323
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD234606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asifazam.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asifazam.com
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPS id E09B718000BD;
	Sun, 29 Nov 2026 04:49:09 +0000 (UTC)
X-ICL-RepId: 01a225a2-b4ea-7f34-a5d5-03912075b9e7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=asifazam.com; s=sig1; t=1795927750; x=1827463750; bh=I9hPc+IVqLokzKXSrXHUsyX0w099iZZK/e0HY+bm0+Y=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=cTkudg64ICYdPJ3COIVEhwFlW/NPjWw2qO2/PXOAPZS9tNt1GpeXyZmSg/B+RmqBbkzHzuWCBDbWdbHTP5b9z0eFbKhu8aIBZ4PIWMBgP1wENGSEF4otQyjCarTidTdQ8Y2+TP4StFS9yV6rcjid7yUeIBuQkWZT9TM8VT5F6v2hr/Gvo5kmwc9jiM2UqNFSxe5NkZ9uylWORYiOSVa3x1K8JJZ2dgxhQL3xqLXS3OhXDM0e3TM5eyg7Wqmc1+if5WUL9sdtlFud4wCipbK5Md0fe41+YLyoeqGQ5FJBdZXV9IFEC/c4wSK05QKtSAz1/1Wxy978SVW5q5UfFw27Xg==
mail-alias-created-date: 1654866487945
Received: from [192.168.1.227] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-1 (Postfix) with ESMTPSA id 2A9CF18000AD;
	Sun, 29 Nov 2026 04:49:09 +0000 (UTC)
Message-ID: <06319350-6412-4e79-8145-d4cf9c38ec4d@asifazam.com>
Date: Sun, 29 Nov 2026 04:49:07 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [BUG] int3472-tps68470: no board-data for MSI Prestige 13 AI+ Evo
 A2VMG (MS-13Q3), OV5675 camera never powered
Content-Language: en-GB
To: platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org
Cc: antti.laakso@linux.intel.com
From: Asif Azam <email@asifazam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxOSBTYWx0ZWRfX8VsRzECHOdAD
 2vQEAaV/huwWJ/QhEOnOqxb/e5kbAjsXT0O98M4W0TscuhHtCBVFBJh58vXdyW4Xeq7pm0XO3eS
 ZisFsAzyUHMLcsvNJL1IUCydc6L7ow6H1piUn5+5hG6t0Nknrj0ZGKmKcB0NGRs93/Qn2/79/8J
 YkkBHmGZNjplmV7UKXCJWl2j7HUr+JEdFhbq/JqovhOU/fbMrnU12Y4iaz1hTddNylAyf74TmOX
 Jroihm/zEprqinG0NHJA5CTQ0RI8y8mZMv82s4KWLFoCENrKklUmE/pmKMdT7v3HCOnLB02KRpI
 4jTzK7stwLtBlSXeSMsj1HoztTsCkk5WZicnTmAC4G+Fw8ydR3JTN6VUO2qWRU=
X-Authority-Info-Out: v=2.4 cv=HJNWhYtv c=1 sm=1 tr=0 ts=6b0baec6
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=6evCNmm64C19iywaAURd:22
 a=bYZPdibWDfx2OvBp6qwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: L_d-BN4RG_ejuniUAQmR3hyHsYw5vbvh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxOSBTYWx0ZWRfX2nQKOoQ9fDCr
 Zi92e5uK+hwhs3+w5tB2PiGxc/ysQMoG/YHzIXT0tlgYDQCojQU+dpC+voLQ6uB4Qju9o0HK8Hr
 HN1UqW3pH4w05HKa+KfliO45vo2fjiw=
X-Proofpoint-GUID: L_d-BN4RG_ejuniUAQmR3hyHsYw5vbvh
X-JNJ: AAAAAAABk+DDzl7sPGwOHKB1bmdpMAlnON1VeYz+Zp8+ITDrlU1hrNvPlkPgBcnerBLPYc
 8mUi5Qbu7BNjDuGuI0XNIYND3S0r+GH08AtLUnF8A24d843yIZ669y7t/+S3wEqMe5d3Yg
 9+zwmdonCqzs9DMmy7t8YfPTZW+q8kvifJkv9zk6vZ71MShlYUV24f4Kct53KOGHehWFqw
 Q1Hgpeg6KkkBopLCRjl7B8RvqKT9UDeyUYYQFYhrI1Ow33jlR4y6TB/KeywqKd4SJ8ybKn
 Ww3waDS34t8lYusbKMOjW99TtucwoupfVxXbEdY+TL6EurVAPKjyfsvV1S4itGo6TML7Vw
 vZk8tDu+db6HINr9xBTkbi0fKVIAkXuPPdlJnLk0J4+1oq6MYhLBurqbozA/YDZYedlKz0
 CiPsy8MRGih9eOkGFZGn3mXRuaDJdnR17vH3kY35xNx0Jbv7X3r2Q/hwyzDiYLtIiVeig8
 LP2wvjmbHWIUXX/cA177yUvCfyHSiDtcPI4aPKf+jzpHNDkq7Ps1H9O6oNe5hoWTp1kFbj
 jf/TXT6Rj7VKce7QXUZ6KrcdxMDZew3Y0iTzjaBAk8mmoI1znH8Mkso4E/vZ0HiIDhuo9T
 7MxaC3oYjJqZEnfgnI3We1izShgVQCw8C9wRYhK99oDFfFp9Nvor67fB0gpbDxEzq4pbeu
 0Q0ImAXmdg1r7VqGQCVPeveT8sAaQZLU8FopDdgT9x8MEoizMyLRhOqvIozJUiXm2AV0AM
 H5KKh/d7Duwv+EhKelLg71a+y9rqQvxiH9ujER92AVAMxUzUXCbR3jWAYXQ7Lbq0FhT53o
 UPWUmMV5VaowMcPeQjFTE6VJ52N08EOE/Y4Ofdhyvth8OetTn1ZP8fyKzMr4VKrwsHMjBF
 UNHHduT6vMwtM9gdEBtpnidoS+78H/LrmznaTaHReDi5ADY6LsI50JQVLxP2Pbsj3wafUG
 A78p0Cmjye0KbR5iGp0YbIadPHlOQx/pWapddd9KLDQGwMp0zydo7MfDO5DqdkEvfoo6/O
 tcp48N8THBbwIcVYbTnagJptOOjyfloriC1SCuzyD8zmxKqJSHPpNX9BQx8aaDzpqsu6Kx
 1AY24lTXfK/5WOKCcg674hc1ISvIndoCutZPx+QWH9i/6qXdYRJrugGxSj696cW8Cxa1Y3
 PkvLjNJ5JrApuNym3o+85r1EaLovoo/GsUumB0dCK84HYWHHmN4aa49MpHXYVZSWlPYUSd
 3A2OOM0msg+Z3aHIVWG1nEbSzLrOMV3KUegOJ/w=

Hello,

The built-in camera on my MSI Prestige 13 AI+ Evo A2VMG does not work on 
Linux. The TPS68470 PMIC glue driver has no board data for this model, 
so the OV5675 sensor is never powered and the IPU7 reports no sensor.

Hardware:
- System product name: Prestige 13 AI+ Evo A2VMG
- Board name: MS-13Q3
- BIOS: E13Q3IMS.112
- CPU: Intel Core Ultra 9 288V (Lunar Lake)
- Camera controller: Intel Lunar Lake IPU [8086:645d]
- Camera sensor (ACPI): OVTI5675:00 (OV5675)
- PMIC: INT3472:06 (TPS68470)
- Other camera-related ACPI devices present: HIMX1092:00, 
OVTI01AF:00-02, OVTI13B1:00, INT3472:00-0b

Software:
- Ubuntu 26.04 (resolute), kernel 7.0.0-44-generic
- [UPDATE IF TESTED: also tested on kernel X.Y.Z, same/different result]
- libcamera 0.7.0

Relevant kernel log:
int3472-tps68470 i2c-INT3472:06: TPS68470 REVID: 0x21
int3472-tps68470 i2c-INT3472:06: error -ENODEV: No board-data found for 
this model
intel-ipu7 0000:00:05.0: no subdev found in graph

The ov5675 module is loaded and the IPU7 firmware authenticates fine, 
but "cam -l" lists no cameras ("No sensor found for /dev/media0").

I noticed the commit "platform: int3472: Add MSI prestige board data" 
(Antti Laakso) adds board data for the ov5675 on the MSI Prestige 14 AI 
EVO+, using dev_name i2c-INT3472:06, which looks like the same design as 
mine. There are also later commits matching MSI board names and adding 
more MSI AI Evo laptops. Could MS-13Q3 be added to the DMI match table, 
if it is not already there?

I am happy to test patches and can provide acpidump, full dmesg or 
media-ctl output if useful.

Thanks,

Asif Azam

