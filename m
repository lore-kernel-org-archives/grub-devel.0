Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIon1-0006XC-C7
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 12:25:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIomz-0006WP-QB
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:25:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIomz-0006VT-2t
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:25:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIomy-0006VE-VQ
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:25:57 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JIomy-00045v-Gx
	for grub-devel@gnu.org; Sat, 26 Jan 2008 12:25:56 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JIomx-0004lb-1o
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:25:55 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JIolS-000196-Hj
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:24:22 +0100
Date: Sat, 26 Jan 2008 18:24:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080126172422.GB4119@thorin>
References: <fn7p5q$77r$1@ger.gmane.org>
	<ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fn8ga3$urg$1@ger.gmane.org> <87myqvzkqk.fsf@xs4all.nl>
	<fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
	<20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Sat, 26 Jan 2008 17:25:58 -0000

On Sat, Jan 26, 2008 at 11:01:49PM +0800, Bean wrote:
> this is the patch, problems found:
> 
> 1, the mbi structure is not initialized to all zeros, this means some
> important member, like mods_count, will contain trash.
> 2, the entry point in the header is virtual address, we need to
> translate it to physical address.
> 
> 	* loader/i386/pc/multiboot.c (grub_multiboot_load_elf32): Get physical
> 	address of entry.
> 	(grub_multiboot_load_elf64): Likewise.
> 	(grub_multiboot): Initialize mbi structure.

Wow, you're inexhaustible :-)

Btw it won't apply to CVS head; maybe it was scrambled when sending it?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


