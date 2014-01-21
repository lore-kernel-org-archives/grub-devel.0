Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5dCG-0006t1-Me
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 10:25:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33004)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5dCA-0006mD-Ey
	for grub-devel@gnu.org; Tue, 21 Jan 2014 10:24:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5dC5-0004l6-B7
	for grub-devel@gnu.org; Tue, 21 Jan 2014 10:24:54 -0500
Received: from mail-qe0-x22c.google.com ([2607:f8b0:400d:c02::22c]:54857)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5dC5-0004l0-3B
	for grub-devel@gnu.org; Tue, 21 Jan 2014 10:24:49 -0500
Received: by mail-qe0-f44.google.com with SMTP id 1so7823029qee.31
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 07:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=QvWKReNT6Q0l7MpTr74mNV/EtnImG3hntf1yR9CPyhg=;
	b=hbJ/Rf8G9kFJbPElRS9VMUUuPFP2gEo0bt27ixc3ZccCkz5OSEIor9r/PYYhKfDcOh
	+UhmNjAMSSQtslsqHG1g6/1GgJJuwv2z2oUGP5nQaoUNMaIHfybr1pxHbkUtEZkiZA/E
	Rde4+K1zD+LEBvLUaS+DQfu0iEaZ2BGKzQMtrevFclk5QiBl+GFEOMqPStSi8mBAKK9M
	bSYWV3E4tiT7JPEPe4RTegRYjQWNwA2hIycd+RkDpIT7fnDJM8ye7t0XYoNDkmH4Galu
	ZwRTHYGD7uunpxGPT/GzPp0Qf+/CWyExvm5PJhfh2X/0A0vg+a0xEzuHHM/HpAXNQ4j5
	ykfA==
X-Received: by 10.224.26.143 with SMTP id e15mr37942749qac.3.1390317888657;
	Tue, 21 Jan 2014 07:24:48 -0800 (PST)
Received: from [10.0.0.14] (c-50-169-245-128.hsd1.nh.comcast.net.
	[50.169.245.128])
	by mx.google.com with ESMTPSA id z16sm7462843qab.3.2014.01.21.07.24.47
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 07:24:47 -0800 (PST)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_67604BE5-BC71-4093-A2C2-58E81E24F5F0";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <C0A879AD-B9CD-41EB-BE14-0C6B76A2FD30@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: [PATCH] Add linuxefi module
Date: Tue, 21 Jan 2014 10:24:46 -0500
References: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>
	<CAKCeAn_TnmttA=WZttFcpWgWprYK39YgEeRaRAHewm9p0FBg3g@mail.gmail.com>
	<20140121134357.GA11502@riva.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20140121134357.GA11502@riva.ucam.org>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::22c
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
X-List-Received-Date: Tue, 21 Jan 2014 15:24:58 -0000


--Apple-Mail=_67604BE5-BC71-4093-A2C2-58E81E24F5F0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Jan 21, 2014, at 8:43 AM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Mon, Jan 20, 2014 at 08:46:48PM -0500, SevenBits wrote:
>> On Monday, January 20, 2014, Lubomir Rintel <lkundrak@v3.sk> wrote:
>>> From: Matthew Garrett <matthew.garrett@nebula.com>
>>>=20
>>> This adds linuxefi module that provides a way to load Linux kernel
>>> and RAM disk image via EFI services with linuxefi and initrdefi
>>> commands, analogous to linux and initrd commands.
>>=20
>> Why? What's wrong with the standard linux and initrd commands? They =
work
>> just fine under UEFI.
>=20
> The background to this is that if conditions permit it's helpful to =
hand
> over to the kernel without calling ExitBootServices first, because it
> allows the kernel to do more of its own quirks handling.  If shim is
> present then it's used for signature verification first, since UEFI
> Secure Boot forbids executing unsigned code before ExitBootServices;
> although this patch is configured such that if shim is missing then no
> signature check is performed (which is probably reasonable for
> upstreaming).
>=20
> We're carrying this patch in Debian/Ubuntu too, although I had to
> disable it on i386_efi - I think it failed tests there.  It's a while
> since I checked, and that patch might be obsolete now.  I also have an
> additional fairly trivial patch to add more debugging printfs to
> linuxefi, which I could apply if this is accepted.
>=20
> I would be inclined to say that linuxefi should be essentially an
> internal implementation detail, and that linux should forward to
> linuxefi if appropriate.  I was never a particular fan of Matthew's
> approach of adding an entirely new set of commands for it, and we =
don't
> expose those in the configuration we generate in the Debian/Ubuntu
> packaging.

I would leave it separate, but I guess it doesn=92t really matter - let =
the project managers decide, after all - but I know that I prefer the =
ability to set my preferences one way or the other on issues like this =
rather than have the programmers decide for me. If GRUB users, be it end =
users or Linux distribution vendors, want to boot Linux in the way you =
describe, then let them with your patch, but I see no reason to force =
them to by making making it an =93implementation detail=94 when the =
traditional approach works just fine on UEFI.

>=20
> --=20
> Colin Watson                                       =
[cjwatson@ubuntu.com]
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_67604BE5-BC71-4093-A2C2-58E81E24F5F0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJS3pE/AAoJEFbRvtGxmFPE/EgH/Az0rC93E0mJU7eRoPIomSxw
X4V/Jb/bPgG2gcxZYWgk3fV4+g9cRIoW3MLMqj+Ev2HL5e0DzvUfET7lc1Awizjq
06xGNK4Kk5pILe/IbG/Xmow/RqZXyPabBstG3RcymgoiKbJ5kY4ARhZbbQqOeJp0
B0glEa2Dnl/cTfkV2TOA1ATCCes78bPFLo5OWF5VVdVHDB5vuDKAL95AeJXu2dMR
boQ03NHhsh5eGpLoujsQRE+IBoBXZd6PfoW5sEUc+5bC8NyYdd3CY/GGFF64MiKg
v5VCJFHacsKUVK+2eahkTMLqmshAK3lvGSULDfNDT911H7IeuFNvScItPBdgsn8=
=hO/G
-----END PGP SIGNATURE-----

--Apple-Mail=_67604BE5-BC71-4093-A2C2-58E81E24F5F0--

