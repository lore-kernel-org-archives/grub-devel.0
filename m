Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dqlra-0007qz-Sh
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2005 01:57:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DqlrT-0007ol-E5
	for grub-devel@gnu.org; Fri, 08 Jul 2005 01:57:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DqlrO-0007nE-V1
	for grub-devel@gnu.org; Fri, 08 Jul 2005 01:57:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DqlrM-0007jS-Ml
	for grub-devel@gnu.org; Fri, 08 Jul 2005 01:57:13 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DqlhI-0003fH-9A
	for grub-devel@gnu.org; Fri, 08 Jul 2005 01:46:48 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 039AAFF31FAE
	for <grub-devel@gnu.org>; Fri,  8 Jul 2005 07:39:57 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	8 Jul 05 05:39:56 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 8 Jul 2005 07:39:45 +0200
User-Agent: KMail/1.7.2
References: <42CE01B6.8050306@iinet.net.au>
In-Reply-To: <42CE01B6.8050306@iinet.net.au>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507080739.45861.okuji@enbug.org>
Subject: Re: Update Multiboot spec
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
X-List-Received-Date: Fri, 08 Jul 2005 05:57:21 -0000

On Friday 08 July 2005 06:31, James Buchanan wrote:
> Is anyone working on an updated Multiboot specification?

I don't think so.

> If no, I think we should start one and make a page for it on the GRUB-2
> devel wiki.  It should have extra options to scan for the MP structure
> on IA-32 machines, generalize the video options as much as possible
> (give framebuffer address and device and manufacturer IDs, bus and
> function number, something like that -- would it work for PowerPC and
> other machines?), options for detecting all hardware (e.g. linked
> structures saying I found so-and-so PCI cards, so-and-so type of
> graphics/sound/ethernet cards, monitor type and ID, this system has
> ACPI, CPUID for IA-32, things like that.)

In principle, we do not want to use the Multiboot Specification as helper 
functions. It is a boot protocol, but not an OS library. For example, CPUID 
is not necessarily useful to probe in a boot loader, since operating systems 
can probe it after the control is passed. There is no reason why a boot 
loader must handle it.

The most important goal of the next version of Multiboot Specification is 
portability. There are some ideas about this, but not decided yet. I hope you 
could help this.

Okuji


