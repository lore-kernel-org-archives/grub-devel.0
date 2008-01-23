Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHkq7-0005hF-4O
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 14:00:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHkq5-0005h7-15
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:00:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHkq2-0005gv-Tj
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:00:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHkq2-0005gs-QK
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:00:42 -0500
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHkq2-0004OY-CL
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:00:42 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0NJ0f7S007475
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 20:00:41 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4794EC4B.8080301@prolly.org> <87bq7crcug.fsf@xs4all.nl>
	<20080123115724.GF27060@thorin> <47976145.8050507@prolly.org>
	<ca0f59980801230902i1905fdf5m90689b1ad450e457@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 20:01:58 +0100
In-Reply-To: <ca0f59980801230902i1905fdf5m90689b1ad450e457@mail.gmail.com>
	(bean123ch@gmail.com's message of "Thu, 24 Jan 2008 01:02:23 +0800")
Message-ID: <87ir1kcqmx.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: netboot/UNDI status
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
X-List-Received-Date: Wed, 23 Jan 2008 19:00:45 -0000

Bean <bean123ch@gmail.com> writes:

> On Jan 23, 2008 11:46 PM, Douglas Ward <douglas.ward@prolly.org> wrote:
>> Robert Millan wrote:
>> > On Wed, Jan 23, 2008 at 12:38:31PM +0100, Marco Gerards wrote:
>> >
>> >> But to be honest, there are more important issues than networking in
>> >> the short term...
>> >>
>> >
>> > ACK.  Let's focus on what GRUB excels at, instead of trying to compete
>> > with etherboot just yet...
>> >
>> >
>> actually what i need isn't something that competes with etherboot/gpxe
>> but something that competes with pxelinux.
>
> UNDI support is not difficult, i have written one for grub4dos. maybe
> i can port it to grub2 sometime.

That would be nice, especially when the Ethernet code is in place.
Can you wait for that, so common interfaces are used?

--
Marco



