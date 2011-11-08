Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNZQQ-0007t0-Jq
	for mharc-grub-devel@gnu.org; Mon, 07 Nov 2011 19:20:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41413)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RNZQO-0007su-VF
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:20:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RNZQN-00030L-La
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:20:24 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.122]:56651)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1RNZQN-000305-H9
	for grub-devel@gnu.org; Mon, 07 Nov 2011 19:20:23 -0500
X-Authority-Analysis: v=2.0 cv=H65ZMpki c=1 sm=0 a=QETZmXXmyubuBiJjAgCHWw==:17
	a=y8ZX_BOJfaUA:10 a=8nJEP1OIZ-IA:10 a=xe8BsctaAAAA:8
	a=jK9pmnp0NzzFsv_Hmb4A:9 a=wPNLvfGTeEIA:10
	a=QETZmXXmyubuBiJjAgCHWw==:117
X-Cloudmark-Score: 0
X-Originating-IP: 97.103.252.48
Received: from [97.103.252.48] ([97.103.252.48:49868] helo=[192.168.1.3])
	by cdptpa-oedge01.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id C2/9A-13401-4C578BE4; Tue, 08 Nov 2011 00:20:20 +0000
Message-ID: <4EB875C4.2020206@cfl.rr.com>
Date: Mon, 07 Nov 2011 19:20:20 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:7.0.1) Gecko/20110929 Thunderbird/7.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Installing grub-efi
X-Enigmail-Version: 1.4a1pre
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.122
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
X-List-Received-Date: Tue, 08 Nov 2011 00:20:26 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Is there a different method to installing grub on efi?  I've been
trying to convert my system to EFI so I set up a 100mb fat32 partition
and flagged it as boot in parted, mounted it, made /EFI/BOOT, and then
installed the grub-efi package and ran grub-install /dev/sda, and it
reported installation complete, but it did not bother putting the
core.efi file in the EFI system partition.
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAk64dcAACgkQJ4UciIs+XuL2qQCdEiHGm4ApWUN7bAAnu4lEU9nh
yM0AnRvBGYJWvJUPaBtIXC/33bdBbDpd
=6caK
-----END PGP SIGNATURE-----

