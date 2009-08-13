Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mbhd6-0003nv-86
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 17:14:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mbhd3-0003nQ-UK
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:14:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mbhcz-0003lN-9Y
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:14:33 -0400
Received: from [199.232.76.173] (port=42151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mbhcy-0003kq-7S
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:14:29 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:64445)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mbhcx-0004e7-Dy
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:14:27 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7DLELDo016601
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 14:14:25 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KOC006002ZA1C00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	13 Aug 2009 14:14:21 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KOC00E9O2ZWW5B0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 13 Aug 2009 14:14:21 -0700 (PDT)
Date: Thu, 13 Aug 2009 14:12:41 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090813210321.GR22130@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908131408120.135434@oretfbsg.Jrfg.Fha.PBZ>
References: <20090810161040.GA16306@thorin>
	<20090812083512.GT11691@riva.ucam.org> <20090813203143.GF22130@thorin>
	<alpine.GSO.2.00.0908131342120.135434@oretfbsg.Jrfg.Fha.PBZ>
	<20090813210321.GR22130@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: grub configuration file format change?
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
X-List-Received-Date: Thu, 13 Aug 2009 21:14:34 -0000

Hi,

Quoting Robert Millan, who wrote the following on Thu, 13 Aug 2009:

> On Thu, Aug 13, 2009 at 01:45:17PM -0700, Seth Goldberg wrote:
>> Hi,
>>
>>   I know this isn't on the 1.97 roadmap, but I was wondering about the
>> status of changing the grub.cfg format.  I'm currently trying to plan
>> GRUB2 work for Solaris and I'd like to minimize as much code change as I
>> can.
>
> We tend to change it very often.  I can't garantee there won't be any minor
> change before 1.97.

  Ok, I'll keep that in mind.  I do understand that GRUB is under rapid 
development.

>
> Is this an issue for you?  Colin said he was concerned about core.img and
> grub.cfg getting out of sync (see the other sub-thread).  Does this problem
> also affect you?

   I saw that thread :) -- I don't think it's as much of a problem, because 
we'll probably stabilize on a particular snapshot of GRUB2.  For incompatible 
updates to grub.cfg, I think we'll handle that when we update to a newer 
snapshot.  It may be a concern for users who try to update GRUB2 themselves 
with the bleeding edge from the svn repo, but I think the community can handle 
that on a case-by-case basis.

   --S


