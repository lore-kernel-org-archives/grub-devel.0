Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TLj1I-0001Tv-4E
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2012 19:15:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:46722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLj1G-0001Sm-7s
	for grub-devel@gnu.org; Tue, 09 Oct 2012 19:15:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLj1F-0002Qq-0b
	for grub-devel@gnu.org; Tue, 09 Oct 2012 19:15:22 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:3247)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLj1E-0002Pw-RV
	for grub-devel@gnu.org; Tue, 09 Oct 2012 19:15:20 -0400
Received: from localhost (10.83.71.240) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Tue, 9 Oct 2012 15:54:37 -0700
Date: Tue, 9 Oct 2012 15:54:26 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom
To: grub-devel@gnu.org
Subject: Signature verification in GRUB
Message-ID: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
X-detected-operating-system: by eggs.gnu.org: Windows XP/2000 (RFC1323+, w+,
	tstamp-)
X-Received-From: 38.99.58.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Oct 2012 23:15:23 -0000

Hi GRUB list,

I'm working on adding verified boot / Secure Boot support to my company's 
OS-level product (MokaFive BareMetal). As background, we use whole-image 
updates to help with reliable unattended upgrades and for debugging; an 
upgrade is delivered as a new ISO image, and we have GRUB configuration to 
loop-mount the ISO and load further configuration, a kernel, and an 
initrd.

First, does GRUB has a mechanism for me to validate a digitally-signed 
file of some sort? This could be e.g. a PGP-signed file or something from 
`openssl dgst -sign`. I see that GRUB has all the relevant crypto 
primitives to do this, but I can't find a command to invoke them. (As far 
as I can tell, gcrypt is only used for PBKDF2 and cryptodisk support?)

If not, I'd like to add a command to verify a signature on a file, or 
possibly to verify a signature on a GRUB configuration file and execute it 
if it validates. Does this seem like a reasonable thing to add?

Secondarily, I'm curious if anyone has done work towards porting verity or 
some similar signed (but not encrypted) disk support to GRUB. Since we're 
already planning on using dm-verity once the kernel is booted, I think the 
simplest solution will be to have a signature on the verity root hash, 
mount the ISO using verity, and load the GRUB configuration / kernel / 
initrd from the resulting block device. Does this support exist already? 
(I've also asked this question on the dm-crypt list.)

Finally, if there's an easier way to do verified boot with GRUB or some 
existing effort along these lines that I should be helping out with, let 
me know.

Thanks,
-- 
Geoffrey Thomas
gthomas@mokafive.com

