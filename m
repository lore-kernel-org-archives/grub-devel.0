Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiRaO-0004YH-NB
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 06:27:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiRaM-0004Y4-6C
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:27:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiRaL-0004Xs-Hy
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:27:05 -0400
Received: from [199.232.76.173] (port=59326 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiRaL-0004Xp-AA
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:27:05 -0400
Received: from aybabtu.com ([69.60.117.155]:54687)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiRaK-0006LC-PA
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:27:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiRNw-00034Z-Gv
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:14:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiRYO-0002B8-RQ
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:25:04 +0200
Date: Wed, 24 Sep 2008 12:25:04 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924102504.GJ6973@thorin>
References: <20080824130216.GA5808@pina.cat> <20080824183410.GA5773@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080824183410.GA5773@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Correcting GRUB_CONSOLE_KEY_NPAGE/PPAGE (summary)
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
X-List-Received-Date: Wed, 24 Sep 2008 10:27:06 -0000

On Sun, Aug 24, 2008 at 08:34:10PM +0200, Carles Pina i Estany wrote:
> 
> summarizing all discussions about this topic (there is three different
> issues):
> 
> a) This patch fix the incorrect values of GRUB_TERM_PPAGE/NPAGE. In my
> opinion, can be committed (so, feel free to commit if you think so).

Done.

> b) The name of PPAGE/NPAGE/IC/... are ncurses based and not very
> intuitive. Discussing if we should change these names in the same
> thread.

I'm not concerned about this.  But if Vesa wants to change them, I have no
objection either.

> c) If it's save merging all places where these macros appears (including
> a new file with the values). Discussing in the same thread.

The non-i386 instances of these macros have been removed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


