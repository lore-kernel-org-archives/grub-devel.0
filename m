Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JofQG-00051k-K3
	for mharc-grub-devel@gnu.org; Wed, 23 Apr 2008 09:54:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JofQD-0004zk-PE
	for grub-devel@gnu.org; Wed, 23 Apr 2008 09:54:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JofQA-0004wh-CQ
	for grub-devel@gnu.org; Wed, 23 Apr 2008 09:54:02 -0400
Received: from [199.232.76.173] (port=33886 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JofQ9-0004wP-VH
	for grub-devel@gnu.org; Wed, 23 Apr 2008 09:54:02 -0400
Received: from gateway07.websitewelcome.com ([67.18.34.4])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1JofQ9-0002u8-Ej
	for grub-devel@gnu.org; Wed, 23 Apr 2008 09:54:01 -0400
Received: (qmail 6075 invoked from network); 23 Apr 2008 13:58:14 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway07.websitewelcome.com with SMTP; 23 Apr 2008 13:58:14 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:56229
	helo=gamma.bennetthome.net)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1JofQ2-0007HI-SS
	for grub-devel@gnu.org; Wed, 23 Apr 2008 08:53:55 -0500
Date: Wed, 23 Apr 2008 06:53:47 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080423065347.1be7ed2a@gamma.bennetthome.net>
In-Reply-To: <8763u8j41z.fsf@xs4all.nl>
References: <480D0056.8030603@nic.fi>
	<8763u8j41z.fsf@xs4all.nl>
X-Mailer: Claws Mail 3.3.1 (GTK+ 2.12.9; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/b36XkizDqh5TzrAGeDR.gw+";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Google's Summer of Code 2008 / GRUB 2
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
X-List-Received-Date: Wed, 23 Apr 2008 13:54:06 -0000

--Sig_/b36XkizDqh5TzrAGeDR.gw+
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Hi Marco,
Nice to meet you!

On Wed, 23 Apr 2008 11:47:36 +0200
Marco Gerards <mgerards@xs4all.nl> wrote:

> First of all, the code.  I think it would be a good idea if I would
> send in patches for my code so it will be immediately integrated into
> GRUB 2.  This would work as everyone will make sure that this code
> will not be touched by anyone and patches to this will be ignored.
> Otherwise I can work in a branch, my own bzr repository or whatever.
> I hope I will get feedback on this :-)

I'm going to be using bzr for my personal development work. Currently I
am using 'tailor' to synchronize my local bzr "upstream GRUB 2" branch
from CVS. It seems to work fairly well. If you want more info on
setting up tailor, let me know and I can send you my config file
(really simple, actually).

Pavel Roskin posted a link yesterday to his git mirror of the GRUB CVS.
(http://repo.or.cz/w/grub2.git) That would be another option, and I
need to consider whether I should mirror directly from CVS or via the
git mirror. Interfacing bzr to git is a more direct mapping since they
both have the concept of changesets (revisions of the entire
repository). There is a bzr-git tool (https://launchpad.net/bzr-git)
that is supposed to integrate with git in a really slick way. I might
go straight to CVS, though, since the git repository is just a mirror
itself.

Something else you might find useful is the 'loom' plugin for Bazaar.
It helps you manage sets of patches against an upstream branch of a
project.

Regards,
Colin

--Sig_/b36XkizDqh5TzrAGeDR.gw+
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkgPP3EACgkQokx8fzcGbYcnlgCgibYEGhhVXe7ipLWxC8KVklrp
lcUAnimLbtTfA3PA7KkXFHomRDkwrHFq
=i92b
-----END PGP SIGNATURE-----

--Sig_/b36XkizDqh5TzrAGeDR.gw+--


