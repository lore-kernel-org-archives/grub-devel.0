Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkie-0004MB-4m
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:16:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkic-0004Jm-I3
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:16:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkib-0004Gr-3Y
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:16:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkia-0004Gd-Py
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:16:36 -0500
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEkia-0008FT-Cd
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:16:36 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FCGZMU034498
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 13:16:35 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
	<1199886620.6568.8.camel@localhost.localdomain>
	<20080109143446.GD2684@thorin>
	<1199890518.16753.8.camel@localhost.localdomain>
	<20080109153648.GA8510@thorin>
	<1199896057.16753.23.camel@localhost.localdomain>
	<20080109234940.GA5331@thorin> <20080110124317.GA5212@thorin>
	<87odbn2uzc.fsf@xs4all.nl> <20080115115658.GC31275@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 13:17:31 +0100
In-Reply-To: <20080115115658.GC31275@thorin> (Robert Millan's message of "Tue, 
	15 Jan 2008 12:56:58 +0100")
Message-ID: <877iib2sh0.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] fix `lvm' and `raid' loading for grub-install/core.img
	and update-grub/grub.cfg problems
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
X-List-Received-Date: Tue, 15 Jan 2008 12:16:38 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Jan 15, 2008 at 12:23:19PM +0100, Marco Gerards wrote:
>> Robert Millan <rmh@aybabtu.com> writes:
>> 
>> > New patch, a bit simpler (after giving it a though, I don't think the gained
>> > speed is worth the extra complication)
>> 
>> What does this patch fix?  Too many problems in one thread...
>
> It fixes loading of lvm/raid modules in two situations:
>
>   - In core.img, by grub-install, when they're needed to access /boot.
>     This is still not enough to get it working due to another bug
>     (detection of partmap).
>
>   - In grub.cfg, by update-grub, when they're needed to access /usr
>     for the font file.

Oh, great.  Why can't this font be put in /boot/grub?  Using /usr can
mean we need: raid, lvm, fshelp, a fs and a partitioning scheme module
in addition to what we need to access /boot.

>> BTW, does it also work for the case both LVM and RAID are used?
>
> No, for that we need to handle recursion in grub-probe, which is the same
> we'll need to get partmap detection working on lvm/raid.

You are working on this?  Or is this bug documented?

--
Marco



