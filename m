Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKWCq-0000OC-AR
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 06:31:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKWCo-0000Mj-2X
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:31:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKWCm-0000KX-Cw
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:31:53 -0400
Received: from [199.232.76.173] (port=59809 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKWCm-0000KS-7l
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:31:52 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:51681)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KKWCl-0001ss-3P
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:31:51 -0400
Received: from fz (e180026197.adsl.alicedsl.de [85.180.26.197])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KKWBW45ex-0000lv; Sun, 20 Jul 2008 12:30:35 +0200
Message-ID: <D4B0FA26E97048F590F83B2EA62C626E@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <E8D3AE204CEE4BAE98085B1E23B584F3@fz> <87ej5okg3s.fsf@xs4all.nl>
Date: Sun, 20 Jul 2008 12:30:15 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX192YZlk0CbT3Yi5kqvV+NMQY5kXu/5fiTAMM1W
	mkkz30YHl/ntsbPiMl/wgDZawS2CBWn5PCtR5AUBCaeD6DYhcu
	43inga8Cpc8MX8bIIdyyYCKLSvFjouJ
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: I've a problem to compile i386 grub-emu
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
X-List-Received-Date: Sun, 20 Jul 2008 10:31:54 -0000

From: "Marco Gerards" <mgerards@xs4all.nl>


> You need to install ncurses and the -dev package.  Which distribution
> do you use?
> 
debian unstable.
I have libncurses5-dev installed
I used debootstrap --variant=buildd that did it I think
 


