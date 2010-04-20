Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4BmD-0003ek-Vk
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2010 07:38:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4BYA-0007K3-1G
	for grub-devel@gnu.org; Tue, 20 Apr 2010 07:23:30 -0400
Received: from [140.186.70.92] (port=33419 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4BY5-0007Jr-Oa
	for grub-devel@gnu.org; Tue, 20 Apr 2010 07:23:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <vidar@tyldum.com>) id 1O4BY0-0008QZ-B2
	for grub-devel@gnu.org; Tue, 20 Apr 2010 07:23:22 -0400
Received: from ns1.tyldum.com ([91.189.178.231]:55539)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <vidar@tyldum.com>) id 1O4BY0-0008Q0-2I
	for grub-devel@gnu.org; Tue, 20 Apr 2010 07:23:20 -0400
Received: from [192.168.168.91] (unknown [192.168.168.91])
	by ns1.tyldum.com (Postfix) with ESMTP id 1FADD24C257
	for <grub-devel@gnu.org>; Tue, 20 Apr 2010 13:23:17 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=tyldum.com;
	s=tyldum00; t=1271762597; bh=ekkg6dxEoPV9xZxTSP7vWwoH4x6AX+UjKJjzP8
	d2hkc=; h=Message-ID:Date:From:MIME-Version:To:Subject:Content-Type:
	Content-Transfer-Encoding; b=I1fIZKyVJ19S2wNjqPDCmFltPjJwCh9DDa+Qr
	oPYCIXzM8WfYPzyuO6TneqECiKxZYF3nUnwBWAuijToqy9KKJ+GyLE7M8esGEnCojvd
	/A1xtXiCvO3rC6HH3juwd3nTD8wuHKm1hNm2d2abmsf3obsKuf9gpIITmX8JIJZOHqE
	=
Message-ID: <4BCD8EA4.5050308@tyldum.com>
Date: Tue, 20 Apr 2010 13:23:16 +0200
From: Vidar Tyldum Hansen <vidar@tyldum.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; nb-NO;
	rv:1.9.1.9) Gecko/20100317 Thunderbird/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 1.0.1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Mailman-Approved-At: Tue, 20 Apr 2010 07:38:00 -0400
Subject: Problems with Silicon Image,
	Inc. PCI0680 Ultra ATA-133 Host Controller
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Apr 2010 11:23:30 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hello devs,

Upgrading to GRUB 1.98 I fell victim for what appears to be an
incompatibility between GRUB and this controller.

Two drives are attached the controller, configured for mdraid in Linux.
Upon installation of grub-1.98 and the subsequent reboot I was faced
with a "no such disk"-error when accessing md0.
Accessing the drives directly gave "out of disk" errors.

With the help of #grub on freenode I tried running grub-emu and also
starting up grub using qemu. None of these aproaches showed any
problems, and could see and access the drives without problems.

After *much* fiddling I ended up re-arranging my drives so that I am no
longer using this controller. And now everything is just dandy again.

If there is an interest in making this card work, I can offer modest
testing, but more importantly I can donate the card to a GRUB developer.
I no longer have need for it, and if I could contribute back this way
I'd be glad.

(bear in mind that I am not subscribed to this list)

The details of the card:
01:06.0 Mass storage controller [0180]: Silicon Image, Inc. PCI0680
Ultra ATA-133 Host Controller [1095:0680] (rev 02)
        Subsystem: Silicon Image, Inc. PCI0680 Ultra ATA-133 Host
Controller [1095:0680]
        Flags: bus master, medium devsel, latency 64, IRQ 18
        I/O ports at cc00 [size=8]
        I/O ports at c880 [size=4]
        I/O ports at c800 [size=8]
        I/O ports at c480 [size=4]
        I/O ports at c400 [size=16]
        Memory at f9fffc00 (32-bit, non-prefetchable) [size=256]
        Expansion ROM at dff00000 [disabled] [size=512K]
        Capabilities: [60] Power Management version 2
        Kernel driver in use: pata_sil680
        Kernel modules: pata_sil680

The kernel module might also shed some light as to where this card is
not behaving as it should?


- -- 
Vidar Tyldum Hansen
                         vidar@tyldum.com               PGP: 0x3110AA98
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.14 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAkvNjqQACgkQsJJnSzEQqpiZ7wCeNcnk4EPlXyLmwr2huRYuAQHR
3JgAnRCUkSNrlFuWN4+6skry3W0iK3xZ
=kANd
-----END PGP SIGNATURE-----


