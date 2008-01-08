Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCMmT-00069m-ST
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 17:18:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCMmR-00067e-SH
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:18:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCMmO-00063U-R8
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:18:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCMmO-00063C-KS
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:18:40 -0500
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCMmO-0002fT-7y
	for grub-devel@gnu.org; Tue, 08 Jan 2008 17:18:40 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id m08MITxO024181;
	Tue, 8 Jan 2008 23:18:29 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 48535AC7BA;
	Tue,  8 Jan 2008 23:18:28 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: Robert Millan <rmh@aybabtu.com>
In-Reply-To: <20080108214449.GA630@thorin>
References: <20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108214449.GA630@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Tue, 08 Jan 2008 23:18:28 +0100
Message-Id: <1199830708.6104.36.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Tue, 08 Jan 2008 22:18:44 -0000

Robert Millan writes:

> Try this one.

That's better, grub-install now does

   grub-mkimage --output=/tmp/boot/grub/core.img --prefix=/tmp/boot/grub ext2 lvm biosdisk _chain

I haven't tested yet, but this won't work, gpt (or pc?) is also needed, right?

I remember having seen

   grub rescue> ls
   (hd0) (hd1)

ie: no partitions when I tried without gpt/pc.  I do not know how to
recover from that from withing grub (cannot mount anything to insmod
gpt/pc from).

Here's how grub-probe is called

    grub-probe --target=partmap --device-map=/boot/grub/device.map /boot/grub
    grub-probe: error: Cannot detect partition map for lvmraid-lvm1

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



