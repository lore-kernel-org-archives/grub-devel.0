Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvY7K-0004FX-K7
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 11:07:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvY7J-0004EH-39
	for grub-devel@gnu.org; Wed, 07 Oct 2009 11:07:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvY7E-0004BK-A4
	for grub-devel@gnu.org; Wed, 07 Oct 2009 11:07:48 -0400
Received: from [199.232.76.173] (port=37971 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvY7D-0004B0-W7
	for grub-devel@gnu.org; Wed, 07 Oct 2009 11:07:44 -0400
Received: from public.uni-hamburg.de ([134.100.32.55]:58809)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <daniel.stender@studium.uni-hamburg.de>)
	id 1MvY7D-0005Wo-FK
	for grub-devel@gnu.org; Wed, 07 Oct 2009 11:07:43 -0400
Received: from localhost (pubav.rrz.uni-hamburg.de [134.100.32.211])
	by public.uni-hamburg.de (Postfix) with ESMTP id D9D0D86E13
	for <grub-devel@gnu.org>; Wed,  7 Oct 2009 17:07:39 +0200 (CEST)
Received: from surfmail.rrz.uni-hamburg.de (surfmail.rrz.uni-hamburg.de
	[134.100.32.185])
	by public.uni-hamburg.de (Postfix) with ESMTP id B72DC86DFC
	for <grub-devel@gnu.org>; Wed,  7 Oct 2009 17:07:39 +0200 (CEST)
Received: by surfmail.rrz.uni-hamburg.de (Postfix, from userid 30)
	id 79B551996A; Wed,  7 Oct 2009 17:07:39 +0200 (CEST)
Received: from p5B3C6574.dip.t-dialin.net (p5B3C6574.dip.t-dialin.net
	[91.60.101.116]) by surfmail.rrz.uni-hamburg.de (Horde MIME library)
	with HTTP; Wed, 07 Oct 2009 17:07:39 +0200
Message-ID: <20091007170739.ynyeiucuqs88c4os@surfmail.rrz.uni-hamburg.de>
Date: Wed, 07 Oct 2009 17:07:39 +0200
From: daniel.stender@studium.uni-hamburg.de
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.2)
X-Virus-Scanned: by University of Hamburg (RRZ/public)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Grub doesn't fire up /dev/md0 raid1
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
X-List-Received-Date: Wed, 07 Oct 2009 15:07:49 -0000

Hi guys,

I've bought a new set of harddisk and build up a fresh raid1 /dev/md0,  
tarballed my old fileystem to that, made chroot from a LiveCD here and  
made grub-install and
update-initramfs (did: mount -o bind /dev /mnt/dev & -t proc /proc  
/mnt/proc) -
everything works without errors but Grub2 does not find the raid chain  
/dev/md0 and hangs after the menu.

Can anybody help?

Greetings,
Daniel Stender (Hamburg)


