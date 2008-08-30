Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZObd-0007JF-T9
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 07:27:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZObc-0007JA-SZ
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:27:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZObb-0007Iy-Hf
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:26:59 -0400
Received: from [199.232.76.173] (port=47747 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZObb-0007Iv-By
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:26:59 -0400
Received: from aybabtu.com ([69.60.117.155]:57145)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZOba-0000vC-Vt
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:26:59 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZORl-0006kk-5t
	for grub-devel@gnu.org; Sat, 30 Aug 2008 13:16:49 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZOaD-00013S-Cn
	for grub-devel@gnu.org; Sat, 30 Aug 2008 13:25:33 +0200
Date: Sat, 30 Aug 2008 13:25:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830112533.GB16775@thorin>
References: <20080823101642.GA21564@pina.cat> <48AFE7D1.3020107@nic.fi>
	<20080824123304.GA4984@pina.cat> <48B18760.8050609@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48B18760.8050609@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB_CONSOLE_KEY_NPAGE/PPAGE codes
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
X-List-Received-Date: Sat, 30 Aug 2008 11:27:01 -0000

On Sun, Aug 24, 2008 at 07:08:00PM +0300, Vesa Jääskeläinen wrote:
> Carles Pina i Estany wrote:
> > In the ChangeLog from Grub (not Grub2) I can read:
> > --------
> > 1999-03-13  Gordon Matzigkeit  <gord@trick.fig.org>
> > 
> > [...]
> > 
> >         * shared_src/shared.h (KEY_DELETE): Rename to KEY_DC, for
> >         compatibility with curses.
> >         (KEY_INSERT): Rename to KEY_IC.
> >         (KEY_PGDN): Rename to KEY_NPAGE.
> >         (KEY_PGUP): Rename to KEY_PPAGE.
> > --------
> > 
> > These names are still valid in libncurses5.
> 
> wtf?!
> 
> What idiocy is this ??

Calm down!  Or you'll scare him :-)

> Making it really hard for normal people to
> understand what those means. I would go for understandability and not to
> be "compatible" with curses internally... curses terminal driver can use
> what ever it wants.

Agreed.  If we want to be compatible with curses code, we could just add a
layer.  Or even define macro aliases (e.g. #define KEY_IC KEY_INSERT).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


