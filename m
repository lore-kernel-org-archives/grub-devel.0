Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZS9c-00005w-Bk
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 12:18:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZS9a-00005d-5q
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:18:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZS9U-0008VH-SX
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:18:49 -0400
Received: from [199.232.76.173] (port=45399 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZS9U-0008VA-Ig
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:18:44 -0400
Received: from mailout10.t-online.de ([194.25.134.21]:36051)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MZS9U-0001AT-8F
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:18:44 -0400
Received: from fwd08.aul.t-online.de by mailout10.t-online.de with smtp 
	id 1MZS9S-0003NR-00; Fri, 07 Aug 2009 18:18:42 +0200
Received: from [10.3.2.2]
	(GQJmUkZrwh3fsTyOmLiA+AdbUQFvs7A-BJDff81T3VYVT3wdujR6ITdH8-IE6NDwzt@[217.235.206.84])
	by fwd08.aul.t-online.de
	with esmtp id 1MZS9Q-0HTynA0; Fri, 7 Aug 2009 18:18:40 +0200
Message-ID: <4A7C53EA.1040308@t-online.de>
Date: Fri, 07 Aug 2009 18:18:50 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090807134614.GA8719@thorin>
In-Reply-To: <20090807134614.GA8719@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: GQJmUkZrwh3fsTyOmLiA+AdbUQFvs7A-BJDff81T3VYVT3wdujR6ITdH8-IE6NDwzt
X-TOI-MSGID: 5e813012-6bcd-4707-a58e-a7c19563e9cc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Solving the grub-pe2elf problem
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
X-List-Received-Date: Fri, 07 Aug 2009 16:18:50 -0000

Robert Millan wrote:
> I thought of a possible solution to the grub-pe2elf problem.  It seems that
> it is burdensome to produce ELF binaries on Windows, but building PE binaries
> or even PE/win32 executables on GNU/Linux is not (thanks to Mingw32 toolchain
> which is available on most distributions).
>
> If building GRUB with "./configure --host=i586-mingw32msvc" works, we could
> include win32 binaries in the upcoming 1.97 release.  Other GNU projects do
> this as well.  Then we could drop support for toolchains that lack ELF.
>
>   

Which binaries would you like to include?
- kernel.img and modules, and/or
- the grub-*.exe  files (Note: mingw32 .exe != cygwin .exe).?

The problem with the PE->ELF conversion affects build of the *.mod 
files, not the build of the *.exe. The linker script is necessary for 
kernel.img.


> Christian and Bean, are you interested in implementing this?
>
>   

No.

Then building a Cygwin package would rely on the existence of (tested or 
untested?) binaries in the a release tarball. Building packages from SVN 
snapshots would no longer be possible.

I really don't want to spent my open-source-time with such kind of 
feature removal :-)


-- 
Regards,
Christian Franke



