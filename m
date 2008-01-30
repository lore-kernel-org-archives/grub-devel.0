Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKHxB-0005BS-SO
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 13:46:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKHxA-0005BM-34
	for grub-devel@gnu.org; Wed, 30 Jan 2008 13:46:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKHx8-0005B6-Nw
	for grub-devel@gnu.org; Wed, 30 Jan 2008 13:46:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKHx8-0005B3-Jh
	for grub-devel@gnu.org; Wed, 30 Jan 2008 13:46:30 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKHx8-0005hm-6Z
	for grub-devel@gnu.org; Wed, 30 Jan 2008 13:46:30 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKHx3-0004ct-Nb
	for grub-devel@gnu.org; Wed, 30 Jan 2008 19:46:29 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKHv5-00007M-81
	for grub-devel@gnu.org; Wed, 30 Jan 2008 19:44:23 +0100
Date: Wed, 30 Jan 2008 19:44:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080130184423.GB32727@thorin>
References: <87prvmm4i2.fsf@xs4all.nl> <87y7a7i4bx.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87y7a7i4bx.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PCI support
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
X-List-Received-Date: Wed, 30 Jan 2008 18:46:32 -0000

On Wed, Jan 30, 2008 at 06:57:38PM +0100, Marco Gerards wrote:
> Marco Gerards <mgerards@xs4all.nl> writes:
> 
> > 2009-01-28  Marco Gerards  <marco@gnu.org>
> >
> > 	* bus/pci.c: New file.
> >
> > 	* include/grub/pci.h: Likewise.
> >
> > 	* include/grub/i386/pc/pci.h: Likewise.
> >
> > 	* commands/lspci.c: Likewise.
> >
> > 	* conf/i386-pc.rmk (pkglib_MODULES): Add `pci.mod' and
> > 	`lspci.mod'.
> > 	(pci_mod_SOURCES): New variable.
> > 	(pci_mod_CFLAGS): Likewise.
> > 	(pci_mod_LDFLAGS): Likewise.
> > 	(lspci_mod_SOURCES): Likewise.
> > 	(lspci_mod_CFLAGS): Likewise.
> > 	(lspci_mod_LDFLAGS): Likewise.	
> 
> No objections?  Did everyone have a (quick) look at the interfaces?

You put grub_pci_read() in an arch-specific file;  is that function really
arch-specific, or only its IO addresses are?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


