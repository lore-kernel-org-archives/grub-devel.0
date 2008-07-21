Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKsiR-0006Ru-Ri
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 06:34:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKsiL-0006PT-Fd
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:33:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKsiI-0006O0-KA
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:33:56 -0400
Received: from [199.232.76.173] (port=36710 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKsiH-0006N1-Km
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:33:53 -0400
Received: from mailout03.t-online.de ([194.25.134.81]:34630)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KKsiG-0007DG-52
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:33:52 -0400
Received: from fwd33.aul.t-online.de by mailout03.sul.t-online.de with smtp 
	id 1KKsiE-00023R-00; Mon, 21 Jul 2008 12:33:50 +0200
Received: from localhost
	(Xj4CZmZTrheBLvcz2eiC019p1xe1DNptuhBYFNL4c0HLPq+qzVbcwxiVQmQq1MDgzM@[172.20.101.250])
	by fwd33.aul.t-online.de
	with esmtp id 1KKshv-1kdy2C0; Mon, 21 Jul 2008 12:33:31 +0200
MIME-Version: 1.0
In-Reply-To: <ca0f59980807210025y21fa51dbjcadddb6a1d48fc29@mail.gmail.com>
References: <4883A568.10709@t-online.de>
	<ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
	<ca0f59980807210025y21fa51dbjcadddb6a1d48fc29@mail.gmail.com>
Date: Mon, 21 Jul 2008 12:33:31 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-9
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1KKshv-1kdy2C0@fwd33.aul.t-online.de>
X-ID: Xj4CZmZTrheBLvcz2eiC019p1xe1DNptuhBYFNL4c0HLPq+qzVbcwxiVQmQq1MDgzM@t-dialin.net
X-TOI-MSGID: 474ecf74-24e7-4bd7-b0a6-d9147bac63d5
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Kernel fixes for Cygwin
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
X-List-Received-Date: Mon, 21 Jul 2008 10:33:58 -0000

Bean wrote:
> 
> Hi,
> 
> BTW, if you have time, you can consider writing a tool that convert pe
> to elf directly, thus avoiding objcopy altogether. This shouldn't be
> too difficult, you can take a look at util/i386/efi/grub-mkimage.c,
> which does exactly the opposite, converting elf to pe32.
> 
> 

Hi,

due to the complexity of PE, a stand-alone converter may likely be
larger than the ~680 LoC converter I already offered here. It was
rejected, see this thread:
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html

It should be possible to build a smaller tool that only fixes the
relocation info in the generated ELF. But due to the C++ redesign of
smartmontools, my open source time is somewhat limited in the moment :-)

To provide Cygwin support for the next release, I would suggest to
accept the small hack in kern/i386/dl.c for now. It is already available
it and it works. It can be removed when a tool is available. Or accept
the converter mentioned above.

Christian





