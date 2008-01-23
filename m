Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHo4m-0000EC-AB
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 17:28:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHo4k-0000D0-RF
	for grub-devel@gnu.org; Wed, 23 Jan 2008 17:28:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHo4i-0000Cm-Vv
	for grub-devel@gnu.org; Wed, 23 Jan 2008 17:28:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHo4i-0000Cj-Pd
	for grub-devel@gnu.org; Wed, 23 Jan 2008 17:28:04 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHo4i-00072f-IC
	for grub-devel@gnu.org; Wed, 23 Jan 2008 17:28:04 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHo4c-00065S-8Z
	for grub-devel@gnu.org; Wed, 23 Jan 2008 23:28:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHo2s-0007nk-09
	for grub-devel@gnu.org; Wed, 23 Jan 2008 23:26:10 +0100
Date: Wed, 23 Jan 2008 23:26:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080123222609.GA29822@thorin>
References: <1201124004.20596.24.camel@solid.paris.klabs.be>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201124004.20596.24.camel@solid.paris.klabs.be>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub disk-image builder.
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
X-List-Received-Date: Wed, 23 Jan 2008 22:28:07 -0000

On Wed, Jan 23, 2008 at 10:33:24PM +0100, Franklin PIAT wrote:
> Hello,
> 
> For my personal needs, i've written a script to build floppy or
> hard-disk images.
> 
> It's very similar to mkgrub-rescue.sh (and slightly based on it),
> except the images are formatted. Therefore it's possible to put
> a grub.cfg and splash images on it.

It's already possible to put arbitrary files in grub-mkrescue.  Is that
what you needed?

If you find that something is missing in grub-mkrescue, I think it's better
to get it integrated in the same script rather than providing a collection
of utilities.

grub-mkrescue is only aimed at creating floppies (or CD images, although
we don't support that too well yet).  For disks or disk-like media, grub-install
should work.  Did you find any drawback or limitation in that method?  It's
very useful for us that you tell us, since we can't think of every possible
use case.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


