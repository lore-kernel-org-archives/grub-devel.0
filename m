Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FcQE2-0006A7-7p
	for mharc-grub-devel@gnu.org; Sat, 06 May 2006 13:05:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FcQE0-00069R-AG
	for grub-devel@gnu.org; Sat, 06 May 2006 13:05:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FcQDx-00066o-RK
	for grub-devel@gnu.org; Sat, 06 May 2006 13:05:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FcQDx-00066Y-Nj
	for grub-devel@gnu.org; Sat, 06 May 2006 13:05:45 -0400
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FcQEN-0001lM-Q3
	for grub-devel@gnu.org; Sat, 06 May 2006 13:06:12 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.6/8.13.6) with ESMTP id k46H5isP000319
	for <grub-devel@gnu.org>; Sat, 6 May 2006 19:05:44 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <445CA646.7010704@imperial.ac.uk> <87ejz7b48h.fsf@xs4all.nl>
	<445CBCEE.8050906@imperial.ac.uk> <87ac9vb0a0.fsf@xs4all.nl>
	<445CCDE8.7000109@imperial.ac.uk>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 06 May 2006 19:07:51 +0200
In-Reply-To: <445CCDE8.7000109@imperial.ac.uk> (vincent guffens's message of
	"Sat, 06 May 2006 17:25:12 +0100")
Message-ID: <8764kjaxp4.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: pci support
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
X-List-Received-Date: Sat, 06 May 2006 17:05:48 -0000

vincent guffens <v.guffens@imperial.ac.uk> writes:

>>>As I understand, supporting the etherboot drivers is no longer the
>>>primary option. As it is out of the question to have its own set of
>>>driver,  the UNDI driver seems like a good idea. However, UNDI support
>>>would constrain significantly the design of the network stack. In
>>>particular, it defines a lot of structure such as dhcp header, ipv4
>>>addresses and so on. It also involves interruption while it was assumed
>>>previously that the interfaces would be polled.
>> 
>> 
>> Well, I do not really know UNDI.  I had the impression it was able to
>> send and receive raw ehternet frames.  Which is what I want, nothing
>> more and nothing less.
>> 
>> At interrupt time, you can store the frames in a queue so they can be
>> polled at a later moment.  Or the design should be changed so
>> interruptions can be supported.  That's not a big issue I think.
>
> yes, you can use it with a polling mechanism as well. But UNDI has a
> much more complex API then just sending and receiving raw frames. You
> have API calls to request a file via tftp or even mtftp, get the
> information received from the dhcp server, send UDP packets and so on.
> It would be waste, I think, to go through the work of supporting UNDI
> and not getting the entire benefit which would require a strong
> coordination between the PXE/UNDI code and the net code of grub2
> (through the PXE specification)

The less we rely on PXE code, the less bugs we have to deal with I
think.  Most firmware implementations are full of bugs, I don't expect
the PXE implementations are an exception.

Ad besides that, we need full networking support anyways.  For example
for the PPC port.

>>>There is also the option of calling etherboot from grub2, which seems
>>>quite appealing but I think I don't really quite get that.
>> 
>> 
>> Is that etherboot specific or is that the case for every UNDI
>> implementation?
>
> well, I just mentioned the idea that was raised by Okuji in an earlier
> post. That is what I meant and I don't know if I understood properly but
> etherboot implements a PXE stacks. So if a network card does not support
> it, it would be possible to use etherboot as the PXE stack. But I don't
> know how it would work. When etherboot is located in an extension rom,
> then maybe the bios can scan it and use it ? I am not sure but I have
> sent the question to the etherboot mailing list, I am waiting for some
> comments.

Please let me know.

--
Marco



