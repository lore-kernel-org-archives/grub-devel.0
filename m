Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MizYP-0000wv-Gw
	for mharc-grub-devel@gnu.org; Wed, 02 Sep 2009 19:47:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MizYN-0000wq-Tp
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:47:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MizYI-0000we-Fx
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:47:50 -0400
Received: from [199.232.76.173] (port=49619 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MizYI-0000wb-A2
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:47:46 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:33549)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MizYH-0003Lm-Nz
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:47:46 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n82NliiP010574
	for <grub-devel@gnu.org>; Wed, 2 Sep 2009 16:47:44 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPD00000BATHB00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Wed,
	02 Sep 2009 16:47:44 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPD00KEZBFJWN80@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Wed, 02 Sep 2009 16:47:44 -0700 (PDT)
Date: Wed, 02 Sep 2009 16:45:28 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0909020207i45e725cch3a4a23b7e2f33575@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909021644080.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
	<alpine.GSO.2.00.0909012156230.499846@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0909020207i45e725cch3a4a23b7e2f33575@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Enable pager by default for the help command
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
X-List-Received-Date: Wed, 02 Sep 2009 23:47:52 -0000

Hi,

   I know I've been annoyed by this (as have many others I've talked to).  How 
about we enabling paging (set pager=1) automatically for the duration of the 
help command, since it will inevitable scroll off of the screen for 
console output devices with a limited number of lines?

  --S



