Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxfBh-0008Qb-N3
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2008 05:00:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxfBe-0008PG-B7
	for grub-devel@gnu.org; Wed, 05 Nov 2008 05:00:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxfBc-0008OM-JN
	for grub-devel@gnu.org; Wed, 05 Nov 2008 05:00:29 -0500
Received: from [199.232.76.173] (port=42765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxfBc-0008OD-9K
	for grub-devel@gnu.org; Wed, 05 Nov 2008 05:00:28 -0500
Received: from aybabtu.com ([69.60.117.155]:53379)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxfBa-0000gW-Rk
	for grub-devel@gnu.org; Wed, 05 Nov 2008 05:00:27 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KxfAU-0002Og-BR
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:59:19 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KxfA2-0003PN-Rz
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:58:50 +0100
Date: Wed, 5 Nov 2008 10:58:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081105095850.GB12677@thorin>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Wed, 05 Nov 2008 10:00:30 -0000

On Tue, Nov 04, 2008 at 10:24:38AM -0800, Dugger, Donald D wrote:
> You can create an internal table that maps PCI ID to base baud[1]

I'd prefer that a lot.  Users don't necessarily have an idea on what
magic value they need.

> but now you are tied to the PCI subsystem and you get into issues of no output until after PCI enumeration is done

At least with our current design, you can't get to serial output untill
GRUB has been completely brought up, so there's no early point in which
we'd be missing it.

> what happens if you have 2 different PCI cards installed,

Then serial.mod can handle multiple terminals (it already does, just not for
PCI cards) via `serial' command, and use the PCI calls to gather info about
them whenever they're to be used.

> what happens if you find a serial card that isn't on the list,

Does this issue happen with all serial cards, or just some?  If it happens
with all, I guess it could just issue an error and let the user know that
we need feedback on how to add this one?

> what about Express cards, etc.

What do you mean?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


