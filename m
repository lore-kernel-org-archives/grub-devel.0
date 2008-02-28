Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUkn8-0004dI-Bj
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 10:35:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUkn5-0004bP-OI
	for grub-devel@gnu.org; Thu, 28 Feb 2008 10:35:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUkn3-0004ap-K4
	for grub-devel@gnu.org; Thu, 28 Feb 2008 10:35:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUkn3-0004am-Fv
	for grub-devel@gnu.org; Thu, 28 Feb 2008 10:35:21 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JUkn3-0006Zc-4X
	for grub-devel@gnu.org; Thu, 28 Feb 2008 10:35:21 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JUkmz-0008CO-OH; Thu, 28 Feb 2008 16:35:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JUkl7-0005uf-6W; Thu, 28 Feb 2008 16:33:21 +0100
Date: Thu, 28 Feb 2008 16:33:21 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Bean <bean123ch@gmail.com>
Message-ID: <20080228153321.GA22615@thorin>
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
	<20080225021046.e0sy9t06o0o8gwcc@webmail.spamcop.net>
	<20080228101821.GB350@thorin>
	<ca0f59980802280426y2eff94dbt2f688def789749@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980802280426y2eff94dbt2f688def789749@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Thu, 28 Feb 2008 15:35:24 -0000


[ readding CC to grub-devel ]

On Thu, Feb 28, 2008 at 08:26:12PM +0800, Bean wrote:
> On Thu, Feb 28, 2008 at 6:18 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Mon, Feb 25, 2008 at 02:10:46AM -0500, Pavel Roskin wrote:
> >  > Quoting Bean <bean123ch@gmail.com>:
> >  >
> >  > >This patch allow passing command line options to core.img or g2ldr:
> >  >
> >  > Isn't it an overkill?  When do you think it would be really needed in
> >  > practice?  I don't feel good about adding code just because we can.
> >
> >  I agree with Pavel.  Size is in init.c is very important.  The MBI structure
> >  already contains the info for GRUB to figure out $prefix and $root, and other
> >  variables can be set by user after GRUB has started.  So what is the purpose
> >  of an additional interface?
> 
> The problem of MBI boot device is that it's quite limited, it can only
> represent (hdx,y,z) and (fdx,y,z). But in fact, the root device can be
> of other form. For example, cd boot device (cd0). The current
> implementation use some sort of heuristic to decide whether it's cd
> drive, but it's not guaranteed to work. Moreover, if we use ata
> instead of biosdisk, then the boot device is (atax,y,z), which can't
> be represented properly. Also , it couldn't handle the situation where
> root device is not the same as boot device.

There are worse situations in fact (in that they're more common), like RAID
and LVM drives (which can be the boot device too).

But I don't think we need parser code for that.  The path part of the prefix
(/boot/grub, but sometimes /grub) is already hardcoded in by grub-mkimage, so
why not extend that to storing the whole path?  It's just a few bytes more
(typically 4), which is much less than code to parse cmdline params.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


