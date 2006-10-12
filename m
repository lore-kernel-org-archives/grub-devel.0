Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXvnL-00073b-JJ
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2006 04:19:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXvnK-00073Q-HU
	for grub-devel@gnu.org; Thu, 12 Oct 2006 04:19:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXvnH-00072d-HB
	for grub-devel@gnu.org; Thu, 12 Oct 2006 04:19:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXvnG-00072P-SG
	for grub-devel@gnu.org; Thu, 12 Oct 2006 04:19:55 -0400
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXvvS-0006Rr-AQ
	for grub-devel@gnu.org; Thu, 12 Oct 2006 04:28:22 -0400
Received: from saphi (boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 2F30E496E4
	for <grub-devel@gnu.org>; Thu, 12 Oct 2006 10:19:54 +0200 (CEST)
Received: from gingold by saphi with local (Exim 3.36 #1 (Debian))
	id 1GXvpE-0000g8-00
	for <grub-devel@gnu.org>; Thu, 12 Oct 2006 10:21:56 +0200
Date: Thu, 12 Oct 2006 10:21:55 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061012082155.GB2551@saphi>
References: <3E68BD4534D7FC4995E20ECE949EA0C72DA674@pdsmsx412.ccr.corp.intel.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3E68BD4534D7FC4995E20ECE949EA0C72DA674@pdsmsx412.ccr.corp.intel.com>
User-Agent: Mutt/1.5.6+20040907i
From: Tristan Gingold <tgingold@free.fr>
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 12 Oct 2006 08:19:58 -0000

On Wed, Oct 11, 2006 at 07:43:26PM +0800, Mao, Bibo wrote:
> On IA64 module supporting is very complicated, I do not know whether
> Grub2 can provide configuration file to compile command module with 
> both compile-in mode or module mode.
> 
> If commands are compiled with compile-in mode, then there may be only
> one image and there is no need to relocate module.
Hi,

the code to relocate is used by grub to relocate itself.  On EFI systems
programs can be loaded at any address (physical mode).

Wether or not modules should be supported on ia64 (or EFI systems) is a good
question.  IMHO, modules are an bios-x86 ism.

Tristan.


