Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D1Aga-0000Jh-SS
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2005 16:56:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D1AgR-0000GI-BF
	for grub-devel@gnu.org; Tue, 15 Feb 2005 16:56:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D1AgI-0000Bd-9v
	for grub-devel@gnu.org; Tue, 15 Feb 2005 16:56:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D1AgH-00009D-St
	for grub-devel@gnu.org; Tue, 15 Feb 2005 16:56:29 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D1ANy-0005P6-0Z
	for grub-devel@gnu.org; Tue, 15 Feb 2005 16:37:34 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6988A855B
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 22:31:12 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 32271-04 for <grub-devel@gnu.org>;
	Tue, 15 Feb 2005 22:31:11 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 541E4847F
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 22:31:11 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E2C47C045
	for <grub-devel@gnu.org>; Tue, 15 Feb 2005 22:31:10 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050213165452.GA4503@miracle> <87mzu8tiid.fsf@marco.marco-g.com>
	<5c9273e9e7f6eba181c088feaedb314c@penguinppc.org>
	<87mzu7arut.fsf@marco.marco-g.com>
	<ffb5c18aeb08310b033413d1452373ae@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 15 Feb 2005 21:31:27 +0000
In-Reply-To: <ffb5c18aeb08310b033413d1452373ae@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 15 Feb 2005 10:39:04 -0600")
Message-ID: <87fyzxy0gg.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] set prefix on PPC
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
X-List-Received-Date: Tue, 15 Feb 2005 21:56:44 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

>> How is the file blessed and why does that make it a problem to keep
>> /boot on a HFS partition?
>
> The file is blessed with hfsutils, spefically hattrib(1). I do not
> know if the in-kernel HFS(+) drivers allow for such changes (via
> ioctls for example). That will be worth investigating.
>
> Actually it seems I was mistaken, and "blessed" refers to the
> directory rather than the file itself. I believe then the proper file
> to be booted is found from its 4-byte HFS file type, "tbxi" being the
> magic "Mac OS kernel" type.

Ok.  But the file does not need to be blessed to boot from it.  It's
just used so the user can use:

boot hd,0

instead of:

boot hd,0:grubof

To me the second sounds good enough.  Or does that cause other problems?

> Ok. I assume you want to test my patch and review it further, so I
> will wait for more comments before committing it.

Sure, I will test and review it on both of my PPC systems and review
the patch.  I hope you understand that it can take a while. :/

>> I don't want to add a fancy parser yet.  At the moment we just use a
>> single argument.  If more will be used, this code has to be changed.
>
> And in that case, the format of "bootargs" will have to change
> too. It's never too early to think about backwards compatibility,
> especially if people are thinking of packaging and distributing a
> grub2.deb... :)

Huh?  Why would backward compatibility be broken?

>>> Confused... how is this related to bootargs and prefix?
>>
>> It is required to make GNU/Linux boot here, just like the bootargs
>> stuff. ;)
>>
>> It is separated with a blank line to make clear they do not serve the
>> same purpose.
>
> I thought each ChangeLog entry represented a distinct "changeset",
> with changesets being logically different changes to a group of
> files. The ChangeLog was explained to me as emulating a changeset in
> version control systems that lack the concept (such as CVS).

From the GCS:

   "Separate unrelated change log entries with blank lines.  When two
entries represent parts of the same change, so that they work together,
then don't put blank lines between them.  Then you can omit the file
name and the asterisk when successive entries are in the same file."

Did I misinterpret this?

> Since I believe the ChangeLog is an anachronism, I don't really care
> what it looks like or what format it's in. But since these changes are
> logically distinct, I believe they should at least be committed with
> separate "cvs commit" commands.

One commit it one ChangeLog entry, it's the same.

Thanks,
Marco



