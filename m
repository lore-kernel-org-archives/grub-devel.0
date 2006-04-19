Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWPJz-0007NT-Ik
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 22:55:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWPJx-0007N6-6Z
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:55:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWPJw-0007Mu-NF
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:55:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWPJw-0007Mr-Gr
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:55:04 -0400
Received: from [209.86.89.63] (helo=elasmtp-junco.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWPLB-00051v-2f
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:56:21 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by elasmtp-junco.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FWPJv-0007L5-RT
	for grub-devel@gnu.org; Wed, 19 Apr 2006 22:55:03 -0400
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Resent-Date: Wed, 19 Apr 2006 21:55:22 -0500
Message-Id: <a29ee06f793f60726037000c48b29f3f@gnu.org>
Content-Transfer-Encoding: quoted-printable
Resent-To: The development of GRUB 2 <grub-devel@gnu.org>
Resent-Message-Id: <20060419175310.GA19052@nubol.oskuro.net>
From: Jordi Mallach <jordi@gnu.org>
Resent-From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 19 Apr 2006 19:53:10 +0200
To: grub-devel@gnu.org
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7902f3e898a53a76ec736b61eac1fb0b4a350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Resent-Date: Wed, 19 Apr 2006 22:55:04 -0400
Subject: Problems with GRUB2 on PPC (Modified by Hollis Blanchard)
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
X-List-Received-Date: Thu, 20 Apr 2006 02:55:05 -0000

[Forwarded from a non-subscriber...]

Hey!

So by request of Hollis and Marco I'm writing this report.

I just switched to GRUB 2 on my PowerPC, and encountered two problems.

Hardware:
Apple PowerBook G4 15" 750Mhz, purchased on January 2005.

OS: Debian unstable and Ubuntu dapper installed.

1st problem: when creating grub.cfg, I accidentally leftout the ".img"
suffix from the initrd line. When grub whined about a file not found, I
tab-completed it, but the changes wouldn't take effect until I manually
corrected it in grub.cfg after booting with yaboot.

2nd: after the tests were successful, I changed my OpenFirmware
configuration and switched to grubof.modules. After reboot, I got a
black screen. What happens is that grub does boot, but it shows black on
black text, so you can't see anything. Pressing enter to boot your
default entry works as expected, and Linux boots.

Thanks for this great loader. It's fun to see GRUB on my laptop. :)

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/



