Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U60OB-00017v-EY
	for mharc-grub-devel@gnu.org; Thu, 14 Feb 2013 10:06:19 -0500
Received: from eggs.gnu.org ([208.118.235.92]:48555)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U60O2-000164-Jx
	for grub-devel@gnu.org; Thu, 14 Feb 2013 10:06:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U60Nr-0001Vo-NZ
	for grub-devel@gnu.org; Thu, 14 Feb 2013 10:06:10 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:39091)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1U60Nr-0001Uz-JR
	for grub-devel@gnu.org; Thu, 14 Feb 2013 10:05:59 -0500
X-Authority-Analysis: v=2.0 cv=R9WB6KtX c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=qvxnG7FKX0EA:10 a=v866-Vx5iGoA:10
	a=S1A5HrydsesA:10 a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8
	a=Q5UC_vR7AWcA:10 a=QfKxxUxMAAAA:8 a=VCws0PP2kjv2bgL_66AA:9
	a=wPNLvfGTeEIA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:49476] helo=[10.1.1.235])
	by cdptpa-oedge02.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id E7/0A-22260-45DFC115; Thu, 14 Feb 2013 15:05:56 +0000
Message-ID: <511CFD54.1050401@ubuntu.com>
Date: Thu, 14 Feb 2013 10:05:56 -0500
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:17.0) Gecko/20130107 Thunderbird/17.0.2
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Everything and the kitchen sink
X-Enigmail-Version: 1.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Feb 2013 15:06:18 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

I recently had an incident that reminded me that while the grub rescue
shell is better than nothing when there's a problem, it often isn't
enough to troubleshoot and work around the error.  These days most
disks start the first partition at 1 MiB, so there is no need to keep
the core.img slim and trim, so it would be really nice to throw all of
the modules in there, so you can have a fully functional grub to help
troubleshoot when things go wrong.

Now I realize that I can manually build a ramdisk image to contain all
modules, and pass that to grub-mkimage, but then as soon as grub is
updated, and grub-install is re-run automatically, my changes would be
wiped out.

So I think what needs to happen is for grub-install to grow an
- --everything option where it would build the ramdisk and attach it
automatically.  Additionally there needs to be a conf file or
something where this could be enabled so that it will be applied when
grub is updated.  It may also be nice to have this enabled by default
when the embed area is detected to be large enough.

Thoughts?

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRHP1UAAoJEJrBOlT6nu751SMH/3i+PnYOXL5DAtA2CuP+iWcL
AP/HN3OPHRoGo/WrV+UZoF7gKnZBYOCV+57zU/6FKEOENjs7eVBas3hTlYBLl3vy
6fjZasC5gg3Fu6MGfZjK4y17Dj87G9osPYr51OQ1T2dYD907yiZkcJwFvKFKtWt4
qhxAfUtk3vtxZb9tLzAz6hzgHCUkdPD35iaH7p8/2L/sAK3m1I6Qj+CiemaAsycl
UTXoh65GOX8o4DuuOqQcO/Y+AuvYOq86rkHoFRsEMgL1TnZKHuplwqGgDmgV+7S8
S94xKbVziXtQ8RA1CiXXotEMTWyqLiMszYZ6eKos3RBGr2XN2BKGkr7C0UK12ic=
=MLu2
-----END PGP SIGNATURE-----

