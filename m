Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUKzR-0001zA-FH
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:34:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUKzQ-0001ye-00
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:34:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUKzN-0001xd-Sc
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:34:39 -0400
Received: from [199.232.76.173] (port=59697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUKzN-0001xa-OO
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:34:37 -0400
Received: from aybabtu.com ([69.60.117.155]:34920)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUKzN-0005fo-D3
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:34:37 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUKqy-0008Sn-1m
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:25:56 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUKy6-0001qE-0B
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:33:18 +0200
Date: Sat, 16 Aug 2008 14:33:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816123317.GE6334@thorin>
References: <20080812030708.GB16592@spacedout.fries.net>
	<20080812091037.GC381@thorin>
	<20080816031109.GD16592@spacedout.fries.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080816031109.GD16592@spacedout.fries.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Enable grub_cpu_idle for i386 to halt the CPU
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
X-List-Received-Date: Sat, 16 Aug 2008 12:34:40 -0000

On Fri, Aug 15, 2008 at 10:11:09PM -0500, David Fries wrote:
> [...].  Until I have an
> application for it, I'll have to let someone else implement support
> for grub_cpu_idle.

We have 4 ports on i386.  A proper implementation of grub_cpu_idle
should work fine on all of them.  When I say "proper" I mean that
'hlt' instruction should be usable without doing strange gimmicks.

Your patch simply works around the fact that 'hlt' is broken on 32-bit by
going back to i8086 mode in order to use it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


