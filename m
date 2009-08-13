Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbhCm-00081R-LX
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:47:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbhCk-0007zE-J9
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:47:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbhCg-0007wd-K5
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:47:22 -0400
Received: from [199.232.76.173] (port=38437 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbhCg-0007wG-Br
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:47:18 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:49551)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MbhCf-0008QJ-Qq
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:47:18 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7DKlF9m016466
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 13:47:15 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KOC00A001DPUR00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	13 Aug 2009 13:47:15 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KOC00ELW1Q9W510@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 13 Aug 2009 13:46:57 -0700 (PDT)
Date: Thu, 13 Aug 2009 13:45:17 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090813203143.GF22130@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908131342120.135434@oretfbsg.Jrfg.Fha.PBZ>
References: <20090810161040.GA16306@thorin>
	<20090812083512.GT11691@riva.ucam.org> <20090813203143.GF22130@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: grub configuration file format change?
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
X-List-Received-Date: Thu, 13 Aug 2009 20:47:22 -0000

Hi,

   I know this isn't on the 1.97 roadmap, but I was wondering about the status 
of changing the grub.cfg format.  I'm currently trying to plan GRUB2 work for 
Solaris and I'd like to minimize as much code change as I can.

  Thanks,
  --S


