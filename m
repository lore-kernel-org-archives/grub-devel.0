Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIrB1-0000se-Qc
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 14:58:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIrB0-0000sU-H7
	for grub-devel@gnu.org; Sat, 26 Jan 2008 14:58:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIrAy-0000s0-V5
	for grub-devel@gnu.org; Sat, 26 Jan 2008 14:58:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIrAy-0000rx-P2
	for grub-devel@gnu.org; Sat, 26 Jan 2008 14:58:52 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JIrAy-0004C4-En
	for grub-devel@gnu.org; Sat, 26 Jan 2008 14:58:52 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JIrAx-000576-0y
	for grub-devel@gnu.org; Sat, 26 Jan 2008 20:58:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JIr9U-0001iA-MS
	for grub-devel@gnu.org; Sat, 26 Jan 2008 20:57:20 +0100
Date: Sat, 26 Jan 2008 20:57:20 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080126195720.GA6486@thorin>
References: <87myqvzkqk.fsf@xs4all.nl> <fna6pi$jlr$1@ger.gmane.org>
	<20080124143306.GB8248@thorin> <20080124145317.GA9385@thorin>
	<1201193272.334.2.camel@k9.localnet> <20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<20080126172422.GB4119@thorin> <1201371576.507.6.camel@k9.localnet>
	<ca0f59980801261024k73d58d9aqcf95288aea06121b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801261024k73d58d9aqcf95288aea06121b@mail.gmail.com>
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
X-List-Received-Date: Sat, 26 Jan 2008 19:58:55 -0000

On Sun, Jan 27, 2008 at 02:24:16AM +0800, Bean wrote:
> >
> > Indeed!  Unfortunately I still get the same free magic is broken :o(
> > As an experiment, I g-zipped the kernel and now grub2 just reboots
> > without printing anything when I do multiboot /netbsd.gz.  (The same
> > kernel still boots normally with legacy grub.)
> 
> don't gzip it, grub2 doesn't support auto decompression like grub legacy.

I thought it was supported at user interface level.  Was this what you were
trying to fix before?  I recall some thread about it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


