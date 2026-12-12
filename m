Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080280;
	b=tgYecE/3Szy9vXWsmmL1YO5ScpJ5e8mAIrvg/cbhtqc2Rb1jNYynKZcaY85JYME6Exc+
	 2J1d1Cw7SodsATiJVts7mRRB0LR/w+8M5v8vK5sVxV1xR53lFf8YxHKnYeLa0D0T2W5WU
	 FC/Z34jW1WsKfD3QVpg6q5cO564ATENl6Do1jWXqnroqyEHN1KVNTvVKWO74+01s5Up/I
	 h5bxXIljFdm6wnRPIs0/rNamcZaSN3Dd582kl0L/gI2ldXEssXYgzq4OQP1o6lhXD3o30
	 F+mRtUn00gZ1kBKRByivxRsy8t6RYspHMU/xxiNOxxSyNZjzFLkY0DN1lL7UOyg1WEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/73rhXFn8Dr1QDZm6r1q7TBN/2bInAoVfYR8n8KdNNQ=;
	b=vI1Vc2pr+2y4kTb16aZu6xLSuPhm0z4cTdSo4kC7v3Yzk0V0AGt/TdDtHJtlW2H9AZ1N
	 Caz8ZRBCmnvYiMksh2VyYiTcDyDejr+3+6F4U5QS5OgQVCxT0naQr66iXPIpL2/KDMGT4
	 Hfit4ij2KR0p3HGXZNLj/dAswN9e5GxZtmKD01+NXhqZpUnYAiR4s4S+5JSxZi+vdvHbv
	 6SM4/WSO3ZKk5YfxqA+x7mAIyUxXzh76SnuhjF24MIkzXXP09DwWWOZhWl3IMcD2EN+GO
	 0/2a3LLAk1zRWZGdjemhWtmZybXhwNKrw7UQ5B641LfKdGFhYei6TmMQWju9A4lKSsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUGmIXux;
	arc=none smtp.remote-ip=95.215.58.203
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A05D606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A05D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dUGmIXux
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lSArVUzanvY0fx6BGqN7n7MTOyO0nZZUdlEaCSYnTfU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797080278; v=1; x=1797685078;
 b=dUGmIXuxH08nG4JjGZN+y/OqTvS/33wsMWx4t0poXFN4dX9/j9R8d4+I+gIIf6P1vjKrF86j
 3s9yoF1NpYBVAAZUcJ0fNpzCirO+cXHTk9UFnyq0JkHazrOffahD5jlxP0BvpQBHU8RFxSr6put
 oJcsgSXCWju1oiAt1LSfs72E=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cedbce716799e93b;
	Sat, 12 Dec 2026 12:57:57 +0000
X-Mizu-Trace-ID: cedbce716799e93b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7084bbc-2804-457f-bc03-ba2bb1533aa1@linux.dev>
Date: Sat, 12 Dec 2026 13:57:57 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Cycle platform profile on Fn+F
 (0x9d)
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Anton Khirnov <anton@khirnov.net>
References: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/12/26 00:19, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA, the Fn+F fan/performance hotkey emits
> WMI event code 0x9d. Commit 3c75dc44ad11 ("platform/x86: asus-wmi: map
> more keys on ExpertBook B9") mapped 0x9d to KEY_FN_F, so pressing it
> only reports a key event without changing the platform profile.
>
> Call platform_profile_cycle() on 0x9d when the system uses
> ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO, matching how asus-wmi
> already intercepts 0x99 (KEY_PHONE) and 0xae (KEY_FN_F5; see
> commit 601eb4c8e150 ("platform/x86: asus-wmi: Modify behaviour of Fn+F5
> fan key")). Systems without Vivo thermal policy keep reporting
> KEY_FN_F.
>
> Tested on an ASUS Vivobook 15 M1502YA: Fn+F cycles platform_profile
> between quiet, balanced, and performance.
>
> The problem was diagnosed and the change drafted with the help of an AI
> coding assistant (Gemini); I reviewed and tested the result.

Hi Slava (hopefully that's your name and not lastname)

Yeah when this code was written it was written for the specific laptop
whoever wrote this had available so it's always good to see people adding
support for theirs specific model!

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
>  drivers/platform/asus/asus-wmi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..6c5cfbb28 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -69,6 +69,7 @@ module_param(fnlock_default, bool, 0444);
>  #define NOTIFY_KBD_BRTDWN		0xc5
>  #define NOTIFY_KBD_BRTTOGGLE		0xc7
>  #define NOTIFY_KBD_FBM			0x99
> +#define NOTIFY_KBD_TTP_VIVO		0x9d
>  #define NOTIFY_KBD_TTP			0xae
>  #define NOTIFY_LID_FLIP			0xfa
>  #define NOTIFY_LID_FLIP_ROG		0xbd
> @@ -4769,6 +4770,12 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
>  		return;
>  	}
>  
> +	if (code == NOTIFY_KBD_TTP_VIVO &&
> +	    asus->throttle_thermal_policy_dev == ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO) {
> +		platform_profile_cycle();
> +		return;
> +	}
> +
>  	if (code == NOTIFY_KBD_FBM || code == NOTIFY_KBD_TTP) {
>  		if (asus->fan_boost_mode_available)
>  			fan_boost_mode_switch_next(asus);
>
> ---
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> change-id: 20261212-asus-wmi-fn-f-profile-79a58cc017a0
>
> Best regards,
> --  
> Slava Birin <slavabirin1@yandex.ru>
>
>
