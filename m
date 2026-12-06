Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549347;
	b=DQEl8/tzA0OKFMb6KeflQUgrURFwMsbSwXmShTkXdkNFYCIHVuLibLcXJppV1l0pM7+R
	 01H8NAKxUQ4v9n4mb/jxnvNQb3/nG8GOtmMpSdoOj+HdBRLnv72rw5D8zVohMBLwvnIy7
	 b7Fhl9UqEhBoCmwb0FWQvP1LJsmVcFNPtLYdE/WkPSB7sZuNN5MogQU/ryPZfFbgvOKte
	 vo+CbP60spTrTpLV42WUjcnMtXgHcUW75RZ+e3Y03LwZjaUWhMfK19yJtWTHYuoyb0pt5
	 3lgICLkFxQheCtbA/IJf10PTX+vp818DQYDPja4EVT9WKkeilAVc56w2xF2B+468joQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
	b=jrcpMOgiCMxmxcjK3oT9wP9yo2+Lak2e3DKpqKukt+Z9A+Eqscyqrv7ubI1I7t3OcVEz
	 z+4GAdfujvdhExf9ilJJSiANdXoLD//x+XfMQcytwDzkURMkxtK7m7by+l1mzPbBM3yXb
	 iTsrPKcc1/o8Zk8Gg8Vr44Yi8MDDz73JfgP3t3Rt156Xo1XegBhTEkAoKpqttfYrNWP+u
	 qJ046OX36fhfuGC6d8PL2P17aiyzTZfxQtLv0FDzACBbs2Bb+PUDwJCUKyxpjlWyd/BH5
	 3BNs3OYm9/93dtBhhPOTIdL3msiV6gesFcLxD/iyBMelgPdw6fkjy0oX9wXZ9eFjBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286F8606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 09:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so252377f8f.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549346; x=1797154146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=wKn2352a8O0OnHq+WdSGwCBPglmAw2APqsWAGaOaFzR2Dxw7eMIV8guD/+eke6uzva
         Ku5ct2qIr1c7/VoB0+RsIcrmMHuniJFN0SkHugBn1KaSBdSHC+YDhhY29mjgezEZLO7T
         9RojTMMt2jLGD6o7PJxmbUfT2wh7vHLoGFulhJE/iVIruYn0vVaELlyyD3JsrDszwkBa
         8Wxyfpb5if4BCSCMiCfG/VW9Q7r0gl0cGyehC4IDK7a7CGEUH8+1St526Ig5ol35JJpG
         tNYdpoarINWQTDJyPmgWnW9UXxkAU+qN1JwY8Z0fG061ajU6u8NSqi1UV33UysESBknS
         wdYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549346; x=1797154146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=qb9cZi5nLEb2NW2yiZQr5NKuvoSrKNlk4BX1p2dFz8jsbL2YUtPchCVtTKLKZdiT9w
         k8LrrBsXaqvALY0yzTYw+ubAu0r0t+GVzpSnTxzjRG1Wt+d+BVl8lTCWN0TtGZG4wlX+
         ng9hyXKZR7AK6KfJuKd7FtrpDSjkSM448xESGJO/vqEhhacNIEXEOyH6uBIzIC9/0fck
         kRHXR20sij4XsFX11dIS0akb4YqPWM4wC2JHuhhUhkhWilt6q6ghVLE7RoCXXQvItKuw
         58tpnVfWUYFMCDI8NpRHD3ap4g123NPTmYmW87j+d3MIpLfrObj15epKcF6OdGZvP24+
         1sWw==
X-Forwarded-Encrypted: i=1; AL+hErEQlbXs47C1DxDm4GLazIyA2l7q17viBOkMtyv1kHX4pfioAHLJeSE1EeQTT/WmEkGXkFM/Br+Q0DTegeV/Pb3JbmD7@vger.kernel.org
X-Gm-Message-State: AB4q+uEhAvCVRGOV8SxBdnyYcClSxLEGWC7bG6mZhWNXviWhJusaLWA9
	VczL6g5JuNL+jvSVFUrNnaHwX+BFMtjXqiB3xb8Bac/2OItZpumwgo2s
X-Gm-Gg: AZFdTZdof+8+rHE4GgmGG2zI/yOnUG2Va5naka/Gp8tpPn3f02tm+qmMJUYGe+dB/A9
	SC57JAaMstfDpmDN1J2/Cwu+qzdIjEl2TUziHOLKhpwI2F8sTL9BwPdSGHgLmPseWTaCA4AiFUL
	lJUzzFkfZdEIn7RHuRCbTh0GbvRmbJZEogjUj8guwureLKagpX0IAg6BGBfMafUoIG7OrrGEQTJ
	sSWyNBcO08SycFcuon+X7BalPt8Bk2zYoHtH8d+7MP7dZ5JVKdIgwCNVWjstuEuOajwdthAoRPc
	cRS5F0DK6nIEaklG34wVygkSsjOdME4vIzSHpeLe8NaHdTbM0JbFD4WcP06Yw7toiyjGwLHwH7O
	/LPIM/jr6ANdldk3UoBgh9gr8NfBANbWLN1yH4IaVVQe2vNaSEVKdHETd6aERp3DFJi3Sk5Di9a
	96vR9l44oMTHrakgzmBVeIfc0xdcSXmhr++dql8t0AbdKBNTotCU9dRy5dA38kl4m38rT1f8ZKl
	D3wvxyL0ggEqkloOPLny4cNd4AVPA+xGvS5w9FIsIEkEsiKhxdDs9YOgnd1OfiQwogrwzuRgEM7
	k3ax9+QMRfuczDkR6jK4I/+2+/ikD1tvBDRa0av7dq3vkA==
X-Received: by 2002:a05:6000:230e:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4d42db336eemr10296817f8f.4.1796549345569;
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
Received: from Termis-ROG-FLOW-Z13 ([5.156.12.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm17925421f8f.57.2026.12.06.01.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bin Du <bin.du@amd.com>,
	Nirujogi Pratap <pratap.nirujogi@amd.com>,
	Benjamin Chan <benjamin.chan@amd.com>,
	King Li <King.Li@amd.com>,
	Caspar Adriani <caspar.adriani@proton.me>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	platform-driver-x86@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10 (OMNI13B1) board configuration
Date: Sun,  6 Dec 2026 12:28:57 +0300
Message-ID: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com> <20261103155313.114347-3-saif.elden.hatim@gmail.com> <aw84eTXIVXvRtVKy@kekkonen.localdomain>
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

Hi Sakari,

On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
> upstream doesn't use sensor drivers, which would be consumers of this
> information, at all. Is there an intention to change this?

That is AMD's decision and I don't know their plans, so I'll leave the
answer to Bin and Pratap. What I can say from the code and from this
machine:

- Upstream, nothing reads the endpoint properties: the capture driver
  does not parse the graph, and the ISP firmware sets up the sensor.
  amd_isp4 registers the nodes and creates the sensor's I2C client,
  and amdgpu looks up the "isp4" node for the capture device, so the
  nodes themselves are what patch 3 depends on.
- The clock, lane and link-frequency values only matter if a host
  sensor driver binds. That is how my out-of-tree setup starts the
  OV13B10, since the linux-firmware ISP image does not support it.
- Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
  will still describe sensors in the amdgpu and amd_isp4 tables. If
  that driver stays firmware-only, patch 1 can be dropped, and whether
  the endpoint values in patch 2 are still wanted is up to you and AMD.
  I am happy to respin either way.

Bin, Pratap: could you say which model the sensor-agnostic driver will
use for sensors like this one?

[1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/

Regards,
Seifelden
