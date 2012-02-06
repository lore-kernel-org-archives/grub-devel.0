Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuRaM-0001YL-Ni
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2012 11:38:34 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52735)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0383eaf37f=mjg59@cavan.codon.org.uk>)
	id 1RuRaE-0001Xp-Gh
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:38:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0383eaf37f=mjg59@cavan.codon.org.uk>)
	id 1RuRaC-0004KV-JY
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:38:26 -0500
Received: from cavan.codon.org.uk ([93.93.128.6]:40636)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0383eaf37f=mjg59@cavan.codon.org.uk>)
	id 1RuRaC-0004J7-49
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:38:24 -0500
Received: from mjg59 by cavan.codon.org.uk with local (Exim 4.72)
	(envelope-from <mjg59@cavan.codon.org.uk>)
	id 1RuRa2-0008T7-TC; Mon, 06 Feb 2012 16:38:14 +0000
Date: Mon, 6 Feb 2012 16:38:14 +0000
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: Keshav P R <the.ridikulus.rat@gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
Message-ID: <20120206163814.GB32368@srcf.ucam.org>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
	<CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
	<CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMPnHXw4cOt60GQq3QkC9UfaQtFwRRqxpjo5aXG6UO8x2AvroQ@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: mjg59@cavan.codon.org.uk
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 93.93.128.6
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 06 Feb 2012 16:38:32 -0000

On Mon, Feb 06, 2012 at 10:00:30PM +0530, Keshav P R wrote:
> loader/i386/pc/plan9_module-plan9.o `test -f 'loader/i386/pc/plan9.c'
> || echo './'`loader/i386/pc/plan9.c
> loader/i386/pc/plan9.c: In function 'grub_cmd_plan9':
> loader/i386/pc/plan9.c:420:9: error: too few arguments to function
> 'grub_relocator_alloc_chunk_addr'
> ../include/grub/relocator.h:34:1: note: declared here
> loader/i386/pc/plan9.c:451:9: error: too few arguments to function
> 'grub_relocator_alloc_chunk_addr'
> ../include/grub/relocator.h:34:1: note: declared here
> make[3]: *** [loader/i386/pc/plan9_module-plan9.o] Error 1
> 
> 
> with all the three V2 patches applied in order (didn't try V1). No
> error in x86_64-efi compile.

Sigh. Sorry, I missed that the plan9 loader had been added. Just add a 0 
as an additional argument to grub_relocator_alloc_chunk_addr() in 
plan9.c.

-- 
Matthew Garrett | mjg59@srcf.ucam.org

