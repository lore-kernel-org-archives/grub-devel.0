Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gtfsn-0000ha-Mk
	for mharc-grub-devel@gnu.org; Mon, 11 Dec 2006 02:47:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gtfsl-0000fR-Oe
	for grub-devel@gnu.org; Mon, 11 Dec 2006 02:47:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gtfsl-0000f7-11
	for grub-devel@gnu.org; Mon, 11 Dec 2006 02:47:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gtfsk-0000f4-Tw
	for grub-devel@gnu.org; Mon, 11 Dec 2006 02:47:26 -0500
Received: from [206.190.53.34] (helo=smtp109.plus.mail.re2.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1Gtfsk-0005N0-V8
	for grub-devel@gnu.org; Mon, 11 Dec 2006 02:47:27 -0500
Received: (qmail 90753 invoked from network); 11 Dec 2006 07:47:25 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:X-YMail-OSG:From:To:Subject:Date:User-Agent:References:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id;
	b=IRsYZqI6u95haVyTNRv0xLPeN1GAEvgr57XlribbzMPYbVnCYgk3Z1mgwPFWbdnQYqPWiz6dgCdMXohDafZFs0CN8EVHzlVypRLLUTuX5OHZ6HlN+37f8lT37Nj2ZmKnT8ajgA7wrH2D8YDE4qvKssbe5zz+/susIZA8Nt40Hc4=
	; 
Received: from unknown (HELO x2) (subdino2004@90.18.86.174 with plain)
	by smtp109.plus.mail.re2.yahoo.com with SMTP; 11 Dec 2006 07:47:25 -0000
X-YMail-OSG: ZB2qVVMVM1mrUGeeqfJx6.i5y47ldU0DN1OFKoywrjBvJoIrtg5yQcHxEbxOP1b.T8MujVBNVephO1hENecmJnZJPSdYamoXOmRg9blzU_eXR0JNNlnWHpdTBt46Qta05ckgDgRTlJcPmtY-
From: Vincent Pelletier <subdino2004@yahoo.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 11 Dec 2006 08:47:17 +0100
User-Agent: KMail/1.9.5
References: <20061204144520.GL3690@schottelius.org>
	<200612052046.53034.okuji@enbug.org>
In-Reply-To: <200612052046.53034.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2229021.GUrE7nm94G";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200612110847.23864.subdino2004@yahoo.fr>
Subject: Re: GRUB2 - testing report, hppa support?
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
X-List-Received-Date: Mon, 11 Dec 2006 07:47:28 -0000

--nextPart2229021.GUrE7nm94G
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le mardi 05 d=E9cembre 2006 20:46, Yoshinori K. Okuji a =E9crit=A0:
> > Oh, btw, it's HIGHLY confusing that disks start at 0, partitions at
> > 1. Could you please fix it and make it consequently? either hd1,1
> > or hd0,0, but not hd0,1 or hd1,0.
>
> No. It is consistent with most operating systems, so less confusing to the
> user. GRUB Legacy used 0-based counting for partitions, and I have receiv=
ed
> an uncountable number of complaints. Thus it is really a bad idea to make
> GRUB inconsistent against other systems.

But by changing the numbering, we void both the learning effort of the=20
people "who knows" and the answering effort they spent with people "who don=
't=20
know". At least, that's my position regarding to the change.

By changing it we might both face the complaints of the people - like me :)=
 -=20
who think the two numberings are inconsistent and the people who would have=
=20
anyway complained about starting from 0, because disks are still numbered=20
from 0... We may also face complaints from the people who already complaine=
d=20
about starting from 0 - and eventually accepted it - and who will have to=20
learn again now...

=2D-=20
Vincent Pelletier

--nextPart2229021.GUrE7nm94G
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (GNU/Linux)

iD8DBQBFfQ0LFEQoKRQyjtURAnhUAKCKYLWDaak0UiyuK58aqAgA6/xLBACfbTOu
qzEs479+IZLVTrDYyTRrq8s=
=g1UP
-----END PGP SIGNATURE-----

--nextPart2229021.GUrE7nm94G--

	

	
		
___________________________________________________________________________ 
Découvrez une nouvelle façon d'obtenir des réponses à toutes vos questions ! 
Profitez des connaissances, des opinions et des expériences des internautes sur Yahoo! Questions/Réponses 
http://fr.answers.yahoo.com



