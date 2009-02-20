Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LabBA-0004O8-Jv
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 14:36:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LabB9-0004Nx-N3
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:36:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LabB7-0004NU-Ib
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:36:54 -0500
Received: from [199.232.76.173] (port=43720 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LabB7-0004NR-ED
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:36:53 -0500
Received: from xsmtp1.ethz.ch ([82.130.70.13]:25860)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janalsenz@student.ethz.ch>) id 1LabB6-0007SC-Pk
	for grub-devel@gnu.org; Fri, 20 Feb 2009 14:36:53 -0500
Received: from xfe1.d.ethz.ch ([82.130.124.41]) by xsmtp1.ethz.ch with
	Microsoft SMTPSVC(6.0.3790.3959); Fri, 20 Feb 2009 20:36:51 +0100
Received: from [192.168.2.75] ([81.221.97.38]) by xfe1.d.ethz.ch over TLS
	secured channel with Microsoft SMTPSVC(6.0.3790.3959); 
	Fri, 20 Feb 2009 20:36:51 +0100
Message-ID: <499F05FA.1040400@student.ethz.ch>
Date: Fri, 20 Feb 2009 20:35:22 +0100
From: Jan Alsenz <janalsenz@student.ethz.ch>
User-Agent: Thunderbird 2.0.0.19 (X11/20090104)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>	<200902200945.51426.michael@gorven.za.net>	<499E93A0.2090108@gmail.com>	<200902201412.15026.michael@gorven.za.net>	<499EE8EF.7070503@student.ethz.ch>
	<499EF7FB.7090609@nic.fi>
In-Reply-To: <499EF7FB.7090609@nic.fi>
X-Enigmail-Version: 0.95.7
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigCA587F5FB017F1C2C39606F9"
X-OriginalArrivalTime: 20 Feb 2009 19:36:51.0469 (UTC)
	FILETIME=[9405DBD0:01C99392]
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Fri, 20 Feb 2009 19:36:55 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCA587F5FB017F1C2C39606F9
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Vesa J=E4=E4skel=E4inen wrote:
> In case it will get some day in. I would propose that you make own MBR
> code like that gets compiled to own img file like tpmboot.img (512
> bytes). Then you can just provide img file for tool chain. You are
> probably throwing code away anyway from normal mbr boot code.
That should be possible I guess.

And I have multiple versions, using different TPM commands.
One of the versions keeps all the existing functionality!
I had to squeeze the existing code a bit though. It should still work as
expected, but I didn't have the time to test it yet. (If someone wants to=

volunteer, I could send the code).

Greets,

Jan


--------------enigCA587F5FB017F1C2C39606F9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkmfBgAACgkQfZylhtn4XveAygCfbPEbwHvlBqXh1LEjU7lJ/SuW
pDIAmQHuwYT01ZhNUS29rlMA23woqJyr
=8ooy
-----END PGP SIGNATURE-----

--------------enigCA587F5FB017F1C2C39606F9--


