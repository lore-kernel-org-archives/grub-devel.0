Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GNwMz-0007dG-Bc
	for mharc-grub-devel@gnu.org; Thu, 14 Sep 2006 14:55:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GNwMx-0007bF-Qj
	for grub-devel@gnu.org; Thu, 14 Sep 2006 14:55:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GNwMw-0007ZK-3p
	for grub-devel@gnu.org; Thu, 14 Sep 2006 14:55:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GNwMv-0007ZA-W9
	for grub-devel@gnu.org; Thu, 14 Sep 2006 14:55:26 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GNwOv-0005Ql-TH
	for grub-devel@gnu.org; Thu, 14 Sep 2006 14:57:30 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GNwMl-0006TX-If
	for grub-devel@gnu.org; Thu, 14 Sep 2006 20:55:15 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GNwOD-0005Up-O9
	for grub-devel@gnu.org; Thu, 14 Sep 2006 20:56:45 +0200
Date: Thu, 14 Sep 2006 20:56:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060914185645.GB20987@khazad.dyndns.org>
References: <20060914182803.GA20575@khazad.dyndns.org>
	<878xkmthoq.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <878xkmthoq.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [PATCH] don't assume floppy device exists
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
X-List-Received-Date: Thu, 14 Sep 2006 18:55:28 -0000

On Thu, Sep 14, 2006 at 08:40:53PM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > grub-install used to fail with "/dev/fd0 not found" errors.  See attached patch.
> 
> Thanks for the patch.  Just keep sending them. ;-)

:)

> > 2006-09-14  Robert Millan  <rmh@aybabtu.com>
> >
> > 	* util/i386/pc/grub-mkdevicemap.c:  Make sure floppy device exists
> > 	before adding it to device.map.
> 
> I think it would be better to say "the floppy drive", no?

As you like (using "the floppy device" after clarification via IRC).

> > +      if (stat (name, &st) < 0)
> > +	break;
> 
> The indentation looks a bit weird in my mailclient.  Please make sure
> the b of break is below the space after if.

It is.  I copied the indentation from the printf below (tab + spaces).

> After that, feel free to commit it.

Done.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


