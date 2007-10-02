Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcjpC-0006pP-8a
	for mharc-grub-devel@gnu.org; Tue, 02 Oct 2007 11:38:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Icjp9-0006oa-Q9
	for grub-devel@gnu.org; Tue, 02 Oct 2007 11:38:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Icjp8-0006o0-0J
	for grub-devel@gnu.org; Tue, 02 Oct 2007 11:38:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Icjp7-0006nx-TI
	for grub-devel@gnu.org; Tue, 02 Oct 2007 11:38:13 -0400
Received: from mail.bestsolution.at ([81.16.98.99])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <udo.rader@bestsolution.at>) id 1Icjp7-0004B1-3Q
	for grub-devel@gnu.org; Tue, 02 Oct 2007 11:38:13 -0400
Received: from localhost (ogmios.bestsolution.at [81.16.98.100])
	by mail.bestsolution.at (Postfix) with ESMTP id 317C7460413;
	Tue,  2 Oct 2007 17:38:12 +0200 (CEST)
X-Virus-Scanned: BestSolution.at amavisd-new at bestsolution.at
Received: from mail.bestsolution.at ([81.16.98.97])
	by localhost (ogmios.bestsolution.at [81.16.98.100]) (amavisd-new,
	port 10026)
	with LMTP id POlnKmi5Xi77; Tue,  2 Oct 2007 17:38:05 +0200 (CEST)
Received: from [192.168.100.10] (heimdall.bestsolution.at [81.16.98.98])
	by mail.bestsolution.at (Postfix) with ESMTP id 0D05C46035C;
	Tue,  2 Oct 2007 17:38:05 +0200 (CEST)
From: Udo Rader <udo.rader@bestsolution.at>
To: "Schaefer, Heath" <hschaef@drs-ssi.com>
In-Reply-To: <9AD5A2A2CE8BAC4BA6C50584ED9D99DB727433@sscexch01.ssi.drs.master>
References: <9AD5A2A2CE8BAC4BA6C50584ED9D99DB727433@sscexch01.ssi.drs.master>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-ogkSFhOxbtPHr54PWaZW"
Organization: BestSolution.at EDV Systemaus GmbH
Date: Tue, 02 Oct 2007 17:38:01 +0200
Message-Id: <1191339481.5529.40.camel@athene.bestsolution.at>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0-2mdv2008.0 
X-Detected-Kernel: Linux 2.6 (newer, 1)
Cc: grub-devel@gnu.org
Subject: Re: a FAQ that probably isn't that trivial to answer ...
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
X-List-Received-Date: Tue, 02 Oct 2007 15:38:16 -0000


--=-ogkSFhOxbtPHr54PWaZW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

	On Tue, 2007-10-02 at 09:11 -0500, Schaefer, Heath wrote:
> I read your message in the grub digest...quite an interesting problem.
> I don=E2=80=99t know of a fix yet but I=E2=80=99ll be on the lookout.=20
>=20
> =20
>=20
> How many hard drives are in this system?
>=20
> What boot loader was on it before? (from your message it seems like
> grub legacy.)
>=20
> Did you compile grub2 yourself? Do you know what kind of
> options/modules were included? Was it the same or similar to your
> previous grub?

Thanks for your reply,

there is one drive (SATA-150) in this system (a laptop).

Before things went wrong I was using the grub legacy coming with ubuntu
gutsy (0.97-29) and I played with the grub2 coming from ubuntu as well
(grub2_1.95).

About the modules I'll have to check how ubuntu compiles the packages.

What I did now however was to repartition & reformat the disk and I can
finally boot the beast again :-)

Before I did so, I backed up the MBR and had the hope that I could
reproduce the freeze again, but instead the system was booting as
well ...

Yet what I see is that the restored partition table is different from
the one I originally had (all logical partitions are lost now) ...

So can it be that grub2 is doing some magic with the partition table?

> I am somewhat new to GRUB but I=E2=80=99ll help where I can.

Thanks anyhow :-)

--=20
Udo Rader

bestsolution.at EDV Systemhaus GmbH
http://www.bestsolution.at

--=-ogkSFhOxbtPHr54PWaZW
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)

iD8DBQBHAmXZuhFd84GLxP8RAuTBAKC5dYSM3OeelMg1AFHpOlFCmPUfcACff0vk
2+jkWUhWLGb51hxKdbMbmd8=
=KuLa
-----END PGP SIGNATURE-----

--=-ogkSFhOxbtPHr54PWaZW--



