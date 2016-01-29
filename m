Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aP4s7-0003in-PL
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 03:57:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP4s5-0003ih-Qn
	for grub-devel@gnu.org; Fri, 29 Jan 2016 03:57:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP4s4-0007Pe-JF
	for grub-devel@gnu.org; Fri, 29 Jan 2016 03:57:37 -0500
Received: from mail-ig0-x22e.google.com ([2607:f8b0:4001:c05::22e]:38002)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aP4s4-0007Pa-E2
	for grub-devel@gnu.org; Fri, 29 Jan 2016 03:57:36 -0500
Received: by mail-ig0-x22e.google.com with SMTP id mw1so30040085igb.1
	for <grub-devel@gnu.org>; Fri, 29 Jan 2016 00:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=QqR34bCBXQhhQ+XJxT7E/7CfQCnKCd/e0u8ic0o+qsw=;
	b=Tqg0EpzPTZyCoKuutXHwtKhKLsWAqBPmF3cmgruYpVBSb0P6TvDUH4S/aOIhDE3Qy6
	FxfAT3JWacPj4ZbSRGnmDphViHYGAoloF9COCvPtkRytVmBJRBZ2Yj/ZcRge2+2mPsSS
	0h8lyVrgvqUwD7zrRAZaoZi7OSazld8xsLjFwp0aA+vCUhFjvsJnSo6H+5rqLHILEVPL
	BKrTAyT7Y3oPVuhGmAqobRocmLN091NwG+6/EiBBt/pz8JD0Zba/YY9BL2bEGZfRE4CH
	THzAkssUymKjm5D7aUYO94OI3jIzfst8K94SWQIUp6CW7S6sEmYzs3VVVg0m8e0ysWU3
	UuaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=QqR34bCBXQhhQ+XJxT7E/7CfQCnKCd/e0u8ic0o+qsw=;
	b=lDFDGxlU3F/uih4QUrJNtRZDoyoTAs6oX0P9Vc4QG5Z3vtqfKc/mbeH3n6XB4p3p/6
	mRC3fU257EHS/h76faaNRZ/5C/v/ITfjNJLuXigiB2K+fC4oiCid9RCGMtC0a4r8my1V
	L3zVYmdS1Iiwe/zOm1c0rAh2mA7sthDOllDeHV4f5Y/2tcQktOENMrDybdUkF9HCTZOZ
	AS5RgK33YR6o1QrjWZmqrTfKYEqTnZZcS5d5IR7OKg6h5qAjC0SSBkJr/10B5gqSfmq9
	gBycGI7KTZhpFOR6LrI6s5HeetgUD0fjDkGuwafHclEMXBDsP519wi9F4Zpu35SbxSL/
	KbmA==
X-Gm-Message-State: AG10YOTdw5qOYTPR67IsvVWyMvEY0cXs14/UAmVA7HiCNL5Ay3N0jnQs3y9xk/pQNd/qGkh3q3Pe19aiivNR9w==
MIME-Version: 1.0
X-Received: by 10.50.20.37 with SMTP id k5mr7964701ige.82.1454057855338; Fri,
	29 Jan 2016 00:57:35 -0800 (PST)
Received: by 10.107.154.73 with HTTP; Fri, 29 Jan 2016 00:57:35 -0800 (PST)
In-Reply-To: <56AB28C2.1060609@aepfle.de>
References: <CAC+fKQW3LZDiuuEiGqWzK8Zkk=eRvJNs02LmEC9Y8v_M8OGrbQ@mail.gmail.com>
	<1453999601-7706-1-git-send-email-arvidjaar@gmail.com>
	<56AB28C2.1060609@aepfle.de>
Date: Fri, 29 Jan 2016 11:57:35 +0300
Message-ID: <CAA91j0XH-NJbea0DqXRkb1-ko2d23czEMf+Mcafo_7yoO0oMeg@mail.gmail.com>
Subject: Re: [PATCH] 10_linux: avoid multi-device root= kernel argument
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Jan 2016 08:57:38 -0000

On Fri, Jan 29, 2016 at 11:54 AM, Olaf Hering <olaf@aepfle.de> wrote:
> Am 28.01.2016 um 17:46 schrieb Andrei Borzenkov:
>> This still respects user settings GRUB_DISABLE_LINUX_UUID. Not sure what we
>> should do in this case.
>
> grub cant possibly know what the device name of the target OS is. This
> is especially true if it tries to guess what the OS on partitions other
> than the current / might expect. So:

it never does it for partitions other than current.

> never append any root= or resume= to the OS cmdline. Its the task of the
> initrd to find the relevant block devices.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

