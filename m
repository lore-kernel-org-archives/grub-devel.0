Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bd5Ce-00017d-Ky
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2004 06:42:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bd5Cd-00017Y-9v
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:42:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bd5Cb-00017L-L1
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:42:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bd5Cb-00017I-EL
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:42:01 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bd5At-00076p-AU
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:40:15 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 67EE241F5; Wed, 23 Jun 2004 12:40:14 +0200 (CEST)
Date: Wed, 23 Jun 2004 12:40:14 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040623104014.GA6327@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87eko7wetu.fsf@marco.marco-g.com>
	<20040623071008.GB18914@artax.karlin.mff.cuni.cz>
	<200406231234.44326.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406231234.44326.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Wed, 23 Jun 2004 10:42:03 -0000

> 
> If you cannot load boot.mod for a reason, what you get is the same as 
> when a loader module cannot be loaded: The difference is only that you 
> cannot execute boot or, say, linux. For ordinary users, these look 
> identical. The only solution for these cases is to go back to the 
> rescue mode and boot something from it. Then, there is no way to 
> provide a good interface anyway.
> 
> If autoloading is off (although I'm not sure if it is better to allow 
> the user to turn it off), the user should know what he/she does. He/She 
> should load all required modules explicitly. This means that this 
> person knows how GRUB works. For this person, it is no problem to load 
> boot.mod manually.
> 
> Okuji
> 

Okay, I have no other arguments for it, so
I will post next patch without the dependency symbol. 

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47684872116



