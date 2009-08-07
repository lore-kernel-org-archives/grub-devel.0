Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNNI-0003jB-Hv
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:12:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNNG-0003j5-Fw
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:12:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNNB-0003is-QU
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:12:38 -0400
Received: from [199.232.76.173] (port=43258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNNB-0003ip-Kr
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:12:33 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44744 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNN9-0000rU-UM
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:12:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNN8-0004P7-HR
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:12:30 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNN7-0001pK-IK
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:12:29 +0200
Date: Fri, 7 Aug 2009 13:12:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807111229.GD6695@thorin>
References: <d7ead6de0908030510t51a0116aoc7cea95ac6110081@mail.gmail.com>
	<20090804205615.GF15811@thorin>
	<d7ead6de0908050320i384810d4oe028fd5af7198e6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908050320i384810d4oe028fd5af7198e6@mail.gmail.com>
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
X-List-Received-Date: Fri, 07 Aug 2009 11:12:39 -0000

On Wed, Aug 05, 2009 at 12:20:35PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Tue, Aug 4, 2009 at 10:56 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Mon, Aug 03, 2009 at 02:10:18PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> +#define GRUB_MULTIBOOT_STACK_SIZE 4096
> >> [...]
> >> +#define stack_addr(x)                ((void *) ((x) + code_size + cmdline_length + boot_loader_name_length + sizeof (struct grub_multiboot_info) + mmap_length + GRUB_MULTIBOOT_STACK_SIZE))
> >
> > What's this stack used for?
> Only to set %esp to something that can be used by OS for small things
> before they setup their own stack. By multiboot specification OS is
> required to setup its stack itself but I suppose many OSes may have
> done a mistake of having few push'es before real stack setup

Did you find code that has this problem?

Note it's much simpler for them to solve it on their side by allocating a
stack in their BSS.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


