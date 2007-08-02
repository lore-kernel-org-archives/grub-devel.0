Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGe3u-0003vr-Lw
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 13:02:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGe3t-0003u9-5T
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:02:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGe3r-0003rx-1M
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:02:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGe3q-0003rh-KE
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:02:06 -0400
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IGe3p-0006qw-UK
	for grub-devel@gnu.org; Thu, 02 Aug 2007 13:02:06 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id l72H24Uc051957
	for <grub-devel@gnu.org>; Thu, 2 Aug 2007 19:02:04 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980707310129x128a532eua54fe29b29899bf5@mail.gmail.com>
	<87y7gwg7w6.fsf@xs4all.nl>
	<ca0f59980707310500v5e68159cm72486be15a55a59c@mail.gmail.com>
	<87k5sgg42g.fsf@xs4all.nl>
	<ca0f59980707310646o3d1b251bg4acf1fe26081908f@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 02 Aug 2007 19:04:07 +0200
In-Reply-To: <ca0f59980707310646o3d1b251bg4acf1fe26081908f@mail.gmail.com>
	(bean123ch@gmail.com's message of "Tue, 31 Jul 2007 21:46:02 +0800")
Message-ID: <87wswd98c8.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-Detected-Kernel: FreeBSD 4.6-4.9
Subject: Re: Problem with the blocklist command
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
X-List-Received-Date: Thu, 02 Aug 2007 17:02:09 -0000

Bean <bean123ch@gmail.com> writes:

> On 7/31/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Yes, I was afraid of that...  Can you make a patch+changelog of this
>> so it can be fixed in CVS?
>
> Ok, i basicly change read_hook in grub_disk and grub_file, then fix
> the warning. see if it works.

Do you mean that this patch was not tested?  Can you please verify
that this patch works before I commit this?

BTW, your changelog entry came without the header, but I can fix that
before committing.

Thanks,
Marco



