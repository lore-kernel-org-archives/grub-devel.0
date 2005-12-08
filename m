Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkS9y-0005XD-F9
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 15:14:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkS9w-0005V3-Pt
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:14:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkS9v-0005Sv-2X
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:14:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkS9u-0005Sh-OU
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:14:30 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkSAz-00087D-4w
	for grub-devel@gnu.org; Thu, 08 Dec 2005 15:15:37 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr2.xs4all.nl (8.13.3/8.13.3) with ESMTP id jB8KE9o3021770
	for <grub-devel@gnu.org>; Thu, 8 Dec 2005 21:14:10 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
	<97E8A861-43DC-47CD-AE89-10BD586C9CFD@gmail.com>
	<878xuvmka5.fsf@xs4all.nl>
	<EA08F0F9-EE7C-4B72-B386-ED7E0494C94E@gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Thu, 08 Dec 2005 21:14:11 +0100
In-Reply-To: <EA08F0F9-EE7C-4B72-B386-ED7E0494C94E@gmail.com> (Andrei
	Warkentin's message of "Thu, 8 Dec 2005 14:10:29 -0600")
Message-ID: <874q5jmjn0.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 20:14:33 -0000

Andrei Warkentin <andrey.warkentin@gmail.com> writes:

> I understand (still had my mind on GRUB 1 :)) - then looks like two
> GCC installations will be
> required to construct GRUB2 on OS X - one to generate OS X-hosted
> GRUB utilities (which will
> be Mach-O files), and one to generate ELF files  that will be used in
> the booting process.

I think it would be possible to do both in one time.  Which parameters
did you pass to configure?

--
Marco





