Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaD0G-0007x0-RJ
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 08:25:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaD0F-0007wX-00
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:25:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaD0D-0007vu-9K
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:25:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaD0D-0007vh-6E
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:25:21 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaCz2-0007ko-Lv
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:24:09 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 821654280; Tue, 15 Jun 2004 14:24:07 +0200 (CEST)
Date: Tue, 15 Jun 2004 14:24:07 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040615122407.GA12419@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040612012857.GA8860@artax.karlin.mff.cuni.cz>
	<200406151356.21353.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406151356.21353.okuji@enbug.org>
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
X-List-Received-Date: Tue, 15 Jun 2004 12:25:23 -0000

> On Saturday 12 June 2004 03:28, Tomas Ebenlendr wrote:
> > Here is grub-setup.c patch (diff -u). It implements option '-X'
> > (direct access to disk) which reads boot.img and core.img by grub
> > filesystem and writes first two sectors of core.img by direct writing
> > these sectors to disk. (because grub_disk_write() exists and works)
> 
> Is it difficult to determine if direct access should be used 
> automatically?
> 
> Okuji

No, but direct access is 'direct writing to disk' and normal access is
writing via fs of operating system. I think direct access can be
dangerous in several cases. So I want user knowing which access is
used.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.45518404675



