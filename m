Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwZFI-0003h2-Po
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 06:00:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwZFG-0003gO-I4
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwZFF-0003fq-U0
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:57 -0400
Received: from [199.232.76.173] (port=47203 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwZFF-0003fe-8G
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:57 -0400
Received: from [74.93.104.97] (port=48333 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LwZFE-0006Hr-L9
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:56 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 6AA85C8C1B0
	for <grub-devel@gnu.org>; Wed, 22 Apr 2009 02:59:48 -0700 (PDT)
Date: Wed, 22 Apr 2009 02:59:48 -0700 (PDT)
Message-Id: <20090422.025948.193890547.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090419.174218.249201586.davem@davemloft.net>
References: <20090419.174218.249201586.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Add sparc64 support code.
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
X-List-Received-Date: Wed, 22 Apr 2009 09:59:58 -0000

From: David Miller <davem@davemloft.net>
Date: Sun, 19 Apr 2009 17:42:18 -0700 (PDT)

> 2009-04-19  David S. Miller  <davem@davemloft.net>
> 
> 	* util/sparc64/ieee1275/misc.c: New file.
> 	* util/sparc64/ieee1275/grub-setup.c: New file.
> 	* util/sparc64/ieee1275/grub-ofpathname.c: New file.
> 	* util/sparc64/ieee1275/grub-mkimage.c: New file.
> 	* util/sparc64/ieee1275/grub-install.in: New file.
> 	* util/ieee1275/ofpath.c: New file.
> 	* util/ieee1275/devicemap.c: New file.
> 	* util/devicemap.c: New file.
> 	* util/deviceiter.c: New file.
> 	* kern/sparc64/ieee1275/init.c: New file.
> 	* include/grub/util/ofpath.h: New file.
> 	* include/grub/util/deviceiter.h: New file.
> 	* util/grub-mkdevicemap.c: Include deviceiter.h.
> 	Implement using grub_util_emit_devicemap_entry and
> 	grub_util_iterate_devices.
> 	* conf/i386-corebook.rmk: Build util/deviceiter.c and
> 	util/devicemap.c into grub-mkdevicemap
> 	* conf/i386-efi.rmk: Likewise.
> 	* conf/i386-ieee1275.rmk: Likewise.
> 	* conf/i386-pc.rmk: Likewise.
> 	* conf/powerpc-ieee1275.rmk: Likewise.
> 	* conf/sparc64-ieee1275.rmk: Add rules to build boot block
> 	images and installation utilities.  Build kernel as image
> 	instead of as elf binary.  Use common rules as much as possible.

Committed.


