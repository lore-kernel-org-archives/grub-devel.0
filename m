Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RR4uW-0005vk-Qm
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 11:34:00 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39434)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4uR-0005ue-07
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:33:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4uP-0003qx-Pd
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:33:54 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:43270)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RR4uP-0003qr-L2
	for grub-devel@gnu.org; Thu, 17 Nov 2011 11:33:53 -0500
Received: by eye4 with SMTP id 4so2520934eye.0
	for <grub-devel@gnu.org>; Thu, 17 Nov 2011 08:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=VqodhS/xQO9udP2NKtU6waCV9njRP6qORQCyouDu+XE=;
	b=DcSAiFwGQVbKz+fTPBTR2amGPZRSbQaZqHmvz0VXMObqRM/zY5iWlh/Ny1fIlubDge
	rb6azGVFgjdikqTjfOuSs7NpePHs/TieDnKyKiJ6GslYgU6Xk0mY8P14RqOpcuC2xgoz
	/ITYlJImV6+fqrs3GbUDlbRbZrmyPUctADww8=
Received: by 10.213.3.209 with SMTP id 17mr291568ebo.116.1321547631475;
	Thu, 17 Nov 2011 08:33:51 -0800 (PST)
Received: from debian.x201.phnet (63-232.197-178.cust.bluewin.ch.
	[178.197.232.63])
	by mx.google.com with ESMTPS id k13sm3686590fah.0.2011.11.17.08.33.49
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Nov 2011 08:33:49 -0800 (PST)
Message-ID: <4EC5376B.2000908@gmail.com>
Date: Thu, 17 Nov 2011 17:33:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move
	.org	backwards
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>	<4EC14160.5020404@gmail.com>	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>	<4EC458D4.2090602@gmail.com>	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>	<4EC4DE5B.4000405@gmail.com>	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>	<4EC53322.2070805@gmail.com>
	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>
In-Reply-To: <CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig39F99B92073074443C8B977B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Thu, 17 Nov 2011 16:33:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig39F99B92073074443C8B977B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.11.2011 17:30, Jeff Chua wrote:
> 2011/11/18 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m>:
>
>>> Can't find the "core.img" file. The rest of the files are attached.
>> core.img is in /boot/grub. I still was unable to reproduce. All of the=

>> files you sent are fine. Are you sure that your grub-mkimage and
>> grub-setup were updated?
>> Do you have an x86-64 or i386 system?
> Vladimir,
>
> It's x86-64 and grub-mkimage and grub-setup are updated as well.
>
> Something changed after Nov 14. I can compile the same source from
> download prior to Nov 14, and it works fine. Same compiler, same
> kernel, same environment. And I checked COMMAND_LINE_SIZE and on
> linux-3.x, it's not limited to 256 anymore.
>
have you cleaned your tree with bzr clean-tree --ignored and rerun
=2E/autogen.sh ?
> I use this to run grub.
>
>
>  # grub-install --force --no-floppy --boot-directory=3D/boot /dev/sda
>
> Thanks,
> Jeff
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig39F99B92073074443C8B977B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk7FN2sACgkQNak7dOguQgkBLgD9F9K3R0eCnuwsHZjDqpViFFYS
ZTK4SvvlcGdwdi/CP20A/i62CNmKnWjbRDona4plU2a7f/CVpTbjjhtfRj0eyM7e
=gUXw
-----END PGP SIGNATURE-----

--------------enig39F99B92073074443C8B977B--

