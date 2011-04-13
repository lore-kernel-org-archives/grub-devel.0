Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9vRD-0003Qv-R4
	for mharc-grub-devel@gnu.org; Wed, 13 Apr 2011 04:28:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9vR5-0003Ng-Q2
	for grub-devel@gnu.org; Wed, 13 Apr 2011 04:28:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9vQz-00038S-1h
	for grub-devel@gnu.org; Wed, 13 Apr 2011 04:28:27 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:55481)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9vQy-00037k-TF
	for grub-devel@gnu.org; Wed, 13 Apr 2011 04:28:21 -0400
Received: by wwb39 with SMTP id 39so332529wwb.30
	for <grub-devel@gnu.org>; Wed, 13 Apr 2011 01:28:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=bciKpJr6AShG9wIr7mrwWW69rXSTQavY2N/9jeotplg=;
	b=qnkZPSOgBbLXUeN1+dPzzrApDVTlYiDDpTKAztcX/jOocw9kg0i+Um4XYVU5PwIZF5
	lFElFgJcOywNkI/tkqt2YgugfPFF93x/gRu/1tMSqwrvd95AYG3rsZLHePQaHchCmg1q
	HUSjONoZcgbhpEcZhPmYRKc96nZJrl8mmMDoM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=tLpBhY0rpKTD7oWt4N9Zj62hHBm/Qfz4RWpITaQ9y6FWEiNYi9Sgas7GgKlJSk6xmh
	PdMwVPa+oJe3d9OYMi1OCW1gdok6+NbYDfGqnomV3Xup0s8ABV3X9qWUQSuBoInuNU4G
	JgZpBUaLyWEtHXmLPCiTN0lQ6KDKuu90sBOKA=
Received: by 10.227.201.8 with SMTP id ey8mr2409556wbb.200.1302683299745;
	Wed, 13 Apr 2011 01:28:19 -0700 (PDT)
Received: from debian.x201.phnet (etx-public-dock-84-dhcp.ethz.ch
	[82.130.81.84])
	by mx.google.com with ESMTPS id bs4sm177201wbb.18.2011.04.13.01.28.17
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 13 Apr 2011 01:28:18 -0700 (PDT)
Message-ID: <4DA55E8C.8080208@gmail.com>
Date: Wed, 13 Apr 2011 10:27:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Issues with grub.cfg
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>	<4DA3F9B4.8020001@gmail.com>
	<564F3238-231E-4F24-B186-FF4FABEDED0C@oracle.com>
In-Reply-To: <564F3238-231E-4F24-B186-FF4FABEDED0C@oracle.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5FE952D89ECC179264DF376D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Apr 2011 08:28:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5FE952D89ECC179264DF376D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.04.2011 01:41, Seth Goldberg wrote:
> It has been fixed and should boot fine with the latest opensolaris rele=
ase.
>
Inspection revealed that this problem was indeed fixed. However trouble
was -B console=3Dgraphics. What is expected from GRUB when -B
console=3Dgraphics ?=20
> On Apr 11, 2011, at 9:05 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
<phcoder@gmail.com> wrote:
>
>> On 12.04.2011 08:48, Harshit Jain wrote:
>>> 1) GRUB shell is able to detect the label 'rpool' for booting
>>> Openindiana. However, on selecting menuentry named 'Solaris' computer=

>>> reboots without giving any output.
>> This one is because of the bug in 32-bit Opensolaris kernel. I thought=

>> they already fixed it. Following patch will ignore bogus values in
>> multiboot header:
>>
>> =3D=3D=3D modified file 'grub-core/loader/i386/multiboot_mbi.c'
>> --- grub-core/loader/i386/multiboot_mbi.c       2010-09-29 21:51:12 +0=
000
>> +++ grub-core/loader/i386/multiboot_mbi.c       2010-12-18 13:31:58 +0=
000
>> @@ -101,7 +101,7 @@
>>                         "unsupported flag: 0x%x", header->flags);
>>     }
>>
>> -  if (header->flags & MULTIBOOT_AOUT_KLUDGE)
>> +  if (0)//(header->flags & MULTIBOOT_AOUT_KLUDGE)
>>     {
>>       int offset =3D ((char *) header - buffer -
>>                    (header->header_addr - header->load_addr));
>>
>>
>>
>> --=20
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5FE952D89ECC179264DF376D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2lXp8ACgkQNak7dOguQgmSTAEAhqUKvOjpNVb+klbL0WgH0rS2
EkmoSiDmTUFGeYVGPgoBAIY+bPGqzifubDm6xRHRLql6E5XYHH0/Gl99GuDIe7lQ
=ZC9A
-----END PGP SIGNATURE-----

--------------enig5FE952D89ECC179264DF376D--

