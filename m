Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CKDaz-0006Dk-Ht
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2004 06:21:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CKDav-00069S-0m
	for grub-devel@gnu.org; Wed, 20 Oct 2004 06:21:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CKDas-00066y-HD
	for grub-devel@gnu.org; Wed, 20 Oct 2004 06:21:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CKDaq-00066S-Fd
	for grub-devel@gnu.org; Wed, 20 Oct 2004 06:21:21 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CKDTP-0000vL-4U
	for grub-devel@gnu.org; Wed, 20 Oct 2004 06:13:39 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id CB57179A5; Wed, 20 Oct 2004 12:13:37 +0200 (CEST)
Date: Wed, 20 Oct 2004 12:13:37 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041020101337.GA12033@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <BA753978-223D-11D9-AB55-000A95A0560C@penguinppc.org>
	<87zn2hrcj3.fsf@marco.marco-g.com>
	<20041020073346.GB4375@artax.karlin.mff.cuni.cz>
	<87r7ntraai.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r7ntraai.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 20 Oct 2004 10:21:26 -0000

> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:
> 
> > Does any 'device' in any port contain '(' or ')'? If so, I propose
> > escaping or translating to other characters.
> 
> On some architecture, who knows?
> 
> > The problem with comma can be solved by escaping also, or by searching
> > for last comma, followed only by digits (provided that we specify
> > partitions only by numbers).
> 
> No, we don't.  AFAIK for BSD slices the following in possible:
> (hd0,4,a)
> 

Then I propose escaping. I think that if we pass device name to
firmware/bios and if we get device name from there, we must deal with
chars '(',')' and ','. So I propose to escape these, such that grub may
ignore them in device name. We gain then consistency, instead of
arch-specific syntax.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.80193106785



