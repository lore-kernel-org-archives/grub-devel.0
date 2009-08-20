Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeAVe-0004vM-6S
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 12:29:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeAVc-0004sC-Qj
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:29:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeAVY-0004fL-16
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:29:04 -0400
Received: from [199.232.76.173] (port=47670 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeAVX-0004ee-QS
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:28:59 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38377 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MeAVX-00038s-Ed
	for grub-devel@gnu.org; Thu, 20 Aug 2009 12:28:59 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeAVV-0002o4-6B
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:28:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeAVU-0000eb-Jr
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:28:56 +0200
Date: Thu, 20 Aug 2009 18:28:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090820162856.GE10903@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Thu, 20 Aug 2009 16:29:05 -0000

On Wed, Aug 19, 2009 at 05:38:58PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Wed, Aug 19, 2009 at 5:34 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Wed, Aug 19, 2009 at 01:54:46PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> This is a dirty import of multiboot specification from grub1. It
> >> doesn't compile it unless explicitly requested since we don't have
> >> appropriate autoconf tests yet. The main goal is to leave no current
> >> documentation in grub1 trunk. Everything in this patch is copy-pasted
> >> from grub1
> >
> > Actually, my plan was to move this to a separate module.  I even sent a patch,
> > long ago.
> It would be ok with me to do so.

Yes.  Would you like to review my patch?

See the discussion here:

  http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00051.html

and the patch:

  http://lists.gnu.org/archive/html/grub-devel/2008-02/msg00220.html

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


