Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EEDuS-00016M-Gb
	for mharc-grub-devel@gnu.org; Sat, 10 Sep 2005 18:33:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EEDuM-00012I-Uz
	for grub-devel@gnu.org; Sat, 10 Sep 2005 18:33:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EEDuJ-00010i-UL
	for grub-devel@gnu.org; Sat, 10 Sep 2005 18:33:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EEDuJ-0000y3-0E
	for grub-devel@gnu.org; Sat, 10 Sep 2005 18:33:11 -0400
Received: from [165.212.64.32] (helo=cmsout02.mbox.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EEDpH-00054t-GY
	for grub-devel@gnu.org; Sat, 10 Sep 2005 18:27:59 -0400
Received: from cmsout02.mbox.net (cmsout02.mbox.net [165.212.64.32])
	by cmsout02.mbox.net (Postfix) with ESMTP id 361154C835
	for <grub-devel@gnu.org>; Sat, 10 Sep 2005 22:27:42 +0000 (GMT)
Received: from uadvg129.cms.usa.net [165.212.11.129] by cmsout02.mbox.net via
	smtad (C8.MAIN.3.21U); Sat, 10 Sep 2005 22:27:42 GMT
X-USANET-Source: 165.212.11.129  IN   warp-9.9@usa.net uadvg129.cms.usa.net
X-USANET-MsgId: XID238JiJwbQ2241X02
Received: from null [70.19.203.100] by uadvg129.cms.usa.net
	(ASMTP/warp-9.9@usa.net) via mtad (C8.MAIN.3.25R) 
	with ESMTP id 888JiJwbO0281M29; Sat, 10 Sep 2005 22:27:40 GMT
X-USANET-Auth: 70.19.203.100   AUTH warp-9.9@usa.net null
Message-ID: <013601c5b656$db48ef40$0a01a8c0@null>
From: "Leif W" <warp-9.9@usa.net>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <010d01c5b619$b1525dd0$0a01a8c0@null>
	<87vf18rdxg.fsf@student.han.nl>
Date: Sat, 10 Sep 2005 18:27:39 -0400
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook Express 6.00.2900.2670
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2670
Z-USANET-MsgId: XID888JiJwbO0281X29
Subject: Re: Support of advanced RAID features in GRUB 2?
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
X-List-Received-Date: Sat, 10 Sep 2005 22:33:18 -0000

> From: "Marco Gerards" <metgerards@student.han.nl>
> Sent: 2005 September 10 Saturday 14:11
>
> "Leif W" <warp-9.9@usa.net> writes:
>
> Hi,
>
>> There seem to be some areas where support hasn't been implemented in
>> GRUB 2.  I've checked the manual, FAQ and the archives of this
>> list. Firstly I was wondering if there were any known workarounds 
>> with
>> GRUB 2, from the ugly or tedious to the not-so-bad techniques, any 
>> and
>> all. Secondly I was just wondering if anyone had any plans for this?
>
> You are right, GRUB 2 is still in development and missing many
> features.

Right, but the other part of the question had to do with some planning. 
I did see a TODO page in the Wiki, but not much indication of status, as 
in "it would be nice to do" (requirements gathering), "I've been 
thinking of how to do" (design), or "I was planning to do it" 
(implementation), or "it's in CVS now" (testing).  Just curious about a 
rough idea of what stage these things are at right now.

>> * RAID 1, RAID 10, RAID5
>
> What kind of support would you like for RAID 1?  It's a mirror so it
> should work now, right?

Well, normally, but there's the cases when it's not an exact mirror. 
Say I changed some files and one disc wrote but there was a power outage 
before the other finished, or the disc failed mid-write so only one disc 
could be written.  Or everything seems to be working fine, but one day I 
go to boot up and one disc is bad.

> How should GRUB detect RAID devices?  Or should the user configure it
> manually?

Well, there's two parts to the question, from a user view and a 
programmer view.  As a user, I'm asking about the existing configuration 
options.  How might I achieve the desired ends?  The other half for 
programmers might be to ask, "How would I inspect a disc and determine 
if it's a RAID device, and how to proceed?"  I do not know enough about 
the specific format of the partition tables, raid super blocks or 
filesystem super blocks, or how to integrate with existing code 
libraries to make these data structures more easily digestible.  I can 
only speculate.  Right now, I'd settle for even specifying manually in 
GRUB on each boot, and write the working config to a file and generate a 
GRUB boot floppy while I work out the rest of the specifics.

>> * Picking the most up-to-date drive
>
> Can you please explain this in detail?

See above.

One of my questions was missing, that of partitioned RAID arrays. 
Another question I tacked on to a subsequent email, that of how to 
handle LVM on top of RAID.  I'm just skimming through various config 
options in Linux Software HOWTO, where it mentions a benefit of putting 
LVM/EVM on top of raid is partitions can be non-destructively resized, 
and some file systems like XFS support non-destructive hot resizing 
(I.E. for root).  No rebooting to a Knoppix disc, backing up data, 
fiddling with partition sizes and limitations, restoring data.  But 
then, I don't have any idea if XFS is supported by GRUB either.  :-)

With all of these more more complex or esoteric configurations, it is 
looking more and more like the only generic solution is to use an 
initial ram disc with kernel, and ram disc placed on a very conservative 
partition and file system, possibly at the beginning of the disc (if it 
might move onto older hardware with a 1024 cylinder boot limitation).

Leif




