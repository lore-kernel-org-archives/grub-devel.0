Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2cYg-0003Um-PV
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 17:22:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2cYe-0003TF-Je
	for grub-devel@gnu.org; Wed, 01 Sep 2004 17:22:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2cYc-0003R2-T8
	for grub-devel@gnu.org; Wed, 01 Sep 2004 17:22:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2cYc-0003Qg-Nk
	for grub-devel@gnu.org; Wed, 01 Sep 2004 17:22:18 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2cTd-0001vw-2t
	for grub-devel@gnu.org; Wed, 01 Sep 2004 17:17:09 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 80BCF8F1E
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 23:11:44 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 26251-10 for <grub-devel@gnu.org>;
	Wed,  1 Sep 2004 23:11:42 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6BC778F1B
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 23:11:42 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E0139C045
	for <grub-devel@gnu.org>; Wed,  1 Sep 2004 23:11:41 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<2DBF90B3-FC22-11D8-806D-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 01 Sep 2004 21:11:40 +0000
In-Reply-To: <2DBF90B3-FC22-11D8-806D-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 1 Sep 2004 09:21:13 -0500")
Message-ID: <873c218zjn.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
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
X-List-Received-Date: Wed, 01 Sep 2004 21:22:20 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Also in that case, "ls" could take a long time to complete if the
> block devices it finds need to be spun up etc. pSeries have an
> OF-based menu called SMS (System Management Services) which can list
> all available disks, and that operation takes a while to
> complete. Another idea would be to have "ls" only show devaliases
> (i.e. quick), but also allow "ls /path/to/device/without/an/alias" to
> work.

So we can better keep things like they are now until we have a good
reason to change this.

>>> However, note that I had to comment out the ":0" being appended to the
>>> device path (e.g. "scsi/sd:0"). I'm still not sure why, but when the
>>> ":0" was present, open and close on the block device would succeed but
>>> seek failed. :( More investigation may be needed, as I *think* the
>>> stage1 loader loaded grubof using ":0" in the device name (as seen in
>>> /chosen/bootpath). But with this patch on top of all the other patches
>>> I've sent so far, I get the following output:
>>
>> How was it added?  By tab completion?
>
> The code present now explicitly adds ":0" inside grub_ofdisk_open().

I do remember it now.  For example, hd:2 means the second partition.
When you use ":0" it means use the full disk.  AFAIK it is required
normally, but I can have a look at this and what happens if it is not
used on the new world OF.

> One more possibility is that the ":0" partition can only be opened
> once at a time. As I mentioned, my stage1 seems to load from ":0" but
> I notice it does not close the ihandle after that. Perhaps that is
> causing a problem.

Is it easy to change this?

> Not yet, that ":0" took a lot of time to guess, and then it was past
> my bedtime... :)

That is a known problem. :)

Thanks,
Marco



