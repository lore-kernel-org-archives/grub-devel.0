Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqHTf-0007wX-Ng
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 22:21:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqHTd-0007wP-Q3
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:21:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqHTY-0007w9-75
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:21:04 -0400
Received: from [199.232.76.173] (port=54633 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqHTY-0007w6-2e
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:21:00 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:56831)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MqHTX-0005Jb-M0
	for grub-devel@gnu.org; Tue, 22 Sep 2009 22:20:59 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8N2KvCL029773
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:20:57 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KQE00800JSIMH00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	22 Sep 2009 19:20:57 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KQE00IV4JUXW840@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 22 Sep 2009 19:20:57 -0700 (PDT)
Date: Tue, 22 Sep 2009 19:18:06 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <875790.2323.qm@web112116.mail.gq1.yahoo.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909221917280.1162@oretfbsg.Jrfg.Fha.PBZ>
References: <875790.2323.qm@web112116.mail.gq1.yahoo.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: grub-install for FreeBSD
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
X-List-Received-Date: Wed, 23 Sep 2009 02:21:05 -0000

Hi,


Quoting Andrey Shuvikov, who wrote the following on Tue, 22 Sep 2009:

> Hello,
>
> I tried to install Grub2 under FreeBSD but grub-install failed because 
> readlink doesn't understand -f and stat doesn't have -c. I edited 
> grub-mkconfig_lib.in to use different commands instead. I'm not sure it's 
> the right way to handle this difference but it worked. The patch is 
> attached.
>
> Regards,
> Andrey
>

  Solaris has similar problems as well.  The configure script needs to do a 
better job with finding alternatives and substituting those alternatives in 
the script library.

  --S


