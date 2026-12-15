Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343772;
	b=VSNelcJnf3QkNOtiHQelN2Kni3VM3kAjBLAV7YhJz4jmv+5Lvl9oFnxrAQHiyOFumHSb
	 TJ39Ghzgv5UgqXZDV+PPhsmHCY4iqYlf9VJlIbb/qeWIfi/YB5FBOd4YHG1t1drFVL1Ng
	 w6mCQfZh7+55BNy4tOKGPQCfd/2A0shBNl3vtHVR4VihmRbRgvgj1OdjqHu8ELbBXRcib
	 mlHr76r1dC2lNpHRqMWoeoo8PQ16xxiXcQUe3xdK6b2KISb6CgNm0Y/yfH0vG/qYQeGPW
	 LV4bR/RqQ2QFqAopKW/n3PsLGjXKex7Qrjd2T/1i4szNCZsNLtFbOhYRU9o8U6J2Jhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343772;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=01z6bxXem41xit7Vb42fcpKByOS9Ra5TwcMtNVOJ5Pk=;
	b=FALcpmdIAXO0pCYnOoj6SYo5jiniJCt8HQ086luVC2jxOhaZiktuV+TWDQ8eVNDxgueW
	 hIIqkvGPDCzhPFCcnDY++VKti4gbJnizhWXpiJlw9ShMS90S30LL+KxoHKbahu8lk92zA
	 kHccxnIdWjZvdj8P4MuDU6WJldOrdS0ppvczVGs9qJmTqKnfXiYlQTQyaPqoFcChiF4RZ
	 NvbrcUrN7seVZVLrY8YMosiL5w0pqmSbtTuglZdAT8Yjw3Ph2MyFJImKOnYmTSBflY3/p
	 ADFlvu0u4yNYESN6x+sQE9ZdkLbQOqk+wsUKibUGvblil/Pdr2h3LgP2RWZQfVMJEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXDMd68Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B05606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 14:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXDMd68Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB961F00936;
	Tue, 15 Dec 2026 14:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343771;
	bh=01z6bxXem41xit7Vb42fcpKByOS9Ra5TwcMtNVOJ5Pk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JXDMd68Z2LSmtr6ywUy1MR4ReUbdC26WDNSRx6QmgsxsA+4w5q1im3XlNdgir1U4b
	 TtyeHkXCbZqS2QAf97BX9VGh41njpz0nIwWncKC7UkbzgsYNxwLsOqz9eYgR0xLEJn
	 JBdHR4UVFnkFybMv/Mgo53zgx3LFyWbytOm5e3nOxGQzSYO8d9giEf4uYfGn9W5zcw
	 EFnL1AtN2SGui3EmTsF/D5OshxbmOydBQ+01kM5sMApvuC73DkHGQEweM8WtWpBn57
	 Q3Etq2ExVUsjybAGRx/1lmbL/ZtniSVsyO64KpiNPesGlZ1H8zf5ioZJRt0gVOKb47
	 gLk3m6G8R4xAw==
Message-ID: <4ae504fa-5e37-4a21-99f2-f58591791a72@kernel.org>
Date: Tue, 15 Dec 2026 08:09:30 -0600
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
Subject: Re: [PATCH v3 1/5] Documentation/ABI:
 sysfs-class-firmware-attributes: Allow write-only current_value
Content-Language: en-US
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de
Cc: platform-driver-x86@vger.kernel.org, mpearson-lenovo@squebb.ca,
 prasanth.ksr@dell.com, Dell.Client.Kernel@dell.com
References: <20261214173144.1762957-1-Shyam-sundar.S-k@amd.com>
 <20261214173144.1762957-2-Shyam-sundar.S-k@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261214173144.1762957-2-Shyam-sundar.S-k@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/14/26 11:31, Shyam Sundar S K wrote:
> Some firmware stores a new value for a setting but does not report the
> active value back. For such attributes, current_value cannot be read.
> 
> Document that current_value can be write-only in this case. The AMD
> Overclocking (AOD) WMI driver added later in this series needs this for
> the PPT, TDC and EDC limits.
> 
> Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> ---
>   Documentation/ABI/testing/sysfs-class-firmware-attributes | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-class-firmware-attributes b/Documentation/ABI/testing/sysfs-class-firmware-attributes
> index 40e35fe97a7d..eb7838f26bd6 100644
> --- a/Documentation/ABI/testing/sysfs-class-firmware-attributes
> +++ b/Documentation/ABI/testing/sysfs-class-firmware-attributes
> @@ -36,6 +36,9 @@ Description:
>   				This file can also be written to in order to update the value of a
>   				<attr>
>   
> +				If the firmware does not report the active value of an <attr>,
> +				this file can be write-only.
> +
>   				This attribute is mandatory.
>   
>   		default_value:

As I have done work on a userspace implementation (fwupd) I did audit 
the codepaths to see what would happen with this.

Basically the tools currently wouldn't expose the attributes.  So I 
don't see a regression per say.  But I've modified the userspace to be 
ready for this change.

https://github.com/fwupd/fwupd/pull/11605

So no more concerns by my side for this change.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
