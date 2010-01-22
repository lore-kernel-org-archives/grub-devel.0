Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NYOUF-0007qX-5H
	for mharc-grub-devel@gnu.org; Fri, 22 Jan 2010 13:44:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NYOUE-0007q7-2M
	for grub-devel@gnu.org; Fri, 22 Jan 2010 13:44:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NYOU8-0007iM-UA
	for grub-devel@gnu.org; Fri, 22 Jan 2010 13:44:01 -0500
Received: from [199.232.76.173] (port=41150 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NYOU8-0007i9-Qz
	for grub-devel@gnu.org; Fri, 22 Jan 2010 13:43:56 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:36104)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NYOU8-0003i9-9U
	for grub-devel@gnu.org; Fri, 22 Jan 2010 13:43:56 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o0MIhsiX017924
	for <grub-devel@gnu.org>; Fri, 22 Jan 2010 10:43:54 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KWN00H00VL7ZZ00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Fri,
	22 Jan 2010 10:43:54 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KWN008LVW10V550@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Fri, 22 Jan 2010 10:43:54 -0800 (PST)
Date: Fri, 22 Jan 2010 10:43:09 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20100122165300.GA14428@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1001221038420.1606@oretfbsg.Jrfg.Fha.PBZ>
References: <20090802222505.GI15139@thorin>
	<d7ead6de0908021544n7f11494aud56ff65b07d2d43e@mail.gmail.com>
	<20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
	<alpine.GSO.2.00.0908251335390.399388@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0908251412we8e0d3fy7c7b79be2e8df90a@mail.gmail.com>
	<20100122165300.GA14428@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] nested partitions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Jan 2010 18:44:02 -0000

Hi,

Quoting Robert Millan, who wrote the following on Fri, 22 Jan 2010:

>
> I haven't checked the specific details, but I think this approach is fine IF
> we only recurse for partition types where this makes sense.  This includes:
>
>  - BSD partition types inside MSDOS labels
>  - Solaris partition type inside MSDOS labels
>
> This can be done by extending "has_partitions" to be set to "yes" in those
> specific partition types.  The implementation should be the least intrusive
> possible, taking into account that this kind of situations are an oddity
> rather than the norm.
>
> As for the other situations, the more I think about this, the more convinced
> I am that this whole "partition nesting" concept is a broken mess.  I think I
> already explained why in this list, but I can rehash the reasons if anyone's
> interested.  I don't want to compromise on such part of GRUB core for the sake
> of supporting this kind of layouts.

   The UEFI specification specifies support for nested MSDOS labels (MSDOS 
labels that include partitions in which another MSDOS partition table can 
be nested).  This is not talking just about extended partitions, but 
about the ability to arbitrarily nest MSDOS partition tables.  I can't point 
you to a specific implementation that uses that functionality, but the fact 
that it's specified should be enough to allow us to be flexible here.  Why 
limit the nesting if architecturally it's not a problem to support (as 
Vladimir's existing implementation already supports arbitrary nesting).


> The only reason I'm open to implementing these two cases [1] is that they seem
> to be inmensely popular among *BSD systems and Solaris derivatives.

   Not only popular, but essential in the Solaris case, at least.

>
> As for *BSD and Solaris who read this, my advice is to step away, ditch the
> whole MSDOS label burden and just settle on a clean label without the limits
> DOS ones have.  If you strive for compatibility, GPT is a good choice IMO (and
> the rest of the free world seems to be moving in this direction thanks to 2 TiB
> limit).

   We're headed toward GPT, but we MUST continue to support the existing VTOC 
(that's what Solaris labels are called) scheme.

  --S


