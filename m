Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAKxK-0003ti-Gh
	for mharc-grub-devel@gnu.org; Mon, 03 Feb 2014 09:57:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ben.guthro@gmail.com>) id 1WAIqr-00065Y-T2
	for grub-devel@gnu.org; Mon, 03 Feb 2014 07:42:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ben.guthro@gmail.com>) id 1WAIqq-0003RB-FI
	for grub-devel@gnu.org; Mon, 03 Feb 2014 07:42:13 -0500
Received: from mail-vc0-x22a.google.com ([2607:f8b0:400c:c03::22a]:43463)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ben.guthro@gmail.com>) id 1WAIqq-0003R6-AK
	for grub-devel@gnu.org; Mon, 03 Feb 2014 07:42:12 -0500
Received: by mail-vc0-f170.google.com with SMTP id hu8so4798341vcb.29
	for <grub-devel@gnu.org>; Mon, 03 Feb 2014 04:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=YEzCpo4tsZPQIJeTksHAkWteOdMKriiBn7yvcaJmSMg=;
	b=VB7zbtIDVVk16iSGKW0IZyJgSrIbYxPY/5hAjTDJzE8tGI2XSPPsj8andDpWeslMfL
	yK84WjDVhipdY0B8fMIGdWqIyRg8dD9ojpjdHupj13wRt28SF7QFZpO6Wgf3MvxiflLi
	Uyx3Z37fdmmvh+g36/SzV5SU+IeQEO8XMTxd66jZSMKdW5KxB0ts4+iafxaaxmVFrJxs
	9pLN4IAoO0GNB+msA5meScFkzk6BVrxftlt5gqd3oq8yUjW1yc8TFj+SBEVeKQsOCS7g
	qCFMh2NgGS0kxWLKobCcLgw4j+PP8uF/ENtKW2yDiRjxqwBBzeZILr1fQPJ5mgofXzly
	0GWg==
MIME-Version: 1.0
X-Received: by 10.58.161.227 with SMTP id xv3mr563235veb.31.1391431331525;
	Mon, 03 Feb 2014 04:42:11 -0800 (PST)
Sender: ben.guthro@gmail.com
Received: by 10.58.249.173 with HTTP; Mon, 3 Feb 2014 04:42:11 -0800 (PST)
In-Reply-To: <20140203115746.GA18795@riva.ucam.org>
References: <52EE9BBF.3090906@gmail.com> <20140203115746.GA18795@riva.ucam.org>
Date: Mon, 3 Feb 2014 07:42:11 -0500
X-Google-Sender-Auth: 94KBVDHdrJp8YCx2D_WfydD4asE
Message-ID: <CAOvdn6WRxfKwSV+6C9Wb-QWDU9F0+cQEyv6PGRL8PGvgXye34A@mail.gmail.com>
Subject: Re: grub2 code
From: Ben Guthro <ben@guthro.net>
To: Colin Watson <cjwatson@ubuntu.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22a
X-Mailman-Approved-At: Mon, 03 Feb 2014 09:57:00 -0500
Cc: grub-devel@gnu.org, Roger Cruz <roger.cruz@citrix.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 03 Feb 2014 12:42:15 -0000

On Mon, Feb 3, 2014 at 6:57 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sun, Feb 02, 2014 at 07:25:51PM +0000, Robert Parnell wrote:
>> I was just looking at the grub2 source code and saw that
>> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO
>> <https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/TODO>
>> says to contact with questions.
>> I was looking at the source because I encountered a bug on my machine
>> that has been previously reported
>> (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1027694) and
>> thought I'd have a look to see if I could find the problem.
>> So I have 2 questions:
>> 1. Is the code on launchpad the up to date code?
>
> It's an automatically-imported version of the Ubuntu packaging.  It's
> up-to-date with what we're shipping, yes, but we do our work in git
> these days.  The upstream code is here:
>
>   http://git.savannah.gnu.org/gitweb/?p=grub.git
>
> ... and the packaging used by both Debian and Ubuntu is here (the
> "experimental" branch is most current):
>
>   http://anonscm.debian.org/gitweb/?p=pkg-grub/grub.git
>
>> 2. Line 177 of
>> https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S
>> <https://bazaar.launchpad.net/%7Eubuntu-branches/ubuntu/trusty/grub2/trusty/view/head:/grub-core/boot/i386/pc/startup_raw.S>
>> is a function that flushes the keyboard buffer, could this be what is
>> causing the bug?
>
> That seems unrelated.
>
> Ben's patch referenced in https://savannah.gnu.org/bugs/?34547 touches
> code that I wrote and that I maintain as a patch, so this would
> presumably be my problem to fix.  But I don't understand why Ben's patch
> fixes anything related to NumLock.  The code being commented out is
> essentially:
>
>         movw    $(GRUB_MEMORY_MACHINE_BIOS_DATA_AREA_ADDR + 0x17), %bx
>         andb    $3, (%bx)
>
> ... followed by something that tests the condition flags.  But all that
> does is test whether either Shift key is held down, not actually set the
> NumLock state (see http://www.bioscentral.com/misc/bda.htm).  That is,
> it reads from the BIOS Data Area, but it doesn't write to it.
>
> Ben (CCed), could you shed some light on why your patch would fix this?

Adding Roger Cruz, as he was the original author of this fix, where I
was just trying to get it upstreamed - though, this was quite some
time since he developed it (Oct 2011), so I'm sure this isn't exactly
fresh in his mind.

Roger, could you shed some light on  this?

Ben

>
> Thanks,
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]

