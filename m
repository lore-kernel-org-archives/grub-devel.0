Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKWMN-0003xa-BX
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 05:09:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKWMJ-0003vU-U0
	for grub-devel@gnu.org; Thu, 31 Jan 2008 05:09:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKWMH-0003ti-Pg
	for grub-devel@gnu.org; Thu, 31 Jan 2008 05:09:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKWMH-0003tV-F7
	for grub-devel@gnu.org; Thu, 31 Jan 2008 05:09:25 -0500
Received: from spiffy.freedom.ind.br ([201.35.65.91] helo=freedom.ind.br)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio@freedom.ind.br>) id 1JKWMH-0008W2-CI
	for grub-devel@gnu.org; Thu, 31 Jan 2008 05:09:25 -0500
Received: from freedom.ind.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 47056195E01;
	Thu, 31 Jan 2008 08:09:24 -0200 (BRST)
Received: from internet.ossystems.com.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id EC67A195E00;
	Thu, 31 Jan 2008 08:09:23 -0200 (BRST)
Received: from 201.40.162.47 ([201.40.162.47] helo=internet.ossystems.com.br)
	by mail.freedom.ind.br; 31 Jan 2008 08:09:23 -0200
Received: from neumann (unknown [10.1.0.243])
	by internet.ossystems.com.br (Postfix) with ESMTP id 54070C4D1;
	Thu, 31 Jan 2008 08:09:25 -0200 (BRST)
Received: by neumann (Postfix, from userid 1000)
	id E5DE4C97BF9; Thu, 31 Jan 2008 08:10:09 -0200 (BRST)
To: Fabian Greffrath <greffrath@leat.rub.de>
References: <87sl0v6iod.fsf@ossystems.com.br> <20080119114939.GB10722@thorin>
	<479450A9.90601@leat.rub.de> <20080121112448.GD7378@thorin>
	<47948422.8000208@leat.rub.de> <20080121121828.GA9244@thorin>
	<4795B435.20102@leat.rub.de> <20080122124642.GC2017@thorin>
	<4795EC4D.5020207@leat.rub.de> <47A05477.5030300@leat.rub.de>
	<20080130194854.GA2143@thorin> <47A1877D.7020009@leat.rub.de>
From: Otavio Salvador <otavio@debian.org>
Organization: O.S. Systems Ltda.
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Thu, 31 Jan 2008 08:10:09 -0200
In-Reply-To: <47A1877D.7020009@leat.rub.de> (Fabian Greffrath's message of
	"Thu\, 31 Jan 2008 09\:31\:57 +0100")
Message-ID: <874pcu1f26.fsf@ossystems.com.br>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.1 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>, 462218@bugs.debian.org,
	Robert Millan <rmh@aybabtu.com>
Subject: Re: Bug#461442: detection of other OSes in update-grub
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
X-List-Received-Date: Thu, 31 Jan 2008 10:09:29 -0000

Fabian Greffrath <greffrath@leat.rub.de> writes:

> Robert Millan schrieb:
>> Suggestions?
>
> For the time being I could duplicate the convert() function from
> Debian's grub-installer to convert the device names.

It could be nice so it could be tested on Debian while it's not
accepted upstream.

> However, I believe that there are plenty of cases in which you could
> use a generic device name conversion tool...

Sure but at least we can try it now and keep working in upstream to
remove this change.

-- 
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


