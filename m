Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OaQIq-0001H1-CB
	for mharc-grub-devel@gnu.org; Sun, 18 Jul 2010 05:36:56 -0400
Received: from [140.186.70.92] (port=55437 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OaQIn-0001Gp-6P
	for grub-devel@gnu.org; Sun, 18 Jul 2010 05:36:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <thomas@duboucher.eu>) id 1OaQIl-0002Lj-L0
	for grub-devel@gnu.org; Sun, 18 Jul 2010 05:36:53 -0400
Received: from smtp21.services.sfr.fr ([93.17.128.2]:35987)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <thomas@duboucher.eu>) id 1OaQIl-0002Lf-Gh
	for grub-devel@gnu.org; Sun, 18 Jul 2010 05:36:51 -0400
Received: from filter.sfr.fr (localhost [127.0.0.1])
	by msfrf2108.sfr.fr (SMTP Server) with ESMTP id 4FFB1700009A
	for <grub-devel@gnu.org>; Sun, 18 Jul 2010 11:36:49 +0200 (CEST)
Received: from [192.168.0.4] (227.241.93-79.rev.gaoland.net [79.93.241.227])
	by msfrf2108.sfr.fr (SMTP Server) with ESMTP id 2497B7000099
	for <grub-devel@gnu.org>; Sun, 18 Jul 2010 11:36:48 +0200 (CEST)
X-SFR-UUID: 20100718093649149.2497B7000099@msfrf2108.sfr.fr
Message-ID: <4C42CB2D.1080003@duboucher.eu>
Date: Sun, 18 Jul 2010 11:36:45 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; fr;
	rv:1.9.1.10) Gecko/20100512 Thunderbird/3.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTim9k8JPgeFy9HQ9wkReHkk6aE6oAbmb_zkpc2ZI@mail.gmail.com>
In-Reply-To: <AANLkTim9k8JPgeFy9HQ9wkReHkk6aE6oAbmb_zkpc2ZI@mail.gmail.com>
X-Enigmail-Version: 1.0.1
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Encrypted boot partition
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
X-List-Received-Date: Sun, 18 Jul 2010 09:36:54 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Le 18/07/2010 10:45, James Courtier-Dutton a =C3=A9crit :
> Hi,
>=20
> Is there any encryption support in grub?
>=20
> Summary:
> Permit grub boot menu to be in LUKS encrypted partition.
>=20
> Kind Regards
>=20
> James
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>=20

	There was a patch that added LUKS support to Grub2[1] that I've been
using for some time, but it's a little old now. ;)

	Thomas.

[1] http://michael.gorven.za.net/cgi-bin/hgwebdir.fcgi/grub/luks-old/
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkxCyy0ACgkQBV7eXqefhqgIMgCeLcNqSiXxV5ddlwb69mEgtzqV
0QwAniqUWN7D329isnjS8c7AXOxYudnr
=3DuD2B
-----END PGP SIGNATURE-----


