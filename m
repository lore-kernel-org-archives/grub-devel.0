Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C8OaE-0007u5-7c
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2004 15:39:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C8OaB-0007tH-BK
	for grub-devel@gnu.org; Fri, 17 Sep 2004 15:39:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C8Oa9-0007st-LN
	for grub-devel@gnu.org; Fri, 17 Sep 2004 15:39:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C8Oa9-0007sV-KD
	for grub-devel@gnu.org; Fri, 17 Sep 2004 15:39:45 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C8OTY-0004Yt-Br
	for grub-devel@gnu.org; Fri, 17 Sep 2004 15:32:56 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 7ABFB5B5C; Fri, 17 Sep 2004 21:32:55 +0200 (CEST)
Date: Fri, 17 Sep 2004 21:32:55 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040917193255.GB9846@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdq3zmbn.fsf@marco.marco-g.com>
	<20040917184829.GA9846@artax.karlin.mff.cuni.cz>
	<1095447184.414b32903000e@webmail.han.nl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1095447184.414b32903000e@webmail.han.nl>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Fri, 17 Sep 2004 19:39:48 -0000

> Oh, ok :)
> 
> How about the patch for module loading in grub-emu?  Are you
> working on that as well?
> 
> Thanks,
> Marco

Yes, but very slowly. I don't understand binutils and linker very much,
but I want to learn it. Now I want to get executable whith
grub-compatible elf header. (If I fail, I can compile modules with header
compatible to dlopen.)

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.71281822379



