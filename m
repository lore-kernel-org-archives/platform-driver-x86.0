Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798752050;
	b=Bwu62x5QA1fJ56WpetNlt+XcXQ/ZWh20a1LYbS8zuBMKjLOS18LcQHO4bQeIDXj0LnJ8
	 dHzbhNeXyumkmCClfts4Olf30PQhDTscAj20fDpdPtoRRT6puaX0sd6nFOzlahal9nClN
	 /l6Fdlw7Qmom0oFpB5/5G4kHASJNP+9R0KLbUn2AI9Wh22Vo8EZFglqS2MxCJgLyXmp09
	 auPmXiZa2cMKmr5peyvtfAnMml7EPYBv8U9JP16hJzAFnG9eOxQXyUIl5af5s3KKUk7Hq
	 cwF8X5/20hbERe9yD21Co0QlKcnXxUPnIjSAGU9c6Ka/r5MpxozqeHrJGe5Qo5NVxYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A+drzNys54vXZY/yjHlhYH4l0tKwSZUKgjoPH7mlBxE=;
	b=cCKXlnCCtCh79DxaCsoTnf+y2n30EiZp58d+HMkQwNsSkwUwF60JDG5ZYSJP+MQLxC7D
	 oiUafJ3k7KwOpIS82VfCPmsSqHi7/xvX1rMtzUysEF3VdggyL9kh/3g7r309uSYGxrOQV
	 FemgbTgQxl7O57Dt0JIJYy19l4iE8jYw8okdfJYDreAhuliroGkS44jiKKGwNJLm5qHPZ
	 ja1Z/obXjgN6e9+PBrFE1iOjOQvtMmogP+M07++Pdb8+zJgZvgOa2iTsYTI+jFM36RgfV
	 cAGCFvjwl1UaytXiTylRfNhlVpYrLXiJBcARxcR+L2N2PJoXv6GlNbrJGGSmFRC0G1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umL3+Hjg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D4E606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 21:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umL3+Hjg
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso4436332a12.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 13:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798752049; cv=none;
        d=google.com; s=arc-20260327;
        b=TkoDhjStiHpFtERBUXij8NUUTLRJ1WygsbdFA6qMqJ+vHZW36D0B1iNrT4Las9NZRa
         v/dGqR/eZTx57S8Iwkg/r6QBvbJz97m4NvyhQ5gCNhdsmQGS1Rxsx5320TI/n/NK9Wsb
         F1oax4oLaB/iIC5FwWd/ZQlTQJphpffoSbYykh0Cb9fjKeeidlv+glOmOpsvG5tVDPid
         HoUsk84jv7Bp/euRfxOqpl3EmElDW1ISSOaKeFt6PMk6YnpSz1QtIi4GMd7rMqc1UCwi
         6ISvgGyGuCVbtS8raNsq+W9vrOomChJTQObgcc57EAS75vbRBLVY0U6PJJKpL6912ATe
         SWTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A+drzNys54vXZY/yjHlhYH4l0tKwSZUKgjoPH7mlBxE=;
        fh=D7xK/9V8lrHc8VX7NacW8eLTHz6rXp/PyPXuz6tRwJs=;
        b=gACZfmlGzR7nG3BkS9kmFM8KsAqU0eVCKdu1CTOqF39aDxvtvvYepNHd3B4AV/l/hp
         nSfpTaSihdH9PrcA+E2KByrd79+iWY9KlziUu5ssYap9tH97OW6wvQEqBTLM7zpIM3dH
         Rf1ZSFa1moU6V5fzNEYVstL0K3lEFhVmL3u3DTo4GlRYhr8BdzgAJdquK+VAbcU5oRLk
         JYksFDs8MGMY7g/Cj9sGq66aAFyntEenuuoIy39X8LxJyMoCBd7Bpjvwu4Aagf5YAU0p
         31uLdK9kT1CgFzoU2hsahPDel2k/NSMxzkPN64pfE6alXfI2IlsaRaGBiYinvWDKr+bh
         /OIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798752049; x=1799356849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A+drzNys54vXZY/yjHlhYH4l0tKwSZUKgjoPH7mlBxE=;
        b=umL3+HjgfthsYRgR27hq96SFUER8FWNM9lH7ZKWjkqGtO/Dp4Ztut76uLbVOS5w9wD
         LPPZG35A8Tisak9Es1yBPzewX6FQCEbt2Ti2Z8hGfapC2jLCtxOFbvyYyTYx8gIUWELa
         3avBAx+61rovVc85L+Cf8usL8s0iV3A/3ZSGBrH9YAFjqnpQlxi6fY5okgJ3mZ5vLCw2
         F4Y+HvdOkf/qMpQQPwtrpZ92HnBZZdIB7ukzxAPlJ/uxPgYKE2WcUdDJ5gFYbnlOetrW
         JRJ1mHzMSMdLV86D6D5qWMUbln0Eygh5Uj2MfqV7l5DkGZajr5Lj1wASH/PNfgbgnfkp
         IvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798752049; x=1799356849;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+drzNys54vXZY/yjHlhYH4l0tKwSZUKgjoPH7mlBxE=;
        b=KTmds0RS32LSe8Khk5RUoCWsdepb26X7pAIFz4MDBFpu1zucpnEmc9RqMsk7YPJyZd
         DlYSFvHYYVG6SuEZVCRo85GQah3FFfRUFmAEJO/2XmAsmxws41QIAa3eu3QmgVsy0XD9
         730qZz4dOdVNSGCA9BaBWB7mUrbougv9X2Fw7KxsQ6+V0mHxVL5cmjsKepivEL+425wS
         DxJhiOc8QDLvbxu8iSJO7yCivs0G1AB6O6NoN71DbWFTlOpE7mjCM9pEayuozsr0nlGG
         CF7SYcjxeWbfyj/05uN/Z3DiSlJy87foCmtJHpYVoLl0YKY3NYURw2aPtpV70GXVwGG8
         NsuA==
X-Forwarded-Encrypted: i=1; AL+hErGwXnVM67m/alQUUZXvp4DkyFu+21w4a/gCgvrdMBChG5TrsVfo28LVWgZ4AbiP1vIA9kf0iYuo+CauQSUsbT6DsbvO@vger.kernel.org
X-Gm-Message-State: AB4q+uHiaIvVj9YBU6w1Z0HV28Jj1Ows7YsN+ePdgkk7mdMBSaNoea26
	K6F+q/cSGi9PPO3iayP5mrjvlXRmEjwfV79wYyzC2v+9pCGkM7sUMpWlCUd9wnsOWpMLOQR1mi9
	BVtXZDX/75HvroFgp/K0EX2wFGm8/bWA=
X-Gm-Gg: AZFdTZd8/B02+eEb7ZcYhae1MUbpDud3UpnDN9qokPPtpnxPw7G18Ut56mehboWJk8b
	mHYFUs3iNL3a+2JukRlBN/0FzHifcTHRtgFkzWoLgCQxbZSjK4iNgQn0IhuB9EUQg6QShBwW7RG
	1njFECcFOqq8Eerb/tO+3lfUMUXkHl4hwpqs5RAg81SJYQUxoIsvN4Bq6hd2iqkPXNyHRgUxpxM
	2b8RZRCmtWkUyo+zaeT1a74/JbUOB028yBJcswJMWZNbSov6apphsqvr/BgzE49P/C8jvyDaomn
	YW55UdzG8nOaUxkbIPoNDApQHAPAKNJKYPyZiX8UeFsOxgOwb7zsPy9nJBJU4HWA9uuG5B/mSAW
	Rbfxsg5K0o6uguEqThw/ZaFV+nY1SKBEbyDwPVWTHp8zluPkeRQlgmeWJFmU=
X-Received: by 2002:a05:6a21:392:b0:42f:2d4f:1e00 with SMTP id
 adf61e73a8af0-43067aeb8f0mr20222995637.1.1798752048994; Thu, 31 Dec 2026
 13:20:48 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <83eea112546b652876fd338b3c7a45b6a7a12202.camel@rong.moe>
 <20261227202939.20557-1-punnaysharma805@gmail.com> <82c5aba7e9013aa66f2fee3bf8be34bcc68405ad.camel@rong.moe>
In-Reply-To: <82c5aba7e9013aa66f2fee3bf8be34bcc68405ad.camel@rong.moe>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 31 Dec 2026 13:20:37 -0800
X-Gm-Features: Aa3M54odytAUaKKn_2JVAFF7oljpURbkS6DUu3Oc9iziv5fVTpK-7LDvgTcO8AA
Message-ID: <CAFqHKTmUAkzpexb9mbU75y8xEuMgLS+f6uo6wXkAfoxryyXcUQ@mail.gmail.com>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
To: Rong Zhang <i@rong.moe>
Cc: Punnay Sharma <punnaysharma805@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, Jia Ston <ston.jia@outlook.com>, 
	Aditya Dash <mradityadash@gmail.com>, Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:56=E2=80=AFAM Rong Zhang <i@rong.moe> wrote:
>
> Hi Punnay,
>
> On Mon, 2026-12-28 at 01:59 +0530, Punnay Sharma wrote:
> > Hi Rong,
> >
> > On Thu, 2026-12-24 at 21:21 +0800, Rong Zhang wrote:
> > > Did you mean the read-only driver will not expose pwmX_auto_pointY_te=
mp
> > > for the time being?
> >
> > I only meant pwmX_auto_channels_temp. Also, I am skeptical about
> > read-only pwmX_auto_pointY_pwm without the temperatures. For now, I
> > prefer returning -EBUSY while the firmware runs another thermal mode,
> > as it doesn't use the stored curve then.
> >
> > I have come up with 3 choices which I think are appropriate:
> >
> > 1. Only pwmX_auto_pointY_pwm, and the temperatures later.
> > 2. Also pwmX_auto_pointY_temp, with the temperatures of one sensor.
> > 3. Also pwmX_auto_channels_temp, to choose the sensor.

i.e. https://github.com/torvalds/linux/blob/master/drivers/hwmon/abituguru.=
c#L1079-L1130
> > Based on my research, Legion Toolkit and LenovoLegionLinux both call
> > sensor 4 the CPU and sensor 5 the GPU, but they don't agree on sensor 1=
.
> > We need to know what sensor 1 is, and if the EC uses all sensors of a
> > fan or only one.
>
> For the time being (i.e., before write support lands), I am OK with
> option 2. If we take this approach, I slightly prefer to sensor 4.

Hi all,
Just catching up on this thread after taking some time off for the holidays=
.

I'm hesitant to make a decision without more information to back it
up. It is unclear in the docs if the firmware will accept a new sensor
ID, or if it only uses the sensor ID as some sort of
validation/indexing for the EC memory location. If it is the former I
lean towards 3. I did a cursory search in the kernel and there is some
precedent for using pwmY_auto_channels_temp as a selector rather than
as a strict bitmask.
https://github.com/torvalds/linux/blob/master/drivers/hwmon/abituguru.c#L10=
79-L1130

The spec docs leave the question ambiguous, as they seem to indicate
the get/set methods are by both fan ID and sensor ID. but nothing
explicitly states you can use arbitrary sensors or if they are strict
parings. If anyone is able to test this (or point me to an existing
valid test) that would be of great help.

From the doc:
"Discription : Get/Set Fan Table according to FanID and SensorID"

Either way we'll need to read the current sensor before we can write.
To make like easier for userspace we might also think about adding a
non-standard _index to describe the different sensor names if we do
end up adding overrides. I also don't see anything in the spec about
looking up valid sensors, though, My concern is if some other piece of
software has already set a non-standard sensor we will have no way to
know about it in the sysfs if that isn't exposed.

> >
> > Mark, Derek, could you clarify this? Is there any documentation?

 Here's some of the data you all have been asking about.
(The poor/vague grammar is from the docs themselves after Lenovo's translat=
ion.)

For LENOVO_FAN_TABLE_DATA:

The data structure:
UINT16 Mode;
UINT16 Fan_Id;
UINT32 FanTable_Len;
UINT16 FanTable_Data[FanTable_Len]
UINT32 Sensor_ID;
UINT32 SensorTable_Len;
UINT16 SensorTable_Data[SensorTable_Len];
UINT8 StartOnlyUpwardAdjustNumber; //The starting order that can only
be adjusted upwards is the first order,  such as 6
UINT8 EndOnlyUpwardAdjustNumber; //The ending order that can only be
adjusted upwards is the order,   such as 10
UINT16 CurrentFanMaxSpeed; // default fan Max Speed
UINT8 DesignMaxFanSpeedNumber;//From which order is the maximum
designed fan speed
UINT8 Reserved; //Reserved
UINT16 CurrentFanMinSpeed;  // default fan Min Speed
UINT16 FanSpeedStep;
UINT16 MaxSensorTemperature;
UINT16 MinSensorTemperature;
UINT16 SensorTemperatureStep

UINT16 Fan_Id:
1: CPU Fan ID
2: GPU Fan ID
3: GPU Power Fan ID
4: System Fan ID
5: Memory Fan ID

UINT8 Sensor_ID:
1 Thermistor CPU Sensor
2 Thermistor GPU Sensor
3 Thermistor Ambient Sensor
4 CPU DTS Sensor
5 GPU DTS Sensor
6 GPU Power
7 CPU Power
8 Thermistor battery charger Sensor
9 DGPU VRAM Sensor
10 Near CPU Power Sensor
11 Memory Sensor

For LENOVO_FAN_TEST_DATA
The data structure:
UINT32 NumOfFans;
UINT32 FanId [NumOfFans]
UINT32 FanMaxSpeed[NumOfFans];
UINT32 FanMinSpeed[NumOfFans];

example:
UINT32 NumOfFans =3D 3;
UINT32 FanId [1,2,4]
1: CPU Fan ID
2: GPU Fan ID
3: GPU Power Fan ID
4: System Fan ID
5: Memory Fan ID
UINT32 FanMaxSpeed[5400, 5400, 9000];
UINT32 FanMinSpeed[1900, 1900, 2000];

For OTHER's GET method:
Discription :  Get the current Sensor temperature based on SensorID
Parameters :
IDs =3D 0x05010000 Thermistor CPU Sensor
IDs =3D 0x05040000 CPU DTS Sensor
IDs =3D 0x05050000 GPU DTS Sensor
uint32 value : temperature

Additionally, here is the full device table for DEVICEID_SENSOR 0x05
for use with OTHER

Feature ID 5 reports the following firmware sensors. FeatureID selects
the sensor, TypeID 0x0000 is the current reading and TypeID 0x0001 is
the _PSV trip temperature.

+-----------+--------+-----------------------------------------------+
| FeatureID | TypeID | Description                                     |
+-----------+--------+-----------------------------------------------+
| 0x00      | 0x0001 | Thermal zone _PSV temperature                   |
+-----------+--------+-----------------------------------------------+
| 0x01      | 0x0000 | Thermistor CPU sensor temperature               |
| 0x01      | 0x0001 | Thermistor CPU sensor _PSV temperature          |
+-----------+--------+-----------------------------------------------+
| 0x02      | 0x0000 | Thermistor GPU sensor temperature               |
| 0x02      | 0x0001 | Thermistor GPU sensor _PSV temperature          |
+-----------+--------+-----------------------------------------------+
| 0x03      | 0x0000 | Thermistor ambient sensor temperature           |
| 0x03      | 0x0001 | Thermistor ambient sensor _PSV temperature      |
+-----------+--------+-----------------------------------------------+
| 0x04      | 0x0000 | CPU DTS sensor temperature                      |
| 0x04      | 0x0001 | CPU DTS sensor _PSV temperature                 |
+-----------+--------+-----------------------------------------------+
| 0x05      | 0x0000 | GPU DTS sensor temperature                      |
| 0x05      | 0x0001 | GPU DTS sensor _PSV temperature                 |
+-----------+--------+-----------------------------------------------+
| 0x06      | 0x0000 | CPU power sensor                                |
| 0x06      | 0x0001 | CPU power sensor _PSV                           |
+-----------+--------+-----------------------------------------------+
| 0x07      | 0x0000 | GPU power sensor                                |
| 0x07      | 0x0001 | GPU power sensor _PSV                           |
+-----------+--------+-----------------------------------------------+
| 0x08      | 0x0000 | Thermistor battery charger sensor temperature   |
| 0x08      | 0x0001 | Thermistor battery charger sensor _PSV temp     |
+-----------+--------+-----------------------------------------------+
| 0x09      | 0x0000 | VRAM sensor temperature                         |
| 0x09      | 0x0001 | VRAM sensor _PSV temperature                    |
+-----------+--------+-----------------------------------------------+
| 0x0A      | 0x0000 | Near CPU power temperature                      |
| 0x0A      | 0x0001 | Near CPU power _PSV temperature                 |
+-----------+--------+-----------------------------------------------+
| 0x0B      | 0x0000 | Memory sensor temperature                       |
| 0x0B      | 0x0001 | Memory sensor _PSV temperature                  |
+-----------+--------+-----------------------------------------------+
| 0x0C      | 0x0000 | E-pump power sensor temperature                 |
| 0x0C      | 0x0001 | E-pump power sensor _PSV temperature            |
+-----------+--------+-----------------------------------------------+
| 0x0D      | 0x0000 | E-pump voltage                                  |
+-----------+--------+-----------------------------------------------+
| 0x0E      | 0x0000 | E-pump current                                  |
+-----------+--------+-----------------------------------------------+

I'll try to get my head around the state of the in flight PRs over the
next few days so I can have more useful direct feedback.

Enjoy the new years celebrations.
- Derek

> Alternatively, we can choose option 3 so that the answer to this doesn't
> block anything.
>
> >
> > > Adding a new component binding should anyway take up a dedicated comm=
it
> > > :-)
> >
> > Done, binding lenovo-wmi-fan is its own patch now ;-)
> >
> > > > - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
> > > >   Capability Data 00 says that the speed can be set. [...]
> > > >   So I'd show fanX_min and fanX_max for these fans, but no
> > > >   fanX_target and no pwmX.
> > >
> > > Ack.
> >
> > I found one more machine during the research where the new range is
> > wrong: the Legion Go (83E1). It has no Fan Test Data, so the driver
> > would take fanX_min and fanX_max from its Fan Table Data. But that
> > table is the same as the one of a LOQ 15APH8 (LYCN50WW), so the
> > Legion Go would show the fan range of a LOQ, 0-5200 RPM.
> >
> > I looked at 10 dumps of the Legion Go (all dumps are on my page [1]):
> >
> > - On 9 of them, the driver can detect that the Fan Table Data is wrong,
> >   because Fan_Get_Table returns 10, 20, 30, ..., 100 in SensorTable
> >   there. Then it doesn't show fanX_min, fanX_max and the auto points.
> > - On the oldest BIOS (N3CN26WW), the driver can't detect it, because
> >   Fan_Get_Table returns levels there, like on a LOQ. So the driver stil=
l
> >   shows 0-5200 RPM. Reading pwmX_auto_pointY_pwm only gives -ENODATA,
> >   because GetThermalMode doesn't return anything on this BIOS.
> >
> > Is it OK for you if this one old BIOS shows the wrong range? A fix now
> > means one more commit in the series for you guys to review. If it's not
> > OK, I'll add the quirk table from your other mail now. Otherwise I'll
> > add it together with write support.
>
> I am OK with both options. It's just harmless -ENODATA noise, which
> really doesn't matter.
>
> >
> > Two more things about the range:
> >
> > - The Legion 5 15AHP10 (RGCN27WW) has two maximums in Fan Test Data,
> >   5400 and 4383 RPM, and the firmware picks one of them. But its Fan
> >   Table Data goes up to 4600 or 5400 RPM. As we take the higher maximum=
,
> >   a laptop with 4383 RPM will show 4600 or 5400 RPM in fanX_max, and
> >   users can also set that speed. I forgot this case while typing my
> >   last mail.
>
> IMO it's harmless to request a higher RPM.
>
> > - On my LOQ, 0-255 in pwmX means 1900-5400 RPM with your v2, but
> >   0-5400 RPM with my patch, because Fan Table Data starts at 0. So
> >   pwm1 =3D 128 changes from 3600 to 2700 RPM. I think both series shoul=
d
> >   go into the same release, so that users don't see this change.
>
> Now that my series is unlikely to enter v7.5 anyway, I am OK with
> integrating yours into mine. I'd still suggest you send it on-list first
> (with proper prerequisites metadata), so that we can check the reviews
> from others as well as Sashiko before the final integration.
>
> >
> > > Ack. Our driver(s) are just shims between hwmon and WMI. If the WMI
> > > methods do not provide an approach to verify the data's validity, we
> > > simply trust whatever the firmware reports.
> >
> > Personally, sometimes I feel like our driver(s) are just a combination
> > of quirk entries xD, but it is fun.
>
> Yeah, that's the situation of any platform-specific code. X86 ACPI/WMI
> platform drivers are the least quirky ones among them.
>
> It turns out we live in a quirky world!
>
> Thanks,
> Rong
>
> >
> > [1] https://punnay299.github.io/lenovo-fans/
> >
> > Thanks,
> > Punnay
