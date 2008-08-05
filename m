Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQT6b-0002Os-Ma
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 16:26:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQT6a-0002OO-DI
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:26:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQT6Y-0002Ns-EZ
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:26:03 -0400
Received: from [199.232.76.173] (port=53073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQT6Y-0002Nj-3w
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:26:02 -0400
Received: from aybabtu.com ([69.60.117.155]:45123)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KQT6X-0000iS-P1
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:26:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KQSzE-0002mj-82; Tue, 05 Aug 2008 22:18:28 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KQT5U-0000W2-Jc; Tue, 05 Aug 2008 22:24:56 +0200
Date: Tue, 5 Aug 2008 22:24:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080805202456.GA1921@thorin>
References: <20080623075438.5861e6d1@gibibit.com> <878wwi6bqy.fsf@xs4all.nl>
	<20080704112801.470827ea@gibibit.com> <87tzekiecu.fsf@xs4all.nl>
	<20080728100533.19118c0b@gibibit.com> <87hc9zekpr.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87hc9zekpr.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Re: [PATCH] High resolution time/TSC patch v3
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
X-List-Received-Date: Tue, 05 Aug 2008 20:26:04 -0000

On Tue, Aug 05, 2008 at 01:59:28PM +0200, Marco Gerards wrote:
> Hi Colin,
> 
> Colin D Bennett <colin@gibibit.com> writes:
> 
> > Another updated TSC patch.  Now it detects TSC support for x86 CPUs at
> > runtime and selects either the TSC or RTC time source.  This way 386
> > and 486 CPUs without RDTSC instruction support are supported.
> >
> > Robert Millan was interested in getting this patch merged for the
> > Coreboot port, so I decided to take another crack at it.
> >
> > Comments are welcome!
> 
> I have just committed your patch, with the ChangeLog changes I
> proposed.  Please have a look to see what I changed.

Ok I committed my followup patch too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


