Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDi6b-0006kk-CC
	for mharc-grub-devel@gnu.org; Sat, 12 Jan 2008 10:17:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDi6Z-0006kC-Pz
	for grub-devel@gnu.org; Sat, 12 Jan 2008 10:17:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDi6Y-0006jg-8e
	for grub-devel@gnu.org; Sat, 12 Jan 2008 10:17:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDi6Y-0006jZ-4a
	for grub-devel@gnu.org; Sat, 12 Jan 2008 10:17:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JDi6X-00076r-98
	for grub-devel@gnu.org; Sat, 12 Jan 2008 10:17:01 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JDi4S-0003xs-1k
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:14:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JDi1j-0000CU-Fh
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:12:03 +0100
Date: Sat, 12 Jan 2008 16:12:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080112151203.GA751@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080112150447.GA412@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: (still ?) root on LVM problems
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
X-List-Received-Date: Sat, 12 Jan 2008 15:17:04 -0000

On Sat, Jan 12, 2008 at 04:04:47PM +0100, Robert Millan wrote:
> On Sat, Jan 12, 2008 at 03:01:38PM +0100, Jean-Christophe Haessig wrote:
> > Hi,
> > 
> > I had a peek at the ML lately and saw a few messages reporting some
> > success in using GRUB2 as a bootloader in a root-on-lvm setup.
> > 
> > I decided to give it a try, so I grabbed it from CVS, but unfortunately
> > it didn't work, just as in my previous tries :(
> 
> I fixed some bugs affecting root-on-lvm, but not all.  They aren't in CVS yet,
> though.
> 
> Which reminds me this would be a good time to commit, since nobody objected to
> my last patch.

Try latest CVS.

You'll still have to add "pc" (or "gpt") module manually (--modules parameter).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


