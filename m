Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYR3i-0008KY-GV
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 16:56:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYR3g-0008Js-Lf
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:56:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYR3b-0008JM-4P
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:56:31 -0400
Received: from [199.232.76.173] (port=40501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYR3b-0008JJ-1I
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:56:27 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51077 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MYR3a-0004db-Js
	for grub-devel@gnu.org; Tue, 04 Aug 2009 16:56:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYR3T-00057G-0y
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:56:24 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MYR3P-0004EC-AI
	for grub-devel@gnu.org; Tue, 04 Aug 2009 22:56:15 +0200
Date: Tue, 4 Aug 2009 22:56:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090804205615.GF15811@thorin>
References: <d7ead6de0908030510t51a0116aoc7cea95ac6110081@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908030510t51a0116aoc7cea95ac6110081@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH 2/2] Use relocator framework for multiboot1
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
X-List-Received-Date: Tue, 04 Aug 2009 20:56:32 -0000

On Mon, Aug 03, 2009 at 02:10:18PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +#define GRUB_MULTIBOOT_STACK_SIZE 4096
> [...]
> +#define stack_addr(x)		((void *) ((x) + code_size + cmdline_length + boot_loader_name_length + sizeof (struct grub_multiboot_info) + mmap_length + GRUB_MULTIBOOT_STACK_SIZE))

What's this stack used for?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


