Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2AaY-0000Ef-RN
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2004 11:30:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2AaW-0000EZ-Ln
	for grub-devel@gnu.org; Tue, 31 Aug 2004 11:30:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2AaV-0000EB-A7
	for grub-devel@gnu.org; Tue, 31 Aug 2004 11:30:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2AaV-0000E8-6e
	for grub-devel@gnu.org; Tue, 31 Aug 2004 11:30:23 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2AV5-0005hd-Ga
	for grub-devel@gnu.org; Tue, 31 Aug 2004 11:24:47 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id F2519456E; Tue, 31 Aug 2004 17:23:37 +0200 (CEST)
Date: Tue, 31 Aug 2004 17:23:37 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040831152337.GA30274@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vffat3zq.fsf@marco.marco-g.com>
	<87zn4f17fl.fsf@marco.marco-g.com>
	<200408301222.55861.okuji@enbug.org>
	<87pt58wrq1.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pt58wrq1.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: JFS support (PATCH) and filesystem improvements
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
X-List-Received-Date: Tue, 31 Aug 2004 15:30:25 -0000

> > So I think they should be in a module rather than the kernel. fshelp.mod 
> > sounds good for me.
> 
> This is a good idea.  Is it possible to do this already?  How do I
> make a filesystem depend on fshelp.mod?  I assume by using one of its
> symbols.  Is the dependancy code in CVS already?

Yes it is. It is there all the time since I know grub2.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.66591204336



