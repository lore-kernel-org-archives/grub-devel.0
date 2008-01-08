Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCBJ1-0005Tw-LC
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 05:03:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCBIz-0005Qx-2J
	for grub-devel@gnu.org; Tue, 08 Jan 2008 05:03:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCBIu-0005Jj-0q
	for grub-devel@gnu.org; Tue, 08 Jan 2008 05:03:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCBIt-0005J7-PM
	for grub-devel@gnu.org; Tue, 08 Jan 2008 05:03:27 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCBIt-0004Rv-GE
	for grub-devel@gnu.org; Tue, 08 Jan 2008 05:03:27 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCBIl-0001ZP-ET
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:03:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCBHJ-0000Bo-2X
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:01:49 +0100
Date: Tue, 8 Jan 2008 11:01:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108100148.GC4044@thorin>
References: <200710141556.22613.plr.vincent@gmail.com>
	<200801070000.02943.okuji@enbug.org>
	<20080107091903.GA25426@thorin>
	<200801072354.04757.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801072354.04757.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [non-finalised patch] reiserfs handling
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
X-List-Received-Date: Tue, 08 Jan 2008 10:03:33 -0000

On Mon, Jan 07, 2008 at 11:54:04PM +0100, Yoshinori K. Okuji wrote:
> On Monday 07 January 2008 10:19, Robert Millan wrote:
> > Great!  I see that you fixed the endianess issues.
> >
> > I'll push this to Debian sid ASAP.
> 
> I hope I have fixed all the endianness issues, but I am not sure yet. Perhaps 
> I need to clean up the code further.

I tested it again on a basic Debian etch install with reiserfs and it worked
fine.  I suppose we'll receive reports when it's more stress-tested.

> BTW, I noticed that make distcheck didn't work. I added missing files into 
> DISTLIST, but it still fails, because update-grub and some related files are 
> not deleted after make uninstall. Maybe you know how to fix this?

Fixed.  I also found a race with make distcheck -j2, fixed that as well.

Does this mean 1.96 will be out soon?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


