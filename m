Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxGhE-0000wD-0h
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 04:56:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxGhB-0000ux-T0
	for grub-devel@gnu.org; Mon, 12 Oct 2009 04:55:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxGh6-0000tB-7k
	for grub-devel@gnu.org; Mon, 12 Oct 2009 04:55:57 -0400
Received: from [199.232.76.173] (port=35704 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxGh6-0000t2-11
	for grub-devel@gnu.org; Mon, 12 Oct 2009 04:55:52 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:57690)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MxGh5-0000dV-BF
	for grub-devel@gnu.org; Mon, 12 Oct 2009 04:55:51 -0400
Received: from [85.180.51.101] (e180051101.adsl.alicedsl.de [85.180.51.101])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0LoKNd-1MM13y1bXF-00goJo; Mon, 12 Oct 2009 10:55:48 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 12 Oct 2009 10:55:46 +0200
Message-Id: <1255337746.3204.23.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18M+ldyVx3cjvJzJur/Aa1pIzq0gIrbUb7TX9c
	WNBLAJ0X+usu6E2HwakXCTGjk04DyfqqRjxc0oySdl9PjPrJrW
	qnVxwHmhoKvNV1prD1aYA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: David Miller <davem@davemloft.net>
Subject: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 08:55:58 -0000

David are you still there?
And also anyone who has access to a powerpc machine (and experience)?

In Debian we the problem that the `__ashldi3' and `__bswapsi2' symbols
can't be found in the grub-ieee1275 build on powerpc and also sparc.

Jordi already noticed this with the 1.96+20090721-4 IIRC and now other
people noticed this with 1.97~beta3
AFAICS there wasn't anything relevant changed on our side, so seems to
be a gcc issue.

`__ashldi3' is listed in include/grub/powerpc/libgcc.h and `__bswapsi2'
in the sparc64 header.
But something has now changed that this isn't enough anymore, at least
in Debian.

We used gcc 4.3.3 at the time Jordi noticed this and now switched to
gcc-4.4.1.

And David we still have this sparc bug open, which I forwared to
grub-devel:
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=538030


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



