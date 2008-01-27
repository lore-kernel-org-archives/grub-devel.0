Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJFkl-0007dY-Er
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 17:13:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJFkk-0007cr-EJ
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:13:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJFki-0007ZH-AD
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:13:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJFki-0007Z7-1v
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:13:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJFkh-0000HW-OS
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:13:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJFke-0006Bt-Mq
	for grub-devel@gnu.org; Sun, 27 Jan 2008 23:13:22 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJFis-0007y4-2t
	for grub-devel@gnu.org; Sun, 27 Jan 2008 23:11:30 +0100
Date: Sun, 27 Jan 2008 23:11:30 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080127221130.GC21599@thorin>
References: <87myqvzkqk.fsf@xs4all.nl> <fna6pi$jlr$1@ger.gmane.org>
	<20080124143306.GB8248@thorin> <20080124145317.GA9385@thorin>
	<1201193272.334.2.camel@k9.localnet> <20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet>
	<20080127085329.GA11381@thorin> <1201464560.964.19.camel@k9>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201464560.964.19.camel@k9>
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
X-List-Received-Date: Sun, 27 Jan 2008 22:13:26 -0000

On Sun, Jan 27, 2008 at 12:09:20PM -0800, walt wrote:
> 
> On Sun, 2008-01-27 at 09:53 +0100, Robert Millan wrote:
> 
> > I just committed a check in grub-probe that attempts to read and verify files
> > using GRUB filesystems and compares them with output from your system.  E.g.
> > if you do:  grub-probe -t fs /full/path/to/file it will compare and verify it
> > using fs/ufs.c.
> 
> A few problems.  grub-mkdevicemap generates an incomplete file 
> containing only a very long list of (hd0), (hd1) ... (hd35) with
> no matching device names.  I edited the file by hand to this:
> (hd0)   /dev/ad0
> (hd1)   /dev/ad1
> 
> # grub-probe /           
> grub-probe: error: cannot find a device for /.
> 
> # grub-probe -t fs /kernel
> grub-probe: error: cannot find a device for /kernel.

Someone sent a patch for this, search for "[PATCH] grub-probe && FreeBSD".

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


