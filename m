Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RnVAQ-0003fR-1J
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2012 08:03:06 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42120)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnVAN-0003f0-Oi
	for grub-devel@gnu.org; Wed, 18 Jan 2012 08:03:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnVAI-0005zc-2C
	for grub-devel@gnu.org; Wed, 18 Jan 2012 08:03:03 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:57851)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RnVAH-0005zT-Rr
	for grub-devel@gnu.org; Wed, 18 Jan 2012 08:02:57 -0500
Received: by obbta7 with SMTP id ta7so4996073obb.0
	for <grub-devel@gnu.org>; Wed, 18 Jan 2012 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=8Gx9Y/YkeukZj26tQG108Ps5II8JYGh0/cln9lAZL5I=;
	b=Tg7AjI1yb8TjqA5k/tVweljQ2GFVzMruQZkyGpwOdzDuYjw9AMXbrnRD0V40I7EScw
	r5eE2pfhhS1+jcM+2+DhFA8SUOsI6+yZurgjl5QIbmZTfBkLavjV0TWFksOj52rlQKxc
	oF9JodcVM2ZSxtB05E2PoE9bPZPOThWFQJadU=
Received: by 10.182.16.33 with SMTP id c1mr19097198obd.47.1326891777236; Wed,
	18 Jan 2012 05:02:57 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.47.167 with HTTP; Wed, 18 Jan 2012 05:02:36 -0800 (PST)
In-Reply-To: <4F16BD4C.1050402@gmail.com>
References: <CAMPnHXy+PatnWdi9SnQX6D_dtMML3Rorx_WJ3y04XPvtywDnCQ@mail.gmail.com>
	<4F16BD4C.1050402@gmail.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 18 Jan 2012 18:32:36 +0530
Message-ID: <CAMPnHXwymapzzyZBDZ-6FXD+F0E=ATb=LvKauWxDPv-T_wXUxA@mail.gmail.com>
Subject: Re: "not a valid root device" error in UEFI chainloader command
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 18 Jan 2012 13:03:04 -0000

2012/1/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 18.01.2012 03:54, Keshav P R wrote:
>>
>> Hi,
>> =C2=A0 =C2=A0 =C2=A0I tried to manually chainload UEFI shell from grub2 =
terminal in
>> x86_64 firmware. I get
>>
>>> insmod part_gpt
>>> insmod fat
>>> chainloader (hd0,gpt1)/shellx64.efi
>>
>> error: not a valid root device
>
> Setting "root" isn't just for convenience inside GRUB, with some loader
> (multiboot, chainloader, bsd) it's actually passed to the payload as its
> root. If you forget to set it, it obviously won't work
>>
>> If I use
>>
>>> set pager=3D1
>>> set debug=3Dall
>>> chainloader (hd0,gpt1)/shellx64.efi
>>
>> [long rows of text - but no visible error]
>>>
>>> boot
>>
>> [shell launched]
>>
>> However a menuentry like
>>
>> menuentry "UEFI Shell" {
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0search --fs-uuid --no-floppy --set=3Droot ${_=
uefi_sys_fs_uuid}
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0chainloader (${root})/shellx64.efi
>> }
>>
>> works. I can reproduce this error everytime I try to manually
>> chainload from grub2 terminal, but does not occur even once when
>> loaded via menuentry. Thanks in advance.
>>
>> Regards.
>>
>> Keshav
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>

So what you are saying is I have to set the root variable before
calling chainloader?

- Keshav

