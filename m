Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lpaox-0000af-F4
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lpaov-0000YW-NJ
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lpaoq-0000Vr-0E
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:56 -0400
Received: from [199.232.76.173] (port=45189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lpaop-0000Vo-Tp
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:51 -0400
Received: from elasmtp-scoter.atl.sa.earthlink.net ([209.86.89.67]:59906)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1Lpaop-0008Ni-KU
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:51 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-scoter.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1Lpaop-0004iO-7I
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:15:51 -0400
Message-ID: <49D58D76.1020100@earthlink.net>
Date: Fri, 03 Apr 2009 00:15:50 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49D52767.4050603@earthlink.net> <1238710774.10732.16.camel@mj>
In-Reply-To: <1238710774.10732.16.camel@mj>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48ce0aaa728839d997918b064d44a0abd986936b69e59fefa2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Grub2 svn2059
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
X-List-Received-Date: Fri, 03 Apr 2009 04:15:58 -0000

Pavel Roskin wrote:
> On Thu, 2009-04-02 at 17:00 -0400, BandiPat wrote:
>> Hi guys,
>> Help a Grub2 novice out please.  I try to keep up with most of the 
>> changes you guys make, but I've either missed something or there is a 
>> problem with the latest svn release, listed in the subject.
> 
> Why are you writing that?  Did any previous revision work for you?
-------
Sure, presently using svn2031 and have had no problems like this with
any other previous build.

> 
>> Upon building the package for Zenwalk, installing, then running 
>> grub-install, I rebooted the machine to test.  I got the "Welcome to 
>> Grub2" then an error!
>> error:  the symbol 'grub_command_list not found
>> Entering Rescue mode...
> 
> I cannot reproduce that problem with revision 2059.  Please give details
> how exactly you built and installed GRUB.
> -----------
I can include my build script, if that will help you determine the
problem.  I can assure you though the only changes I made in the script
from 2031 to 2059 was the version number though.  Installation was
standard "upgradepkg", then I ran grub-install (device).  Could it be
that something didn't copy over?  I'm using ext3 filesystem, where I was
using xfs, but again 2031 works fine.

>> What happened?
> 
> GRUB cannot find some module, probably "minicmd".  Please post the
> output of "ls" and "set".  Perhaps "prefix" points to an undetected
> device.
> --------
I didn't write that down when testing 2059 and cannot remember the
output of either, sorry.

>>   Did I fail to build it correctly?
> 
> I don't know.  You message doesn't indicate any build failures.
> ========
I ask this in case there was something else I needed to include in the
./configure I may have left out.  One thing I'll mention, but I don't
believe it plays a part, is that we just started using the latest gcc 4.3.3?

> It looks like the failure happens before grub.cfg is loaded, so the
> contents of grub.cfg is irrelevant at that stage.
> 
--------
Ok, so either something failed to compile or I built it incorrectly.
Included find the build text, which may be of help.  I did not see any
errors.  The mail list wouldn't take the large text file, so I'll post 
it on my download site for you to grab with the build script.
http://zenwalk.pinguix.com/user-accounts/BandiPat/files,etc/build-grub2.sh
http://zenwalk.pinguix.com/user-accounts/BandiPat/files,etc/grub2-svn2059-build.txt

thanks again,
Pat



