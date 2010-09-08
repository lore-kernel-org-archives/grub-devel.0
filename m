Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtKA2-0000JV-AV
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 08:53:58 -0400
Received: from [140.186.70.92] (port=60232 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtK9y-0000JB-Di
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:53:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OtK9x-0007PO-8u
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:53:54 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:35236)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OtK9w-0007PD-Us
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:53:53 -0400
Received: by wwb24 with SMTP id 24so8423667wwb.30
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 05:53:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=oEEaBdGYgm0rPqZp18r98jYmy/koIfz0IYyZlLUGDVk=;
	b=pY5HJM8/iSacH6bgVUvbYmdxbg0vaBQ9P6uBCxmk3PI3qgrWGDJRX/J9GK5eTa97aI
	3WK4pZ6YgoEd+gOcZi4HzCPi2LJ55iCcYPxdVpAtO8M55xUjh1zhze/jlsjBBErwDOUQ
	udekoYqk9NP3ewpdrepssYYtUYacThgG+D+sI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=HAcQoE2g6c0ZIn9OGqlN7RiK8PnG0vSqkRzq949E3a8rlFJmwVwYn6n1jpWLSQGRm7
	6uN8VF7rB2jcqdkJidzEZ3SBazlXG5wY00OGshcFXAbGaa08SnnD2STAeruDX3CVzUZL
	c4b6vdm+NzCerFb9SLTzTmHRErRIZ7qH3NNWk=
Received: by 10.227.69.195 with SMTP id a3mr133677wbj.58.1283950429574; Wed,
	08 Sep 2010 05:53:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.157.145 with HTTP; Wed, 8 Sep 2010 05:53:29 -0700 (PDT)
In-Reply-To: <AANLkTi=MYggKu3svrGPxCSdRqvmXEPaGS8qW8baSEOVu@mail.gmail.com>
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
	<4C747249.4080205@gmail.com>
	<AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
	<4C74E602.1060308@gmail.com>
	<AANLkTingjPUTUSCgkURXR8HDDWQrBVVYn41GQG+EaUt6@mail.gmail.com>
	<AANLkTin7Ri_3-QqDv7xtp0f_1s_S2geA7xdjr9HcMbAq@mail.gmail.com>
	<4C762609.303@gmail.com>
	<AANLkTikKaE0sd2kLRdqhy_uUYVERVXCfz0g_UHQ4uXjv@mail.gmail.com>
	<4C76415C.2060609@gmail.com>
	<AANLkTimtkFZc_fzTM_DuU_Usny2FWaNiWeQgnPCOF6dd@mail.gmail.com>
	<AANLkTimHhFLaJOnkwP1p0wraC75k_T=e_7AL5oLEMocz@mail.gmail.com>
	<AANLkTimQ20Q6_Ag8+kXNa34r+pFW-8jTHZSJYAx5kXsj@mail.gmail.com>
	<AANLkTikdL8J=nrni6Lbh9k86HWO7SNXro7M-6x5Fkbcu@mail.gmail.com>
	<AANLkTi=MYggKu3svrGPxCSdRqvmXEPaGS8qW8baSEOVu@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Wed, 8 Sep 2010 18:23:29 +0530
Message-ID: <AANLkTinSGxOeKKWpdNxDB8nRQO4vph827tv-CbO1A5HW@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Wed, 08 Sep 2010 12:53:56 -0000

I compiled EDK1 DUET UEFI64 with BiosVideo support (removing
VgaMiniPort driver) (compiled in Win 7 x64 with VS2008) and now I
proper graphics behavior with grub2 in the same way as with edk2 duet
(no more videomode not set error). Thanks for you help anyways.

On Thu, Aug 26, 2010 at 18:21, KESHAV P.R. <skodabenz@gmail.com> wrote:
> On Thu, Aug 26, 2010 at 17:56, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>
>> I'm a bit lost. Are there any issues with edk2 duet on real hardware?
>
> No issues concerning grub2. But there is a efi variable service bug in
> edk2 duet -
>
> http://sourceforge.net/mailarchive/forum.php?thread_name=AANLkTi%3DBMmD%2B9cFdTCeUhoVStYy95ro8-EWvk%2BjgHEeJ%40mail.gmail.com&forum_name=edk2-devel
>
>>> Sorry, but i do not have a qemu image because I am using actual
>>> hardware. I guess you are asking for qemu image of my DUET USB
>>> pendrive. Can you provide link to instructions on how to create one?
>> dd if=/dev/sdX of=- bs=1M | bzip2 > usb.img.bz2
>
> I did "dd if=/dev/sdb of=sdb.bin" and then "xz -9 sdb.bin" (used xz
> for best compression) . Its a dd copy of 2GB Transcend JetFlash with
> EDK1 DUET UEFI64 (UEFI 2.1 x86_64) - FAT32 filesystem.
>
> If you want to try EDK2 DUET x64 (UEFI 2.3 x86_64) replace Efildr20
> file with the one attached in this post and copy DUETEFIMAINFV.Fv to
> the pendrive.
>
> Regards.
>
> Keshav
>

