Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GhwBt-0002Lr-Ax
	for mharc-grub-devel@gnu.org; Wed, 08 Nov 2006 17:46:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GhwBr-0002J9-S9
	for grub-devel@gnu.org; Wed, 08 Nov 2006 17:46:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GhwBq-0002Gf-FE
	for grub-devel@gnu.org; Wed, 08 Nov 2006 17:46:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1GhwBp-0002GE-Vf; Wed, 08 Nov 2006 17:46:38 -0500
Received: from [212.247.155.140] (helo=swip.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1GhwBo-0001cn-Ry; Wed, 08 Nov 2006 17:46:37 -0500
X-T2-Posting-ID: dCnToGxhL58ot4EWY8b+QGwMembwLoz1X2yB7MdtIiA=
X-Cloudmark-Score: 0.000000 []
Received: from [80.170.84.85] (HELO bouh.famille.thibault.fr)
	by mailfe13.swip.net (CommuniGate Pro SMTP 5.0.12)
	with ESMTPS id 152547958; Wed, 08 Nov 2006 23:46:34 +0100
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.63)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1GhwBj-0005I2-Rq; Wed, 08 Nov 2006 23:46:32 +0100
Date: Wed, 8 Nov 2006 23:46:30 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061108224630.GB19550@bouh.residence.ens-lyon.fr>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>,
	Thomas Schwinge <tschwinge@gnu.org>, bug-hurd@gnu.org
References: <20061108214054.GU32338@fencepost>
	<20061108221419.GA19550@bouh.residence.ens-lyon.fr>
	<20061108223644.GA22287@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20061108223644.GA22287@coresystems.de>
User-Agent: Mutt/1.5.12-2006-07-14
Cc: bug-hurd@gnu.org, Thomas Schwinge <tschwinge@gnu.org>
Subject: Re: Stack protection via GCC's `-fstack-protector'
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
X-List-Received-Date: Wed, 08 Nov 2006 22:46:40 -0000

Hi,

Stefan Reinauer, le Wed 08 Nov 2006 23:36:44 +0100, a écrit :
> * Samuel Thibault <samuel.thibault@ens-lyon.org> [061108 23:14]:
> > Thomas Schwinge, le Wed 08 Nov 2006 22:40:54 +0100, a écrit :
> > >         then cat gnumach-undef-bad; exit 2; else true; fi
> > > stack_chk_fail
> > > 
> > > Is it feasible to have the `-fstack-protector' functionality in GNU Mach
> > > and GRUB2 (and how to do that, then) or shall we unconditionally pass
> > > `-fno-stack-protector' if available?
> > 
> > I'd say it shouldn't be very hard to provide a stack_chk_fail function,
> > even if all it does is just panic().
>  
> wont this add unnecessary bloat to the binary?

Just like to any binary of a distribution that would enable
-fstack-protector by default. That's not our concern, that's the
distribution's.

Samuel


