Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PW9Pz-0004Tg-Jx
	for mharc-grub-devel@gnu.org; Fri, 24 Dec 2010 10:18:55 -0500
Received: from [140.186.70.92] (port=40120 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PVsIa-0000s5-9g
	for grub-devel@gnu.org; Thu, 23 Dec 2010 16:02:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PVsIZ-0003I9-7p
	for grub-devel@gnu.org; Thu, 23 Dec 2010 16:02:08 -0500
Received: from mtaout01-winn.ispmail.ntl.com ([81.103.221.47]:3521)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1PVsIY-0003Hg-V9
	for grub-devel@gnu.org; Thu, 23 Dec 2010 16:02:07 -0500
Received: from aamtaout03-winn.ispmail.ntl.com ([81.103.221.35])
	by mtaout01-winn.ispmail.ntl.com
	(InterMail vM.7.08.04.00 201-2186-134-20080326) with ESMTP id
	<20101223210201.UUQP26766.mtaout01-winn.ispmail.ntl.com@aamtaout03-winn.ispmail.ntl.com>;
	Thu, 23 Dec 2010 21:02:01 +0000
Received: from hopkins.hellion.org.uk ([86.26.0.126])
	by aamtaout03-winn.ispmail.ntl.com
	(InterMail vG.3.00.04.00 201-2196-133-20080908) with ESMTP id
	<20101223210201.EOIG28282.aamtaout03-winn.ispmail.ntl.com@hopkins.hellion.org.uk>;
	Thu, 23 Dec 2010 21:02:01 +0000
Received: from dagon.hellion.org.uk ([192.168.1.7])
	by hopkins.hellion.org.uk with esmtp (Exim 4.69)
	(envelope-from <ijc@hellion.org.uk>)
	id 1PVsIO-0006JP-4R; Thu, 23 Dec 2010 21:01:59 +0000
From: Ian Campbell <ijc@hellion.org.uk>
To: Colin Watson <cjwatson@ubuntu.com>
In-Reply-To: <1293105953.22419.15.camel@zakaz.uk.xensource.com>
References: <20101223092315.15724.12376.reportbug@localhost.localdomain>
	<20101223115616.GF12396@riva.ucam.org>
	<1293105953.22419.15.camel@zakaz.uk.xensource.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-pWOTyvKJbxAv3lwUXtxX"
Date: Thu, 23 Dec 2010 21:01:55 +0000
Message-ID: <1293138115.3582.1.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-SA-Exim-Connect-IP: 192.168.1.7
X-SA-Exim-Mail-From: ijc@hellion.org.uk
X-SA-Exim-Version: 4.2.1 (built Wed, 25 Jun 2008 17:14:11 +0000)
X-SA-Exim-Scanned: Yes (on hopkins.hellion.org.uk)
X-Cloudmark-Analysis: v=1.1 cv=JvdXmxIgLJv2/GthKqHpGJEEHukvLcvELVXUanXFreg=
	c=1 sm=0 a=4e_cuw7GejIA:10 a=oKHmS45hl_IJLevAAzcA:9
	a=uAgk5HZMYnm6Bhd2hGyFf4Vog4EA:4 a=wPNLvfGTeEIA:10
	a=v1Ue1k66a90i8PSnCKcA:9 a=gzeu0rWzS32evCK6dUa7eIaE_twA:4
	a=HpAAvcLHHh0Zw7uRqdWCyQ==:117
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Mailman-Approved-At: Fri, 24 Dec 2010 10:18:53 -0500
Cc: grub-devel@gnu.org, 607867-forwarded@bugs.debian.org
Subject: Re: Bug#607867: grub-common: shouty "XEN" in menu items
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
X-List-Received-Date: Thu, 23 Dec 2010 21:02:09 -0000


--=-pWOTyvKJbxAv3lwUXtxX
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On a related note how about this patch too:

=3D=3D=3D modified file 'util/grub.d/20_linux_xen.in'
--- util/grub.d/20_linux_xen.in	2010-12-21 12:49:29 +0000
+++ util/grub.d/20_linux_xen.in	2010-12-23 20:58:19 +0000
@@ -73,10 +73,12 @@
     prepare_boot_cache=3D"$(prepare_grub_to_access_device ${GRUB_DEVICE_BO=
OT} | sed -e "s/^/\t/")"
   fi
   printf '%s\n' "${prepare_boot_cache}"
-  message=3D"$(gettext_printf "Loading Linux %s ..." ${version})"
+  xmessage=3D"$(gettext_printf "Loading Xen %s ..." ${xen_version})"
+  lmessage=3D"$(gettext_printf "Loading Linux %s ..." ${version})"
   cat << EOF
-	echo	'$message'
+	echo	'$xmessage'
 	multiboot	${rel_xen_dirname}/${xen_basename} placeholder ${xen_args}
+	echo	'$lmessage'
 	module	${rel_dirname}/${basename} placeholder root=3D${linux_root_device_=
thisversion} ro ${args}
 EOF
   if test -n "${initrd}" ; then



--=20
Ian Campbell

Journalism will kill you, but it will keep you alive while you're at it.

--=-pWOTyvKJbxAv3lwUXtxX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEABECAAYFAk0TuL4ACgkQM0+0qS9rzVllCgCfS2ACRQGsD/Bd56PtnLLv1558
Ks8AoOysUjMzi11TGfy/JmaB0BBogFv/
=xPaf
-----END PGP SIGNATURE-----

--=-pWOTyvKJbxAv3lwUXtxX--


