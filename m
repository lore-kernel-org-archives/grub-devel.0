Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HbGQC-0005YR-RD
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2007 09:30:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HbGQA-0005YE-Op
	for grub-devel@gnu.org; Tue, 10 Apr 2007 09:30:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HbGQ9-0005Y2-A6
	for grub-devel@gnu.org; Tue, 10 Apr 2007 09:30:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HbGQ9-0005Xy-4p
	for grub-devel@gnu.org; Tue, 10 Apr 2007 09:30:05 -0400
Received: from mx52.ms.so-net.ne.jp ([202.238.83.2])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <h-ozeki@ck2.so-net.ne.jp>) id 1HbGMB-00082K-VJ
	for grub-devel@gnu.org; Tue, 10 Apr 2007 09:26:00 -0400
Received: from temjin (pddf83a.gifunt01.ap.so-net.ne.jp [218.221.248.58])
	by mx52.ms.so-net.ne.jp  with ESMTP id l3ADPmWA003641
	for <grub-devel@gnu.org>; Tue, 10 Apr 2007 22:25:54 +0900 (JST)
From: "Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Tue, 10 Apr 2007 22:25:55 +0900
Message-ID: <000101c77b73$c5da1dd0$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
In-Reply-To: <200704071509.47164.okuji@enbug.org>
Importance: Normal
Thread-Index: Acd5Fg+FJOFgBEmJQLCTItuUdKcRBwCWmFWw
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Solaris 9.1
Subject: RE: I write a patch for Japanese NEC i386 old computers.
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
X-List-Received-Date: Tue, 10 Apr 2007 13:30:07 -0000

Hello, all.

Okuji-san wrote:
Nothing is defined in Linux. AFAIK, the patch for Linux does not make =
any=20
directory, but just patches existing code.



Those pages are Linux porting project. Called as ''Linux/98 project".
Long ago, called as "Seraphim project". I don't know the origin of its =
name.
http://sourceforge.jp/projects/linux98/
http://linux98.sourceforge.jp/
http://www.kmc.gr.jp/proj/linux98/
(written in Japanese language, and this project have slept in now.)

Linux/98 2.5.67 (bk9) uses 'pc9800' directory.
Ex) "arch/i386/mach-pc9800"

And Linux/98 2.4.20 (2003/3/2 snapshot) uses it.
Ex) "arch/i386/boot/pc9800"

--=20
 Hitoshi Ozeki h-ozeki@ck2.so-net.ne.jp




