Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2W4j-0002KN-2R
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 10:27:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2W4h-0002K6-AD
	for grub-devel@gnu.org; Wed, 01 Sep 2004 10:26:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2W4e-0002Jb-9b
	for grub-devel@gnu.org; Wed, 01 Sep 2004 10:26:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2W4e-0002JY-6y
	for grub-devel@gnu.org; Wed, 01 Sep 2004 10:26:56 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2Vzh-0008Ah-0G
	for grub-devel@gnu.org; Wed, 01 Sep 2004 10:21:49 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[192.168.0.6])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C2Vzb-0003qo-Am
	for grub-devel@gnu.org; Wed, 01 Sep 2004 07:21:43 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87acwafjfc.fsf@marco.marco-g.com>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <2DBF90B3-FC22-11D8-806D-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 1 Sep 2004 09:21:13 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7942465615d790c601c33aa3fef75b3c35350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Wed, 01 Sep 2004 14:26:59 -0000

On Sep 1, 2004, at 4:05 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> The current Open Firmware code only examines the devaliases when
>> searching for disks present. (In general we probably want to search
>> the whole device tree, but this behavior is ok for now.)
>
> The best behavior would be:
>
> 1) Look up all devaliases.
> 2) Look up all nodes in the tree that do not have a valid devalias.
>
> What do you think about that?

That is to give preference to devices listed in devalias? I guess that 
would also ensure that the shorter aliases (e.g. "hd") appear in the UI 
rather than the full path. At any rate, it sounds reasonable.

I think the grub_children_iterate() function should help with that. 
However, some systems (large pSeries servers) have very big device 
trees, so if we're going to recurse we need to be careful about our 
stack space...

Also in that case, "ls" could take a long time to complete if the block 
devices it finds need to be spun up etc. pSeries have an OF-based menu 
called SMS (System Management Services) which can list all available 
disks, and that operation takes a while to complete. Another idea would 
be to have "ls" only show devaliases (i.e. quick), but also allow "ls 
/path/to/device/without/an/alias" to work.

>> However, note that I had to comment out the ":0" being appended to the
>> device path (e.g. "scsi/sd:0"). I'm still not sure why, but when the
>> ":0" was present, open and close on the block device would succeed but
>> seek failed. :( More investigation may be needed, as I *think* the
>> stage1 loader loaded grubof using ":0" in the device name (as seen in
>> /chosen/bootpath). But with this patch on top of all the other patches
>> I've sent so far, I get the following output:
>
> How was it added?  By tab completion?

The code present now explicitly adds ":0" inside grub_ofdisk_open().

> I wonder what the ":0" means?  A partition?  The last used partition
> or so.  I think I can look this up.

When I boot I do this: "boot scsi/sd:0". That seems to mean "find the 
first partition marked bootable in the partition map and boot that." 
I'm pretty sure that OF partition numbers are 1-based, so partition 1 
is the partition map, and partition 0 has special meaning... it may 
only have special meaning for "boot". Hmm, maybe if I open :0 and do a 
read (without seek) it will give me the first block of my stage1. Might 
be worth playing with just for curiosity, but I'm really hoping that 
your system also works without the ":0"... otherwise I have more 
investigating to do.

One more possibility is that the ":0" partition can only be opened once 
at a time. As I mentioned, my stage1 seems to load from ":0" but I 
notice it does not close the ihandle after that. Perhaps that is 
causing a problem.

>> grub> ls
>> (scsi/sd) (scsi/sd,0) (scsi/sd,1) (scsi/sd,2) (scsi/sd,3) (scsi/sd,4)
>> (scsi/sd,5)
>> grub> ls (scsi/sd,5)/
>> lost+found/ dev/ etc/ tmp/ var/ proc/ bin/ boot/ home/ lib/ mnt/ opt/
>> root/ sbin/ usr/ halt
>>
>> That's pretty good. :)
>
> Absolutely!  Have you tested the linux loader, BTW?

Not yet, that ":0" took a lot of time to guess, and then it was past my 
bedtime... :)

-Hollis



