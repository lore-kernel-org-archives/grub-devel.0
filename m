Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KET2I-0002yx-5V
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 13:56:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KET2F-0002wj-TV
	for grub-devel@gnu.org; Thu, 03 Jul 2008 13:55:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KET2F-0002vx-3f
	for grub-devel@gnu.org; Thu, 03 Jul 2008 13:55:59 -0400
Received: from [199.232.76.173] (port=40027 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KET2E-0002vd-Se
	for grub-devel@gnu.org; Thu, 03 Jul 2008 13:55:58 -0400
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24]:2849)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KET2E-0006uX-FC
	for grub-devel@gnu.org; Thu, 03 Jul 2008 13:55:58 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m63Htu63052982
	for <grub-devel@gnu.org>; Thu, 3 Jul 2008 19:55:57 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806130007u25b35b31l70028fe2c488ca8e@mail.gmail.com>
	<20080614193028.GB840@thorin>
	<ca0f59980806141244t6ed39f11x7768c1cbd8105472@mail.gmail.com>
	<20080615132552.GA17222@thorin>
	<ca0f59980806150709w386f9fc7q132aecda13c87bc3@mail.gmail.com>
	<ca0f59980806300606p11dfcf0frd64b46cb1a3a2df5@mail.gmail.com>
	<20080701155427.GA6985@thorin>
	<ca0f59980807020039h1fcd3ae6p9e37ca77bdd0880f@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 03 Jul 2008 20:04:18 +0200
In-Reply-To: <ca0f59980807020039h1fcd3ae6p9e37ca77bdd0880f@mail.gmail.com>
	(bean123ch@gmail.com's message of "Wed, 2 Jul 2008 15:39:49 +0800")
Message-ID: <877ic27skd.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Save/Load environment variable support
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
X-List-Received-Date: Thu, 03 Jul 2008 17:56:00 -0000

Bean <bean123ch@gmail.com> writes:

> On Tue, Jul 1, 2008 at 11:54 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Mon, Jun 30, 2008 at 09:06:28PM +0800, Bean wrote:
>>> Hi,
>>>
>>> This is the new patch, some changes:
>>>
>>> 1, envblk.h, remove GRUB_ENVBLK_RDIR and the like, they're not needed
>>> in this patch.
>>> 2, util/envblk.c, use grub_* function for string manipulation.
>>> 3, commands/loadenv.c, use grub_disk_read/grub_disk_write to
>>> read/write disk, the problem of lower level api is that they don't
>>> update the cache.
>>>
>>> If there is no problem, I'd like to commit this soon.
>>
>> Fine with me!
>
> Committed.

Great!  Can you explain how it works?

--
Marco



