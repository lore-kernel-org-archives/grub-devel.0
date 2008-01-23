Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHbT2-0007aA-PI
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 04:00:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHbSx-0007To-Rx
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:00:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHbSt-0007MT-1B
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:00:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHbSs-0007MI-Ss
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:00:10 -0500
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHbSs-0003Ic-Bc
	for grub-devel@gnu.org; Wed, 23 Jan 2008 04:00:10 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0N908Co004626
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 10:00:09 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1200443894.16148.16.camel@dv>
	<ca0f59980801182312h1c275f2m44ca7ce88cef73ca@mail.gmail.com>
	<874pd7xy3b.fsf@xs4all.nl>
	<ca0f59980801220239k4dd301d1jcd63bd8c6335cc67@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 10:01:25 +0100
In-Reply-To: <ca0f59980801220239k4dd301d1jcd63bd8c6335cc67@mail.gmail.com>
	(bean123ch@gmail.com's message of "Tue, 22 Jan 2008 18:39:17 +0800")
Message-ID: <87tzl4syoq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: hfs breakage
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
X-List-Received-Date: Wed, 23 Jan 2008 09:00:18 -0000

Bean <bean123ch@gmail.com> writes:

> On Jan 21, 2008 6:38 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Bean <bean123ch@gmail.com> writes:
>>
>> Hi Bean,
>>
>> Thanks for picking this one up!
>>
>> [...]
>>
>> >> Moreover, if I mount the image as loop in Linux and remove files "grub"
>> >> and "grub.cfg", "ls" in grub-emu will go into infinite loop and print
>> >> "ofboot.b pc.mod raid.mod reboot.mod reiserfs.mod search.mod sfs.mod
>> >> sun.mod suspend.mod terminal.mod" over and over again.
>> >
>> > I think i figure out the problem, please try the following patch.
>> >
>> >       * fs/hfs.c : Add magic values for cnid
>>
>> Did you forget the function name?
>
> perhaps i should use a name for the enum, something like hfs_cnid_t.

That might help :-)

Otherwise you have to list all the values in the changelog entry...

>> >       (grub_hfs_iterate_records): Use the correct file number for extents
>> > and catalog file. Fix problem in next index calculation.
>>
>> This line is too long, I think?  Can you wrap this manually?
>
> ok.

:-)

>>
>> >       (grub_hfs_find_node): Replace recursive function call with loop.
>> >       (grub_hfs_iterate_dir): Replace recursive function call with loop.
>>
>> :-)
>>
>> I guess this code sucked a bit ;-)
>
> is the fix ok ?

Yes, it seems so to me at least.  I was talking about my code :-)

>> > diff --git a/fs/hfs.c b/fs/hfs.c
>> > index e8e9c3e..3480d3e 100644
>> > --- a/fs/hfs.c
>> > +++ b/fs/hfs.c
>> > @@ -43,6 +43,16 @@ enum
>> >      GRUB_HFS_FILETYPE_FILE = 2
>> >    };
>> >
>> > +/* Catalog node ID (CNID).  */
>> > +enum
>> > +  {
>> > +    GRUB_HFS_CNID_ROOT_PARENT = 1,
>> > +    GRUB_HFS_CNID_ROOT = 2,
>> > +    GRUB_HFS_CNID_EXT = 3,
>> > +    GRUB_HFS_CNID_CAT = 4,
>> > +    GRUB_HFS_CNID_BAD = 5
>> > +  };
>>
>> This is missing in the changelog entry.
>>
>> >  /* A node descriptor.  This is the header of every node.  */
>> >  struct grub_hfs_node
>> >  {
>> > @@ -447,7 +457,8 @@ grub_hfs_iterate_records (struct grub_hfs_data
>> > *data, int type, int idx,
>> >
>> >        /* Read the node into memory.  */
>> >        blk = grub_hfs_block (data, dat,
>> > -                         0, idx / (data->blksz / nodesize), 0);
>> > +                            (type == 0) ? GRUB_HFS_CNID_CAT :
>> > GRUB_HFS_CNID_EXT,
>> > +                         idx / (data->blksz / nodesize), 0);
>>
>> What was the problem here?
>
> extents file and catalog file uses special file number, 3 and 4,
> respectively. for example, in sda.img, sector 5:
>
> 00 00 00 00 00 00 00 00 FF 01 00 01 00 00 07 00
> 00 00 00 04 00 2D 04 C3 00 0F 00 00 00 00 00 00
>
> this is the first extent of catalog file that's not stored in super
> block, you can see that it use 4 as the file number.

This applies in general?  I do not have a working mac around ATM to
test with...

--
Marco



