Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTgaA-0003cA-VF
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTga8-0003c0-Kw
	for grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTga5-0003bX-NB
	for grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:07 -0500
Received: from [199.232.76.173] (port=35628 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTga5-0003bU-HT
	for grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:05 -0500
Received: from elasmtp-scoter.atl.sa.earthlink.net ([209.86.89.67]:59613)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LTga5-0000to-6i
	for grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:05 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-scoter.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LTga4-0003s3-9p
	for grub-devel@gnu.org; Sun, 01 Feb 2009 12:58:04 -0500
Message-ID: <4985E340.2050207@earthlink.net>
Date: Sun, 01 Feb 2009 13:00:32 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.18 (X11/20081105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <498525F5.7060609@earthlink.net>
	<498561A1.4090407@nic.fi>	<4985BA25.4080506@earthlink.net>
	<1233501790.3440.1.camel@fz.local>	<4985C9B9.3040100@earthlink.net>
	<1233504820.3440.4.camel@fz.local>
In-Reply-To: <1233504820.3440.4.camel@fz.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd483e079a784e0c0fc10f353809e3a642ec10ec827ca34601a1350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Sun, 01 Feb 2009 17:58:09 -0000

Felix Zielcke wrote:
> Am Sonntag, den 01.02.2009, 11:11 -0500 schrieb BandiPat:
> 
>> Using the 1.96 stable release presently which is suppose to support xfs 
>> now, isn't it?  If there is another version available, please send it to 
>> me or point me to it.
> 
> The 1.96 release is pretty old, almost a year.
> Better get the SVN trunk:
> svn co svn://svn.sv.gnu.org/grub/trunk/grub2
> 
> That should hopefully work for you.
> 
===========
Felix,
You are my new hero!  That was the problem, the XFS I was using.  Once I 
got the newest release built and installed, everything worked as it 
should.  Yaaay!  I can't thank you enough for your help.  It's really a 
very simple and painless process, if all things are correct.

Now I just need to add some other entries to use, plus I would like to 
make the loader screen a bit prettier.  If I just want to boot to 
runlevel 3, can I use the standard boot entry that takes me to the gui 
and just add "append=3" as the last entry?

I also want to add a memtest entry.  The boot loader screen is 
themeable, isn't it or you can use a graphic, jpg or png, etc?  Sorry 
for all the questions, but I'm excited that it finally works.  Now I 
want to start playing and learning.

Thanks again!
Pat

-- 
        ---Zenwalk v5.4--Linux 2.6.27---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




