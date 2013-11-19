Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ViuxQ-000207-0g
	for mharc-grub-devel@gnu.org; Tue, 19 Nov 2013 18:43:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ralf+grub@ramses-pyramidenbau.de>)
	id 1ViuxI-0001yB-V0
	for grub-devel@gnu.org; Tue, 19 Nov 2013 18:43:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ralf+grub@ramses-pyramidenbau.de>)
	id 1ViuxC-0000TE-Vx
	for grub-devel@gnu.org; Tue, 19 Nov 2013 18:43:40 -0500
Received: from ramses-pyramidenbau.de ([78.47.114.252]:41241
	helo=mail.ramses-pyramidenbau.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ralf+grub@ramses-pyramidenbau.de>)
	id 1ViuxC-0000SV-QF
	for grub-devel@gnu.org; Tue, 19 Nov 2013 18:43:34 -0500
Received: from [IPv6:2a02:810d:480:28:3a59:f9ff:fee3:794e] (unknown
	[IPv6:2a02:810d:480:28:3a59:f9ff:fee3:794e])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.ramses-pyramidenbau.de (Postfix) with ESMTPSA id 38C0D60E9D
	for <grub-devel@gnu.org>; Wed, 20 Nov 2013 00:43:31 +0100 (CET)
Message-ID: <528BF7A9.8010702@ramses-pyramidenbau.de>
Date: Wed, 20 Nov 2013 00:43:37 +0100
From: Ralf Ramsauer <ralf+grub@ramses-pyramidenbau.de>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Keyfile Support for GRUBs LUKS
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 78.47.114.252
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
X-List-Received-Date: Tue, 19 Nov 2013 23:43:47 -0000

Hi,

yesterday I realised, that GRUB is already supporting LUKS and even
simple DSA signature checking.

I was thinking about the following setup:
  - fully encrypted harddisk (LUKS) (incl. rootfs).
  - no bootloader on harddisk
  - kernel + initrd inside encrypted partition
  - optionally: signatures of the kernel + initrd

For "trusted" booting, I thought about an USB stick, that just includes
GRUB, a public key for verification and a keyfile for LUKS.
Using that setup, no password input would be required during boot. The
USB stick can be considered as "trusted environment".

Unfortunately, GRUB doesn't support keyfile for Luks up to now. As I'm
quite familiar with dm-crypt and LUKS I tried to implement the keyfile
feature to GRUB.
After spending several hours trying to get a deeper insight into the
GRUB internas I finally resigned, as I was missing documentation on
several things...

I was very confused about the way how GRUB2 is handling its modules and
about the strategies how functions are exactly called.
The aim is to implement three additional options to cryptodisk.c resp.
luks.c:
 -k keyfile [e.g. (hd2,msdos3)/mysecretkey]
 -o keyfile offset [optional, default: 0]
 -s keyfile size [optional, default: keyfilesize]

Using LUKS, a keyfile can simply be treated like a passphrase, which
basically is already implemented.

I would appreciate, if perhaps someone of you could help me with this issue.

Thanks in advance!
  Ralf

-- 
Ralf Ramsauer

PGP: 0x8F10049B


