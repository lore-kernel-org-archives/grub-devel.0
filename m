Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDeho-0004Bv-A6
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 09:16:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDehl-0004BS-JJ
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:16:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDehg-0004AV-Ap
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:16:00 -0400
Received: from [199.232.76.173] (port=39645 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDehf-0004AM-VJ
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:15:56 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:57021)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MDehf-0003Qh-G7
	for grub-devel@gnu.org; Mon, 08 Jun 2009 09:15:55 -0400
Received: from [85.180.54.13] (e180054013.adsl.alicedsl.de [85.180.54.13])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MDehe2Dyj-000dBA; Mon, 08 Jun 2009 15:15:54 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Mon, 08 Jun 2009 15:15:53 +0200
Message-Id: <1244466953.3833.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/cEiwGGizNtvbqJLZYAHorBxDUamEFkpUjXCC
	7tST6Uem8U0yc5gJP1Y9QNTNClHZ2tg1xgcWAq5t+Mle0knQtZ
	2NidSpU/w2d0yF70naEqWB+IfH06Ozk
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: $lib_DATA gets installed to both $libdir/grub and $pkglibdir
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
X-List-Received-Date: Mon, 08 Jun 2009 13:16:01 -0000

Is there any reason why we install the $lib_DATA files
(grub-mkconfig_lib and update-grub_lib) to both $libdir/grub and
$pkglibdir, e.g. /usr/lib/grub and /usr/lib/grub/i386-pc?

In Makefile.in PKGLIB includes $(lib_DATA)
-- 
Felix Zielcke



