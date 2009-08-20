Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeAGX-0000Kj-5r
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 12:13:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeAGV-0000Hj-Uq
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:13:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeAGR-00006h-9l
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:13:27 -0400
Received: from [199.232.76.173] (port=55490 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeAGR-00006D-5f
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:13:23 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60199 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MeAGQ-0000lg-BF
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:13:22 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeAGN-0002ms-3M
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:13:20 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeAGJ-00086l-2I
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:13:15 +0200
Date: Thu, 20 Aug 2009 18:13:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090820161315.GB10903@thorin>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>
	<200908191425.29202.michael@gorven.za.net>
	<20090819144232.GD4210@thorin>
	<20090819201645.GH3561@mammon.mene.za.net>
	<d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 16:13:28 -0000

On Wed, Aug 19, 2009 at 10:27:59PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> Right, but we're defending the rights of the legitimate owner of that
> >> device,
> >> which doesn't have to be the same as the end user (e.g. kiosk).
> >
> > I don't see how you're defending the owner's rights. If the owner wants to
> > lock down the device then they should be able to.
> kiosks are physically protected

I can lock devices just fine without ressorting to appointing someone else as
manager of my crypto chain.

TPM itself does *nothing* to lock down devices.  If using a TPM for this
purpose is more convenient, that's only because of artificial reasons.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


