Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IIbwF-0002i5-Cz
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2007 23:10:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IIbwD-0002i0-Cn
	for grub-devel@gnu.org; Tue, 07 Aug 2007 23:10:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IIbwC-0002ho-OL
	for grub-devel@gnu.org; Tue, 07 Aug 2007 23:10:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IIbwC-0002hl-J8
	for grub-devel@gnu.org; Tue, 07 Aug 2007 23:10:20 -0400
Received: from h81172195114.kund.kommunicera.umea.se ([81.172.195.114]
	helo=micha.ume.nu) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <zorry@ume.nu>) id 1IIbwC-0005Cq-01
	for grub-devel@gnu.org; Tue, 07 Aug 2007 23:10:20 -0400
Received: from localhost (micha.ume.nu [127.0.0.1])
	by micha.ume.nu (Postfix) with ESMTP id 04FE9141F8
	for <grub-devel@gnu.org>; Wed,  8 Aug 2007 05:27:07 +0200 (CEST)
X-Virus-Scanned: amavisd-new at ume.nu
Received: from micha.ume.nu ([127.0.0.1])
	by localhost (micha.ume.nu [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id trzz5OAHd371 for <grub-devel@gnu.org>;
	Wed,  8 Aug 2007 05:27:01 +0200 (CEST)
Received: from MediaDator (h81172195069.kund.kommunicera.umea.se
	[81.172.195.69]) by micha.ume.nu (Postfix) with ESMTP id 32E5D1403E
	for <grub-devel@gnu.org>; Wed,  8 Aug 2007 05:27:01 +0200 (CEST)
Message-ID: <7227F365611042D89420B88A6CA2B980@MediaDator>
From: "Magnus Granberg" <zorry@ume.nu>
To: <grub-devel@gnu.org>
Date: Wed, 8 Aug 2007 05:08:18 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Windows Mail 6.0.6000.16480
X-MimeOLE: Produced By Microsoft MimeOLE V6.0.6000.16480
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: grub-setup Segmentation fault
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
X-List-Received-Date: Wed, 08 Aug 2007 03:10:22 -0000

>Sounds like I made the wrong guess, then.  You need to figure out where's
>that null pointer coming from.  Doesn't seem to be root_dev..

#1  0x08049385 in setup (prefix=0x80670b0 "(md0)(vg-boot)/grub",
dir=0x8067008 "/boot/grub",
    boot_file=<value optimized out>, core_file=0x805cb2a "core.img",
root=0x8067050 "vg-boot", dest=0x0, must_embed=1)
    at util/i386/pc/grub-setup.c:223

Has somthing to do with dest=0x0 ?
If i run on only lvm no raid a get somting like dis
setup (prefix=0x8067070 "(vg-boot)/grub", dir=0x8067008 "/boot/grub", 
boot_file=0x805cb87 "boot.img",
    core_file=0x805cb7e "core.img", root=0x8067060 "vg-boot", dest=0x8067038 
"hd0", must_embed=1)

/Magnus



