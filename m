Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IIKpr-0008Vr-Ri
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2007 04:54:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IIKpq-0008VW-LW
	for grub-devel@gnu.org; Tue, 07 Aug 2007 04:54:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IIKpo-0008UU-Qk
	for grub-devel@gnu.org; Tue, 07 Aug 2007 04:54:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IIKpo-0008UQ-L7
	for grub-devel@gnu.org; Tue, 07 Aug 2007 04:54:36 -0400
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IIKpl-0002tp-T6
	for grub-devel@gnu.org; Tue, 07 Aug 2007 04:54:35 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id l778sEJq099868
	for <grub-devel@gnu.org>; Tue, 7 Aug 2007 10:54:15 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ed88bdf20708010126gadda3f5u1b590442dae503f7@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 07 Aug 2007 10:56:22 +0200
In-Reply-To: <ed88bdf20708010126gadda3f5u1b590442dae503f7@mail.gmail.com>
	(Julien Ranc's message of "Wed, 1 Aug 2007 10:26:05 +0200")
Message-ID: <87fy2vg1u1.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-Detected-Kernel: FreeBSD 4.6-4.9
Subject: Re: [RFC] Porting of "password" and "lock" commands to Grub2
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
X-List-Received-Date: Tue, 07 Aug 2007 08:54:38 -0000

"Julien Ranc" <julien.ranc@gmail.com> writes:

Hi,

> In my point of view, this is more consistent than the current Grub Legacy
> implementation ('password sets a password, and "lock" locks until
> authentification is OK) . It would also be easier to implement because when
> executing a command, we currently have no way to know if we are in a menu
> entry or not. It also seems to offer the same level of functionality than
> what Grub Legacy offers.
>
> All comments are indeed welcome.

To me this looks ok, but I never used this feature in GRUB Legacy in
the first place :-).  I really hope someone who did can comment on
this.

--
Marco



