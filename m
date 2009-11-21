Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBusi-0002Ay-TL
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 13:40:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBusi-0002At-1K
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:40:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBusd-0002A8-HK
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:40:23 -0500
Received: from [199.232.76.173] (port=37786 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBusd-0002A5-1F
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:40:19 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:35065 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBusc-0006SX-LH
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:40:18 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBusa-0001tr-Mn; Sat, 21 Nov 2009 19:40:16 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBusa-0001SU-2W; Sat, 21 Nov 2009 19:40:16 +0100
Date: Sat, 21 Nov 2009 19:40:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Colin D Bennett <colin@gibibit.com>
Message-ID: <20091121184015.GA5537@thorin>
References: <4B07158F.2020404@gmail.com> <20091121154357.GA988@thorin>
	<20091121101701.72853d48@svelte>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091121101701.72853d48@svelte>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: gfxmenu available in experimental
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 18:40:24 -0000

On Sat, Nov 21, 2009 at 10:17:01AM -0800, Colin D Bennett wrote:
> On Sat, 21 Nov 2009 16:43:57 +0100
> Robert Millan <rmh@aybabtu.com> wrote:
> 
> > On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir 'φ-coder/phcoder'
> > Serbinenko wrote:
> > > Example menu is available at
> > > http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
> > 
> > Colin, we would need to know more details about the theme support
> > files.
> > 
> > Are all the theme files in that tarball written by you?  Which images
> > did you make yourself?  I'm specially interested in the terminal-box
> > ones.
> 
> It would be easier perhaps if I list the elements that I did not create:
> 
> - The 'winter' background.
> - The Ubuntu theme logo image/text.

What about the icons?  I assume you didn't create the MS Windows logo ;-)

> Everything else I created using the GIMP and Inkscape, primarily.  The
> terminal-box images for the 'winter' theme were created in Inkscape (I
> think the theme source tarball includes the SVG source file, which is
> exported to PNG files in slices by a shell script).  In Inkscape I
> defined the slices so that the shell script can export them by name.

We would need this SVG source (it isn't in the tarball).  Do you still have
it?

> I certainly intend them to be included under my contributor agreement,

Great!  I tried to adapt them to make something simpler that would be added
to GRUB tree, but I'm totally incompetent to make beautiful artwork.  Our
current options are:

  - Make a simple, unifont-based "GRUB theme" that could be added to our
    official tree and serve as reference for others.  It should include the
    basic graphical elements like terminal-box and linear/circular counters.

  - Have Debian include a package of themes for GRUB, based on your work.
    For that we would require that the parts you made are separated in a
    new tarball, and a suitable license be included.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


