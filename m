Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ghvh0-0005Su-B4
	for mharc-grub-devel@gnu.org; Wed, 08 Nov 2006 17:14:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ghvgy-0005Rr-FU
	for grub-devel@gnu.org; Wed, 08 Nov 2006 17:14:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ghvgu-0005Q9-56
	for grub-devel@gnu.org; Wed, 08 Nov 2006 17:14:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1Ghvgo-0005NO-Qn; Wed, 08 Nov 2006 17:14:34 -0500
Received: from [212.247.154.204] (helo=swip.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1Ghvgl-00035N-0o; Wed, 08 Nov 2006 17:14:31 -0500
X-T2-Posting-ID: dCnToGxhL58ot4EWY8b+QGwMembwLoz1X2yB7MdtIiA=
X-Cloudmark-Score: 0.000000 []
Received: from [80.170.84.85] (HELO bouh.famille.thibault.fr)
	by mailfe07.swip.net (CommuniGate Pro SMTP 5.0.12)
	with ESMTPS id 322617563; Wed, 08 Nov 2006 23:14:27 +0100
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.63)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1Ghvga-00058n-Dv; Wed, 08 Nov 2006 23:14:20 +0100
Date: Wed, 8 Nov 2006 23:14:19 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Thomas Schwinge <tschwinge@gnu.org>
Message-ID: <20061108221419.GA19550@bouh.residence.ens-lyon.fr>
Mail-Followup-To: Thomas Schwinge <tschwinge@gnu.org>, bug-hurd@gnu.org,
	grub-devel@gnu.org
References: <20061108214054.GU32338@fencepost>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20061108214054.GU32338@fencepost>
User-Agent: Mutt/1.5.12-2006-07-14
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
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
X-List-Received-Date: Wed, 08 Nov 2006 22:14:44 -0000

Hi,

Thomas Schwinge, le Wed 08 Nov 2006 22:40:54 +0100, a écrit :
>         then cat gnumach-undef-bad; exit 2; else true; fi
> stack_chk_fail
> 
> Is it feasible to have the `-fstack-protector' functionality in GNU Mach
> and GRUB2 (and how to do that, then) or shall we unconditionally pass
> `-fno-stack-protector' if available?

I'd say it shouldn't be very hard to provide a stack_chk_fail function,
even if all it does is just panic().

Samuel


