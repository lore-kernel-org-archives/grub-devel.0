Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuchO-0007xr-F0
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuchM-0007xm-CW
	for grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuchL-0007xa-LR
	for grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuchL-0007xX-FP
	for grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:35 -0500
Received: from [199.232.76.164] (helo=fencepost.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuchL-0006Ji-GT
	for grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:35 -0500
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.52)
	id 1GuchK-0000EK-Qu
	for grub-devel@gnu.org; Wed, 13 Dec 2006 17:35:34 -0500
Date: Wed, 13 Dec 2006 23:35:34 +0100
From: Thomas Schwinge <tschwinge@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061213223534.GO19641@fencepost>
References: <20061022144651.GD6928@fencepost>
	<200610281547.09771.okuji@enbug.org>
	<20061213133130.GI19641@fencepost>
	<200612132246.50854.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="YolNsh7G+K7zsfIR"
Content-Disposition: inline
In-Reply-To: <200612132246.50854.okuji@enbug.org>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.9i
Subject: Re: Conditionally building `grub-emu'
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
X-List-Received-Date: Wed, 13 Dec 2006 22:35:36 -0000


--YolNsh7G+K7zsfIR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 13, 2006 at 10:46:50PM +0100, Yoshinori K. Okuji wrote:
> Thanks. As I am quite lazy, I've added you to the members. Could you chec=
k it=20
> in yourself?

Thanks!


I installed the following:

#v+
2006-12-13  Thomas Schwinge  <tschwinge@gnu.org>

	* Makefile.in (enable_grub_emu): New variable.
	* configure.ac (--enable-grub-emu): New option.
	Do the checks for (n)curses only if `--enable-grub-emu' is requested.
	* conf/i386-efi.rmk (sbin_UTILITIES): Add `grub-emu' only if requested.
	* conf/i386-pc.rmk: Likewise.
	* conf/powerpc-ieee1275.rmk: Likewise.
	* conf/sparc64-ieee1275.rmk (bin_UTILITIES): Likewise.
#v-


Afterwards I installed the regenerated files, without a ChangeLog entry,
as adviced my Marco.


Regards,
 Thomas

--YolNsh7G+K7zsfIR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFFgIA2gfzh735dTTURAmPoAJ9OnD3cFNCEaSvto2X0Woksl4XUMwCguWVS
FSeKNcu8N5ifamNPUVXvcZk=
=xeyo
-----END PGP SIGNATURE-----

--YolNsh7G+K7zsfIR--


