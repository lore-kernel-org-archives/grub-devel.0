Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyLNb-00082O-7x
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2009 04:08:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyLNZ-0007zo-Hv
	for grub-devel@gnu.org; Thu, 15 Oct 2009 04:08:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyLNU-0007qc-Nn
	for grub-devel@gnu.org; Thu, 15 Oct 2009 04:08:09 -0400
Received: from [199.232.76.173] (port=56127 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyLNU-0007q0-Ea
	for grub-devel@gnu.org; Thu, 15 Oct 2009 04:08:04 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:44765)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MyLNT-00075G-V9
	for grub-devel@gnu.org; Thu, 15 Oct 2009 04:08:04 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9F882op002181
	for <grub-devel@gnu.org>; Thu, 15 Oct 2009 01:08:02 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRJ00900QL8NZ00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	15 Oct 2009 01:08:02 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRJ003A5QLECNB0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 15 Oct 2009 01:08:02 -0700 (PDT)
Date: Thu, 15 Oct 2009 01:04:52 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4AD6D6B7.5010500@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910150104220.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1txcyegdqmfw5@woodstock>
	<alpine.GSO.2.00.0910142351390.10234@oretfbsg.Jrfg.Fha.PBZ>
	<1255592280.3243.3.camel@fz.local>
	<alpine.GSO.2.00.0910150050380.10234@oretfbsg.Jrfg.Fha.PBZ>
	<4AD6D6B7.5010500@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Patch for export IP addresses from PXE into grub2 enviroment
 variables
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
X-List-Received-Date: Thu, 15 Oct 2009 08:08:09 -0000


>>>
>>> Having the Client IP avaible inside grub.cfg might be useful for some.
>>> Then you could have one grub.cfg for all your machines and if one or a
>>> small number of it needs some special stuff, you could just check for
>>> the IP inside the grub.cfg. Then you don't need to use a seperate one
>>> for them.
>>
>>  Please, no.  That's terribly non-scalable for a large number of
>> clients (enterprise deployments).  We definitely need a solution that
>> includes the configuration file to use as a DHCP option.
>>
> One doesn't prevent another. And then it will be up to administrator to
> choose the way they want their system to work

   As long as we have the choice, that's fine with me.

  --S


