Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVTFq-00071y-Gh
	for mharc-grub-devel@gnu.org; Wed, 02 Jun 2004 06:45:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVTFo-00070s-Qd
	for grub-devel@gnu.org; Wed, 02 Jun 2004 06:45:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVTFm-0006zT-TU
	for grub-devel@gnu.org; Wed, 02 Jun 2004 06:45:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVTFm-0006yO-Iy
	for grub-devel@gnu.org; Wed, 02 Jun 2004 06:45:50 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BVTFE-0000Ry-CC
	for grub-devel@gnu.org; Wed, 02 Jun 2004 06:45:16 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1BVSv4-00028W-Dm
	for grub-devel@gnu.org; Wed, 02 Jun 2004 06:24:26 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8689C3FA2; Wed,  2 Jun 2004 12:24:23 +0200 (CEST)
Date: Wed, 2 Jun 2004 12:24:23 +0200
To: grub-devel@gnu.org
Message-ID: <20040602102423.GB1629@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: sctripting in grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: ebik@ucw.cz, The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Jun 2004 10:45:53 -0000

One part of TODO is grub scripting. Which way this should be done?
command source? - should it have own module? (dynamic/static)?
 + some commands for scripting (if/then/else, goto)

My opinion is to have such command (source), it will load whole script
in memory (parse it ?) and then execute. (we want to know about goto
labels.)

Should we use existing language or write new?


PS: How I distinguish dynamic modules (that can be runtime loaded) and
modules that are staticaly in kernel? (such as cat, boot, ....)

PPS: What does the normal mode?
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.41941746989



