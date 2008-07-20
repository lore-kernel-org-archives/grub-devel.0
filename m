Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKUun-0002LO-BN
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 05:09:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKUuk-0002It-Lh
	for grub-devel@gnu.org; Sun, 20 Jul 2008 05:09:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKUuh-0002Hu-K2
	for grub-devel@gnu.org; Sun, 20 Jul 2008 05:09:09 -0400
Received: from [199.232.76.173] (port=49383 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKUuh-0002Hg-1W
	for grub-devel@gnu.org; Sun, 20 Jul 2008 05:09:07 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:54312 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KKUug-0006xW-Kd
	for grub-devel@gnu.org; Sun, 20 Jul 2008 05:09:06 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 157083D97C
	for <grub-devel@gnu.org>; Sun, 20 Jul 2008 11:15:02 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 20 Jul 2008 11:09:02 +0200
User-Agent: KMail/1.9.9
References: <20080719230622.GA17043@thorin>
In-Reply-To: <20080719230622.GA17043@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807201109.03173.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: loader modules jumping back to kernel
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
X-List-Received-Date: Sun, 20 Jul 2008 09:09:11 -0000

On Sunday 20 July 2008 01:06:22 Robert Millan wrote:
> Anyone recalls the reason our loaders had to jump back to kernel
> (startup.S) to do the final part of the load?

Not all of them should do that, but it might be more convenient. I look at one 
by one:

- The chainloader needs to get back the original state (e.g. A20 disabled), so 
the final code must be located at below 1MB. Since the address of the startup 
code is well known, it is easier to use.

- The linux loader does not have to overwrite the startup code, but other 
regions can be. So it is easier to use.

- The multiboot loader had, historically speaking, a limitation that it may 
not load an OS image below 1MB. So it was easier to use. But I don't remember 
if this limitation is still present in the current implementation.

> IIRC this causes trouble when the loadee chose an address that precisely
> overwrites the loader, which is garanteed to happen when GRUB is loading
> itself, AFAICT.

Sure. My recommendation is, in case where you might overwrite that part, that 
you should write relocatable code (which is rather easy for simple code on 
i386) at anywhere (it could be in the startup), find out a safe region when 
loading an OS image, copy the code to the safe region, and finalize the 
bootstrap in that code (e.g. relocating the OS image, initializing registers, 
and jumping to it). On i386, we have a reserved region to temporarily load an 
OS image for the very reason, so this is not difficult.

Regards,
Okuji


