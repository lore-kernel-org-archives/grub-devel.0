Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNRf-0005KO-7v
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNRd-0005Jv-4s
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNRX-0005I6-Ar
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:07 -0400
Received: from [199.232.76.173] (port=44792 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNRW-0005Hu-Jj
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:02 -0400
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32]:3999)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1MZNRW-0001bm-6J
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:02 -0400
Received: from marco (249-174.surfsnel.dsl.internl.net [145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id n77BGwuq068304
	for <grub-devel@gnu.org>; Fri, 7 Aug 2009 13:16:59 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d7ead6de0908030506w147fc337y9352cb57cea301d2@mail.gmail.com>
	<20090804205256.GE15811@thorin>
	<d7ead6de0908050318le467485q8ae1aa87b97224a5@mail.gmail.com>
	<20090807110654.GC6695@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 07 Aug 2009 13:16:58 +0200
In-Reply-To: <20090807110654.GC6695@thorin> (Robert Millan's message of "Fri, 
	7 Aug 2009 13:06:54 +0200")
Message-ID: <87bpmrj2l1.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH 1/2] Relocator framework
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
X-List-Received-Date: Fri, 07 Aug 2009 11:17:09 -0000

Robert Millan <rmh@aybabtu.com> writes:

[...]

>> Apple linker can't handle 64-bit differences
>
> This seems like a bug.  Can GNU binutils be used on MacOS to resolve this?
>
> If it's workable, I'd rather make binutils a build requirement than adding
> more of this (the other APPLE_CC ifdefs will probably need some review too,
> but there's no hurry about that).

Agreed.  GRUB is a GNU project and we can depend on GNU programs.
Especially since we use some GNU extensions.

--
Marco



