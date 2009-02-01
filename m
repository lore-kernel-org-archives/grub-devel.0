Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTkaf-0000Dm-0S
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTkad-0000Bd-9u
	for grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTkab-00008K-Kk
	for grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:55 -0500
Received: from [199.232.76.173] (port=57748 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTkab-000088-HK
	for grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:53 -0500
Received: from elasmtp-masked.atl.sa.earthlink.net ([209.86.89.68]:36262)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LTkab-0003ck-4i
	for grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:53 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-masked.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LTkaX-0005KO-Ux
	for grub-devel@gnu.org; Sun, 01 Feb 2009 17:14:50 -0500
Message-ID: <49861F71.5070607@earthlink.net>
Date: Sun, 01 Feb 2009 17:17:21 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.18 (X11/20081105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <498525F5.7060609@earthlink.net>
	<498561A1.4090407@nic.fi>	<4985BA25.4080506@earthlink.net>
	<1233501790.3440.1.camel@fz.local>	<4985C9B9.3040100@earthlink.net>
	<1233504820.3440.4.camel@fz.local>	<4985E340.2050207@earthlink.net>
	<1233512198.3440.11.camel@fz.local>
In-Reply-To: <1233512198.3440.11.camel@fz.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48652c3554cf44e1614f129806e04d141993fe5b2b5bb10998350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Help with Grub2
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
X-List-Received-Date: Sun, 01 Feb 2009 22:14:55 -0000

Felix Zielcke wrote:

> Oh for the graphic mode to work you need to have /usr/src/unifont.bdf
> file which is for Debian/Ubuntu in bf-utf-source package and then
> compile grub2 with `./configure --enable-grub-mkfont' so that the fonts
> files needed for it are generated.
> And then you can use a background image with something like this in
> grub.cfg:
> insmod png
> background_image /my/image.png
> or you can use insmod jpeg or tga
> 
> Themes are not yet supported but Colin's gfxmenu branch will be merged
> soon.
>----------------------------
One last question Felix, I hope.  I think it will be, I just want this 
last part to work.  I have the bf-utf-source package which appears to 
only copy two .bdf files to /usr/src and nothing else.  Can I safely 
assume then that I can extract the contents out and manually copy them 
to /usr/src and grub2 will be happy?

Except of course doing the above configure for grub-mkfont, I need do 
nothing else except provide the unifont.bdf?  If that is the case, then 
I'll just add these to my Zenwalk package for grub2, so it will be 
complete and ready for images?

Thanks again,
Pat



