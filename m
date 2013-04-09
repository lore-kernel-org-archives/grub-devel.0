Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UPWgP-00075s-GQ
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2013 07:25:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:32890)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWgJ-0006x0-W4
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:25:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWgI-0000p5-7M
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:25:43 -0400
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:58247)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UPWgI-0000oo-0Y
	for grub-devel@gnu.org; Tue, 09 Apr 2013 07:25:42 -0400
Received: by mail-ea0-f181.google.com with SMTP id z10so2832472ead.40
	for <grub-devel@gnu.org>; Tue, 09 Apr 2013 04:25:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=IErthFBPetn/EeIo+ACvfooWMieoGz8MTjO8VhPoh8o=;
	b=CpZDTilvWU1DpYsAq0fTnExUm4buTs9W2SIdqpR8jupwxWl3opN3WJ9hbq2wyRsrN8
	/iGc93IYyFYjyNLVtMIYFOcxjZvtfaYs1HH+0ZJIrTSB54GsjXrssQImgH1RbHNatiQp
	mdqrkUwTLM0IuXVvzu8k6/08yMoNV8HVAJ0yICJTU7U7EJNXGWWbLg5mZyO5ln+Nd2M3
	huUoOvWrhj8P9dWqM+xy5HirRBhtW4CjE8VZeS6BR04TOLYXXRHcQa2Q3jM0f+3qDRv2
	JnWNAqzJa4ZO8YqvLBLqH6cyKuzZeHguyYy8mlQpCYQNJF7nkYi8gfoLseMPXXe++G+o
	5t8w==
X-Received: by 10.15.99.201 with SMTP id bl49mr45367654eeb.43.1365506741118;
	Tue, 09 Apr 2013 04:25:41 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id f47sm37401401eep.13.2013.04.09.04.25.40
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 09 Apr 2013 04:25:40 -0700 (PDT)
Message-ID: <5163FAA6.1000308@gmail.com>
Date: Tue, 09 Apr 2013 13:25:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add elfXX.c as extra_dist to grub-core/Makefile.core.def
References: <1365279753-4915-1-git-send-email-arvidjaar@gmail.com>
	<20130409065822.156b669f@opensuse.site>
In-Reply-To: <20130409065822.156b669f@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD1236BE9582618F1B0CE7D56"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Tue, 09 Apr 2013 11:25:46 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD1236BE9582618F1B0CE7D56
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.04.2013 04:58, Andrey Borzenkov wrote:

> =D0=92 Sun,  7 Apr 2013 00:22:33 +0400
> Andrey Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> [  327s] gcc -E -DGRUB_LST_GENERATOR -Dgrub_fs_register=3DFS_LIST_MARK=
ER -Dgrub_video_register=3DVIDEO_LIST_MARKER -Dgrub_parttool_register=3DP=
ARTTOOL_LIST_MARKER -Dgrub_partition_map_register=3DPARTMAP_LIST_MARKER \=

>> '-Dgrub_term_register_input(...)=3DINPUT_TERMINAL_LIST_MARKER(__VA_ARG=
S__)' '-Dgrub_term_register_output(...)=3DOUTPUT_TERMINAL_LIST_MARKER(__V=
A_ARGS__)' '-Dgrub_register_command(...)=3DCOMMAND_LIST_MARKER(__VA_ARGS_=
_)' '-Dgrub_register_extcmd(...)=3DEXTCOMMAND_LIST_MARKER(__VA_ARGS__)' '=
-Dgrub_register_command_p1(...)=3DP1COMMAND_LIST_MARKER(__VA_ARGS__)' \
>> -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W -I../../include -=
I../include  -DGRUB_MACHINE_EFI=3D1 -DGRUB_MACHINE=3DX86_64_EFI -DGRUB_TA=
RGET_CPU_X86_64=3D1 -m64 -nostdinc -isystem /usr/lib64/gcc/x86_64-suse-li=
nux/4.7/include -DGRUB_FILE=3D\"kern/elf.c\" -I. -I../../grub-core -I.. -=
I../.. -I../../include -I../include -I../../grub-core/lib/libgcrypt-grub/=
include -I../../grub-core/lib/libgcrypt-grub/src/     ../../grub-core/ker=
n/elf.c > elf.marker.new || (rm -f elf.marker; exit 1)
>> [  327s] ../../grub-core/kern/elf.c:132:19: fatal error: elfXX.c: No s=
uch file or directory
>>
>=20
> Ping. This makes it impossible to compile from dist tarball.

Pong? It's already committed

>=20
> I wish we had something like extra_deps instead (to correctly trigger
> make when included file changes) but I'm not yet sure about proper make=

> magic.
>=20
>> Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
>>
>> ---
>>  ChangeLog                   | 5 +++++
>>  grub-core/Makefile.core.def | 2 ++
>>  2 files changed, 7 insertions(+)
>>
>> diff --git a/ChangeLog b/ChangeLog
>> index 9163911..486271b 100644
>> --- a/ChangeLog
>> +++ b/ChangeLog
>> @@ -1,3 +1,8 @@
>> +2013-04-07  Andrey Borzenkov <arvidjaar@gmail.com>
>> +
>> +	* grub-core/Makefile.core.def: Add kern/elfXX.c to elf module
>> +	as extra_dist.
>> +
>>  2013-04-06  Andrey Borzenkov <arvidjaar@gmail.com>
>> =20
>>  	* conf/Makefile.extra-dist (EXTRA_DIST): Add
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def=

>> index 4b4c024..fece882 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -1316,6 +1316,8 @@ module =3D {
>>  module =3D {
>>    name =3D elf;
>>    common =3D kern/elf.c;
>> +
>> +  extra_dist =3D kern/elfXX.c;
>>  };
>> =20
>>  module =3D {
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigD1236BE9582618F1B0CE7D56
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFj+q4ACgkQNak7dOguQgnNeAD8CrYHJpIvsyCoii9hY7aIIbiA
7FTV8JDEOnV5Ld8+hj8BALTiNBo7aGFXQWkkYLO/DGwKuvrzLj/gbIj+Yzugovs/
=aLO9
-----END PGP SIGNATURE-----

--------------enigD1236BE9582618F1B0CE7D56--

