Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WSTRk-0002wh-H6
	for mharc-grub-devel@gnu.org; Tue, 25 Mar 2014 11:39:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54538)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1WSTRc-0004rk-5t
	for grub-devel@gnu.org; Tue, 25 Mar 2014 11:39:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1WSTOg-0004aP-Ky
	for grub-devel@gnu.org; Tue, 25 Mar 2014 11:36:21 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:48100)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1WSTOg-0004aF-Hi
	for grub-devel@gnu.org; Tue, 25 Mar 2014 11:36:14 -0400
X-Authority-Analysis: v=2.0 cv=GbyVbHrL c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=h2n2wN--3AMA:10 a=4ze8pCYCE8cA:10 a=S1A5HrydsesA:10
	a=Qsx_du5GiBkA:10 a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8
	a=KGjhK52YXX0A:10 a=QfKxxUxMAAAA:8 a=0MYh5a4kBDOWd3lHigcA:9
	a=wPNLvfGTeEIA:10 a=iXRd7AWXyLsA:10
	a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:63337] helo=[10.1.1.236])
	by cdptpa-oedge02.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 31/D7-00765-B62A1335; Tue, 25 Mar 2014 15:36:11 +0000
Message-ID: <5331A26D.1060008@ubuntu.com>
Date: Tue, 25 Mar 2014 11:36:13 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:24.0) Gecko/20100101 Thunderbird/24.4.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: grub-probe --target=disk not documented
X-Enigmail-Version: 1.6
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
X-List-Received-Date: Tue, 25 Mar 2014 15:39:22 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

I noticed that --target=disk is not mentioned in either the grub-probe
man page, nor --help.

Also I noticed that it gives no output, or error for lvm disks:

grub-probe --target=disk /
#no output or error
grub-probe --target=device /
/dev/mapper/devserv-root
grub-probe --target=disk -d /dev/mapper/devserv-root
#no output or error
grub-probe --target=disk -d /dev/mapper/md0
/dev/md0

Why does it appear to give the same output as --target=device when run
on md or sd devices, then nothing for lvm?

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJTMaJtAAoJEI5FoCIzSKrwDmsIAI5DNbE1q4WHSD9oKo0akmx2
FWzmt3cTTBhbwXRASwATtlf7RKtf21rJUfjN5OHEjy4lndss7OZahqv52Par3LJZ
Jkw6dLCu4VoOETfK8pdo+OBBPtLyBFCTSWwDHvswtPMCPUhtVV3kQNnCLmrETNc8
iv/LAMoJiUGC0kkRXB+6fHjoBh5dohZ8M8gkqLMXKdhFsa2NEch6QYDdpAA41jvs
az2sNmcYYmXbrUP3PjE+GYDCLEHH22GDcaiSL/gTcXFSRXsIvdwRg6eM5NGq6SBY
crVRDlry44OepYCRVcyZ4kBo1dDYipKWntqUCww5iLq/YNAAbDBirp8g4tpiVqw=
=ald9
-----END PGP SIGNATURE-----

