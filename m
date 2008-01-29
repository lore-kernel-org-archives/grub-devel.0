Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJlxo-0005w3-R4
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 03:37:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJlxm-0005vr-74
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:37:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJlxk-0005vZ-OR
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:37:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJlxk-0005vW-Jz
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:37:00 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1JJlxk-0003mG-A2
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:37:00 -0500
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJlxj-0003LH-Jh
	for grub-devel@gnu.org; Tue, 29 Jan 2008 03:36:59 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0T8awD4079233
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 09:36:58 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin> <1201527891.15848.6.camel@dv>
	<20080128162900.GA9715@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 29 Jan 2008 09:38:31 +0100
In-Reply-To: <20080128162900.GA9715@thorin> (Robert Millan's message of "Mon, 
	28 Jan 2008 17:29:00 +0100")
Message-ID: <877ihtc9h4.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Tue, 29 Jan 2008 08:37:02 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Mon, Jan 28, 2008 at 08:44:51AM -0500, Pavel Roskin wrote:
>> > What do you suggest?
>> 
>> I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
>> needed, it could be removed across the board.
>
> Ok, does this seem fine?

Am I missing something, or didn't you explain what GRUB_MOD_GAP is
supposed to do...?  To be honest, I do not know what it is about.

--
Marco



