Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lw7fH-0006Ez-Ci
	for mharc-grub-devel@gnu.org; Tue, 21 Apr 2009 00:32:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lw7fF-0006Eu-A1
	for grub-devel@gnu.org; Tue, 21 Apr 2009 00:32:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lw7fA-0006EZ-Pt
	for grub-devel@gnu.org; Tue, 21 Apr 2009 00:32:56 -0400
Received: from [199.232.76.173] (port=57705 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lw7fA-0006EW-KT
	for grub-devel@gnu.org; Tue, 21 Apr 2009 00:32:52 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:59300)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Lw7fA-0002Q1-2E
	for grub-devel@gnu.org; Tue, 21 Apr 2009 00:32:52 -0400
Received: from [85.180.38.185] (e180038185.adsl.alicedsl.de [85.180.38.185])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1Lw7f42IVW-0001c9; Tue, 21 Apr 2009 06:32:46 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49ECE0BA.9080306@earthlink.net>
References: <49ECE0BA.9080306@earthlink.net>
Content-Type: text/plain
Date: Tue, 21 Apr 2009 06:32:45 +0200
Message-Id: <1240288365.3750.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19KbHsNFD53JAOv1qlll4a3KM1OGkrVXJow92w
	u/NLJAuS5fBXLK7NIk+pxUbnwQ2iV+2LCFK6fXre/ycUUR494r
	UslukooadP/1fzB9Ro13g==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Getting the silent=splash to work?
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
X-List-Received-Date: Tue, 21 Apr 2009 04:32:57 -0000

Am Montag, den 20.04.2009, 16:53 -0400 schrieb BandiPat:
> Ok, grub2 devs, I can't figure this out.  The splash screen that covers 
> the scrolling text when booting up, no longer works!  I've tried several 
> different things, but have not run across a solution yet.  What's the 
> trick?  Another user mentioned I should use linux16 rather than linux, 
> but that gives me an error when I try it.  Grub2 tells me I need to load 
> a kernel first.  I am running a 32-bit Linux on a 64-bit machine.  When 
> I tried to run the memory test, it gave me an error that I had to use 
> linux16 for it, which indeed did work!
> 

If you want to use the old linux loader with linux16 then you need to
use initrd16 too for the initrd.
-- 
Felix Zielcke



