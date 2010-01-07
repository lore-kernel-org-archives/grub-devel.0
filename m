Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSvIm-0003aM-Ge
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 11:33:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSvIk-0003Y8-78
	for grub-devel@gnu.org; Thu, 07 Jan 2010 11:33:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSvIj-0003XD-A8
	for grub-devel@gnu.org; Thu, 07 Jan 2010 11:33:33 -0500
Received: from [199.232.76.173] (port=41649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSvIj-0003Wz-5D
	for grub-devel@gnu.org; Thu, 07 Jan 2010 11:33:33 -0500
Received: from gator297.hostgator.com ([74.53.228.114]:37046)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1NSvIi-00047O-LY
	for grub-devel@gnu.org; Thu, 07 Jan 2010 11:33:32 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=BEzJ2UhbCnfzKkcq2wpzLVaqfcuWZOEpbfS/f0keTASvuZSCKRmtcS1H+apDB8oxLs0x9CDE5uQztDJ6zhlV+Xp2eH6VCPac0uscdn7Lo+y+rX/oRhoJU3NMDUdSUIJU;
Received: from c-67-185-87-185.hsd1.wa.comcast.net ([67.185.87.185]:55381
	helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>) id 1NSvIf-0000kT-7K
	for grub-devel@gnu.org; Thu, 07 Jan 2010 10:33:29 -0600
Date: Thu, 7 Jan 2010 08:33:24 -0800
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20100107083324.18b34fc4@svelte>
In-Reply-To: <1262878076.11765.15.camel@fz.local>
References: <20100107195957.793f75e7@shiva.selfip.org>
	<20100107151345.GE3010@turki.gavron.org>
	<1262878076.11765.15.camel@fz.local>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/2r0wrtCMKbVcmXZ=PVpFjUG";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB 1.98 available in debian lenny, How to get fancy terminal ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 16:33:34 -0000

--Sig_/2r0wrtCMKbVcmXZ=PVpFjUG
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Thu, 07 Jan 2010 16:27:56 +0100
Felix Zielcke <fzielcke@z-51.de> wrote:

> Am Donnerstag, den 07.01.2010, 10:13 -0500 schrieb Chris Jones:
>=20
> The only docs about it that exist currently are the ones on Colin's
> site AFAIK:
> http://grub.gibibit.com/
> But they're outdated now, the theme format has been changed and
> Colin's current themes don't work anymore AFAIK

BTW, the theme document is also on the wiki at
<http://grub.enbug.org/ThemeFormat>.

I am about to build GRUB for testing again, from the experimental
branch, and I can migrate my example themes to the new format.  It
looks from the source like the changes are mostly related to allowing
proportional position/size specifications.

Regards,
Colin

--Sig_/2r0wrtCMKbVcmXZ=PVpFjUG
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAktGDNQACgkQokx8fzcGbYdOBQCfYz49czi2F2BVdHpKqQ/3SpK+
DKIAniLmhl7uRn7ODORz0riwuKH0efrD
=Sshu
-----END PGP SIGNATURE-----

--Sig_/2r0wrtCMKbVcmXZ=PVpFjUG--


