Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SYq2n-0001jh-W6
	for mharc-grub-devel@gnu.org; Sun, 27 May 2012 22:50:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SYq2l-0001jb-BV
	for grub-devel@gnu.org; Sun, 27 May 2012 22:50:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SYq2j-0003DK-3t
	for grub-devel@gnu.org; Sun, 27 May 2012 22:50:50 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:19450)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SYq2i-0003D1-QZ
	for grub-devel@gnu.org; Sun, 27 May 2012 22:50:48 -0400
X-Authority-Analysis: v=2.0 cv=N5qr5hBB c=1 sm=0 a=ykj/fEfCXOsgE1f5o229TA==:17
	a=1NWElc4A7OMA:10 a=eFosVe0FMc8A:10 a=aidVvmVUHewA:10
	a=S1A5HrydsesA:10 a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8
	a=xe8BsctaAAAA:8 a=LZgpR3OL-g0DCljByyMA:9 a=wPNLvfGTeEIA:10
	a=ykj/fEfCXOsgE1f5o229TA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 72.189.168.94
Received: from [72.189.168.94] ([72.189.168.94:44106] helo=[192.168.1.7])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 24/E4-01555-608E2CF4; Mon, 28 May 2012 02:50:46 +0000
Message-ID: <4FC2E806.1010802@ubuntu.com>
Date: Sun, 27 May 2012 22:50:46 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:12.0) Gecko/20120430 Thunderbird/12.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Core image size with raid + lvm
X-Enigmail-Version: 1.5pre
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
X-List-Received-Date: Mon, 28 May 2012 02:50:52 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

It appears that somewhere between Ubuntu 10.04 and 11.10, the size of the grub2 core image when including raid and lvm modules grew slightly and no longer fits in the old standard 62 sector embed area.  Is this a problem that should be fixed, or is this combination of small embed plus raid and lvm considered unsupportable?

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iQEcBAEBAgAGBQJPwugGAAoJEJrBOlT6nu75tFIIALc0KxuC7WyX4EyBNGiJp5rM
nOqeLRka9ofakuAwu2XC/l/DIGETMQBiXI9o4FXZRGL9yZ2OBIdhgE9PEvQvr6Ei
36Y1/wVLvC/t4tYOSfRddLhhC5Nkre0N38kUn2ljxxKXyNc/3WAJTJjQpeXCO8bq
WZYpegq1pMB4bZkE+AfOMFJfXsWW1DR5A8CfANQSg3mJu1HbDjya6XEnUERdPDpL
igcCzM0LTP++Jy4rQPn1RLAYUvaP2TbIkCwQ8pn2bzRcEg41dHbvW/q2uYStScWe
f/kC7iS786pime31Gdxd6ffhyJO0zCp9YfaUflPImKVEgaDOuFD7CCCEjn6zE2I=
=2CnG
-----END PGP SIGNATURE-----

