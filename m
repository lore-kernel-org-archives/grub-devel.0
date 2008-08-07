Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR4r3-0000hT-LM
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 08:44:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR4r1-0000h2-K7
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:44:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR4qz-0000gn-A5
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:44:30 -0400
Received: from [199.232.76.173] (port=52035 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR4qz-0000gk-5C
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:44:29 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:53868)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KR4qy-0005zU-Lo
	for grub-devel@gnu.org; Thu, 07 Aug 2008 08:44:29 -0400
Received: from [85.180.39.30] (e180039030.adsl.alicedsl.de [85.180.39.30])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KR4qx0Ift-0000WF; Thu, 07 Aug 2008 14:44:27 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080807123934.GA11577@thorin>
References: <20080807123934.GA11577@thorin>
Content-Type: text/plain
Date: Thu, 07 Aug 2008 14:44:26 +0200
Message-Id: <1218113066.1296.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/8FCnaawd5UP5p/N5S2v8mcyA6tyy05+WBysm
	0xsy291/6Ogj0ih4LWl/sOsnTSi8K28o0OSyuqbh6FlwkdIIYS
	VxlpaIWdC9fA9zzPqYwE37uHhgUEGJV
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: equivalent of cvsignore?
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
X-List-Received-Date: Thu, 07 Aug 2008 12:44:31 -0000

Am Donnerstag, den 07.08.2008, 14:39 +0200 schrieb Robert Millan:
> Every time I run "svn st" on an unclean dir, I see something like:
> 
> ?      10_windows
> ?      unicode.pff
> ?      40_custom
> ?      ascii.pff
> ?      grub-pe2elf
> 
> and the list keeps growing.  Apparently, the CVS migration converted existing
> .cvsignore to something equivalent in SVN, and this doesn't affect new files.
> 
> Any idea what to do about them?

There's still a .cvsignore in the SVN maybe this should just be renamed
to .svnignore ?
This makes at least more sense then .cvs



