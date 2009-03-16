Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lj1cS-0001Ku-U5
	for mharc-grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lj1cR-0001Kp-AD
	for grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lj1cL-0001KL-Oe
	for grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:54 -0400
Received: from [199.232.76.173] (port=55875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lj1cL-0001KI-JV
	for grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:49 -0400
Received: from elasmtp-kukur.atl.sa.earthlink.net ([209.86.89.65]:32936)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1Lj1cL-0000UL-CC
	for grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:49 -0400
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-kukur.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1Lj1cK-0001ks-Hf
	for grub-devel@gnu.org; Sun, 15 Mar 2009 21:27:48 -0400
Message-ID: <49BDAB0C.4000103@earthlink.net>
Date: Sun, 15 Mar 2009 21:27:40 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.19 (X11/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <498E15D0.4090101@gmail.com>	<498E9C26.40407@nic.fi>
	<20090312120808.0d099f9c@gibibit.com>
In-Reply-To: <20090312120808.0d099f9c@gibibit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48bd0b00bae59d49d4fdc5fec369b6bbc73ca473d225a0f487350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: [Bugfix] Characters disappearing in gfxterm [fix committed]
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
X-List-Received-Date: Mon, 16 Mar 2009 01:27:55 -0000

Colin D Bennett wrote:
[...]
> There is still one other problem that remains with the cursor on the
> menu entry editor, but it seems to be separate:  When the menu entry
> editor is entered, (hit 'e' on a menu entry), the cursor initially does
> not show up.  You have to move the cursor to make it show up.  However,
> it does show up immediately when you enter the GRUB command line (hit
> 'c'), so I think it may have to do with the menu entry editor's way of
> using the terminal--it will need more exploration.
> 
> Regards,
> Colin
> 
> 
> ------------------------------------------------------------------------
Thanks Colin, I just tested this with the latest svn 2031 where it seems 
to be working as you describe.  The cursor is not immediately viewable, 
but upon moving it, appears.  Otherwise it works fine, so thanks for the 
fix.  As you mentioned, I don't know if it's the perfect fix, but it 
does nothing strange and works for making editing easier.

Regards,
Pat

-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




