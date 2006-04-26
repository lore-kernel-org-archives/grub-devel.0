Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FYZQ5-0000uP-Hx
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2006 22:06:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FYZQ3-0000uF-QG
	for grub-devel@gnu.org; Tue, 25 Apr 2006 22:06:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FYZQ2-0000u3-7J
	for grub-devel@gnu.org; Tue, 25 Apr 2006 22:06:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FYZQ2-0000u0-1Y
	for grub-devel@gnu.org; Tue, 25 Apr 2006 22:06:18 -0400
Received: from [209.86.89.63] (helo=elasmtp-junco.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1FYZSa-0001oB-Ax; Tue, 25 Apr 2006 22:08:56 -0400
Received: from [63.246.184.80] (helo=[192.168.0.102])
	by elasmtp-junco.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1FYZPz-0007n4-KJ; Tue, 25 Apr 2006 22:06:15 -0400
In-Reply-To: <2b1a8b979a9e3455b8ff38c6fe24d2de@penguinppc.org>
References: <E1FYTpn-0003L4-RP@savannah.gnu.org>
	<2b1a8b979a9e3455b8ff38c6fe24d2de@penguinppc.org>
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <d4faeb14610ad9f1066ee1d280d14263@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 25 Apr 2006 21:06:14 -0500
To: Yoshinori K. Okuji <okuji@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec790e5d9ed1119eb667eade5c9046872f5f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: --enable-mm-debug breakage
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
X-List-Received-Date: Wed, 26 Apr 2006 02:06:20 -0000

On Apr 25, 2006, at 3:08 PM, Yoshinori K. Okuji wrote:

> 	Also, this change adds an
> 	intensive debugging feature for the memory manager via the
> 	configure option "--enable-mm-debug".

... and finally, the debug functions seem to introduce runtime breakage 
(out of memory errors). I have no idea how, and I've wasted too much 
time trying to figure that out. It's as easy as trying to load a 
vmlinux: out of memory. When I hack out the EXPORT stuff so I can build 
without --enable-mm-debug, everything runs fine.

-Hollis



