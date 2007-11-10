Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqu4p-0002h4-J0
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 12:24:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqu4n-0002gg-T8
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:24:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqu4h-0002fH-Rq
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:24:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqu4h-0002fE-KK
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:24:51 -0500
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Iqu4e-0005gb-9V
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:24:51 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAAHOavb062593;
	Sat, 10 Nov 2007 18:24:36 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vea614n6.fsf@squeak.fifthhorseman.net>
	<87d4w7ivxd.fsf@squeak.fifthhorseman.net>
	<20070930160738.GB3955@thorin>
	<873awueh62.fsf@squeak.fifthhorseman.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 10 Nov 2007 18:25:10 +0100
In-Reply-To: <873awueh62.fsf@squeak.fifthhorseman.net> (Daniel Kahn Gillmor's
	message of "Mon, 01 Oct 2007 16:03:33 -0400")
Message-ID: <87zlxmdnd5.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
Subject: Re: pxebooting with GRUB 2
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
X-List-Received-Date: Sat, 10 Nov 2007 17:24:58 -0000

Daniel Kahn Gillmor <dkg@fifthhorseman.net> writes:

> On Sun 2007-09-30 12:07:38 -0400, Robert Millan wrote:
>
>> WIP.  Check latest mails from Marco on the subject.  He sent patches
>> implementing ethernet infrastructure and requested feedback.
>
> Ah, thanks.  Are you referring to this, from two months ago?
>
>  http://lists.gnu.org/archive/html/grub-devel/2007-08/msg00011.html
>
> I couldn't find a more recent e-mail.  And though the message suggests
> that the patchset will be in CVS within a week (i.e. mid-August), it
> doesn't look merged to me.  i'm looking at CVS HEAD, though -- is
> there another branch i should be trying?

It will be committed soon, now for real ;-)

> I'm not sure what feedback i can give as i'm not a grub developer, and
> there doesn't appear to be enough in the patch (e.g. no IPv4 support)
> to make it something i can test as an end user.

No, you are right.  In the current state it will not be very useful.
I will work on this after dealing with patches that were sent in,
LinuxBIOS related work and ATA support.

> Marco, can you give another status report on netbooting?

This patch that will be committed soon will be the foundation of
networking support.  After that I will add IPv4, UDP, TFTP, etc.

--
Marco




