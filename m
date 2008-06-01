Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2fbm-0007kS-36
	for mharc-grub-devel@gnu.org; Sun, 01 Jun 2008 00:55:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2fbj-0007iK-Hp
	for grub-devel@gnu.org; Sun, 01 Jun 2008 00:55:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2fbh-0007ew-21
	for grub-devel@gnu.org; Sun, 01 Jun 2008 00:55:50 -0400
Received: from [199.232.76.173] (port=59164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2fbg-0007ee-IV
	for grub-devel@gnu.org; Sun, 01 Jun 2008 00:55:48 -0400
Received: from c60.cesmail.net ([216.154.195.49]:53962)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K2fbg-0004Ns-3a
	for grub-devel@gnu.org; Sun, 01 Jun 2008 00:55:48 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 01 Jun 2008 00:55:46 -0400
Received: from [192.168.1.37] (pool-71-175-126-102.phlapa.east.verizon.net
	[71.175.126.102])
	by relay.cesmail.net (Postfix) with ESMTP id 2DD9D619058
	for <grub-devel@gnu.org>; Sun,  1 Jun 2008 00:55:46 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <C307BCB5DC084E3580A57E3ECA85DF31@hp2003>
References: <C307BCB5DC084E3580A57E3ECA85DF31@hp2003>
Content-Type: text/plain
Date: Sun, 01 Jun 2008 00:55:45 -0400
Message-Id: <1212296145.5662.3.camel@rd>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.cfg syntax highlight for UEStudio/UltraEdit32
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
X-List-Received-Date: Sun, 01 Jun 2008 04:55:51 -0000

On Sun, 2008-06-01 at 10:58 +0800, y.volta wrote:
> Hi, all,
> 
>     I've made a 'Grub2 Menu' syntax hightlight for UEStudio/UltraEditor. it can hight the commands, index
> `functions' and `menuentry' in grub.cfg.
> 
>     Wish this will help your editing. ;-)

grub.cfg is a generated file.  UEStudio doesn't look like free software.
The syntax may change before the release.

> pc pci play png

In particular, "pc" is very likely to be renamed.

-- 
Regards,
Pavel Roskin


