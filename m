Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PHPLN-0008HB-Aa
	for mharc-grub-devel@gnu.org; Sat, 13 Nov 2010 18:17:13 -0500
Received: from [140.186.70.92] (port=57331 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PHPLK-0008AM-L4
	for grub-devel@gnu.org; Sat, 13 Nov 2010 18:17:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PHPLJ-0003BZ-Ob
	for grub-devel@gnu.org; Sat, 13 Nov 2010 18:17:10 -0500
Received: from mail-ww0-f41.google.com ([74.125.82.41]:42222)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PHPLJ-0003BU-IJ
	for grub-devel@gnu.org; Sat, 13 Nov 2010 18:17:09 -0500
Received: by wwj40 with SMTP id 40so86893wwj.0
	for <grub-devel@gnu.org>; Sat, 13 Nov 2010 15:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=08ZEMhulYdTyMRLK7+ufZO4QUa/VJnGKZ59fRTsCRUo=;
	b=mUp3CuBqvHjE4HWFkgM/Br+Wao3eRWX8H2DHgyggCAjpwswBVSXXvksA0aN0pXN9kd
	brlJqB0BXJt6IgJdZHefHv4LnUx+8VVtW8/5UKGnZNLOWCTmXGGhwrczf0s5KZDc+8si
	gicwjYuen6jddMyCMAIrrFSY78ugpRdnRK4ZE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mPkXP8x+dAg7Jh3fJnbM1OmsDACITsqJWZGW62lGoBJ/lhYfXr1izX3ZzqdgBJYCPe
	gaLzmV7sJHHRoCFD3LHCoHFkm2DjRZEfQKCbWdDwQwXAeY2rzQgIZx+yAzTn4INcq6Da
	iYhi3y8xV2OmfeAcHGdHIsd/MawRajyqP4CDU=
MIME-Version: 1.0
Received: by 10.216.143.9 with SMTP id k9mr5083585wej.64.1289690228151; Sat,
	13 Nov 2010 15:17:08 -0800 (PST)
Received: by 10.216.63.201 with HTTP; Sat, 13 Nov 2010 15:17:08 -0800 (PST)
In-Reply-To: <AANLkTinJ28G1J+yFFEq-Nt9w6HcWG42ZYX2gCh=1msaC@mail.gmail.com>
References: <AANLkTinDNNi3-emidg50GX7Dn5GdciP+2bKVNPdQ04wQ@mail.gmail.com>
	<20101113003023.GR21862@riva.ucam.org>
	<AANLkTinJ28G1J+yFFEq-Nt9w6HcWG42ZYX2gCh=1msaC@mail.gmail.com>
Date: Sat, 13 Nov 2010 15:17:08 -0800
Message-ID: <AANLkTi=mV3gz3Ati+YLMwa5J+9gtC51R3VvJdePj-LCL@mail.gmail.com>
From: Adhyas Avasthi <adhyas@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Error in creating the EFI image for Grub2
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
X-List-Received-Date: Sat, 13 Nov 2010 23:17:11 -0000

Yep, I think the issue is in calling efi_call_4 which calls efi_wrap_4
for my build environment. This traps with kvm enabled, but does not
trap with kvm disabled. This probably has something to do with the
calling convention when kvm is enabled vs when it is disabled.

I would have assumed that on kvm enabled, the instructions get
executed directly on the host CPU. Not sure how that affects the
calling convention behavior for EFI. Note that I am building my EFI as
well using gcc on Linux, and not on Windows, if that makes any
difference.

Thanks,
Adhyas

On Sat, Nov 13, 2010 at 10:40 AM, Adhyas Avasthi <adhyas@gmail.com> wrote:
> Thanks for that Colin. It worked for me.
>
> I think I am close to root-causing the issue, I am facing in the VM.
> Basically, after making this call from grub_efi_allocate_pages in file
> kern/efi/mm.c, I never really return and get an x64 exception. My
> guess is that this may have something to do with either the calling
> convention we are using, or a mess up of the efi_system_table and
> efi_image_header parameters passed to the loader itself.
>
> status =3D efi_call_4 (b->allocate_pages, type, GRUB_EFI_LOADER_DATA,
> pages, &address);
>
> Debugging further to see where the issue may lie. Any pointers to help
> are most welcome.
>
> PS: The funny part is that I don't see this issue if I start the VM
> with -no-kvm option. I have no idea why, but at this point I don't
> really care for the no-kvm option.
>
> Thanks,
> Adhyas
>



--=20
Adhyas
********************************************************************
Two types have compatible type if their types are the same.
=A0 =A0 =97 ANSI C Standard, 3.1.2.6.
********************************************************************

