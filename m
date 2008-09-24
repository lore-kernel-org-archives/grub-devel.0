Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiRY7-0003Y3-To
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 06:24:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiRY4-0003WT-C5
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:24:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiRY1-0003V9-Sd
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:24:43 -0400
Received: from [199.232.76.173] (port=59269 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiRY1-0003V2-La
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:24:41 -0400
Received: from aybabtu.com ([69.60.117.155]:57605)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiRY1-0005TU-CV
	for grub-devel@gnu.org; Wed, 24 Sep 2008 06:24:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiRLc-00034H-VK
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:11:53 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiRWD-00029z-O0
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:22:49 +0200
Date: Wed, 24 Sep 2008 12:22:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924102249.GH6973@thorin>
References: <20080824130216.GA5808@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080824130216.GA5808@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Correcting GRUB_CONSOLE_KEY_NPAGE/PPAGE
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
X-List-Received-Date: Wed, 24 Sep 2008 10:24:44 -0000

On Sun, Aug 24, 2008 at 03:02:16PM +0200, Carles Pina i Estany wrote:
> 
> Hello,
> 
> I send a patch that corrects the GRUB_CONSOLE_KEY_NPAGE/PPAGE constants.
> 
> ChangeLog:
> --------
> 2008-08-24  Carles Pina i Estany  <carles@pina.cat>
> 
> 	* include/grub/powerpc/ieee1275/console.h (GRUB_TERM_NPAGE):
> 	Changed to 0x5100.
> 	(GRUB_TERM_PPAGE): Changed to 0x4900.
> 
> 	* include/grub/sparc64/ieee1275/console.h: Likewise.
> 
> 	* include/grub/i386/pc/console.h: Likewise.
> 
> 	* include/grub/efi/console.h: Likewise.
> --------
> 
> (this new values are the same used in Grub and also the same that one
> can find googling for PGUP and PGDN key codes).
> 
> If everything is correct, could someone please commit it?

Committed (with some adjustments).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


