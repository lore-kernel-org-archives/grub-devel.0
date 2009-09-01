Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiXrn-0001ur-54
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 14:14:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiXrk-0001u6-Mf
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:14:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiXrg-0001tH-2o
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:14:00 -0400
Received: from [199.232.76.173] (port=42380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiXrf-0001tE-VO
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:13:55 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:41048)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MiXrf-00020O-HW
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:13:55 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n81IDaQo027115
	for <grub-devel@gnu.org>; Tue, 1 Sep 2009 11:13:48 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPB0040016ZTD00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Tue,
	01 Sep 2009 11:13:36 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPB00GWE1AOV4H0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Tue, 01 Sep 2009 11:13:36 -0700 (PDT)
Date: Tue, 01 Sep 2009 11:11:23 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0909011002q2c71c9fau57d7a76729b7b917@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909011109420.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
	<ca0f59980909010719w1996577fj455563f98a6a8e4b@mail.gmail.com>
	<d7ead6de0909011002q2c71c9fau57d7a76729b7b917@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 18:14:00 -0000

>>
>> Hi,
>>
>> Could you post a small test problem that illustrate the bug ?
> Yves Blusseau reported to me that modules compiled with gcc-4.0 based 
> Apple's CC failed whereas the ones compiled with gcc-4.2 worked well. As 
> MacOSX is the only OS I'm aware of which ships pre-4.2 gcc by default (the

   Unfortunately, Solaris currently ships with

% /usr/sfw/bin/gcc -v
gcc version 3.4.3 (csl-sol210-3_4-20050802)

   I'm not sure when we're updating to 4.x (hopefully soon, for many reasons, 
but I just don't know).

  --S


