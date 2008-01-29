Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJlm1-0002lP-Qm
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJlm0-0002l8-8z
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJlly-0002ko-DR
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJlly-0002kl-8E
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:50 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1JJllx-0001kJ-LC
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:49 -0500
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJllt-00020H-Oo
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:24:46 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0T8Oh0J067480
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 09:24:44 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080129052609.GA2637@saphi>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 29 Jan 2008 09:26:16 +0100
In-Reply-To: <20080129052609.GA2637@saphi> (Tristan Gingold's message of "Tue, 
	29 Jan 2008 06:26:09 +0100")
Message-ID: <87r6g1ca1j.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: PATCH: silently accept empty lines in rescue mode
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
X-List-Received-Date: Tue, 29 Jan 2008 08:24:52 -0000

Tristan Gingold <tgingold@free.fr> writes:

Hi,

> extracted from my IA64 patch.
>
> Tristan.
>
> 2008-01-28  Tristan Gingold  <gingold@free.fr>
>
> 	* kern/rescue.c: Silently accept empty lines.

What did it print?

This can be applied.

--
Marco



