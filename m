Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWueE-0002gd-Sm
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 12:07:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWueC-0002eR-QR
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:07:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWue7-0002ZR-HQ
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:07:56 -0400
Received: from [199.232.76.173] (port=38257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWue7-0002ZF-5K
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:07:51 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53912 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MWue6-0007EI-NZ
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:07:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWue5-0000Rx-1Y
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:07:49 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWue4-0003up-GF
	for grub-devel@gnu.org; Fri, 31 Jul 2009 18:07:48 +0200
Date: Fri, 31 Jul 2009 18:07:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090731160748.GG14675@thorin>
References: <d7ead6de0907271603w4d9c231cwf72c1cae16f9b64a@mail.gmail.com>
	<20090728181513.GK32726@thorin>
	<d7ead6de0907281405p879f50bv697420c8275b8fbd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907281405p879f50bv697420c8275b8fbd@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix CPUID documentation and return values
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
X-List-Received-Date: Fri, 31 Jul 2009 16:07:57 -0000

On Tue, Jul 28, 2009 at 11:05:37PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Tue, Jul 28, 2009 at 8:15 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Tue, Jul 28, 2009 at 01:03:51AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> Hello. CPUID command currently doesn't return a real grub_err_t and
> >> errors aren't set which doesn't fit in grub2's design.
> >> Addirionally "help cpuid" doesn't give really useful info. So for
> >> future expandability and less confusion I propose the attached patch
> >> partially based on original patch by Robert Millan
> >
> > Hi,
> >
> > I don't remember about this patch.  I assume I wrote it in 2007 when
> > merging cpuid support for first time.
> Yes, it is.
> >  Any idea why it wasn't it committed
> > back then?
> >
> None. Yoshinori K Okuji approved it here:
> http://lists.gnu.org/archive/html/grub-devel/2007-05/msg00148.html

I vaguely recall having disabled it because there was some issue with
scripting.  Assuming it's working properly now, I have no objection with
it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


