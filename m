Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BbHF1-0005pq-BH
	for mharc-grub-devel@gnu.org; Fri, 18 Jun 2004 07:09:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BbHEz-0005pU-7v
	for grub-devel@gnu.org; Fri, 18 Jun 2004 07:09:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BbHEy-0005pA-5i
	for grub-devel@gnu.org; Fri, 18 Jun 2004 07:09:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BbHEy-0005p7-1t
	for grub-devel@gnu.org; Fri, 18 Jun 2004 07:09:00 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BbHDq-0007om-2J
	for grub-devel@gnu.org; Fri, 18 Jun 2004 07:07:50 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8D3A541BE; Fri, 18 Jun 2004 12:46:22 +0200 (CEST)
Date: Fri, 18 Jun 2004 12:46:22 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040618104622.GA13341@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<87pt7zag0e.fsf@marco.marco-g.com>
	<20040616115034.GA20649@artax.karlin.mff.cuni.cz>
	<200406181245.25715.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406181245.25715.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal/cmdline bug & patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Fri, 18 Jun 2004 11:09:01 -0000

> [Check if linux.mod is loaded currently]
>   [If not, load it]
>     [If failed, abort this command]
> [Load the kernel]
> 
> This is possible in the same way as autoload in Emacs. For example, we 
> can have /boot/grub/autoload.lst which is a table of commands and 
> modules, like this:
> 
> chainload chainload.mod
> linux linux.mod
> initrd linux.mod
> multiboot mb.mod
> 
> Okuji

Yes that will be very nice. Basic users need not to know about modules.
:-)

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.4631986187



