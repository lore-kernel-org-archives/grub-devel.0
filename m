Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWuXL-0007v7-39
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 12:00:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWuXI-0007uc-No
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:00:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWuXD-0007tB-Fd
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:00:47 -0400
Received: from [199.232.76.173] (port=45738 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWuXC-0007t4-SC
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:00:43 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45587 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MWuXC-0005zg-Dc
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:00:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWuXA-0000Po-1Q
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:00:40 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWuX9-0003u4-Gr
	for grub-devel@gnu.org; Fri, 31 Jul 2009 18:00:39 +0200
Date: Fri, 31 Jul 2009 18:00:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090731160039.GE14675@thorin>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090728175052.GD32726@thorin>
	<d7ead6de0907281421v1d9188a9mc08a12aacabc7622@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907281421v1d9188a9mc08a12aacabc7622@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Fri, 31 Jul 2009 16:00:49 -0000

On Tue, Jul 28, 2009 at 11:21:56PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Tue, Jul 28, 2009 at 7:50 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Mon, Jul 27, 2009 at 12:06:17AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> Removed parts which are purely moving code around (of course it will
> >> be restored on commit).
> >
> > This is not a full review of the patch, just a quick overview.  But I have
> > a few comments:
> >
> >  - The "fb" naming is confusing.  "framebuffer" refers to a Linux API
> >    exported to userland on GNU/Linux, but it seems to be used for
> >    referring to the backend.  I think it's better if we call it just
> >    that ("backend").  Or maybe "driver" but that doesn't apply well to
> >    vbe.
> backend and driver aren't good names because it's neither a complete
> backend nor a driver. It's more like a functions library which can be
> used by drivers.

Well, that fits the definition of backend.

> Prefix video_fb was chosen deliberately to avoid
> names to become too long. I don't think that video_fb is of any more
> problem than video_vbe since FB is a widely used abbreviation when
> speaking about graphics.

Yes, but in this case we're speaking about the category where VBE belongs
to.  If people read "backend", that inmediately conveys an idea on what
it does.

If they read "fb", they just know it has something to do with video, but
they already knew that, so in practice it doesn't provide any information.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


