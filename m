Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKB6L-0007ak-Dk
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 03:41:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKB6H-0007a4-Vr
	for grub-devel@gnu.org; Wed, 20 Oct 2004 03:41:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKB6G-0007ZO-BW
	for grub-devel@gnu.org; Wed, 20 Oct 2004 03:41:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKB6D-0007ZF-Vx
	for grub-devel@gnu.org; Wed, 20 Oct 2004 03:41:36 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKAyj-00050b-35
	for grub-devel@gnu.org; Wed, 20 Oct 2004 03:33:49 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 54E1F78A8; Wed, 20 Oct 2004 09:33:46 +0200 (CEST)
Date: Wed, 20 Oct 2004 09:33:46 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041020073346.GB4375@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<87zn2hrcj3.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87zn2hrcj3.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
Subject: Re: device syntax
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
X-List-Received-Date: Wed, 20 Oct 2004 07:41:38 -0000

> Hollis Blanchard <hollis@penguinppc.org> writes:
> 
> > I was thinking about how GRUB specifies device paths using
> > "(device,partition)/path" syntax. That's a problem because Open
> > Firmware device paths can contain commas. The legal character list is
> > the alphanumerics plus ", . _ + -". My Mac's video card is named
> > "ATY,Rage128y", and I'm pretty sure I've seen disks with commas in
> > their names.
> 
> Does this problem occur for disks as well in practice?
> 
> --
> Marco

Does any 'device' in any port contain '(' or ')'? If so, I propose
escaping or translating to other characters.

The problem with comma can be solved by escaping also, or by searching
for last comma, followed only by digits (provided that we specify
partitions only by numbers).


-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.80162078147



