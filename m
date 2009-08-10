Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTDD-0002qa-SI
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 07:38:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTDC-0002qP-P7
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:38:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTD8-0002q7-95
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:38:46 -0400
Received: from [199.232.76.173] (port=39456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTD8-0002q4-3y
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:38:42 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45743 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaTD7-0005jv-Ob
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:38:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTD5-000173-BO
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:38:39 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTD4-0002Z2-OY
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:38:38 +0200
Date: Mon, 10 Aug 2009 13:38:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810113838.GF9344@thorin>
References: <20090807224732.067f794d@shiva.selfip.org>
	<1249666509.3626.9.camel@fz.local>
	<20090808112557.08290999@shiva.selfip.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090808112557.08290999@shiva.selfip.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: How to call dban fron grub ?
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
X-List-Received-Date: Mon, 10 Aug 2009 11:38:47 -0000

On Sat, Aug 08, 2009 at 11:25:57AM +0530, J. Bakshi wrote:
> On Fri, 07 Aug 2009 19:35:09 +0200
> Felix Zielcke <fzielcke@z-51.de> wrote:
> [..........]
> > > 
> > > Does anyone of you have the luck to call dban from grub2 ?
> > > 
> > >   
> > 
> > Try with the old linux loader with linux16 and initrd16
> [..........]
> 
> WORKING !! it is working :-) you are a hero.

I wonder why doesn't our current linux loader fail gracefuly and tell user
to use linux16.  I thought we had code specifically to do this!

  if (! (lh.loadflags & GRUB_LINUX_FLAG_BIG_KERNEL))
    {
      grub_error (GRUB_ERR_BAD_OS, "zImage doesn't support 32-bit boot"
#ifdef GRUB_MACHINE_PCBIOS
                  " (try with `linux16')"
#endif
                  );
      goto fail;
    }

  /* FIXME: 2.03 is not always good enough (Linux 2.4 can be 2.03 and
     still not support 32-bit boot.  */
  if (lh.header != grub_cpu_to_le32 (GRUB_LINUX_MAGIC_SIGNATURE)
      || grub_le_to_cpu16 (lh.version) < 0x0203)
    {
      grub_error (GRUB_ERR_BAD_OS, "version too old for 32-bit boot"
#ifdef GRUB_MACHINE_PCBIOS
                  " (try with `linux16')"
#endif
                  );
      goto fail;
    }

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


