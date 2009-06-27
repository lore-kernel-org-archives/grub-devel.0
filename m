Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKOHJ-000724-6M
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 23:08:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKOHI-00071z-95
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:08:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKOHD-00071V-Cb
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:08:31 -0400
Received: from [199.232.76.173] (port=32794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKOHD-00071S-9g
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:08:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:19352)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MKOHC-0006zK-Of
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:08:27 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 26 Jun 2009 23:08:25 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2C5F734C6D
	for <grub-devel@gnu.org>; Fri, 26 Jun 2009 23:15:12 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090626235707.GA26038@thorin>
References: <20090624231005.GA30986@thorin> <1245959608.18261.64.camel@mj>
	<20090625203108.GB4344@thorin> <1245963071.3196.6.camel@mj>
	<20090626144107.GA21789@thorin> <1246034647.1036.39.camel@mj>
	<20090626170339.GA22854@thorin> <1246036617.6207.6.camel@mj>
	<20090626174333.GA23300@thorin> <1246055217.20234.26.camel@mj>
	<20090626235707.GA26038@thorin>
Content-Type: text/plain
Date: Fri, 26 Jun 2009 23:08:23 -0400
Message-Id: <1246072103.13388.74.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix for loading modules from read-only memory area
 (Re: clean patch for i386-qemu port (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Sat, 27 Jun 2009 03:08:32 -0000

On Sat, 2009-06-27 at 01:57 +0200, Robert Millan wrote:
> On Fri, Jun 26, 2009 at 06:26:57PM -0400, Pavel Roskin wrote:
> > --- a/include/grub/elf.h
> > +++ b/include/grub/elf.h
> > @@ -2330,4 +2330,48 @@ typedef Elf32_Addr Elf32_Conflict;
> >  
> >  #define R_X86_64_NUM		24
> >  
> > +#ifndef DEFAULT_ELF_BITS
> > +#define DEFAULT_ELF_BITS (8 * GRUB_TARGET_SIZEOF_VOID_P)
> > +#endif
> 
> Nice trick.  But it's not ELF-specific, so why not put it in the
> same header that defines GRUB_TARGET_SIZEOF_VOID_P ? (with a different
> name of course)

Good idea!  Now it's GRUB_TARGET_WORDSIZE.  The first patch has been
committed.  The second patch should probably go after the qemu patch.

-- 
Regards,
Pavel Roskin


