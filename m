Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GENi3-0001Fn-Mm
	for mharc-grub-devel@gnu.org; Sat, 19 Aug 2006 06:05:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GENi1-0001BN-NG
	for grub-devel@gnu.org; Sat, 19 Aug 2006 06:05:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GENhz-00015x-NX
	for grub-devel@gnu.org; Sat, 19 Aug 2006 06:05:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GENhz-00015a-Bj
	for grub-devel@gnu.org; Sat, 19 Aug 2006 06:05:39 -0400
Received: from [194.109.24.34] (helo=smtp-vbr14.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GENot-0008OF-HQ
	for grub-devel@gnu.org; Sat, 19 Aug 2006 06:12:47 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.6/8.13.6) with ESMTP id k7JA5bW3051114
	for <grub-devel@gnu.org>; Sat, 19 Aug 2006 12:05:38 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: grub-devel@gnu.org
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 19 Aug 2006 12:11:46 +0200
Message-ID: <87bqqhdogt.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Multiboot for EFI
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
X-List-Received-Date: Sat, 19 Aug 2006 10:05:42 -0000

Hi,

Because I want to play around with some kernels on EFI, I have hacked
GRUB 2 so it supports multiboot.  It's something I just personally
used and absolutely not clean enough to go into CVS.

Although I really think a multiboot loader for EFI can be nice on the
x86, because that will make a full switch to EFI easier for some
people, I am not too sure what others (especially Okuji :-)) think of
this.

Please let me know if it would be worth the trouble to clean this up
and get this into CVS.  I think it is a useful addition to GRUB 2 on
EFI, hopefully others think the same.

Thanks,
Marco



