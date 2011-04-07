Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7n9K-0001ef-72
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 07:13:18 -0400
Received: from [140.186.70.92] (port=41082 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7n9H-0001cM-GB
	for grub-devel@gnu.org; Thu, 07 Apr 2011 07:13:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7n9G-0003NA-3v
	for grub-devel@gnu.org; Thu, 07 Apr 2011 07:13:15 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:61734)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7n9F-0003N6-Sv
	for grub-devel@gnu.org; Thu, 07 Apr 2011 07:13:14 -0400
Received: by gyd8 with SMTP id 8so1144371gyd.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 04:13:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=0TsvdV7Puu0S6X5lYlgPgD/OnOFIBn0FL5JIFnbm38w=;
	b=PrEvS4fgLCRa8SIDnO/T1GQENhH1m8EDVt0c6SU/pHgiachwJiacEOFKpbXs4moNuD
	IgQhvoSHFRwjUHz+Jpnt4fpxUen9lDFsME4Uvfn55O7egn1wlWAEzLBIvfGdhzWnIsHr
	HpI8z7ZgEKZ2yHyMM0tQ/MmMGXb2B2Ogzn7BI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=UM66yoHsOvehpl/+MFanyg68BktdxtYq9yYPR2Ig0wzf1efYlR1vSEqnjsA11YwrX7
	6SvdZPKteJn0J4844676aSCKr+YP3d1vi//gCh91ME7aBpNsU+oZcbCc9FVHFDxeJ2Cn
	iu2zL+nz/fFs8SS3RMsu03ATnVhzGbA6/4qtQ=
MIME-Version: 1.0
Received: by 10.150.255.2 with SMTP id c2mr645260ybi.409.1302174793339; Thu,
	07 Apr 2011 04:13:13 -0700 (PDT)
Received: by 10.151.38.14 with HTTP; Thu, 7 Apr 2011 04:13:13 -0700 (PDT)
In-Reply-To: <4D9C82D9.8040305@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
	<4D9C211E.3090002@gmail.com>
	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
	<4D9C5921.2080408@gmail.com>
	<BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>
	<4D9C82D9.8040305@gmail.com>
Date: Thu, 7 Apr 2011 16:43:13 +0530
Message-ID: <BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
From: Naresh Bhat <nareshgbhat@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>, nareshgbhat@gmail.com
Subject: Re: With grub.cfg Linux Kernel boot hangs
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Apr 2011 11:13:16 -0000

Hi Vladimir,

1. I have downloaded GRUB from ftp://alpha.gnu.org/gnu/grub/
2. No luck with debug=3Drelocator option. Same thing is repeated.

When a kernel can boot with the following manual commands

grub> set debug=3Dvideo
grub> insmod efi_gop
grub> linux (hd2,gpt2)/bzImage-2.6.32.28
grub> boot

Same set of commands if I put inside the grub.cfg file and try to
boot..the output is blank screen and hangs the machine!!!!

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
set debug=3Dvideo
insmod efi_gop

menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
      linux (hd2,gpt2)/bzImage-2.6.32
}
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

There must be something wrong with my grub.cfg file ???


Thanks
-Naresh Bhat


2011/4/6 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
>> Now, My problem is that When I create a menu entry for the above
>> manual commands I can see the following message on the screen and
>> system will hangs...The menu entry I have created as below
>>
> Is it latest bzr?
> Can you try with debug=3Drelocator and compare the outputs?
>> Now my questions are
>> 1. Is there any size limitations for Kernel Image which is loaded from
>> EFI shell ?
>> 2. Is there any size limitations for ramdisk Image which is loaded
>> from EFI shell ?
>>
> GRUB is limited only by memory map and allocations already done by other
> subsystems. Linux itself might have further limits.
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>



--=20
"For things to change, we must change"
-Naresh Bhat

