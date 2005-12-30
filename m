Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsSR8-00072q-CD
	for mharc-grub-devel@gnu.org; Fri, 30 Dec 2005 17:09:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsSR6-00072f-8S
	for grub-devel@gnu.org; Fri, 30 Dec 2005 17:09:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsSR4-00072S-Lj
	for grub-devel@gnu.org; Fri, 30 Dec 2005 17:09:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsSR4-00072P-Al
	for grub-devel@gnu.org; Fri, 30 Dec 2005 17:09:18 -0500
Received: from [194.109.24.26] (helo=smtp-vbr6.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsSRe-00019Q-MP
	for grub-devel@gnu.org; Fri, 30 Dec 2005 17:09:55 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr6.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBUM7lA8056361;
	Fri, 30 Dec 2005 23:07:48 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <59521b110512301020j3dd937afs5bd016bbbebb1b17@mail.gmail.com>
	<874q4qcm4i.fsf@xs4all.nl>
	<c7dddeaa0512301349h6ef7e69aj813ea6798c17d01b@mail.gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 30 Dec 2005 23:07:48 +0100
In-Reply-To: <c7dddeaa0512301349h6ef7e69aj813ea6798c17d01b@mail.gmail.com>
	(Cyril Plisko's message of "Fri, 30 Dec 2005 23:49:26 +0200")
Message-ID: <87slsab5mz.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Cc: powerpc-discuss@opensolaris.org
Subject: Re: grub2 multiboot for ppc and system initalization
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
X-List-Received-Date: Fri, 30 Dec 2005 22:09:20 -0000

Cyril Plisko <cyril.plisko@gmail.com> writes:

>>
>> > As in x86 and sparc, the multiboot strap is basically not the real kernel,
>> > but a loader to load ramdisk and initializer of system before exitto unix
>> > module. Here comes several choices about the system initialization:
>>
>> Can you explain that?  Usually the kernel loaded by multiboot *is* a
>> real kernel.  So I don't understand what you mean.  Perhaps you are
>> confused by a single implementation.
>
> I think Noah is talking about Solaris x86. Indeed Solaris x86 provides
> multiboot compliant program which is not a real kernel, but rather an
> aux module which assembles the kernel from the archive loaded by
> GRUB. Anyway, that is a "single implementation" case.

Oh, I see.  But this is not the case for other kernels.  For example
the Hurd loads GNU Mach as the kernel and passes some modules which
are used as userspace servers.  Most other multiboot kernels have a
similar approach.  But for example the Hurd on L4 takes a different
approach.

>> > 3. grub2 network is not available (Marco planned to work on it on Feb as
>> > posted from grub wiki), shall we port the solaris network stack
>> > (src/stand/lib) for grub or wait?
>>
>> Please wait and who is we?
>
> I believe that "we" would be Solaris/PPC developers. Some of us are on
> this list.

Oh, ok...  Nice to have you folks around. :-)

--
Marco



