Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BbOrb-00041S-DZ
	for mharc-grub-devel@gnu.org; Fri, 18 Jun 2004 15:17:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BbOra-00041E-Ir
	for grub-devel@gnu.org; Fri, 18 Jun 2004 15:17:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BbOra-00040v-10
	for grub-devel@gnu.org; Fri, 18 Jun 2004 15:17:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BbOrZ-00040s-Un
	for grub-devel@gnu.org; Fri, 18 Jun 2004 15:17:22 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BbOqL-0006bD-3D
	for grub-devel@gnu.org; Fri, 18 Jun 2004 15:16:05 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 633424290; Fri, 18 Jun 2004 21:16:04 +0200 (CEST)
Date: Fri, 18 Jun 2004 21:16:04 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040618191604.GB30179@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<87pt7zag0e.fsf@marco.marco-g.com>
	<20040616115034.GA20649@artax.karlin.mff.cuni.cz>
	<200406181245.25715.okuji@enbug.org>
	<87brjh5e9u.fsf@marco.marco-g.com>
	<20040618113824.GA17328@artax.karlin.mff.cuni.cz>
	<87659p5bw2.fsf@marco.marco-g.com>
	<20040618120411.GA20750@artax.karlin.mff.cuni.cz>
	<874qp9dled.fsf@marco.marco-g.com>
	<87brjgbt08.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87brjgbt08.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: Autoloading WAS: normal/cmdline bug & patch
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
X-List-Received-Date: Fri, 18 Jun 2004 19:17:22 -0000

> 
> The advantage of this approach is that you just have to load modules
> when there is a need for it.  The bad thing is that something like `ls
> (hd)' will become slower.
> 
Only the first time, or with low memory. I think there should be also
variable AUTOLOAD (defalt TRUE), which permits autoloading.


-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.46416666667



