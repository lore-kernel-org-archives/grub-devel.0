Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2Iso-0005d2-Td
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2016 10:20:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35760)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c2Ism-0005bn-TR
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:20:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c2Isl-0007g9-IQ
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:20:44 -0400
Received: from mail-qk0-x233.google.com ([2607:f8b0:400d:c09::233]:33725)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c2Isl-0007fX-Dy
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:20:43 -0400
Received: by mail-qk0-x233.google.com with SMTP id x190so56915533qkb.0
	for <grub-devel@gnu.org>; Thu, 03 Nov 2016 07:20:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=Mwk7ghYRao5loKZsTvsvOscVMOsB2pi/kE5yhrbrsXI=;
	b=EkfpUgPQ9Y2bBqTqskx256Khq+1KoHtG17KlF3czbCQ3BJpZmDOiQ18zVQxOmS0i6W
	mxS6aGObNGnOgIGiYYsI1z+wwlrAp3a809T22DxA2wdf/9OzXrLZxSpo8qqO2R9twIFA
	a8cTcwo1U8qUZzynwLXl5gnB3+2CHVx7dwfl4vJGtE7NfqdRRWAv9z/wKwczgYX/L7c6
	S0VFPyw96HILWgRXtFIEiKN17PyK27tsat+V4LrXS7CrHNJenwDX7ko3eArAG11wdMtM
	IjZ1Woabn9uVUbgi1Ffgm7NBO7R6MK7ZEh6Uvombl+zK6fSyVnp5Sm6mwNFFrOcsdsrp
	n9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=Mwk7ghYRao5loKZsTvsvOscVMOsB2pi/kE5yhrbrsXI=;
	b=JRzxYjAgt8Eu3bFQvRs6WM7ERERnZVE5sU4ePjjIZ6pToOQLDSshSYzrMRjA/2bPkF
	QgGblXXTuN4F9GGO6a0D5GSSRtUacLKLZniKzGJaKfUUIdM1nPtecrksBDNmKg6nWb8O
	BJ7Q6XTy9UrNwEeWOBSWgoYj+F/5jD03EIISDvdRoelrAWNWU0vJG8HRL8uGRS0ubwfz
	7g5moyBL+1vp9WotaeaEphTOIkz9jGKZrm44baa/6vxuEoua8paohbLhmxDZnGqlZeHZ
	n1lp4CpO6D4cllINOGKBVav19cnRBLuzfLFhAr2sEmuuZjcBkk+VE0iTmW3ESrN/alsE
	3exQ==
X-Gm-Message-State: ABUngvcQxGU8COX4CD+tVOuyNQ2QVpzh4t1U7G2O5mUh1BdE5CuNwAC/SOWUcV7X0pLrLD8lFis0jyk3ig+KzQ==
X-Received: by 10.55.167.88 with SMTP id q85mr7917566qke.61.1478182842616;
	Thu, 03 Nov 2016 07:20:42 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.46.216 with HTTP; Thu, 3 Nov 2016 07:20:41 -0700 (PDT)
In-Reply-To: <20161102143151.GB21819@router-fw-old.local.net-space.pl>
References: <da42e042-7658-b480-4cc6-a9f217cb6e72@gmail.com>
	<20161102143151.GB21819@router-fw-old.local.net-space.pl>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Thu, 3 Nov 2016 17:20:41 +0300
Message-ID: <CAA91j0W2Vn-6AEO48hus4Ai6yPqfrN8g6LTbJuUwUORgohcTVw@mail.gmail.com>
Subject: Re: [RFD] match kernel and modules at run time
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Nov 2016 14:20:46 -0000

=D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhone

>> 2 =D0=BD=D0=BE=D1=8F=D0=B1. 2016 =D0=B3., =D0=B2 18:31, Daniel Kiper <dk=
iper@net-space.pl> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):
>>
>> On Sat, Oct 29, 2016 at 09:54:24AM +0300, Andrei Borzenkov wrote:
>> Distributions are usually using some distro-specific means to record
>> bootloader location for future updates (like debconf,
>> /etc/default/grub_installdevice or similar). Unfortunately those means
>> are not widely known; but it is very easy to hit Internet post that
>> recommends "grub-install /dev/sda" as ultimate grub repair tool.
>>
>> The problem is that this will work ... until next grub update. Then -
>> depending on bootloader location recorded in distro configuration
>> database - core.img used for booting starts to diverge from modules in
>> /boot/grub. With unpredictable effects.
>
> Hmmm... IIRC, modules are always updated when install happens. If it
> is true then this should not be a problem. Am I right?

Originally core.img is written to sda1 and modules to /boot/grub. They
match. Then user runs grub-install /dev/sda - they still match. Now
grub package is updated and package scripts write new core.img to sda1
and new modules to /boot/grub. They do not match /dev/sda anymore -
but for booting core.img from /dev/sda is used. And this is not
updated.


>> Last confirmed example is here:
>>
>> https://forums.opensuse.org/showthread.php/520709-Opensuse-13-2-Howto-se=
t-password-for-single-user-mode-in-grub2?p=3D2797852#post2797852
>
> AIUI, this is more about password issue...

Wrong link, sorry. Here is the right one

https://forums.opensuse.org/showthread.php/520421-Grub-throwing-a-quot-erro=
r-no-symbol-table-quot?p=3D2797849#post2797849

>> Anyone thinks this is a problem (I obviously do)?
>
> I agree to some extent.
>
>> I see several possible steps to mitigate it.
>>
>> 1. Define grub install locations in /etc/default/grub and use them by
>> grub-install. This way distributions can converge on using it, which
>> makes grub-install more safe.
>
> I think that we should store default install options there too. Then if
> somebody calls grub-install without arguments it should get all config
> data from /etc/default/grub. Otherwise it should care about command
> line arguments.
>
>> Cons - users will still hit Internet articles that recommend explicit
>> device names years from now.
>
> IMO, we should not care a lot about that.
>
>> 2. Use some form of checksum and verify it during module load. Similar
>> to what Linux kernel does.
>>
>> Pros - guarantees that module built for different kernel will fail to
>> load, making it obvious instead of crashing in unpredictable way later.
>
> We should have two options: fail or warn.
>
>> Cons - likely increases core size; and platform most susceptible to this
>> issue is also one most sensitive to core size.
>
> Why? I have a feeling that we have some hashing functions there. Addition=
ally,

This needs extra code to match hashes; this needs storing hashes
somewhere, probably both in modules and in core.img. All of this adds
up to size, which is already very tight to 32K limit for legacy MBR
layout even with the most basic requirements (no layered storage, ext2
as /boot/grub).

> I think that we can store hashes in modules. They should be generated usi=
ng
> version number (or something like that; core.img hash?) stored in core.im=
g and
> contents of a given module. Does it make sense in general? Of course the =
details
> should be worked out. Or stolen from somewhere... ;-))) Linux?
>
>> 3. Variant of 3 - generate single random number on every build.
>>
>> Cons - reproducible builds; will block module loading even if they are
>> binary compatible.
>
> No, please, this way we would not be able, or at least it would be
> complicated, to rebuild the same binary version.
>
> Daniel

