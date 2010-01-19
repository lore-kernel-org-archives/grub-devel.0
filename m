Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXDLV-0004Fu-IN
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 07:38:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXDLT-0004FG-IA
	for grub-devel@gnu.org; Tue, 19 Jan 2010 07:38:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXDLP-0004EO-Ra
	for grub-devel@gnu.org; Tue, 19 Jan 2010 07:38:07 -0500
Received: from [199.232.76.173] (port=56910 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXDLP-0004EC-KI
	for grub-devel@gnu.org; Tue, 19 Jan 2010 07:38:03 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60388)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daire.byrne@gmail.com>) id 1NXDLP-0004UV-4f
	for grub-devel@gnu.org; Tue, 19 Jan 2010 07:38:03 -0500
Received: by bwz19 with SMTP id 19so2288036bwz.8
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 04:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=qHys2uFmbmXHlvJvRQZ0+gzOR6Id8CV8j5llywsLHhs=;
	b=tI2cqE7jUAUfRVNLqX9o5y+u10a+ETLGiGwz/jHr7Z+EwR9OPwjK1H5N4lPZfrozwS
	rKNUlMLFmFUuvMMDBbgtAmHhtFK3mr/2C1E7vMZhWww/LTpUCgf3XKcZEXmNZx90eHmy
	slVdW5CrcVxh0kZTcm2v8GMem0sKXyxP0fAt4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=O9ed8AK7OyZUqxtd1bS3mIOZhNDMRKURMoZcnV3/P/9rtnpHnrzr/mFUFHWzVWTZOZ
	nO9dBc9+aQt7XhtjZc972YyoCI6i7+jGy1hL4i4mjxdelfpeD3fG+O1RxKxZzvOzs8nn
	dbatYp7RnypZtbNkRUKYNcvvLLbM97Tbi3JxM=
MIME-Version: 1.0
Received: by 10.204.137.142 with SMTP id w14mr4248247bkt.22.1263904678085; 
	Tue, 19 Jan 2010 04:37:58 -0800 (PST)
In-Reply-To: <131780341001110917i110752f5s9327165d2f38aa9a@mail.gmail.com>
References: <131780341001050857t6794b2a5o18be810f5bc30d11@mail.gmail.com>
	<131780341001050915g6025cca3m60b433d168c8b3bc@mail.gmail.com>
	<131780341001110917i110752f5s9327165d2f38aa9a@mail.gmail.com>
Date: Tue, 19 Jan 2010 12:37:57 +0000
Message-ID: <131780341001190437h6389172cs66cc2cbf4d86ec06@mail.gmail.com>
From: Daire Byrne <daire.byrne@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI boot problem with MBP 5,4
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jan 2010 12:38:07 -0000

Robert,

I had some time to do the bisect work. It looks like this kernel patch
broke booting by grub-efi on MBP5,4 from v2.6.31 onwards:

ceefccc93932b920a8ec6f35f596db05202a12fe is the first bad commit
commit ceefccc93932b920a8ec6f35f596db05202a12fe
Author: H. Peter Anvin <hpa@zytor.com>
Date:   Mon May 11 16:12:16 2009 -0700

    x86: default CONFIG_PHYSICAL_START and CONFIG_PHYSICAL_ALIGN to 16 MB

    Default CONFIG_PHYSICAL_START and CONFIG_PHYSICAL_ALIGN each to 16 MB,
    so that both non-relocatable and relocatable kernels are loaded at
    16 MB by a non-relocating bootloader.  This is somewhat hacky, but it
    appears to be the only way to do this that does not break some some
    set of existing bootloaders.

    We want to avoid the bottom 16 MB because of large page breakup,
    memory holes, and ZONE_DMA.  Embedded systems may need to reduce this,
    or update their bootloaders to be aware of the new min_alignment field.

    [ Impact: performance improvement, avoids problems on some systems ]

    Signed-off-by: H. Peter Anvin <hpa@zytor.com>

Is this just a kernel bug that I should report or can grub work around
this? It seems to be a unique incomparability with the EFI firmware in
the latest MBP because grub-efi can boot kernels with this patch on
earlier macbooks (e.g. MBP4,1).

Daire

On Mon, Jan 11, 2010 at 5:17 PM, Daire Byrne <daire.byrne@gmail.com> wrote:
> Robert,
>
> On Tue, Jan 5, 2010 at 5:15 PM, Daire Byrne <daire.byrne@gmail.com> wrote=
:
>>> It looks like recent kernels (namely 2.6.31 and 2.6.32) can't find the
>>> initrd when booting from grub (efi) on a macbook pro 5,4 giving the
>>> error:
>>>
>>> =A0RAMDISK: Couldn't find valid RAM disk image starting at 0.
>>>
>>> The 2.6.30 kernel does not seem to suffer from this so something must
>>> have changed in 2.6.31+. I also tested all three kernels on a MBP4,1
>>> and they all boot fine from grub - they find and load the initrd. In al=
l
>>> cases the grub.cfg and initrd remained the same and only the kernel
>>> was changed. This could be a kernel issue but the fact that they all
>>> boot on a MBP4,1 makes me think it is a EFI1.1 vs EFI 2.0 thing.
>>>
>>> As an aside I can get the nvidia module working with MBP5,4+2.6.30 but
>>> a MBP4,1+2.6.30 can't find the vbios. Is this a known thing and is
>>> there a possible fix for it?
>>>
>>
>>Perhaps you could run a regression test (aka bisect) on Linux source? =A0=
This
>>would help us figure out the problem (whether it's a bug in Linux, in GRU=
B
>>or in your firmware).
>
> I haven't yet had time to dig into this deeper and do the required
> bisect work yet but when searching for similar reports I did find a
> report about elilo not being able to boot since kernel 2.6.30.
>
> =A0http://bugzilla.kernel.org/show_bug.cgi?id=3D14658
> =A0http://marc.info/?l=3Dlinux-kernel&m=3D125951310317648&w=3D4
>
> It doesn't look like the proposed patch actually fixed the issue.
> Either way that patch is now in 2.6.32 and yet it does not resolve the
> ramdisk loading error on my MPB5,4 (btw I'm using a 64bit kernel +
> EFI). I will try and do the bisect investigation but I'm still quite
> new to git+kernel.org repos so it may take me some time. Because
> 2.6.32 boots on a MBP4,1 I assume that there is something in 2.6.31+
> that does not like newer 64bit EFI Mac firmwares.
>
> Daire
>


