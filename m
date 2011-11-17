Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQq8L-000567-K2
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2011 19:47:17 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59360)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQq8J-00055R-8F
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:47:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQq8I-00081C-4F
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:47:15 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:62562)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RQq8H-000818-TC
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:47:14 -0500
Received: by bke17 with SMTP id 17so1559122bke.0
	for <grub-devel@gnu.org>; Wed, 16 Nov 2011 16:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Xy8L7gT5AcfySivB7FPJNjn6B1Y6RSBLo02FgQ1O6vk=;
	b=DgKveWinaSt3q5OlOmo0G7p9mRqQrbBrNnKS/1MtPl/Ysb6ify8gR77eOwAbDrbtBb
	+mmUyXl4PujsKFSsiVq841do3aj4OaS0VKvZFL124CblxnF0E3EoEw3mGHm/mHguAD/C
	VgxqJsWukWE0jG8i3CQ71QMZTwcdKLf2TZwac=
Received: by 10.204.9.209 with SMTP id m17mr24320627bkm.101.1321490832752;
	Wed, 16 Nov 2011 16:47:12 -0800 (PST)
Received: from debian.x201.phnet (109-234.197-178.cust.bluewin.ch.
	[178.197.234.109])
	by mx.google.com with ESMTPS id w11sm373777fad.7.2011.11.16.16.47.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 16 Nov 2011 16:47:11 -0800 (PST)
Message-ID: <4EC4598C.50303@gmail.com>
Date: Thu, 17 Nov 2011 01:47:08 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>
	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>
	<4EC458D4.2090602@gmail.com>
In-Reply-To: <4EC458D4.2090602@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig358CB41F73380CE1B205F646"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Thu, 17 Nov 2011 00:47:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig358CB41F73380CE1B205F646
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 01:44, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 17.11.2011 01:29, Jeff Chua wrote:
>> 2011/11/15 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.c=
om>:
>>> On 14.11.2011 15:46, Jeff Chua wrote:
>>>> I'm getting this error trying to compile grub2 from bzr. The bzr pul=
l
>>>> prior to Nov 11 compiled ok.
>>>>
>>> Try increasing
>>> #define GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_PART 0x6e0
>>> in include/grub/offsets.h, but keep it divisible by 8 and don't incre=
ase
>>> too much.
>> Vladimir,
>>
>> I increased from 0x6e0 to 0x7f0 (the smallest that works)
> Ouch, that's vast difference
>>  so it
>> compiled without any problem. Booted and it's stuck at the very first
>> grub notification "grub ...".
> Make sure that you don't try to use old grub-setup with new images or
> vice-versa.
In particular running grub-install from build directory w/o make install
will attempt to use outdated utils.
>  Also another possible trouble is gcc adding unexpected
> sections. Can you submit your lzma_decompress.image?
>> Jeff
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig358CB41F73380CE1B205F646
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7EWYwACgkQNak7dOguQgm3OgEApgZcRTGj/eHrX//4R7jGAOE/
jlkC+Ct/iZDAyEI3X4oA/1JQvO0X1cAk7zxWbO5rxR/74QsNVOOEGqNknhsM/rdz
=EzhL
-----END PGP SIGNATURE-----

--------------enig358CB41F73380CE1B205F646--

