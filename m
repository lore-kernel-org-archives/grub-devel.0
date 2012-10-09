Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TLgvR-0007p7-SC
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2012 17:01:13 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60109)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TLgvP-0007mp-W9
	for grub-devel@gnu.org; Tue, 09 Oct 2012 17:01:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TLgvK-0006JO-K4
	for grub-devel@gnu.org; Tue, 09 Oct 2012 17:01:11 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:11324)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TLgvK-0006J1-G7
	for grub-devel@gnu.org; Tue, 09 Oct 2012 17:01:06 -0400
X-Authority-Analysis: v=2.0 cv=OOOlLFmB c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=orCKFiEqKuoA:10 a=S1A5HrydsesA:10
	a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8 a=8tT-LHwIKzYA:10
	a=danhDmx_AAAA:8 a=QfKxxUxMAAAA:8 a=b3GqKVZ_OzPI7Xtyq0AA:9
	a=wPNLvfGTeEIA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:54381] helo=[10.1.1.235])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id A4/0A-21565-19094705; Tue, 09 Oct 2012 21:01:05 +0000
Message-ID: <50749091.7050300@ubuntu.com>
Date: Tue, 09 Oct 2012 17:01:05 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:15.0) Gecko/20120907 Thunderbird/15.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Ghost LDM partitions
X-Enigmail-Version: 1.4.4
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
X-List-Received-Date: Tue, 09 Oct 2012 21:01:13 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Re: https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1061255

It sounds like the user has some left over LDM headers on the disk but
is no longer using LDM.  Parted does not recognize the disk as LDM,
but grub does.  I am guessing that this is because grub is failing to
skip the LDM check if the dos partition table does not show it is an
LDM partition?

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Mozilla - http://www.enigmail.net/

iQEcBAEBAgAGBQJQdJCRAAoJEJrBOlT6nu75YoUIALX/m3TLBGAqRa3YrmB30/mI
Jkz+WSHfDgBj0Ttj669ObUzoP5Bk7Bza1cfOoiJxlmEHbDgqXCw9RVkpkpbFivAM
dkxy8Cxos77YWwcXCid4JLpF8KSJKh98AYKTYhdtPKYqK7mKezvy4FDJWvAKN0z8
1Dv3TMt8yodGEkJfTaV/Z8tT+Qz1FBKKUOEknA6Xd6/w3lyjRy+37F2poMh1Mnmy
zI8GvDxQiSXIfcsrP8OajLDWhV9sDYg76SrFcY1a9Mn1npLXejbQcCpjpA0HfpEt
DqCYuQ2LZ/rDsRdoVtgynTo/1EYBiyxU377UikqzBvuFKqNIfjFJ+at1G6vP7p4=
=gGXX
-----END PGP SIGNATURE-----

