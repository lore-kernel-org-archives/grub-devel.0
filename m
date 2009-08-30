Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhkZm-0007JW-7l
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 09:36:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhkZj-0007FJ-L8
	for grub-devel@gnu.org; Sun, 30 Aug 2009 09:36:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhkZf-0007Ee-5q
	for grub-devel@gnu.org; Sun, 30 Aug 2009 09:36:07 -0400
Received: from [199.232.76.173] (port=35521 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhkZf-0007Eb-16
	for grub-devel@gnu.org; Sun, 30 Aug 2009 09:36:03 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53364 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MhkZe-0001pm-IS
	for grub-devel@gnu.org; Sun, 30 Aug 2009 09:36:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MhkZX-0002lz-Up
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:35:56 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MhkZX-0004T5-D8
	for grub-devel@gnu.org; Sun, 30 Aug 2009 15:35:55 +0200
Date: Sun, 30 Aug 2009 15:35:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090830133555.GB17120@thorin>
References: <d7ead6de0908281231y9439cabjb4a55595d20534d5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908281231y9439cabjb4a55595d20534d5@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] -Os and -O2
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
X-List-Received-Date: Sun, 30 Aug 2009 13:36:08 -0000

On Fri, Aug 28, 2009 at 09:31:11PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Hello. Current GRUB2 optimisation strategy is to compile whole grub
> with -Os but only kernel, bus modules, disk modules, partmap and fs
> modules have size concerns. Graphical modules have speed concerns. So
> I propose following optimisation strategy:
> -Os for kernel, bus modules, disk modules, partmap and fs
> -O2 for other modules

Size also affects load time, which is slow because we rely on non-free
firmware code for it (BIOS, EFI...).

A proposal to change this should be accompanied by some benchmarks on
real hardware.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


