Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCWvg-0007OS-Fe
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 04:08:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCWve-0007K5-Di
	for grub-devel@gnu.org; Wed, 09 Jan 2008 04:08:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCWvc-0007FM-CS
	for grub-devel@gnu.org; Wed, 09 Jan 2008 04:08:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCWvc-0007F7-9l
	for grub-devel@gnu.org; Wed, 09 Jan 2008 04:08:52 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>) id 1JCWvc-00008B-49
	for grub-devel@gnu.org; Wed, 09 Jan 2008 04:08:52 -0500
Received: from peder.flower (peder.xs4all.nl [82.93.198.126])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0998pkf067325;
	Wed, 9 Jan 2008 10:08:51 +0100 (CET)
	(envelope-from janneke-list@xs4all.nl)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id D657EAC7BA;
	Wed,  9 Jan 2008 10:08:50 +0100 (CET)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108233326.GC10215@thorin>
References: <20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower> <20080108214449.GA630@thorin>
	<1199830708.6104.36.camel@peder.flower> <20080108233326.GC10215@thorin>
Content-Type: text/plain
Organization: lilypond-design.org
Date: Wed, 09 Jan 2008 10:08:50 +0100
Message-Id: <1199869730.6137.8.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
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
X-List-Received-Date: Wed, 09 Jan 2008 09:08:54 -0000

Robert Millan writes:

> Wait, do lvm devices actually contain a partition map?

I don't think so.  LVM devices have volume groups and logical volumes.

>  If not, then this is
> normal, although in this case grub-probe should tell you the partmap
> for
> whatever physical partition contains the lvm data.

Yes.  Or at least grub-install should check if grub-probe reports an
error when checking for the partmap and warn the user or insert gpt/pc.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



