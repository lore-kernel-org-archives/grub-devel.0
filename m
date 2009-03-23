Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlmG4-0005IP-Ej
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2009 11:40:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlmG2-0005HG-Hc
	for grub-devel@gnu.org; Mon, 23 Mar 2009 11:40:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlmFx-0005DW-OS
	for grub-devel@gnu.org; Mon, 23 Mar 2009 11:40:10 -0400
Received: from [199.232.76.173] (port=42146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlmFx-0005Cx-AH
	for grub-devel@gnu.org; Mon, 23 Mar 2009 11:40:05 -0400
Received: from c60.cesmail.net ([216.154.195.49]:56243)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LlmFv-0006Vi-Sw
	for grub-devel@gnu.org; Mon, 23 Mar 2009 11:40:04 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 23 Mar 2009 11:39:58 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 286C534C6D;
	Mon, 23 Mar 2009 11:40:21 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090323032339.GA27423@nubol.oskuro.net>
References: <1236620234.16943.20.camel@mj>
	<20090323032339.GA27423@nubol.oskuro.net>
Content-Type: text/plain
Date: Mon, 23 Mar 2009 11:39:56 -0400
Message-Id: <1237822796.23341.11.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: daenzer@debian.org
Subject: Re: [PATCH] Use hfs case ordering - another try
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
X-List-Received-Date: Mon, 23 Mar 2009 15:40:11 -0000

On Mon, 2009-03-23 at 04:23 +0100, Jordi Mallach wrote:

> Thanks for rescuing this fix!
> 
> Felix uploaded a new GRUB snapshot which should include this patch.
> 
> However, I'm having the same boot problems as before.

Please realize that the hfs fix is just a part of what needs to be done.

For GRUB to be a drop-in replacement for yaboot (at least on Fedora),
the installation script should be able to understand the layout where
only few files are located on the true boot partition (in hfs format,
perhaps not mounted), whereas most GRUB files and kernels are placed on
a "second boot partition" in ext2 format mounted under /boot.

I know not everybody likes this, so the script should keep the ability
to support layouts with one boot partition in hfs format.

The only machine I have to test it is a very slow G3 PowerMac, and I
cannot spend much time on it.  I don't want to change partitioning to
satisfy the current grub-install.

-- 
Regards,
Pavel Roskin


