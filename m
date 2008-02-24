Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTIrz-0005QR-T9
	for mharc-grub-devel@gnu.org; Sun, 24 Feb 2008 10:34:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTIry-0005Pi-0q
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:34:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTIrw-0005Og-Fx
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:34:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTIrw-0005OZ-4t
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:34:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JTIrv-0001Oz-OV
	for grub-devel@gnu.org; Sun, 24 Feb 2008 10:34:23 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JTIps-0004iW-I3
	for grub-devel@gnu.org; Sun, 24 Feb 2008 16:32:17 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JTIn9-0006sF-Ey
	for grub-devel@gnu.org; Sun, 24 Feb 2008 16:29:27 +0100
Date: Sun, 24 Feb 2008 16:29:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080224152927.GE25984@thorin>
References: <fpigjk$s32$1@ger.gmane.org>
	<ca0f59980802201910v72d2578l3fd3dbc8c8c9973b@mail.gmail.com>
	<fpl9cd$1p2$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fpl9cd$1p2$1@ger.gmane.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Anyone using the new aout support?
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
X-List-Received-Date: Sun, 24 Feb 2008 15:34:26 -0000

On Thu, Feb 21, 2008 at 05:44:28PM -0800, walt wrote:
> Bean wrote:
> >On Thu, Feb 21, 2008 at 8:29 AM, walt<wa1ter@myrealbox.com>  wrote:
> >>I just built grub2 from cvs to try all of Bean's wonderful work
> >>  with BSD/UFS and aout.  I added no patches, and built on linux.
> >>
> >>  Everything seems to work very well indeed, except that the 'aout'
> >>  command is still not available to me at the grub2 shell prompt.
> >>...
> 
> 
> >Unlike the first version, aout is not a standalone command now, it's
> >just some helper function used by the bsd and multiboot module.
> 
> Yes, thanks!  I can use 'freebsd /boot/loader' now, and also the more
> modern 'freebsd /boot/kernel/kernel' to load the kernel directly.
> 
> Most excellent work, Bean, and thanks again.

Btw, if you feel like it, you could write the missing add-on script so that
update-grub works (i.e. like 10_linux, 10_hurd, etc).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


