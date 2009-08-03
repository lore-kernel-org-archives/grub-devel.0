Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXtvV-0003qW-9O
	for mharc-grub-devel@gnu.org; Mon, 03 Aug 2009 05:33:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXtvR-0003pA-I9
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:33:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXtvM-0003m0-97
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:33:48 -0400
Received: from [199.232.76.173] (port=59605 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXtvM-0003lx-30
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:33:44 -0400
Received: from mailout11.t-online.de ([194.25.134.85]:33807)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MXtvL-0006Wk-MJ
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:33:43 -0400
Received: from fwd00.aul.t-online.de by mailout11.t-online.de with smtp 
	id 1MXtvJ-00036W-02; Mon, 03 Aug 2009 11:33:41 +0200
Received: from localhost
	(rA18VyZTrhX3mc40EysXphDK4tWX8HHMURGCLyOmkswqPZ0yBZvJuUdxFGXTjVjwB9@[172.20.101.250])
	by fwd00.aul.t-online.de
	with esmtp id 1MXtv1-0mkKXY0; Mon, 3 Aug 2009 11:33:23 +0200
MIME-Version: 1.0
Received: from 194.45.13.131:39192 by cmpweb31.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-3-0-6 on API V3-5-4-6)
In-Reply-To: <20090802213111.GB15139@thorin>
References: <20090731144632.GA14036@thorin> <4A7337AE.5020505@t-online.de>
	<20090801142523.GB22989@thorin> <4A745A06.4010604@t-online.de>
	<20090802213111.GB15139@thorin>
Date: Mon, 03 Aug 2009 11:33:23 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-3-0-6
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1MXtv1-0mkKXY0@fwd00.aul.t-online.de>
X-ID: rA18VyZTrhX3mc40EysXphDK4tWX8HHMURGCLyOmkswqPZ0yBZvJuUdxFGXTjVjwB9@t-dialin.net
X-TOI-MSGID: a0958416-ddf2-4685-a71e-3eeeef84c7ff
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-pe2elf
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
X-List-Received-Date: Mon, 03 Aug 2009 09:33:49 -0000

Robert Millan wrote:
> On Sat, Aug 01, 2009 at 05:06:46PM +0200, Christian Franke wrote:
> > 
> > Since ~r1584, util/grub-* could be build and run on Cygwin. Commit
> > r1726 added support to build kernel and modules on Cygwin.
> > 
> 
> There has to be more to it.  I know you were using GRUB on Cygwin
> before that commit.  Was this kludge being used since the beginning? 

I'm using GRUB on Cygwin since 'somewhat' before I announced the first
patch 2007-10-16:
http://lists.gnu.org/archive/html/grub-devel/2007-10/msg00071.html

This version used the hack in grub's ELF-loader already discussed. It
also contained some non Cygwin related fixes found during testing.

The grub2 package in the Cygwin distro from 2008-03-30 was based on this
private branch merged to 1.96+epsilon.


> What are the other options?
> 

I don't know.

Waiting until someone fixes BFD or maintains a Linux cross-compiler
package for Cygwin (which cannot be build OOTB, it requires build steps
on Linux) may last until time_t wraps around and is IMO not an option
:-)

Even the isolation of grub-pe2elf in a separate package would not help
much, because the linker script and some support in the build system
would be still needed in the grub2 tree.

-- 
Regards,
Christian Franke





