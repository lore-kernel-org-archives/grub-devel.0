Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCGK6-00053w-DE
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCGK5-00053Q-At
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCGK3-00052g-Py
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:25:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCGK3-00052a-Gl
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:24:59 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCGK3-0002JS-5X
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:24:59 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCGJy-00028x-Be
	for grub-devel@gnu.org; Tue, 08 Jan 2008 16:24:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCGIC-0003U1-Lo
	for grub-devel@gnu.org; Tue, 08 Jan 2008 16:23:04 +0100
Date: Tue, 8 Jan 2008 16:23:04 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108152304.GB13078@thorin>
References: <1199785721.1236.38.camel@peder.flower>
	<20080108100304.GD4044@thorin>
	<1199804735.1236.81.camel@peder.flower>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199804735.1236.81.camel@peder.flower>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: lvm does not work when included in core.img [resend]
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
X-List-Received-Date: Tue, 08 Jan 2008 15:25:01 -0000

On Tue, Jan 08, 2008 at 04:05:35PM +0100, Jan Nieuwenhuizen wrote:
> Robert Millan writes:
> 
> > > It looks as if the lvm module is defunct when it is loaded
> > > from core.img: ls shows no lvm devices.
> 
> > It's a known bug, but nobody has time to fix it.
> 
> Ah, that's a pity.  Booting from lvm that's one of grub2's major
> features from my point of view... 
> 
> Any hints on how I could dive into this?

If you mean getting lvm loaded, see my other mail.  Otherwise, can you
describe your problem ?  When I said it's a known bug I was referring to
the grub-install part.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


