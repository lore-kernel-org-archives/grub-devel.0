Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFIiX-0003uE-6G
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 21:07:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFIiW-0003sb-0d
	for grub-devel@gnu.org; Sat, 05 Jul 2008 21:07:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFIiR-0003pb-Tz
	for grub-devel@gnu.org; Sat, 05 Jul 2008 21:07:03 -0400
Received: from [199.232.76.173] (port=39848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFIiR-0003pI-MW
	for grub-devel@gnu.org; Sat, 05 Jul 2008 21:06:59 -0400
Received: from mta21.charter.net ([216.33.127.81]:54198)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KFIiQ-0007jK-LG
	for grub-devel@gnu.org; Sat, 05 Jul 2008 21:06:59 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080706010654.MLWA23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 21:06:54 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080706010654.USPW3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Sat, 5 Jul 2008 21:06:54 -0400
Message-ID: <48701AAF.8090807@isaac.cedarswampstudios.org>
Date: Sat, 05 Jul 2008 21:06:55 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <487002C8.3030307@isaac.cedarswampstudios.org>
	<1215300915.17114.31.camel@dv>
In-Reply-To: <1215300915.17114.31.camel@dv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sun, 06 Jul 2008 01:07:04 -0000

Pavel Roskin wrote:
> On Sat, 2008-07-05 at 19:24 -0400, Isaac Dupree wrote:
> 
>> .  Although, looking at the files, boot/i386/pc/boot.S outputs "GRUB " 
>> and boot/i386/pc/diskboot.S outputs "Loading kernel", so the parts 
>> actually mean different things: maybe it's important that it prints 
>> "GRUB " first in case it never prints anything else?  perhaps there are 
>> other possible code-paths?  In any case, then maybe it should say
>> "GRUB Loading GRUB kernel", or, "GRUB Loading itself" :-)
> 
> Considering that diskboot.img is limited to 512 bytes, I'd rather go
> with "loading" without "kernel".  The result would be "GRUB loading",
> which would look better than your proposals.  The saved bytes could be
> used for some good purpose eventually.

I like that wording: concise and clear (although maybe so concise that 
it gets hard for a user having a problem, to Google for it).

By the way, currently the "Loading" seems to have the first letter 
capitalized (I don't care either way)

-Isaac


