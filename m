Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bbrgi-0005Hj-VT
	for mharc-grub-devel@gnu.org; Sat, 19 Jun 2004 22:04:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bbrgh-0005Ha-ES
	for grub-devel@gnu.org; Sat, 19 Jun 2004 22:04:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bbrgg-0005HO-3t
	for grub-devel@gnu.org; Sat, 19 Jun 2004 22:04:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bbrgf-0005HL-V0
	for grub-devel@gnu.org; Sat, 19 Jun 2004 22:04:02 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bbrf7-0000tr-TF
	for grub-devel@gnu.org; Sat, 19 Jun 2004 22:02:26 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id EC8FC413D; Sun, 20 Jun 2004 04:02:23 +0200 (CEST)
Date: Sun, 20 Jun 2004 04:02:23 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040620020223.GA2381@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<874qp9dled.fsf@marco.marco-g.com>
	<20040618191411.GA30179@artax.karlin.mff.cuni.cz>
	<200406191705.01343.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406191705.01343.okuji@enbug.org>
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
X-List-Received-Date: Sun, 20 Jun 2004 02:04:03 -0000

...
> A. Load all modules at the start-up time.
> 
> B. Load modules until a module succeeds to recognize a filesystem.
> 
> C. Load an appropriate module using signatures or magic.
...

when we are talking about less than 16 modules of size less than 16k,
variant B seems to be the best for me. (With already implemented lazy
unloading of not used modules).

When this will be done, setup can be then changed to build 'core.img'
only with root filesystem by default. (Now I mean some 'easy' setup
which will build image and then install grub by one command.)
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.46765770467



