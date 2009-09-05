Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mk1CN-0000I9-DL
	for mharc-grub-devel@gnu.org; Sat, 05 Sep 2009 15:45:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mk1CL-0000FZ-Gt
	for grub-devel@gnu.org; Sat, 05 Sep 2009 15:45:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mk1CH-0000DF-1M
	for grub-devel@gnu.org; Sat, 05 Sep 2009 15:45:21 -0400
Received: from [199.232.76.173] (port=49189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mk1CG-0000DB-Vb
	for grub-devel@gnu.org; Sat, 05 Sep 2009 15:45:16 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:49311)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mk1CG-0000SZ-9l
	for grub-devel@gnu.org; Sat, 05 Sep 2009 15:45:16 -0400
Received: from [85.180.18.78] (e180018078.adsl.alicedsl.de [85.180.18.78])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1Mk1CF02wY-000T9j; Sat, 05 Sep 2009 21:45:15 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090905113332.17509.16781.stgit@localhost>
References: <20090905113332.17509.16781.stgit@localhost>
Content-Type: text/plain
Date: Sat, 05 Sep 2009 21:45:14 +0200
Message-Id: <1252179914.6437.24.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19Uab+65VsIQIDXuWr9L8pfMTzt63clkr+MSVt
	/flBGuJcRtwxIHru4+MjFzQQXfZcBNvcwSgLak5kpT7CcU9+JZ
	87Xnvd5LBY/AQvFbLiFAOrFRAah5XHV
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix maintainer-clean rule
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
X-List-Received-Date: Sat, 05 Sep 2009 19:45:21 -0000

Am Samstag, den 05.09.2009, 13:33 +0200 schrieb Yves Blusseau:
> ChangeLog:
> 
> 2009-09-05  Yves Blusseau  <blusseau@zetam.org>
> 
>     * Makefile.in (RMKFILES): add i386-qemu.rmk
>     (MAINTAINER_CLEANFILES): add $(srcdir)/DISTLIST $(srcdir)/config.h.in
>     $(srcdir)/stamp-h.in
> ---
>  ChangeLog   |    6 ++++++
>  Makefile.in |    5 +++--
>  2 files changed, 9 insertions(+), 2 deletions(-)

Looks okay, I think you can commit this.

-- 
Felix Zielcke
Proud Debian Maintainer



