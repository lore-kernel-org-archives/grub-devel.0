Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZIjL-0001gL-8l
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 01:10:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZIjJ-0001fG-6r
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:10:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZIjG-0001eA-Pv
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:10:32 -0400
Received: from [199.232.76.173] (port=46701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZIjG-0001e0-JX
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:10:30 -0400
Received: from mandel.name ([85.214.43.148]:41866)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <olaf@mandel.name>) id 1KZIjG-0003s8-9I
	for grub-devel@gnu.org; Sat, 30 Aug 2008 01:10:30 -0400
Received: from gucky.stanford.edu ([171.64.56.203])
	by mandel.name with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.63)
	(envelope-from <olaf@mandel.name>) id 1KZIjD-0005mi-5g
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:10:27 +0200
Message-ID: <48B8D666.5040502@mandel.name>
Date: Fri, 29 Aug 2008 22:11:02 -0700
From: Olaf Mandel <olaf@mandel.name>
User-Agent: IceDove 1.5.0.14eol (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48B75500.9080706@mandel.name> <48B80E15.1070103@nic.fi>
In-Reply-To: <48B80E15.1070103@nic.fi>
X-Enigmail-Version: 0.94.2.0
OpenPGP: id=33398848
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enigFF7AE011018C1D720CE1E2D6"
X-SA-Exim-Connect-IP: 171.64.56.203
X-SA-Exim-Rcpt-To: grub-devel@gnu.org
X-SA-Exim-Mail-From: olaf@mandel.name
X-SA-Exim-Scanned: No (on mandel.name); SAEximRunCond expanded to false
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [patch] background_image: image centering and scaling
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
X-List-Received-Date: Sat, 30 Aug 2008 05:10:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFF7AE011018C1D720CE1E2D6
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Vesa J=E4=E4skel=E4inen schrieb:
-Snipp-
> I will however look at if there are some ideas that you have provided
> what is still missing from new graphical menu implementation that shoul=
d
> be there.
-Snipp-

Hello,

thanks. I must admit to not looking at the source code for the project.
Will scaling also be used for "simple" background_image commands? If yes
and if the scaling does preserve the aspect ratio of the image, then the
background picture is not necessarily in the upper left corner of the
screen (an assumption in the code in grub2 trunk).

I hope some version of the gfxmenu project finds its way into the trunk
of the grub2 repository soon.  :-)

Best regards,
Olaf
--=20
Olaf Mandel   <olaf@mandel.name>   <http://www.olaf.mandel.name/>
PGP key:      1024D/33398848 2002-09-19
Fingerprint:  0E33 BEA6 1A71 9C5E 62BD  FC0E 99A7 D2C6 3339 8848


--------------enigFF7AE011018C1D720CE1E2D6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAki41moACgkQmafSxjM5iEgf9ACdHMOVCZ04mzsd7FxKS/hKethv
0mIAnRf0ZDL3/d3Qzpesld3p0ROrOJHY
=xzpP
-----END PGP SIGNATURE-----

--------------enigFF7AE011018C1D720CE1E2D6--


