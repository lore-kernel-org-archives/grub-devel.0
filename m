Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8uB0-0005nY-7U
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 14:22:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35461)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c8uAx-0005kc-Fl
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:22:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c8uAt-0004eB-DP
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:22:47 -0500
Received: from mx2.suse.de ([195.135.220.15]:60861)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1c8uAt-0004dy-6h
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:22:43 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id E7CD3AAC8;
	Mon, 21 Nov 2016 19:22:41 +0000 (UTC)
Content-Type: text/plain;
	charset=iso-2022-jp
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2] efi: Move fdt helper into own file
From: Alexander Graf <agraf@suse.de>
X-Mailer: iPhone Mail (14B100)
In-Reply-To: <4a6712d2-8f20-05cc-30a2-689dfac13ea1@gmail.com>
Date: Mon, 21 Nov 2016 20:22:41 +0100
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	leif.lindholm@linaro.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5B39D505-9576-4A4C-B108-C0B0BE9FB7ED@suse.de>
References: <1479741782-125672-1-git-send-email-agraf@suse.de>
	<4a6712d2-8f20-05cc-30a2-689dfac13ea1@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Mon, 21 Nov 2016 19:22:48 -0000



> Am 21.11.2016 um 20:10 schrieb Andrei Borzenkov <arvidjaar@gmail.com>:
>=20
> 21.11.2016 18:23, Alexander Graf =1B$B'a'Z'j'V'd=1B(B:
>> We only support FDT files with EFI on arm and arm64 systems, not
>> on x86. So move the helper that finds a prepopulated FDT UUID
>> into its own file and only build it for architectures where it
>> also gets called.
>>=20
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>=20
>> ---
>>=20
>> v1 -> v2:
>>=20
>>  - Remove unused header includes
>> ---
>> grub-core/Makefile.core.def |  2 ++
>> grub-core/kern/efi/fdt.c    | 44 ++++++++++++++++++++++++++++++++++++++++=
++++
>> grub-core/kern/efi/init.c   | 22 ----------------------
>> include/grub/efi/efi.h      |  2 ++
>> 4 files changed, 48 insertions(+), 22 deletions(-)
>> create mode 100644 grub-core/kern/efi/fdt.c
>>=20
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>> index 21ad0dd..2dfa22a 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -212,8 +212,10 @@ kernel =3D {
>>=20
>>   arm_efi =3D kern/arm/efi/init.c;
>>   arm_efi =3D kern/arm/efi/misc.c;
>> +  arm_efi =3D kern/efi/fdt.c;
>>=20
>>   arm64_efi =3D kern/arm64/efi/init.c;
>> +  arm64_efi =3D kern/efi/fdt.c;
>>=20
>>   i386_pc =3D kern/i386/pc/init.c;
>>   i386_pc =3D kern/i386/pc/mmap.c;
>> diff --git a/grub-core/kern/efi/fdt.c b/grub-core/kern/efi/fdt.c
>> new file mode 100644
>> index 0000000..f74d505
>> --- /dev/null
>> +++ b/grub-core/kern/efi/fdt.c
>> @@ -0,0 +1,44 @@
>> +/* fdt.c - EFI Flattened Device Tree interaction */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2006,2007  Free Software Foundation, Inc.
>> + *
>=20
> What about this one? This is new file so it should be 2016.

As mentioned in the v1 reply, it's a split of an existing file, so no new co=
pyright was created. If you take a book and rip it in half, copyright doesn'=
t suddenly change either.


Alex



