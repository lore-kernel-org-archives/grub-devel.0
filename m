Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MILNh-0004f8-Ph
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 07:38:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MILNf-0004f3-Sd
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:38:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MILNb-0004de-75
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:38:39 -0400
Received: from [199.232.76.173] (port=34258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MILNb-0004db-5L
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:38:35 -0400
Received: from aybabtu.com ([69.60.117.155]:39404)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MILNa-0003Hh-Og
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:38:34 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIKKh-00035A-U8
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:31:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MILNV-0007IL-Ey
	for grub-devel@gnu.org; Sun, 21 Jun 2009 13:38:29 +0200
Date: Sun, 21 Jun 2009 13:38:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621113829.GG27710@thorin>
References: <d7ead6de0906170627w731eeda4mfc938d493da231c@mail.gmail.com>
	<1245426366.2820.2.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245426366.2820.2.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] fix building bug with --enable-grub-emu-usb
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
X-List-Received-Date: Sun, 21 Jun 2009 11:38:40 -0000

On Fri, Jun 19, 2009 at 11:46:06AM -0400, Pavel Roskin wrote:
> 
> Generally, please think how to reduce complexity, not how to add to it.
> Complex systems are harder to maintain.

In general, I completely agree with this.

However grub-emu has very special requirements that could make it desireable
sometimes.  Its purpose is to emulate GRUB as faithfully as possible to
uncover bugs so in general we want to use interfaces as lower as possible
_but_ it's sometimes useful to be able to isolate those bugs, which makes
options to choose between higher or lower interfaces also desireable.

For example, should we use our USB drivers against libusb, or should we
ditch libusb and use our *HCI controllers against libpci?  Should we use
our gfxterm against SDL, or should we use our own hardware drivers to
access the hardware (sort of) directly like X does?

I think we need some balance here, and decide on a case by case basis.

Anyway, given that grub-emu is a debugging/development tool, I'm not sure
it's that useful to export those flags to autoconf.  We could just live
with #ifdefs in the code IMHO.  Distributors are going to ship whatever we
choose as default for grub-emu anyway.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


