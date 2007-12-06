Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0FXN-0006XI-VQ
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 07:09:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0FXM-0006Wx-IH
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:09:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0FXL-0006WH-AJ
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:09:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0FXK-0006W5-VA
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:09:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J0FXJ-0000Gv-V8
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:09:02 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J0FXI-0007uA-HX
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:09:01 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J0FWZ-0003ko-Kq
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:08:15 +0100
Date: Thu, 6 Dec 2007 13:08:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071206120815.GE13758@thorin>
References: <473E2086.9040502@t-online.de> <20071118070706.GA3531@thorin>
	<87oddrrdk4.fsf@xs4all.nl> <4741F21F.5020106@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4741F21F.5020106@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Building GRUB on platforms without ELF support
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
X-List-Received-Date: Thu, 06 Dec 2007 12:09:04 -0000

On Mon, Nov 19, 2007 at 09:29:19PM +0100, Christian Franke wrote:
> 
> It is not so easy:
> 
> Cygwin's libbfd, ld and objcopy support elf32-i386, gas does not.
> 
> But ld refuses to output elf32-i386 if pe-i386 is the input format. This 
> restriction is hard-coded into ld because some pe-specific operations 
> are hard-coded into bfd backend (This includes the hack which fixes the 
> pc-relative relocation in the executable).
> 
> Enable elf32-i386 as additional output format for gas does not work. The 
> compilation fails, multiple emulations are not supported on i386 platform.
> 
> But even building gas as a cross-assembler does not help. Some assembler 
> directives, like symbol type specs, are output format specific. Output 
> from Cygwin's gcc produces syntax errors.
> 
> Therefore, you would need also a gcc build as a cross-compiler.

Can't the whole toolchain include ELF support as an alternative target?  Kinda
like "-m32" on x86_64.  I don't think it's unreasonable to request that Cygwin
provides this (and it'd probably solve other problems somewhere else).

Have you tried asking the Cygwin maintainers what they think about that?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


