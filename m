Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlA6Q-0002zx-SK
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 18:55:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlA6P-0002zr-EI
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:55:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlA6K-0002z5-9X
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:55:41 -0400
Received: from [199.232.76.173] (port=48095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlA6K-0002z2-5p
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:55:36 -0400
Received: from aybabtu.com ([69.60.117.155]:59304)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LlA6J-0003lf-O2
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:55:35 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ll9x3-0006eL-LP
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:46:02 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LlA6G-0005CG-97
	for grub-devel@gnu.org; Sat, 21 Mar 2009 23:55:32 +0100
Date: Sat, 21 Mar 2009 23:55:32 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090321225532.GA19948@thorin>
References: <49BAC506.2030006@gmail.com>
	<20090313.134505.185970759.davem@davemloft.net>
	<49BAC797.9010200@gmail.com> <20090318101227.GB20072@thorin>
	<49C0F690.7060305@gmail.com> <20090321174629.GB18284@thorin>
	<49C52AE2.5070202@gmail.com> <20090321180315.GF18284@thorin>
	<49C52C63.4050904@gmail.com> <20090321220312.GA19598@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090321220312.GA19598@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: ELF bugfixes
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
X-List-Received-Date: Sat, 21 Mar 2009 22:55:41 -0000

On Sat, Mar 21, 2009 at 11:03:12PM +0100, Robert Millan wrote:
> >>
> > No but it always corresponds to the current image. It's set either in  
> > multiboot.c or in grub_multiboot_load_elf
> 
> It is now, but your code makes this conditional.

My bad.  This' been clarified on IRC.  Sometimes I read code too quickly...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


