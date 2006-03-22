Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FMAHc-00058N-4o
	for mharc-grub-devel@gnu.org; Wed, 22 Mar 2006 15:50:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FMAHZ-00056O-Oo
	for grub-devel@gnu.org; Wed, 22 Mar 2006 15:50:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FMAHY-00055a-Kd
	for grub-devel@gnu.org; Wed, 22 Mar 2006 15:50:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FMAHY-00055R-FE
	for grub-devel@gnu.org; Wed, 22 Mar 2006 15:50:16 -0500
Received: from [218.216.67.44] (helo=s93.xrea.com)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1FMAHz-00073o-BY
	for grub-devel@gnu.org; Wed, 22 Mar 2006 15:50:43 -0500
Received: (qmail 12894 invoked by uid 89); 23 Mar 2006 05:50:13 +0900
Received: from l209145.ppp.asahi-net.or.jp (HELO
	bbb-jz5c7z9hn9y.digitalinfra.co.jp) (218.219.209.145)
	by 192.168.1.176 with SMTP; 23 Mar 2006 05:50:13 +0900
Message-Id: <200603222050.AA00865@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
From: Jun OKAJIMA <okajima@digitalinfra.co.jp>
Date: Thu, 23 Mar 2006 05:50:13 +0900
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200603222046.AA00864@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
References: <200603222046.AA00864@bbb-jz5c7z9hn9y.digitalinfra.co.jp>
MIME-Version: 1.0
X-Mailer: AL-Mail32 Version 1.13
Content-Type: text/plain; charset=us-ascii
Subject: Re: El Torito Dual Boot.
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
X-List-Received-Date: Wed, 22 Mar 2006 20:50:18 -0000



And, it is interesting if the CD can boot on Intel Mac also.
I mean, if you put the CD to Intel Mac, it boots x86 *Mac* (=EFI) loader up,
and then runs x86 *Mac* binary, which I think it must be same as x86 IBM-PC
binary.

----
Hello.

With my understanding of El Torito ( CD boot ) specification,
I guess that "dual boot" CD for both Mac(PowerPC) and IBM-PC seems to be possible.
I mean, a CD which acts like this ---.
   - When you put a CD to Mac, boots PowerPC boot loader up, and then runs on PowerPC.
   - When you put a CD to IBM-PC, boots x86 boot loader up, and....

I am not sure that here is right place to ask this question,
but anyway, do somebody know
     --- info about this kind of dual boot CD
     --- or place (ML or BBS or.. ) to ask this question.


TIA,   Okajima, Jun. Tokyo, Japan.


