Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGfbi-0006EU-Ro
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 14:41:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGfbg-0006EI-FD
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:41:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGfbe-0006Dg-V0
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:41:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGfbe-0006Dd-NM
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:41:06 -0400
Received: from smtp-vbr17.xs4all.nl ([194.109.24.37])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IGfbe-0001jB-9z
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:41:06 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr17.xs4all.nl (8.13.8/8.13.8) with ESMTP id l72If56o013185
	for <grub-devel@gnu.org>; Thu, 2 Aug 2007 20:41:05 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980707310129x128a532eua54fe29b29899bf5@mail.gmail.com>
	<87y7gwg7w6.fsf@xs4all.nl>
	<ca0f59980707310500v5e68159cm72486be15a55a59c@mail.gmail.com>
	<87k5sgg42g.fsf@xs4all.nl>
	<ca0f59980707310646o3d1b251bg4acf1fe26081908f@mail.gmail.com>
	<87wswd98c8.fsf@xs4all.nl>
	<ca0f59980708021127s511ddc30gac69d47d1ec0d3cf@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 02 Aug 2007 20:43:08 +0200
In-Reply-To: <ca0f59980708021127s511ddc30gac69d47d1ec0d3cf@mail.gmail.com>
	(bean123ch@gmail.com's message of "Fri, 3 Aug 2007 02:27:11 +0800")
Message-ID: <877iod93r7.fsf@xs4all.nl>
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
X-List-Received-Date: Thu, 02 Aug 2007 18:41:09 -0000

Bean <bean123ch@gmail.com> writes:

> On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Bean <bean123ch@gmail.com> writes:
>>
>> > On 7/31/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> >> Yes, I was afraid of that...  Can you make a patch+changelog of this
>> >> so it can be fixed in CVS?
>> >
>> > Ok, i basicly change read_hook in grub_disk and grub_file, then fix
>> > the warning. see if it works.
>>
>> Do you mean that this patch was not tested?  Can you please verify
>> that this patch works before I commit this?
>>
>
> I have tested the blocklist command in fat, ntfs and ext2 partition,
> the result seems fine. I didn't try the other fs, but I guess they'll
> be ok.

Committed.

Thanks,
Marco



