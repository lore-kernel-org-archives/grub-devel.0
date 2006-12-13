Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuU0O-0001LZ-Pv
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuU0M-0001Ji-KL
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuU0K-0001IS-OY
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuU0K-0001Hr-Dx
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:36 -0500
Received: from [199.232.76.164] (helo=fencepost.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuU0H-0006Nn-CA
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:33 -0500
Received: from tschwinge by fencepost.gnu.org with local (Exim 4.52)
	id 1GuU0G-00079B-Ac
	for grub-devel@gnu.org; Wed, 13 Dec 2006 08:18:32 -0500
Date: Wed, 13 Dec 2006 14:18:32 +0100
From: Thomas Schwinge <tschwinge@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061213131832.GF19641@fencepost>
References: <1164913211.4067.46.camel@diesel> <87k61c3e94.fsf@xs4all.nl>
	<1164916758.4067.63.camel@diesel>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="I3tAPq1Rm2pUxvsp"
Content-Disposition: inline
In-Reply-To: <1164916758.4067.63.camel@diesel>
X-Homepage: http://nic-nac-project.de/~schwinge/
User-Agent: Mutt/1.5.9i
Subject: Re: user-defined hooks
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
X-List-Received-Date: Wed, 13 Dec 2006 13:18:39 -0000


--I3tAPq1Rm2pUxvsp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello!

On Thu, Nov 30, 2006 at 01:59:18PM -0600, Hollis Blanchard wrote:
> Defining the set of useful hooks, the arguments passed to each, and
> documenting them will be critical. Also, just like with commands, once
> we implement a hook we can't remove or change it without breaking config
> files.

True, unless you apply some sort of versioning to the config files.  I'm
not directly advocating to do that for GRUB, though.  But it'd be an
idea.


Regards,
 Thomas

--I3tAPq1Rm2pUxvsp
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFFf/2ogfzh735dTTURAhskAJ93sakGyNPTuR42dSwA4xwhWzzZkwCbBMvG
qpD23zEiimy8MiX2/+TnkMQ=
=44El
-----END PGP SIGNATURE-----

--I3tAPq1Rm2pUxvsp--


