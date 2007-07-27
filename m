Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IEKmY-0005A3-Rv
	for mharc-grub-devel@gnu.org; Fri, 27 Jul 2007 04:02:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IEKmX-00059w-Q2
	for grub-devel@gnu.org; Fri, 27 Jul 2007 04:02:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IEKmW-00059f-3R
	for grub-devel@gnu.org; Fri, 27 Jul 2007 04:02:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IEKmV-00059c-UK
	for grub-devel@gnu.org; Fri, 27 Jul 2007 04:02:40 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IEKmV-0008At-Dv
	for grub-devel@gnu.org; Fri, 27 Jul 2007 04:02:39 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IEKmC-0006UX-Sf; Fri, 27 Jul 2007 10:02:21 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IEKom-0004o7-Ui; Fri, 27 Jul 2007 10:05:00 +0200
Date: Fri, 27 Jul 2007 10:05:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070727080500.GA17986@aragorn>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710140823.GA8909@aragorn> <1184099550.9495.76.camel@basalt>
	<20070713220829.GA20231@aragorn> <20070724195946.GA3336@aragorn>
	<fb412d760707251051u3b07dc32l1a5642fbee9bd8b4@mail.gmail.com>
	<20070725200805.GA17393@aragorn>
	<fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: Sven Luther <sven@powerlinux.fr>
Subject: Re: memory management issue (Re: another regression on Efika)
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
X-List-Received-Date: Fri, 27 Jul 2007 08:02:42 -0000

On Wed, Jul 25, 2007 at 06:25:24PM -0500, Hollis Blanchard wrote:
> On 7/25/07, Robert Millan <rmh@aybabtu.com> wrote:
> >On Wed, Jul 25, 2007 at 12:51:27PM -0500, Hollis Blanchard wrote:
> >>
> >> I was indeed trying to make it absolute. GRUB is linked at 0x10000, or
> >> 64KB. Add in all the modules and you still are only using a couple
> >> hundred KB.
> >
> >But if GRUB is linked at 0x10000, how come the firmware loads it since
> >that's below the 0x19111e4 limit?  (or am I missing some physical vs 
> >logical
> >issue here?)
> 
> No, you are correct; obviously firmware is doing something wrong. The
> question is can we accommodate it, and if so, how?
>
> [...]
>
> 25MB; we know this because we managed to load grub there. This
> undoubtedly an Efika firmware bug, but as I described earlier I think
> we can devise another workaround for it without hurting the common
> case.

I contacted Sven Luther (CCed) about it.  This is what he said:

  17:19 <svenl> nyu: this is another not really bug but ugly feature of the efika firmware, not present in the pegasos branch.
  17:19 <svenl> the problem is that the graphic memory is mapped at the start, and the firmware is located from 16MB to 24MB or so, maybe a bit more with the
                stack.
  17:20 <svenl> normally; the area between 0 and 16MB, except for the interrupt vectors, should be available.

So we could do as you suggested before, and only claim memory below heaplimit
when possible, or we could register the area between end of grub image and
16MB as claimed.  That is, assuming 0x1000000 (or whatever the exact address
is) is exactly the last unused address in that region.

Though, the idea of registering an area as claimed without telling the firmware
about it sounds like a no-no to me.  What do you think?  Is it really worth it?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


