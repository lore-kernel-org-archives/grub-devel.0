Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdsEU-0001cs-3I
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:58:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdsER-0001c4-TA
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:58:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdsEM-0001aS-LJ
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:58:07 -0400
Received: from [199.232.76.173] (port=44808 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdsEM-0001aP-Iw
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:58:02 -0400
Received: from vader.rez-gif.supelec.fr ([160.228.154.1]:58988)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1MdsEL-0006sE-Rv
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:58:02 -0400
Received: from localhost (localhost [127.0.0.1])
	by vader.rez-gif.supelec.fr (Postfix) with ESMTP id 2ACCF2C6A7F
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 22:57:55 +0200 (CEST)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from vader.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (vader.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id mt7xXq4OYZde for <grub-devel@gnu.org>;
	Wed, 19 Aug 2009 22:57:52 +0200 (CEST)
Received: from [127.0.0.1] (duboucher2.rez-gif.supelec.fr [160.228.159.225])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by vader.rez-gif.supelec.fr (Postfix) with ESMTPS id 25CE02C6A73
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 22:57:51 +0200 (CEST)
Message-ID: <4A8C674E.4020401@duboucher.eu>
Date: Wed, 19 Aug 2009 22:57:50 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.22 (Windows/20090605)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A8BDB5B.5000407@labri.fr>
	<4A8C2970.5070200@duboucher.eu>	<d7ead6de0908191004o5b9ba94ia05319d81f1208a8@mail.gmail.com>	<4A8C40CB.5020209@duboucher.eu>	<d7ead6de0908191137p515fb213s6ae3504e26e5b86c@mail.gmail.com>	<4A8C4F85.80102@duboucher.eu>	<d7ead6de0908191228g7f1d30f7m474301616fe8539b@mail.gmail.com>	<4A8C5CF7.9090408@duboucher.eu>	<d7ead6de0908191322g2d00583el6d5087d24fe980c2@mail.gmail.com>	<4A8C6293.7030102@duboucher.eu>
	<a5d587fb0908191342g6149980y29690c33edd6da2d@mail.gmail.com>
In-Reply-To: <a5d587fb0908191342g6149980y29690c33edd6da2d@mail.gmail.com>
X-Enigmail-Version: 0.95.7
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Aug 2009 20:58:08 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Michal Suchanek a =C3=A9crit :
>>> Without threat model we're speaking placebo.
>>>
>> Stoned Bootkit?
>=20
> Coreboot can prevent that as well as TPM can.
>=20

Coreboot can be "stoned" as easily as your MBR since you can easily
rewrite the MBR from the software. On MB that does not support online
overwriting, you may require physical access (but since you already have
to do some dirt work to replace your RO BIOS, that is not really difficul=
t).

> Any threat model which shows the advantage of TPM?
>=20
> Thanks
>=20
> Michal

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkqMZ04ACgkQBV7eXqefhqheswCgmq2li5PD64osiSJROj9Db1iI
ZYAAoK4bgTrOivSSjzHufIWvDlCzO/OF
=3DSmrd
-----END PGP SIGNATURE-----


