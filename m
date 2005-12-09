Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ekrjr-0002O6-34
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2005 18:33:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ekrjq-0002Ny-BB
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:33:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ekrjo-0002Nm-OG
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:33:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ekrjo-0002Nj-Ia
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:33:16 -0500
Received: from [194.109.24.35] (helo=smtp-vbr15.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ekrl5-0007GU-Ds
	for grub-devel@gnu.org; Fri, 09 Dec 2005 18:34:35 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr15.xs4all.nl (8.13.3/8.13.3) with ESMTP id jB9NWpFi022537;
	Sat, 10 Dec 2005 00:32:52 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<878xuvsrl1.fsf@xs4all.nl>
	<1134059234.15370.23.camel@localhost.localdomain>
	<200512091649.19820.hollis@penguinppc.org>
	<1134169667.4975.10.camel@localhost.localdomain>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 10 Dec 2005 00:32:53 +0100
In-Reply-To: <1134169667.4975.10.camel@localhost.localdomain> (Peter Jones's
	message of "Fri, 09 Dec 2005 18:07:47 -0500")
Message-ID: <87vexxonh6.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Cc: 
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
X-List-Received-Date: Fri, 09 Dec 2005 23:33:18 -0000

Peter Jones <pjones@redhat.com> writes:

>> Would be alright if we could enable execute permission only on the specific 
>> pages needed (as known by GCC)? GCC provides an ENABLE_EXECUTE_STACK macro, 
>> but it seems that is not currently used on Linux. It is used on the various 
>> BSDs.
>
> It would be functional, but again we'd have security concerns.
>
> Sure, we're maybe being a little paranoid, but "they" really are out to
> get us, and being paranoid has worked very well for us so far.

Wouldn't it be possible to use some other memory than the stack to
implement trampolines?  It's documented quite well:

http://gcc.gnu.org/onlinedocs/gccint/Trampolines.html

Anyways, my primary concerns are making things work and moving
forwards to something that is releasable.  Making GRUB work in a way
so it works like everyone wants is secondary and not possible in
practice.  Paranoid security is secondary to me, but if we can get it
for free without making a mess of the code, that would be great.

--
Marco



