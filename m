Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnY2h-0008OK-UD
	for mharc-grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnY2f-0008OF-V9
	for grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnY2a-0008O2-KK
	for grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:40 -0400
Received: from [199.232.76.173] (port=41325 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnY2a-0008Nz-EO
	for grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:60415)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LnY2a-0000VH-0u
	for grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:36 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1LnY2Z-0002IO-CA
	for grub-devel@gnu.org; Sat, 28 Mar 2009 08:53:35 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LnXsZ-0005gA-4I
	for grub-devel@gnu.org; Sat, 28 Mar 2009 13:43:17 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LnY2I-0002KT-2u
	for grub-devel@gnu.org; Sat, 28 Mar 2009 13:53:18 +0100
Date: Sat, 28 Mar 2009 13:53:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090328125317.GA8493@thorin>
References: <20090306195735.GA9992@thorin> <20090308130106.GC28707@thorin>
	<49B3C9A2.3050101@nic.fi> <20090313194447.GA17416@thorin>
	<20090318102539.GE20072@thorin> <49C0F277.2050004@gmail.com>
	<20090321175056.GC18284@thorin> <20090322160032.GA21948@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090322160032.GA21948@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] build 32-bit Linux loader as `linux', rename legacy
	loader to `linux16'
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
X-List-Received-Date: Sat, 28 Mar 2009 12:53:42 -0000

On Sun, Mar 22, 2009 at 05:00:32PM +0100, Robert Millan wrote:
> On Sat, Mar 21, 2009 at 06:50:56PM +0100, Robert Millan wrote:
> > On Wed, Mar 18, 2009 at 02:09:11PM +0100, phcoder wrote:
> > > IMO linux16 for pc/linux.c would better reflect the difference with  
> > > normal 'linux' command.
> > 
> > I'm fine with that.  Does anyone object to the proposed rename?
> > 
> > Note this implies the new Linux loader becomes the default in grub-mkconfig
> > setup (it is already but only with coreboot).
> 
> Here's a patch to rename `linux' to `linux16' and build the 32-bit loader as
> simply `linux'.

Committed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


