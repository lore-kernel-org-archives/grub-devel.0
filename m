Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaD4r-0001HK-UR
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 08:30:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaD4p-0001GS-FG
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:30:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaD4n-0001FE-OP
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:30:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaD4n-0001F1-BQ
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:30:05 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaD3P-0003nB-0q
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:28:39 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 5632B429E; Tue, 15 Jun 2004 14:28:38 +0200 (CEST)
Date: Tue, 15 Jun 2004 14:28:38 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040615122838.GA12976@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040612012857.GA8860@artax.karlin.mff.cuni.cz>
	<200406151356.21353.okuji@enbug.org>
	<20040615122407.GA12419@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20040615122407.GA12419@artax.karlin.mff.cuni.cz>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: grub-setup on unmounted fs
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
X-List-Received-Date: Tue, 15 Jun 2004 12:30:08 -0000

> > 
> > Is it difficult to determine if direct access should be used 
> > automatically?
> > 
> > Okuji
> 
> No, but direct access is 'direct writing to disk' and normal access is
> writing via fs of operating system. I think direct access can be
> dangerous in several cases. So I want user knowing which access is
> used.

Also the meaning of 'path to files' is relative to the fs, instead of
absolute path from root.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.45519783445



