Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5F10-0002m4-LN
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 06:22:10 -0400
Received: from [140.186.70.92] (port=59454 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5F0v-0002hf-38
	for grub-devel@gnu.org; Thu, 31 Mar 2011 06:22:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q5F0t-0003vZ-NT
	for grub-devel@gnu.org; Thu, 31 Mar 2011 06:22:04 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:36192)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5F0t-0003um-Is; Thu, 31 Mar 2011 06:22:03 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5F0m-00009r-10; Thu, 31 Mar 2011 10:21:56 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5F0k-0005uL-H9; Thu, 31 Mar 2011 11:21:54 +0100
Date: Thu, 31 Mar 2011 11:21:53 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Isaac Dupree <ml@isaac.cedarswampstudios.org>
Message-ID: <20110331102153.GV9163@riva.ucam.org>
References: <F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
	<4D943DC9.4010506@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4D943DC9.4010506@isaac.cedarswampstudios.org>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.140
Cc: Leslie Rhorer <lrhorer@satx.rr.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, help-grub@gnu.org
Subject: Re: Full documentation for GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Mar 2011 10:22:09 -0000

On Thu, Mar 31, 2011 at 04:39:37AM -0400, Isaac Dupree wrote:
> Maybe there's some way to test your experiments?
> If QEMU/KVM had a way to make a disk read-only within the
> simulation*, then I'd try KVM with the whole disk but readonly.
> Run, play with bootloader, abort KVM once it's booting a kernel
> (which will probably get confused soon anyway once it realizes it's
> unable to write to its root filesystem).

Does the -snapshot option do what you want?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

