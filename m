Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7PDP-0007AL-U5
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 05:39:55 -0400
Received: from [140.186.70.92] (port=49682 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7PDN-000794-HP
	for grub-devel@gnu.org; Wed, 06 Apr 2011 05:39:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7PDL-0002nH-Lf
	for grub-devel@gnu.org; Wed, 06 Apr 2011 05:39:52 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:49480)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7PDL-0002nD-Io
	for grub-devel@gnu.org; Wed, 06 Apr 2011 05:39:51 -0400
Received: by iyf13 with SMTP id 13so1698918iyf.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 02:39:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=q11IylBKbjVq2NiZk4Eh5mGDftSj1VlLnFVBkXkJAAg=;
	b=Gm7DA2z9lo2V2u1F4sUbIX8/bCxWcHxAiCbnjY59mBgxiVwt7cLyNeTmB0KpU5Jju7
	ftSadqACe8/f2iObhriMKQEQyYpx9t2/cqW9qtb2TfKcdk4pbjr1cSWtIP6Bxj1uou9w
	6b0HMXdBHP1mMTpbgb/KpBxQw5xkLq5Rqd8jw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=IVIU2xqPTfx5tvXO/DG3lKyvOSMpI577UnMKM3IyJaTyj3dR375N3LCjqduZpYrbuP
	eY3x9K67RQCnXliR2XM1dAcmFeDMGfEHVGPY9PwKtDDo2bqfU5PYr1nCboLPbjhT/Jcq
	lZe71YiTDPrNVeI/Mv0tPP9syfsXkMZsYJYy8=
MIME-Version: 1.0
Received: by 10.42.74.194 with SMTP id x2mr1328162icj.113.1302082790581; Wed,
	06 Apr 2011 02:39:50 -0700 (PDT)
Received: by 10.231.141.209 with HTTP; Wed, 6 Apr 2011 02:39:50 -0700 (PDT)
In-Reply-To: <4D9C211E.3090002@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
	<4D9C211E.3090002@gmail.com>
Date: Wed, 6 Apr 2011 15:09:50 +0530
Message-ID: <BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
From: Naresh Bhat <nareshgbhat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Cc: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>, nareshgbhat@gmail.com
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
X-List-Received-Date: Wed, 06 Apr 2011 09:39:55 -0000

Hi Vladimir,

Thank you very much for the reply.

Yes, I have tried without "set debug=3Dvideo" which resulted displaying
nothing on the screen (blank screen).

I have even tried with noefi option as below. The "Linux
Kernel-2.6.32.28 (Single Image)" is hangs the system. But second
menuentry  "Linux-2.6.32.28 Kernel with custom ramdisk image" is
booted.

Is there any restriction by considering the ramdisk image size or
kernel image size ? My Image sizes are as below

-rw-r--r-- 1 root root 161694112 2011-04-05 13:28 bzImage-2.6.32
-rw-r--r-- 1 root root   4373376 2011-04-05 18:02 bzImage
-rw-r--r-- 1 root root  20971520 2011-04-05 18:00 ramdisk.img


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
set debug=3Dvideo
insmod efi_gop

menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
       linux (hd2,gpt2)/bzImage-2.6.32 noefi
}

menuentry "Linux-2.6.32.28 Kernel with custom ramdisk image" {
       linux (hd2,gpt2)/bzImage
       initrd (hd2,gpt2)/ramdisk.img
}
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D

Thanks
-Naresh Bhat


2011/4/6 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06.04.2011 09:38, Naresh Bhat wrote:
>> grub> set debug=3Dvideo
>
>> grub> insmod efi_gop
>>grub> boot
> There are obviously some more commands here. Which ones?
>
>> set debug=3Dvideo
> debug messages can sometimes confuse the EFI console. Have you tried w/o
> them?
>> insmod efi_gop
>>
>> menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
>> =A0 =A0 =A0 linux (hd2,gpt2)/bzImage
> Have you tried with "noefi"
>> }
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

