Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LThf8-0004CN-OJ
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LThf7-0004Bz-Gb
	for grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LThf6-0004Bl-6l
	for grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:21 -0500
Received: from [199.232.76.173] (port=33280 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LThf5-0004Bi-Un
	for grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:19 -0500
Received: from elasmtp-mealy.atl.sa.earthlink.net ([209.86.89.69]:33395)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LThf5-0006x4-IP
	for grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:19 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-mealy.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LThf4-0006rS-Uh
	for grub-devel@gnu.org; Sun, 01 Feb 2009 14:07:19 -0500
Message-ID: <4985F37C.6040809@earthlink.net>
Date: Sun, 01 Feb 2009 14:09:48 -0500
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
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd483e079a784e0c0fc19ff8f2b9da89659808a8bb3e8e732a70350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Sun, 01 Feb 2009 19:07:21 -0000

Felix Zielcke wrote:
> Am Sonntag, den 01.02.2009, 13:00 -0500 schrieb BandiPat:
> 
>> Felix,
>> You are my new hero!  That was the problem, the XFS I was using.  Once I 
>> got the newest release built and installed, everything worked as it 
>> should.  Yaaay!  I can't thank you enough for your help.  It's really a 
>> very simple and painless process, if all things are correct.
> 
> Nice.
> 
>> Now I just need to add some other entries to use, plus I would like to 
>> make the loader screen a bit prettier.  If I just want to boot to 
>> runlevel 3, can I use the standard boot entry that takes me to the gui 
>> and just add "append=3" as the last entry?
> 
> No append=3 is LILO syntax not GRUB.
> You do it like this:
> linux   /boot/vmlinuz-2.6.26-1-amd64 root=/dev/sda1 3
> By the way you can use grub-mkconfig to generate a grub.cfg for you.
=========
Yes, I saw that grub-mkconfig replaced update-grub for that.  A question 
about that though.  When I ran grub-mkconfig /dev/sda, I looked for the 
file in /boot/grub directory, but none was there.  What I did get was 
the complete file shown in the shell I was using.  I just copied that 
into a new grub.cfg then copied it over to /boot/grub.  Is that normal 
behavior or did I do something wrong or did it put the file somewhere else?

I knew that Suse uses an image for their grub loader screen, but never 
investigated that aspect when i was using it.  I'll play with that a bit 
as I would like to do something prettier.  Right now, I'm very pleased 
to have gotten it working on the computer!

Pat


