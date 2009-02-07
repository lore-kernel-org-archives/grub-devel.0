Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVuhj-00081t-Em
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 16:27:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVuhi-00081H-Je
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:27:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVuhh-000815-Cp
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:27:10 -0500
Received: from [199.232.76.173] (port=51688 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVuhh-000812-8m
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:27:09 -0500
Received: from aybabtu.com ([69.60.117.155]:43454)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVuhg-0000sR-U2
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:27:09 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVucS-00069g-Cu
	for grub-devel@gnu.org; Sat, 07 Feb 2009 22:21:45 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVuhA-0001ig-Ej
	for grub-devel@gnu.org; Sat, 07 Feb 2009 22:26:36 +0100
Date: Sat, 7 Feb 2009 22:26:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207212636.GB6343@thorin>
References: <20090121211706.GA4175@pina.cat> <497795B8.7040705@nic.fi>
	<20090121214847.GA4916@pina.cat> <49779CDC.5030801@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49779CDC.5030801@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: unicode font slowness (Re: gettext patch (beta))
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
X-List-Received-Date: Sat, 07 Feb 2009 21:27:11 -0000

On Thu, Jan 22, 2009 at 12:08:28AM +0200, Vesa Jääskeläinen wrote:
> 
> Are you using gfxterm ? If yes, then your font is missing í. Try to load
> unifont.bf2 or unicode.bf2. I think debian defaults to ascii.bf2 which
> may not include that glyph.

Actually, it's us who default to ascii:

2008-07-23  Robert Millan  <rmh@aybabtu.com>

	[...]

        * util/update-grub_lib.in (font_path): Prefer ascii.pff over complete
        fonts, because the latter are too slow.

before this change, using the complete fonts was incredibly slow in things
like QEMU or VirtualBox.

Perhaps there's some way in which this can be optimized, so we can go back to
using the complete set by default?

Or maybe we should provide a font file for each language (without duplicates,
of course).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


