Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdrqn-0007pN-SK
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:33:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdrqm-0007p1-AG
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:33:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdrql-0007oc-U3
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:33:40 -0400
Received: from [199.232.76.173] (port=34582 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdrql-0007oZ-PG
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:33:39 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:50442 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1Mdrql-00021G-3H
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:33:39 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 4D3547E270;
	Wed, 19 Aug 2009 22:33:37 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; s=alpha; bh=1uxEwdGGxCWwFPg76p6qMzec2jM=; b=138ktq
	iyU3o+FXHG5YiLRH9zJDKH/R6/4tKHwRY01fO9ikVX6Aj2UWD6Y2TJ3BIiMCac9g
	WtMVFHYF/ioC3kl+Sc/qR3rLL+i99TYuQleW02RMjV22/pLBrWFfb+aBNC53VJyY
	Zs0hYHrwJCrwNU0RDqVHPxLxQFKcKXbjXWABU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=date:from
	:to:subject:message-id:references:mime-version:content-type
	:in-reply-to; q=dns; s=alpha; b=ngoGqbmkLxs1qSnKNmuOiBx7zZx6JkJJ
	jroWlthJRD/MU8/mA96RbO1YHh5oBUXuo6ONAIztzZ2aLwkh4f+7VJjuXmhIli/K
	kD5bcCDoBe8KEv/Y7AadwY0r3aQzPQgVtIyWfDkYPuANmXvmFezwo/IyqFWX0xN5
	agTIIu7+XGE=
Received: by mail.mene.za.net (Postfix, from userid 1000)
	id 404127E41C; Wed, 19 Aug 2009 22:33:37 +0200 (SAST)
Date: Wed, 19 Aug 2009 22:33:37 +0200
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819203336.GI3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>
	<200908191425.29202.michael@gorven.za.net>
	<20090819144232.GD4210@thorin>
	<20090819201645.GH3561@mammon.mene.za.net>
	<d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="QDd5rp1wjxlDmy9q"
Content-Disposition: inline
In-Reply-To: <d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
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
X-List-Received-Date: Wed, 19 Aug 2009 20:33:40 -0000


--QDd5rp1wjxlDmy9q
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 19, 2009 at 10:27:59PM +0200, Vladimir 'phcoder' Serbinenko wro=
te:
>>> Since we're going to say no anyway, there's no reason to do it=20
>>> later. =A0The
>>> longer we wait the stronger they'll be, and the more difficult for us to
>>> reject their unreasonable demands.
>>
>> Because there are valid use cases that aren't about restricting the owne=
r's
>> freedom.
>Yes but the cost is too high. And few people who really need high
>security can afford coreboot motherboard.

Your coreboot solution isn't really feasible. The flashed BIOS would=20
contain a checksum of the bootloader, which means that you can't change=20
the bootloader once the BIOS is flashed. Since the bootloader contains a=20
checksum of the kernel, you can't change the kernel either.

-- http://michael.gorven.za.net/
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--QDd5rp1wjxlDmy9q
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAEBAgAGBQJKjGGgAAoJEIOxIz1l+OmhbikP/RhE5ToVXuBjPxolIbTQVOVM
5SbmeCDA8Uu6H0eB4VoISxjJZ5hySObOMuDRjGua2ABfqxfxE8+yQARzbtaBq6tn
COPWFoc8hMlcq1JptwsM16R+Qe2inM0Lp/Zew6npLVRWHv1ouQUsiRDp3QiWFVwQ
ao+U+WfG532mDMgDlyPRamflsBxtzmg+Eb0v26OBAzh6T+k5bBAWUmbFo+iKfhp8
pnb1j0YUxBxuOHsfQBlDytAwRzNoB4u7MP86LFwjoilo+xaCIw/7wLwq8GRfASEX
gspgrL0vKUErxHGAYSLNkOW/DfUj82GTKO6NXEiqA7b9jMCIdNiz7CanbZQun+qK
EICT1mB8FmWsqYjJJI+I5f1K12TQJGy/VWAejs9M/JUZA1dCPSF1q0jxtNEOluOO
O+4+mJ8zzzt22A+p9RbANR34ix/5zG4z4T9erBqt6/+36b8FYNTth7z6S8qksW4V
rzS76UMhSydNItFfAEgkywWI1TDrGxFcynY9vncdFiOBKFf/vIFbzJdYA1FRL5PT
j5+0pZ8WbqokjqeLNOXYSOt/kMSRFuA1goL+io3aBMNajire55j+Ff5rKZ1PmamJ
8xArEgEMvoLX09FamxQ0BCcB1XPNDBzZ4sby+uTORic+h7YkKMiAkK8Rv78nOHmc
f3Y/7dZtLqEUSEF9Eq6L
=T4Gi
-----END PGP SIGNATURE-----

--QDd5rp1wjxlDmy9q--


