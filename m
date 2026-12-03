Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309396;
	b=arhHzR25bAVaakAct5dEhUJPiiwrq69TrJl6Jd3XDsV+Uwdg/DVSCuEcf8Fr2VF7Nws4
	 Snx/AKie0KwjaRIGMkN5diQ9OxtksEKbzUrYsMMMk/E+3pczY3teoHWctC62Gkdmxf39S
	 PXwL/oigvlkkzjtYrvI4qAs8xnv0FIxVDlNOG3gjMr8mRK0E48laOPOU9cEt3e5n53zFo
	 l9Q99iauUcpSdqvpvGqqQIYpVvetMuUKKX6g3cjvv9ay4XAInYQqP1+qJdKgbN78yUTP4
	 vXTnw41RLOFAnvJLz1nkuKW7ipPISEfLTmvYKVFKnxblHf0XwzSqlJWbvcaE61ZSQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309396;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=sbLTETcohfPyumiy9v/s5HZpvBRjWv6Na2it0oJ/e/I=;
	b=x3chzH2Pr1FkHzFvFhnaO/zgfOYzGY5j1+hdfdEe8ESKrmVU9a0ztg1WFQ124J56l4tl
	 uMo4IUAyRNmtSbZf4Druo6NEUngatb8PD0FWTZqbgu+A/Sqv6MEindVRjXFcLtRv6KJdU
	 Cm94JVPCXswHX799NOiyCX3Qae39tuVDRXYqfvPbUN8ie6w5kBJsk5/Q1N7rN7rdF24BT
	 WRppj6e3eB91dwKzi6Gz8ic5+RM0EF7LEsTj3oT9g+DKhBIR3myvhttCcUGf3zrprz8cy
	 Kg7SUJWhM79ukeKJ7JGWwN3r0jioJxQ/hbdQn5wMor3sbXtS5X7LHacNBURsKU04mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YYORj6D4;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C07606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C07606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YYORj6D4
DKIM2-Signature:  i=1; m=1; t=1796309393;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:QbIUSaIEn7RH8/+Khn7n0e2rJa+d
   P/8qtzhBTeTlYmdeyLUSl8oM4m7xvG9bq7ulygoCkzaW9HpU/6LLqj7lMVet2l3iQXhj1N13lYn
   it0t4WY0H/jMucaUUJofdWBWrqVGYIhsfS9AaIx74BWV7zCCoq3+IivRAUuBHOWbD6GJLk7hs0L
   lIZprOstn00htKll8yQtOZe5bg/g5cTKqCyUvOcrltGSQ5iYmKvinaxv0d5gjF0YyTbd3lYXuVB
   sKhUnp+GlTxgF6dX6GOZqek8ON8r4MP6VePNS8cG3/mVyrONNAiYuI2SR/bXP7Y01znnQ9xvws9
   V5/bsmLSVfXCcQ==;
Message-Instance:  m=1;
 h=sha256:
   mVCUvvPAQV4IuMw8a1E/korcpygNWxRTepGWOzdpbIQ=:
   sbLTETcohfPyumiy9v/s5HZpvBRjWv6Na2it0oJ/e/I=,
  sha512:
   uTDUNxoKY5S6CCC0qVM9pPf3XsyxA1JM2NtxmIPhGhZKOUUVbYuoU6A5gUcS1vMkjjz+CvNgPD5GPRG4Yc7bcg==:
   i36nt6vReX1QUUQl2me3vIdsrPv+hkLE4M9kORVw/8NeWn5uwhgshyaqMRL8gjOdjzufZ4HxCnCwkVGUlJvWXQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796309393; x=1796914193; i=w_armin@gmx.de;
	bh=sbLTETcohfPyumiy9v/s5HZpvBRjWv6Na2it0oJ/e/I=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YYORj6D4MOHCP9RzDrKwMvtMKOPdRPaU8hF6MadGgT6KsWIf9bzhxWnWZ1rqUSPg
	 7Xa0tYX4nD/JT3fMhfZx8XcMaY/pdsKBG1x00/gk7W7wAg6MhEojjpYAgriYKYBbi
	 5Z58QWUS+7oPSM9bM0h7W1BfM9bI1mdS9/flTfaj7C8dZi//gJceRmz2lRGs5hlGc
	 KQ/WtjMkGjN8Zh8VyebtBNRNGIlF5C3oDDQ0stOEjSnRr9VPXf1ORnN4gHRzMZ+Dr
	 j9T9eGI/YGuUBXOTHLFxXB2KBJjL8uMfmwc11JqeoaL1Y8o5QbpnECXB45KC3rb+b
	 yWqJpw9ItnaETU0vPg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N0X8o-1yMZz30Dq8-016RFW; Thu, 03
 Dec 2026 15:49:53 +0100
Message-ID: <f75792c1-55c9-433a-877e-267d9ac7076a@gmx.de>
Date: Thu, 3 Dec 2026 15:49:52 +0100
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
Subject: Re: [BUG] platform/x86: lg-laptop: Windows key not working since
 native ACPI events
To: =?UTF-8?Q?Adrien_Verg=C3=A9?= <adrienverge@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
References: <CANsc=4Uec03px3_Q+4YQDwL9H5FugS_QyEGPKAOy0Nq5tTOmPg@mail.gmail.com>
 <d6ef8523-6e72-4fba-bf99-3cc24ff41af7@gmx.de>
 <CANsc=4XWjHcDTiK907_Pu=JKBgcLi0R7OPkMhqSddpE9gYFRwQ@mail.gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <CANsc=4XWjHcDTiK907_Pu=JKBgcLi0R7OPkMhqSddpE9gYFRwQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DrV+mu7I13P5YUYPqxpO4pq5HADuIBhnJb7m+MaixxpFGVMHCac
 U6mjw+CLFOBmHrCyB1+MYIuJq7UU0M2aS6KW9zgyUFBOHESo54h9sS3PQxPoB+nsVJPA2Cl
 wUlbskizvOeizdyyiPCBnywjTpLvZLGRt62ToeQLbD/YS73Cyehll49zD3gJYTKYRkmvV/i
 YQgQ8ebRpDJPlVvRHiwsw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:e2NSVs0qOcM=;ftpPk/FcFqsm7EGoNCzXbl48zPi
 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

Am 17.11.26 um 07:57 schrieb Adrien Verg=C3=A9:
> Hello Armin,
>=20
>> take a look at https://lore.kernel.org/platform-driver-x86/202611031807=
50.228116-1-W_Armin@gmx.de
>=20
> Thanks! I found it shortly after posting my initial message. I applied t=
he patch
> on top of kernel 7.3.3 and I confirm it fixes the bug introduced by comm=
it
> ad873d634095 ("platform/x86: lg-laptop: Add support for native ACPI even=
ts").
>=20
> Thanks again. I hope it can be merged upstream and backported to 7.3.
>=20
> Adrien Verg=C3=A9
>=20

Good news: the patch has been accepted upstream and will land with=20
kernel 7.5, but i believe that stable will pickup the patches as soon
as the merge window for 7.5 opens.

Thanks,
Armin Wolf
