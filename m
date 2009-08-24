Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfYcZ-0007I3-97
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 08:25:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfYcW-0007FL-Nr
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:25:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfYcS-00079S-6W
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:25:56 -0400
Received: from [199.232.76.173] (port=36342 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfYcR-00079G-OM
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:25:51 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52225 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfYcR-0004XO-4z
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:25:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfYcO-0003GL-7Y
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:25:48 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfYcN-000544-Lo
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:25:47 +0200
Date: Mon, 24 Aug 2009 14:25:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824122547.GC18956@thorin>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
	<20090823225957.GF25769@thorin>
	<d7ead6de0908231643i76c449e5jd0e37cd174522861@mail.gmail.com>
	<d7ead6de0908231707i5189b048ycb28762e49f820e7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908231707i5189b048ycb28762e49f820e7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Mon, 24 Aug 2009 12:25:57 -0000

On Mon, Aug 24, 2009 at 02:07:45AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Aug 24, 2009 at 1:43 AM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
> > On Mon, Aug 24, 2009 at 12:59 AM, Robert Millan<rmh@aybabtu.com> wrote:
> >> On Sun, Aug 23, 2009 at 11:05:47PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >>> It broke grub-install. I already fixed it.
> >>
> >> Sorry, and thanks! :-)
> >>
> > Actually my first fix wasn't ok for efi and LVM users. New fix opens
> > new door: currently grub-probe transforms partition name into module
> > name. Why not actually make them coincide? E.g. rename
> > 'msdos_partition_map' to 'part_msdos' ?
> > This would simplify the code
> Patch for it

Yeah, and make it a bit smaller.  Seems fine.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


