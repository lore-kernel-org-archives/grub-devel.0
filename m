Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJyCW-0004lV-S2
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 16:41:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJyCW-0004l5-1z
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:41:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJyCU-0004kN-5J
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:41:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJyCT-0004kH-U7
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:41:01 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJyCT-0003PV-Tu
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:41:02 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJyCQ-0002lo-DR; Tue, 29 Jan 2008 22:41:00 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJyAh-0001K0-Ka; Tue, 29 Jan 2008 22:39:11 +0100
Date: Tue, 29 Jan 2008 22:39:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Peter Hicks <peter.hicks@poggs.co.uk>
Message-ID: <20080129213911.GA4954@thorin>
References: <20080129122733.GA24823@thorin>
	<20080129124316.GC18831@tufnell.london.poggs.net>
	<20080129132922.GC26291@thorin>
	<20080129144733.GF18831@tufnell.london.poggs.net>
	<20080129151529.GB3869@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin> <479F9B60.1080509@poggs.co.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <479F9B60.1080509@poggs.co.uk>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: grub-devel@gnu.org, 463081@bugs.debian.org
Subject: Re: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Tue, 29 Jan 2008 21:41:04 -0000

On Tue, Jan 29, 2008 at 09:32:16PM +0000, Peter Hicks wrote:
> 
> It appears that grub is no longer able to read from an xfs filesystem, and 
> an example 32Mb image is contained in a .bz2 file linked to from the bug 
> page above.

Available at:  http://stash.poggs.com/grub-xfs-example.bz2

It can be reproduced with qemu at least.  I gave it a try but get lost too
easily on filesystem stuff.  Anyone feels like having a look? Bean what do
you think? :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


