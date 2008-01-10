Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCxOU-0002UQ-JG
	for mharc-grub-devel@gnu.org; Thu, 10 Jan 2008 08:24:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCxOT-0002UL-Bx
	for grub-devel@gnu.org; Thu, 10 Jan 2008 08:24:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCxOR-0002Tg-1U
	for grub-devel@gnu.org; Thu, 10 Jan 2008 08:24:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCxOQ-0002TW-PK
	for grub-devel@gnu.org; Thu, 10 Jan 2008 08:24:22 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCxOQ-0002Ou-7U
	for grub-devel@gnu.org; Thu, 10 Jan 2008 08:24:22 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0ADOJdN015226;
	Thu, 10 Jan 2008 14:24:19 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id E8C22AC5EA;
	Thu, 10 Jan 2008 14:24:18 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080109234940.GA5331@thorin>
References: <1199826360.6104.19.camel@peder.flower>
	<20080108215515.GA7346@thorin> <1199869237.6137.2.camel@peder.flower>
	<20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
	<1199886620.6568.8.camel@localhost.localdomain>
	<20080109143446.GD2684@thorin>
	<1199890518.16753.8.camel@localhost.localdomain>
	<20080109153648.GA8510@thorin>
	<1199896057.16753.23.camel@localhost.localdomain>
	<20080109234940.GA5331@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Thu, 10 Jan 2008 14:24:17 +0100
Message-Id: <1199971457.12433.70.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] fix `lvm' and `raid' loading for grub-install/core.img
	and update-grub/grub.cfg problems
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
X-List-Received-Date: Thu, 10 Jan 2008 13:24:25 -0000

Robert Millan writes:

> The remaining known problem is detecting partmap; I'll probably find time to do
> that one too, but I'll need to know how can one obtain a machine-parseable
> list of physical devices that conform an LVM virtual device (and the same for
> software RAID).

pvdisplay -c
  /dev/sdc2:lvmplain:976734105:-1:8:8:-1:4096:119230:59615:59615:ZvABzO-Tzzz-v5ho-r9pG-RTz5-DEEB-sWlM7G
  /dev/md0:lvmraid:619514368:-1:8:8:-1:4096:75624:44904:30720:6AGq0k-ldg0-yswb-ft3W-LG1b-nuIe-40Mcl7

Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



