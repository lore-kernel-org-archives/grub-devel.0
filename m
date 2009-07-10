Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPAhZ-00078v-UN
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPAhX-00078X-OM
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPAhS-00075j-LJ
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:22 -0400
Received: from [199.232.76.173] (port=38883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPAhS-00075e-Hu
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:18 -0400
Received: from mx20.gnu.org ([199.232.41.8]:3089)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1MPAhS-0001KS-14
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:18 -0400
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1MPAhR-0001TI-9x
	for grub-devel@gnu.org; Fri, 10 Jul 2009 03:39:17 -0400
Received: from marco (249-174.surfsnel.dsl.internl.net [145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id n6A7dFlC030883
	for <grub-devel@gnu.org>; Fri, 10 Jul 2009 09:39:16 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ada98ce0907092340i35509fbdt7d7f7d1014c37789@mail.gmail.com>
	<ca0f59980907100013m4b0729d7j49a321b280278538@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 10 Jul 2009 09:39:15 +0200
In-Reply-To: <ca0f59980907100013m4b0729d7j49a321b280278538@mail.gmail.com>
	(bean123ch@gmail.com's message of "Fri, 10 Jul 2009 15:13:31 +0800")
Message-ID: <87vdm1m1gc.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-Detected-Operating-System: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: GRUB 1.96 - unknown commands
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
X-List-Received-Date: Fri, 10 Jul 2009 07:39:24 -0000

Hello,

Bean <bean123ch@gmail.com> writes:

> You need to add module sh, minicmd and linux.

What was the reason it was split up?  Sorry, I must have missed a
discussion.

I prefer scripting and normal.mod to be integrated, to prevent
problems like these.

--
Marco



