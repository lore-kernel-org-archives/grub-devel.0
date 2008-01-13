Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE9HR-0003c3-EI
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE9HP-0003aA-Iq
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE9HM-0003Vh-S4
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE9HM-0003VX-OM
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:00 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JE9HM-0003bZ-GO
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:18:00 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JE9HJ-0006mL-6e; Sun, 13 Jan 2008 21:17:59 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JE9Fj-000673-6Z; Sun, 13 Jan 2008 21:16:19 +0100
Date: Sun, 13 Jan 2008 21:16:19 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080113201619.GA23454@thorin>
References: <20071222194111.GA8254@durotan.0x539.de>
	<20071226092116.GA26341@thorin> <20080113121903.GA25723@thorin>
	<200801132053.50100.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801132053.50100.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 457491@bugs.debian.org, Philipp Kern <pkern@debian.org>
Subject: Re: Fwd: grub2: FTBFS on powerpc (__floatundisf in ls is not
	defined)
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
X-List-Received-Date: Sun, 13 Jan 2008 20:18:03 -0000

On Sun, Jan 13, 2008 at 08:53:49PM +0100, Yoshinori K. Okuji wrote:
> On Sunday 13 January 2008 13:19, Robert Millan wrote:
> > This is becoming a nightmare.  I think it's better if we just exclude
> > symbols starting with __ from our checks.  They aren't really meant for us
> > to mess with.
> 
> My original suggestion was that we could extract (required) symbols from 
> libgcc, and export them from the kernel. I think this can be automated.

Yes, but what's the point?  Doesn't libgcc already provide those symbols?

The problem seems to be only with our checker scripts, not with linking itself.

Unless I missed something of course..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


