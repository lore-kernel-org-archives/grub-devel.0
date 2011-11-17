Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR68B-00032T-Tx
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 12:52:11 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR689-00031g-Fd
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:52:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR688-0002Sw-34
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:52:09 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:49364)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR687-0002Sn-TC
	for grub-devel@gnu.org; Thu, 17 Nov 2011 12:52:08 -0500
Received: by bke17 with SMTP id 17so2790960bke.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 09:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=1Z0mk8YY/FOB7YRYrhxZkdGWd3f8fHhbhz3Amdsq1/s=;
	b=C10evRjn4Abe6FQ0Jcbn91KfgMVGXN3K9sjpQBiQ0UP8KV86tvqNWj1dboGTBcme2+
	W4OSjRQqbte8LAxHuzNX00urV6nYYWY1lBzZdQyFUlsyHBdelqK5lWsRJPzmclaYnKYw
	c/Lq0SSzDDVFpZjDkeQMEL34TRzJOng5JOYmA=
Received: by 10.205.132.148 with SMTP id hu20mr26444903bkc.117.1321552326605; 
	Thu, 17 Nov 2011 09:52:06 -0800 (PST)
Received: from debian.x201.phnet (63-232.197-178.cust.bluewin.ch.
	[178.197.232.63])
	by mx.google.com with ESMTPS id y17sm2703895faa.22.2011.11.17.09.52.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 09:52:05 -0800 (PST)
Message-ID: <4EC549C2.7090701@gmail.com>
Date: Thu, 17 Nov 2011 18:52:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>	<4EC4DE5B.4000405@gmail.com>	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>	<4EC53322.2070805@gmail.com>	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>	<4EC5376B.2000908@gmail.com>
	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
In-Reply-To: <CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF7CE5315125E30818C2031B6"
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
X-List-Received-Date: Thu, 17 Nov 2011 17:52:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF7CE5315125E30818C2031B6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 18:40, Jeff Chua wrote:
> 2011/11/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>
>> have you cleaned your tree with bzr clean-tree --ignored and rerun
>> ./autogen.sh ?
> Vladimir,
>
> Just removed and do a clean download from
> http://bzr.savannah.gnu.org/r/grub/trunk/grub and run autogen.sh and
> configure and ended up getting stuck at "Loading GRUB".
>
I suppose make, sudo make install and sudo grub-install /dev/sdX as well.=

> Tried "grub-emu" and it runs fine, but on "real" pc, it doesn't run.
>
Does it work in qemu? (sudo qemu /dev/sda, be sure not to launch the OS
though)
> If I replace the whole grub-core directory with those from Nov 14, it
> works ok, and I see quite a few changes in there after Nov 14.
>
> Thanks,
> Jeff
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF7CE5315125E30818C2031B6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7FScIACgkQNak7dOguQgkI4wEAqUqUfuULcFU2v97HfHWEI3fy
COM9dsAAMxZ5FXK07tgA/2J5rMOlc5XK0R1ameFsFT3y3mr4m1DXEoeNJh8r45h5
=wDHp
-----END PGP SIGNATURE-----

--------------enigF7CE5315125E30818C2031B6--

