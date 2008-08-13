Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTCz3-0001td-O3
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 05:49:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTCz1-0001s8-Mq
	for grub-devel@gnu.org; Wed, 13 Aug 2008 05:49:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTCz0-0001rA-Sy
	for grub-devel@gnu.org; Wed, 13 Aug 2008 05:49:35 -0400
Received: from [199.232.76.173] (port=52108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTCz0-0001qt-E9
	for grub-devel@gnu.org; Wed, 13 Aug 2008 05:49:34 -0400
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26]:2072)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KTCyz-0003eE-T1
	for grub-devel@gnu.org; Wed, 13 Aug 2008 05:49:34 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7D9nWGk082527
	for <grub-devel@gnu.org>; Wed, 13 Aug 2008 11:49:33 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980808111838n49af5008p42dd044d0e8b18c9@mail.gmail.com>
	<20080812085731.GB381@thorin>
	<ca0f59980808120220n32b6ae7bj20ba0329b89980e4@mail.gmail.com>
	<20080812102711.GA3080@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Aug 2008 11:53:08 +0200
In-Reply-To: <20080812102711.GA3080@thorin> (Robert Millan's message of "Tue, 
	12 Aug 2008 12:27:11 +0200")
Message-ID: <871w0tb5rv.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Idea: Use extended blocklist format to support installing to
	raid device.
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
X-List-Received-Date: Wed, 13 Aug 2008 09:49:36 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Aug 12, 2008 at 05:20:54PM +0800, Bean wrote:
>> 
>> Hi,
>> 
>> Right, but we can't get rid of it totally. For example, if they don't
>> reserve enough space at the beginning of disk, there is no way to
>> install grub2 without blocklist. And, some people may want to install
>> to partition instead of mbr. blocklist is useful in small media as
>> well, like floppy, which don't the luxury of mbr.
>
> My point is that users shouldn't provide this kind of insane setups and
> expect GRUB to work well in them.  Instead of jumping through hoops in order
> to support them no matter what, I find it perfectly reasonable that we refuse
> to do it.
>
> To me, this sounds like a slippery slope.  Users come requesting support for
> all sort of weird setups all the time (I remember a recent thread from someone
> who wanted to boot right away from LVM without partition table).  GRUB is
> free software, so everyone can adjust it to their needs, but when we implement
> the code to support one of these setups, we're basically promising to support
> it in the future, deal with user problems and bug fixes.  This shouldn't be
> treated lightly IMHO.

I personally have no problems with saying no from time to time :-)

--
Marco



