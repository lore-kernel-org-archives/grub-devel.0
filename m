Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EibBP-0004Fg-92
	for mharc-grub-devel@gnu.org; Sat, 03 Dec 2005 12:28:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EibBO-0004FU-2e
	for grub-devel@gnu.org; Sat, 03 Dec 2005 12:28:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EibBM-0004Es-CW
	for grub-devel@gnu.org; Sat, 03 Dec 2005 12:28:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EibBM-0004Ep-87
	for grub-devel@gnu.org; Sat, 03 Dec 2005 12:28:20 -0500
Received: from [69.17.117.23] (helo=mail21.sea5.speakeasy.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EibBX-0006AR-AE
	for grub-devel@gnu.org; Sat, 03 Dec 2005 12:28:31 -0500
Received: (qmail 190 invoked from network); 3 Dec 2005 17:28:14 -0000
Received: from dsl093-053-089.blt1.dsl.speakeasy.net (HELO [10.0.1.2])
	([66.93.53.89]) (envelope-sender <andre-smith@speakeasy.net>)
	by mail21.sea5.speakeasy.net (qmail-ldap-1.03) with RC4-SHA encrypted
	SMTP for <grub-devel@gnu.org>; 3 Dec 2005 17:28:14 -0000
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <8764q6pc75.fsf@xs4all.nl>
References: <7AD654D7-3FC1-452B-99EA-6B43B67C85FF@speakeasy.net>
	<4d84612795ff256ef07442b799a03518@penguinppc.org>
	<E942266C-B82E-4266-B0DE-1B39801D2C91@speakeasy.net>
	<8764q6pc75.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <A8DA1B9F-55C1-4D5B-B458-69243B51ED26@speakeasy.net>
Content-Transfer-Encoding: 7bit
From: Andre Smith <andre-smith@speakeasy.net>
Date: Sat, 3 Dec 2005 12:30:26 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: Broken Build on Mac OS X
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
X-List-Received-Date: Sat, 03 Dec 2005 17:28:22 -0000

Thank you for that information Marco. I will get on the gcc mailing  
list to see if there is a known process for re-enabling nested  
functions. I swear that really bites, and I wish Apple used some sort  
of flag to disable that feature. If I find out something positive,  
I'll report back to GRUB2 list.

Andre


On Dec 3, 2005, at 8:00 AM, Marco Gerards wrote:

> Andre Smith <andre-smith@speakeasy.net> writes:
>
>> gcc -Icommands -Igrub2/commands -I. -Iinclude -Igrub2/include -Wall -
>> W -DGRUB_DATADIR=\"/usr/local/share/grub/powerpc-ieee1275\" -g -O2 -
>> DGRUB_UTIL=1  -c -o grub_emu-commands_help.o grub2/commands/help.c
>> grub2/commands/help.c: In function 'grub_cmd_help':
>> grub2/commands/help.c:42: error: nested functions are not supported
>> on MacOSX
>> grub2/commands/help.c:65: error: nested functions are not supported
>> on MacOSX
>> make: *** [grub_emu-commands_help.o] Error 1
>
> After searching a bit with google, I found this thread:
>
> http://lists.apple.com/archives/Xcode-users/2005/Nov/msg00267.html
>
> It seems that the apple version of gcc (?) had nested functions
> disabled because of the executable stack.  It seems to me that this
> was done by the apple developers and not by the gcc developers.
>
> The reason they did this was because they was to disable executable
> stacks.  And the way they did seems quite awkward to me.  Instead of
> disabling it by default they just disabled it completely.  You might
> have to consider building gcc yourself or using an older version.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



