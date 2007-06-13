Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyTqs-0006yq-6X
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2007 10:29:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyTqq-0006yl-PL
	for grub-devel@gnu.org; Wed, 13 Jun 2007 10:29:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyTqp-0006yY-PZ
	for grub-devel@gnu.org; Wed, 13 Jun 2007 10:29:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyTqp-0006yV-Ig
	for grub-devel@gnu.org; Wed, 13 Jun 2007 10:29:35 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HyTqp-0005Gg-2y
	for grub-devel@gnu.org; Wed, 13 Jun 2007 10:29:35 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HyTqJ-0002gm-KL
	for grub-devel@gnu.org; Wed, 13 Jun 2007 16:29:04 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HyTpy-00057C-Vj
	for grub-devel@gnu.org; Wed, 13 Jun 2007 16:28:42 +0200
Date: Wed, 13 Jun 2007 16:28:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070613142842.GB13859@aragorn>
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: QEMU and ElTorito and EDD 3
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
X-List-Received-Date: Wed, 13 Jun 2007 14:29:37 -0000

On Wed, Jun 13, 2007 at 08:33:02AM -0400, Alex Roman wrote:
> I've been messing around with int 13h calls and it seems that the QEMU
> BIOS supports EDD 3 extensions.
> 
> However, it does not support ElTorito extensions... I called the 4D
> function (Return Boot Catalog) and the QEMU BIOS (I think) printed a
> "nice" informative message:
> "FATAL: Int13 eltorito call with AX=4D00. Please report" (see screenshot)
> 
> ... which I will (report, that is) :)
> 
> But I thought I'd share the find first.. Looks like I'm going to have
> to use either a different emulator (vmware&co.) or a real PC... What
> do you folks suggest?

I was about to suggest bochs, but then found:

  ./bochs-2.3/bios/rombios.c:      BX_PANIC("Int13 eltorito call with AX=%04x. Please report\n",AX);

You could also try with virtualbox, which is (non-copyleft) free software.  It
doesn't work on x86_64 hosts though.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


