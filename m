Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bvu72-0001FL-6S
	for mharc-grub-devel@gnu.org; Sat, 14 Aug 2004 04:42:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bvu6y-0001FC-Vw
	for grub-devel@gnu.org; Sat, 14 Aug 2004 04:42:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bvu6w-0001Es-KW
	for grub-devel@gnu.org; Sat, 14 Aug 2004 04:42:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bvu6v-0001Eo-PB
	for grub-devel@gnu.org; Sat, 14 Aug 2004 04:41:58 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bvu2l-0001VV-DN
	for grub-devel@gnu.org; Sat, 14 Aug 2004 04:37:39 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 469426497; Sat, 14 Aug 2004 10:37:37 +0200 (CEST)
Date: Sat, 14 Aug 2004 10:37:37 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040814083737.GA7533@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040808173040.GA11531@artax.karlin.mff.cuni.cz>
	<87smaxldbe.fsf@marco.marco-g.com>
	<20040808181720.GA14939@artax.karlin.mff.cuni.cz>
	<200408082117.56911.okuji@enbug.org>
	<20040812222119.GA25312@artax.karlin.mff.cuni.cz>
	<87r7qbmibh.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r7qbmibh.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: bugfix, hostfs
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
X-List-Received-Date: Sat, 14 Aug 2004 08:42:01 -0000

> >> This requires some changes in the cache manager, but not difficult. What 
> >> do you think?
> >
> > Hmm, leaving this change for anybody who understand disks in grub.
> > Instead of it I use disk->name :-) .
> 
> Better use an int.  It is easier/cheaper to check and IMHO cleaner.
> 

Hmm, I check it via macro GRUB_FAKEDISK_IS_HOST(disk), and I want to
know it is 'host' fakedisk, because then it is not problem to add other
fakedisks. The best way is probably Okuji's proposal, but I want it as
single patch. (I'll probably do it next week.)

As worse problem I see utf8 from grub side and 8-bit encoding from libc side
(pathnames). This can be solved with some translation, but I'm not
decided how to tell grub the encoding.
One way is to have device.map entry style:
host	iso8859-2
This will also specify that 'host' device will be accessible only if
defined in device.map.

> > +      case ENOMEM: r = GRUB_ERR_OUT_OF_MEMORY; break;
> > +      case ENOTDIR:
> > +      case ENOENT: r = GRUB_ERR_FILE_NOT_FOUND; break;
> > +      case ELOOP: r = GRUB_ERR_SYMLINK_LOOP; break;
> > +      case EIO: r = GRUB_ERR_FILE_READ_ERROR; break;
> > +      default: r = GRUB_ERR_BAD_ARGUMENT; break;
> 
> I think I missed this last time.  Better use multiple lines for a case
> statement.
>

Thanks. That is relict from '"nice" coding standard' which we used for our
school project. ("nice" coding standard says: do it the "nicer" way.). I
will fix all GCS errors that you found.

Btw.: does anybody here use vim? Is there GCS-syntax file for vim?
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.61865285367



