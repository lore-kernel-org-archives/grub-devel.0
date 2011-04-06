Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7TBT-0001cP-Ui
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 09:54:12 -0400
Received: from [140.186.70.92] (port=54504 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7TBR-0001aE-9D
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:54:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7TBQ-00006g-1j
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:54:09 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:36322)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q7TBP-00006O-Vh
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:54:08 -0400
Received: by gxk23 with SMTP id 23so707864gxk.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 06:54:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=r7gynJVe9Ppu8/GoH7jwKcWOTpXK185Jcfa3Pk504yU=;
	b=nmz0vsZoZjnrBdF/Yh811poJb9Wd29fBC30zijbesXTe8u9xXMo+lO5J5wQ46dkZHn
	HZr0izg5fc+KrGSxHFzfZGEOS2M2xphMoNd9vDADClrl8Gq7LeeaKtvku0cD+vByoAke
	IdftO0Ov+z0wGXZY17t2kaZaEQQJmTZjeiuAQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=NcqkXpn0wW+ElR8suyuiHrYET8zZL+gQfMh3rnYDfuXTPXpte5TfJ/oOJcRNxr5967
	yWetV/U5Pe4+luxz9F4yZe7WBioxQz9KB5FCCs8RkdZ50kATWQuC/634NQDmqhvm++j4
	K2ZCAWbAab/DGCsGGIUiA0zG/EajOgOa8Xg0s=
MIME-Version: 1.0
Received: by 10.150.61.9 with SMTP id j9mr1858475yba.238.1302098046397; Wed,
	06 Apr 2011 06:54:06 -0700 (PDT)
Received: by 10.151.38.14 with HTTP; Wed, 6 Apr 2011 06:54:06 -0700 (PDT)
In-Reply-To: <4D9C5921.2080408@gmail.com>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>
	<4D9C211E.3090002@gmail.com>
	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>
	<4D9C5921.2080408@gmail.com>
Date: Wed, 6 Apr 2011 19:24:06 +0530
Message-ID: <BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>
From: Naresh Bhat <nareshgbhat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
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
X-List-Received-Date: Wed, 06 Apr 2011 13:54:10 -0000

Hi Vladimir

The second menu entry is booted without providing noefi

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3DMy Second Menuentry=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
menuentry "Linux-2.6.32.28 Kernel with custom ramdisk image" {
      linux (hd2,gpt2)/bzImage
      initrd (hd2,gpt2)/ramdisk.img
}
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

The above menuentry is booting without any issues.

But, the first menu entry is booting without any issues  If and only
if, I load the kernel manually and execute boot command as below

Shell> fs1:
fs1:\> cd efi
fs1:\efi> cd grub
fs1:\efi\grub> grub.efi

grub> set debug=3Dvideo
grub> insmod efi_gop
grub> linux (hd2,gpt2)/bzImage-2.6.32.28
<----------------- ( bzImage + ramdisk.img - Combined image)
grub> boot

Now, My problem is that When I create a menu entry for the above
manual commands I can see the following message on the screen and
system will hangs...The menu entry I have created as below

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
My First Menuentry=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
set debug=3Dvideo
insmod efi_gop

menuentry "Linux Kernel-2.6.32.28 (Single Image)" {
       linux (hd2,gpt2)/bzImage-2.6.32
}
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Now my questions are
1. Is there any size limitations for Kernel Image which is loaded from
EFI shell ?
2. Is there any size limitations for ramdisk Image which is loaded
from EFI shell ?

-- Naresh Bhat
"For things to change, we must change"

2011/4/6 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06.04.2011 11:39, Naresh Bhat wrote:
>> I have even tried with noefi option as below. The "Linux
>> Kernel-2.6.32.28 (Single Image)" is hangs the system. But second
>> menuentry =A0"Linux-2.6.32.28 Kernel with custom ramdisk image" is
>> booted.
> with or without noefi?
> Your issue may be the one discussed in parallel thread "Grub2 EFI: Image
> loading from USB takes too long"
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

