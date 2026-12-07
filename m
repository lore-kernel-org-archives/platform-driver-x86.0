Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622255;
	b=lH6xDXjmoNjiyu5ldMO+ejBsDGbEVjjjrKSi/CUcOGrk0Cd4oIHF2KS9J5v3dgRGwKNk
	 /Ray0icXugOF03kgFvTCShQQ2eeibWdwT22lXrK2pQ2hbTAyOpp4yZ6dRv0MDNRz5NWyY
	 PYfYKy0sIQTn0LcDM8f+T1bGev+Pio4ayzApIX99pLkn5yhoOpdM/ua+I0RfpPDaIQI23
	 J2TTd7yAo5VLC6OHdLu8uFef4dPQAWch8cdyeCKv1uqGwhRZqjDf7zvTHYyVxXhdklqb0
	 K0U11tDwK+ifGeYA3WKrFe6o7nzDdiikzbikPXH6mXBiAyD8EtsVQl1TOqPwscC7x1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622255;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0LDOpS2CwHVq7+lOXg0w3wQW93XczEi+Sv1kvNmXE5Y=;
	b=hEFcD4izp1yyZJpKYf/4ohfWf4OPb1en5ItvjDSakfEegDCxmrClD1vlyzLxD7/sUX/i
	 19b9NSueBv5OxJ2UpoYNP7NKkJMzHi7ilG5VMEbqEKdLrbUskhFv2G7wStm5ZDqg8jtVX
	 HHjZPNzlFgHPEPuPKXyU5T+ezR7bm82EwgEzOkG2o8zw7mjE9i68Y7IMl8D00x6DHjO9Q
	 Nmb3ECbi47XMgSzmyf7trPFSszOMaFuD4V3maawZSOPj+xdcsAD34RB32SxiITO8GxvOH
	 jUZXxKBYdeW+U6SKzgvT9oMNf8C2d8X7kRNFGcym5BHLostqRIYIXGj2H+y/mmsfbRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b="MGaDU/+h";
	arc=none smtp.remote-ip=91.218.175.78
Received: from mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D57606A33D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 05:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D57606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MGaDU/+h
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FfZxa+9XNmEQQpZTS2N0yLaN6mEXEE64t3WGFFM3u9c=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796622252; v=1; x=1797227052;
 b=MGaDU/+hrAzwWaFVb/2R67tSBJd68XJXboyPvt/ImwXjp0VQWh15WxrNbE2Og5/2nE4QsZ3K
 vb5/SjXmMvj6x1k2vDYYk4FGWGu9FsZc5psnjBb1kKIjM8bBxoFinqppSEsfiNskQVzkyAzZuy5
 ml9oMBf9yHI5zppSBAqkUQkuRwMW5FNMRIM33H0HG+22wcs75TysRDOxDoCHYY3l1D1j8qKaZ95
 WEz/9FZapz8ygcsPcsYOvTLzqDVkuYPf6g9a9h9WnFUuNs3ZaocaLmypJIuDq8o+zdZHfUKD+5G
 e3CQb1MG9E9/ucQmvsqR0vb+VOq2Hp8+pl+9iZ10NfeQA==
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a2652ec0cbf2acd5;
	Mon, 07 Dec 2026 05:44:12 +0000
X-Mizu-Trace-ID: a2652ec0cbf2acd5
X-Migadu-Flow: FLOW_OUT
Message-ID: <3b52c9ed-422d-44e1-a064-3d0946474fcb@packett.cool>
Date: Mon, 7 Dec 2026 02:44:03 -0300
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
Subject: Re: [PATCH v9 2/3] platform: arm64: dell-xps-ec: new driver
To: Aleksandrs Vinarskis <alex@vinarskis.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 platform-driver-x86@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Tobias Heider <tobias.heider@canonical.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Stephan Gerhold <stephan.gerhold@linaro.org>, linux-hardening@vger.kernel.org
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
 <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/7/26 12:07 AM, Aleksandrs Vinarskis wrote:
> Introduce EC driver for Dell XPS 13 9345 (codename 'tributo') which may
> partially of fully compatible with Snapdragon-based Dell Latitude,
> Inspiron ('thena'). Primary function of this driver is unblock EC's
> thermal management, specifically to provide it with necessary
> information to control device fans, peripherals power.
>
> [..]
> - Given similarities between 'tributo' and 'thena' platforms, including
>    EC i2c address, driver can be potentially extended to support both.
> [..]

It **works as-is** on thena and doesn't seem to require any extension, 
I've told you that already!

It would be nice if you renamed it to something more generic like 
dell-snapdragon-ec.


~val

