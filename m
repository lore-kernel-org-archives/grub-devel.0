Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSAtG-0001U2-Bk
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 09:23:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSAtE-0001S0-Qb
	for grub-devel@gnu.org; Sun, 10 Aug 2008 09:23:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSAtD-0001RU-GQ
	for grub-devel@gnu.org; Sun, 10 Aug 2008 09:23:20 -0400
Received: from [199.232.76.173] (port=52910 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSAtD-0001RR-8t
	for grub-devel@gnu.org; Sun, 10 Aug 2008 09:23:19 -0400
Received: from smtp-vbr1.xs4all.nl ([194.109.24.21]:2838)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <s.marechal@jejik.com>) id 1KSAtC-00086H-RN
	for grub-devel@gnu.org; Sun, 10 Aug 2008 09:23:19 -0400
Received: from [192.168.1.2] (sander-marechal.xs4all.nl [82.95.221.82])
	(authenticated bits=0)
	by smtp-vbr1.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7ADNGxX099987
	for <grub-devel@gnu.org>; Sun, 10 Aug 2008 15:23:17 +0200 (CEST)
	(envelope-from s.marechal@jejik.com)
Message-ID: <489EEBC4.3050806@jejik.com>
Date: Sun, 10 Aug 2008 15:23:16 +0200
From: Sander Marechal <s.marechal@jejik.com>
User-Agent: Icedove 1.5.0.14eol (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <489CA4D4.4080108@jejik.com>
In-Reply-To: <489CA4D4.4080108@jejik.com>
X-Enigmail-Version: 0.94.4.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Problem booting grub2: can't find fd1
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
X-List-Received-Date: Sun, 10 Aug 2008 13:23:21 -0000

Sander Marechal wrote:
> When I boot I get dropped into a rescue shell because grub can't find
> fd1. The output of `ls`:
> 
> (linuxvg-boot) (linuxvg-root) (linuxvg-swap) (hd0) (hd0,1) (hd0,2)
> (hd0,3) (fd0) (fd1)
> 
> Thing is, my server has no floppy drive.

Thanks to Felix Zielcke it's now working. He made .debs of the gurb2
trunk from 2008-08-09. That version still has the same problem, but it
no longer forces me into the rescue shell. When grub starts, I quickly
see two errors that fd0 and fd1 cannot be found, but then the grub menu
starts normally and I can boot my machine.

I was running the Debian Lenny version of grub2 (that's 24-5) so
somewhere between these two versions there was a change that ensures
grub2 keeps going even when it cannot find some devices.

Will that change be put into Debian Lenny as well?

-- 
Sander Marechal


