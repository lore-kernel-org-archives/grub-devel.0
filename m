Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M169J-0003dY-4T
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 17:56:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M169H-0003bE-GY
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M169C-0003Wf-20
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:30 -0400
Received: from [199.232.76.173] (port=51891 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M169B-0003WV-Rg
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:25 -0400
Received: from elasmtp-banded.atl.sa.earthlink.net ([209.86.89.70]:36802)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1M169B-0005OO-FR
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:25 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-banded.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1M1698-0005Cy-Ch
	for grub-devel@gnu.org; Mon, 04 May 2009 17:56:22 -0400
Message-ID: <49FF652F.2070703@earthlink.net>
Date: Mon, 04 May 2009 17:59:11 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1239032043.8986.27.camel@mj>
	<20090413141657.GE12170@thorin>	<20090413144558.GA22165@thorin>
	<1239637296.3549.9.camel@mj>	<20090413190546.GB24072@thorin>
	<1239664820.13208.50.camel@mj>	<20090502113114.GA28362@thorin>
	<20090502153201.GI28362@thorin>	<49FCDF4B.6050100@earthlink.net>
	<20090503155359.GB21659@thorin> <20090504203021.GA6649@thorin>
In-Reply-To: <20090504203021.GA6649@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4812fab47a41583b6c75e864489d41e81f8858d97c050d2b86350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: [PATCH] Video mode fixes in linux loader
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
X-List-Received-Date: Mon, 04 May 2009 21:56:31 -0000

Robert Millan wrote:
> Btw, I increased the mode list considerably (using documented modes from
> Wikipedia).  Chances that your ultra-weird mode of choice is supported are
> much greater now.
> 
> There's still no fuzzy matching, though.  I'm not sure if we'd want to do
> that at all for vga= modes, since we already do it properly in our video
> subsystem.
> 
=========
I'll give them a look as soon as I can get something new built.  I'll 
have to admit, I didn't expect you guys to go to so much trouble, since 
the vga= will be going away anyhow.  We can all live with the "fuzzy 
matching" for now, until you get the new video subsystem operating 
properly.  Don't put a lot of time into something that won't be used 
much longer, as we can live with things as they are for the moment.

Thanks for everything.
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




