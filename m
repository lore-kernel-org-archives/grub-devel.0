Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pzv02-0001Ui-3Y
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2011 13:59:10 -0400
Received: from [140.186.70.92] (port=41777 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pzuzy-0001PA-GW
	for grub-devel@gnu.org; Wed, 16 Mar 2011 13:59:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pzuzx-0006kr-EH
	for grub-devel@gnu.org; Wed, 16 Mar 2011 13:59:06 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63051)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pzuzx-0006ki-8c
	for grub-devel@gnu.org; Wed, 16 Mar 2011 13:59:05 -0400
Received: by wwc33 with SMTP id 33so2167349wwc.30
	for <grub-devel@gnu.org>; Wed, 16 Mar 2011 10:59:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=r5escQz62Qaoa+Ry0YOb4809FUIbl51f5rYfVwAeAcg=;
	b=D8iHZJZqP9aEKB+MAGQODwp1MxTe7pElo8Du/a2n580iPfn+eLIAJ0X73aCwAIo3ds
	F+T3faDEpqdabu30DTRtqHV8SK2/avetNSeazZHBiTucwbQDDnlVMe3NA+Nm/JZKAgtF
	Joj1r4ZtK9AU4nMtMY16tXlEIGFmDlo58euUc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=lHxpFFNEzQCNS/q4gEk0lcEgoq+jk18IRsgGZ4Cf9Amoutkv3pn50cBJd3jyfmw/Hj
	Bma3rULhMhG0w2ueTmViY/wApQ6h0Y9M/lh4Gm8mRf/QjAm1QaNFra4f1PwW2NXgLPAJ
	rM8tGuzL/xuD7fJnbyBMsDJiVnc//lA02Octk=
Received: by 10.227.173.66 with SMTP id o2mr260768wbz.182.1300298344395;
	Wed, 16 Mar 2011 10:59:04 -0700 (PDT)
Received: from debian.x201.phnet (hg-public-dock-150-dhcp.ethz.ch
	[82.130.80.150])
	by mx.google.com with ESMTPS id h26sm106377wbc.8.2011.03.16.10.59.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 16 Mar 2011 10:59:02 -0700 (PDT)
Message-ID: <4D80FA5B.7010903@gmail.com>
Date: Wed, 16 Mar 2011 18:58:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>	<4D80D75C.9080007@gmail.com>
	<20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig53189381C63BEA246EDD7CCC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Subject: Re: How to debug 'out of disk' error.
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
X-List-Received-Date: Wed, 16 Mar 2011 17:59:07 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig53189381C63BEA246EDD7CCC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.03.2011 18:32, Lennart Sorensen wrote:
> On Wed, Mar 16, 2011 at 04:29:32PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>  =20
>> On 16.03.2011 16:13, Lennart Sorensen wrote:
>>    =20
>>> I am trying to figure out why grub2 (from Debian Squeeze) gives an 'o=
ut
>>> of disk' error when trying to boot from the HD after doing an install=
=2E
>>> It ends up at a grub rescue prompt, given it can't even read the disk=

>>> well enough to load the full grub.  Doing ls shows the disks, and I c=
an
>>> show the root directory of a partition, but anything further seems to=

>>> hit the same 'out of disk' error.
>>>
>>>  =20
>>>      =20
>> ls -l should show how big it thinks the disk is. Compare it with its
>> real size
>>    =20
>>> The system is a Compulab CM-iTC which uses an intel tunnelcreek atom
>>> (the new one) with a phoenix bios.  So far Compulab's response when t=
old
>>> it won't boot grub2 was "We know, but syslinux works fine.", which to=

>>> me is not a solution at all.  The same system also hangs the Linux 2.=
6.32
>>> kernel unless 'edd=3Doff' is added to the kernel command line.
>>>
>>>  =20
>>>      =20
>> Looks like int13 is borked. Perhaps it's borked in a way which prevent=
s
>> GRUB from detecting 13/42 function. You can try to force int13/42 by:
>> =3D=3D=3D modified file 'grub-core/disk/i386/pc/biosdisk.c'
>> --- grub-core/disk/i386/pc/biosdisk.c    2011-01-04 14:42:47 +0000
>> +++ grub-core/disk/i386/pc/biosdisk.c    2011-03-16 15:28:26 +0000
>> @@ -145,6 +145,8 @@
>>  {
>>    struct grub_bios_int_registers regs;
>> =20
>> +  return 1;
>> +
>>    regs.edx =3D drive & 0xff;
>>    regs.eax =3D 0x4100;
>>    regs.ebx =3D 0x55aa;
>>    =20
> So I now have some debug info:
>
> version=3D48
> total_sectors=3D156312576 C=3D16383 H=3D16 S=3D63
> error: hd0,msdos1 out of disk.
> Entering rescue mode...
> grub rescue>
>
> So version is returning something, and it is actually getting the disk
> size properly.  I wonder what else could cause the out of disk message
> then.
>
>  =20
Could you post the debug code you added?


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig53189381C63BEA246EDD7CCC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2A+lsACgkQNak7dOguQgl9ewD/YiSAkdPVDI+PFF6QNmW0npVa
ftuJVxEhXZ0U87NY6QsA/1HUdYrQYfL9B0FcirLbeyWzfi50d/YxdI08WnKxmXv1
=ZmvR
-----END PGP SIGNATURE-----

--------------enig53189381C63BEA246EDD7CCC--

