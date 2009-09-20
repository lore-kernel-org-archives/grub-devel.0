Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpPR6-0006Lf-KL
	for mharc-grub-devel@gnu.org; Sun, 20 Sep 2009 12:38:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpPR4-0006La-Tp
	for grub-devel@gnu.org; Sun, 20 Sep 2009 12:38:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpPQz-0006LO-GO
	for grub-devel@gnu.org; Sun, 20 Sep 2009 12:38:49 -0400
Received: from [199.232.76.173] (port=53164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpPQz-0006LL-Aq
	for grub-devel@gnu.org; Sun, 20 Sep 2009 12:38:45 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:53750)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MpPQy-0007jk-Qz
	for grub-devel@gnu.org; Sun, 20 Sep 2009 12:38:45 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8KGcf5u058170
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 18:38:41 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 7E71720108
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 18:38:41 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 14574-01 for <grub-devel@gnu.org>;
	Sun, 20 Sep 2009 18:38:36 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id E489920107
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 18:38:36 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id B8DAA1C0C1E
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 18:38:36 +0200 (CEST)
Message-ID: <4AB65A8C.9020809@zbh.uni-hamburg.de>
Date: Sun, 20 Sep 2009 18:38:36 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Sun, 20 Sep 2009 16:38:51 -0000

Hi Grub2 fans!

I'm trying to get Grub2 working on a Efi platform (MacBook 5,1).
In version 1.96 I get a menu with a working MacOSX entry, but linux
won't boot. I just get some output which looks like data for the video
card, than the system hangs.

With todays SVN version (which does not compile configured without
--disable-werror) I just get a rescue shell with loads of messages on
unknown commands.

By the way, how do I scroll up to the topmost message in grub-shell?

Here is my grub.cfg:

 timeout=10

menuentry "Gentoo Linux 3 NOAGB NOEFI" {
    root=(hd1,3)
    loadbios /boot/vbios.bin /boot/int10.bin
    linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb
agp=off noefi
}

menuentry "MacOSX" {
 root=(hd1,2)
 chainloader /usr/standalone/i386/boot.efi
}

Has anybody a clue?

kind regards,

Stefan


