Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hocso-00089p-AU
	for mharc-grub-devel@gnu.org; Thu, 17 May 2007 06:06:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hocsn-00089k-Fd
	for grub-devel@gnu.org; Thu, 17 May 2007 06:06:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hocsm-00089Y-0b
	for grub-devel@gnu.org; Thu, 17 May 2007 06:06:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hocsl-00089V-Rw
	for grub-devel@gnu.org; Thu, 17 May 2007 06:06:51 -0400
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Hockf-0006Zv-OI
	for grub-devel@gnu.org; Thu, 17 May 2007 05:58:30 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id l4H9wHcp064885;
	Thu, 17 May 2007 11:58:17 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070514090937.GA10895@aragorn>
	<200705161730.12968.florian@kriener.org>
	<20070516155526.GA24614@aragorn>
	<200705161918.19512.florian@kriener.org>
	<20070516200101.GB30550@aragorn>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 17 May 2007 11:58:54 +0200
In-Reply-To: <20070516200101.GB30550@aragorn> (Robert Millan's message of
	"Wed, 16 May 2007 22:01:01 +0200")
Message-ID: <87hcqb3h5t.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Cc: Florian Kriener <florian@kriener.org>, 423409@bugs.debian.org,
	423409-forwarded@bugs.debian.org
Subject: Re: double free() with grub-probe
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
X-List-Received-Date: Thu, 17 May 2007 10:06:53 -0000

Robert Millan <rmh@aybabtu.com> writes:

Hi Robert,

> We got this bug report from Debian BTS.  It seems to be related to LVM.
>
> The argc address in last line looks very suspicious; stack corruption?

Can you try valgrind?  The older valgrinds didn't work with GRUB 2,
but the newer ones do.

--
Marco



