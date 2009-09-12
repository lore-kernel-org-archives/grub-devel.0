Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmGO3-00042V-Ud
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 20:22:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmGO2-00042O-AI
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:22:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmGNy-00042B-PA
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:22:42 -0400
Received: from [199.232.76.173] (port=40522 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmGNy-000428-Ln
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:22:38 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:34956)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MmGNy-0003Qc-3f
	for grub-devel@gnu.org; Fri, 11 Sep 2009 20:22:38 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8C0MZlq000218
	for <grub-devel@gnu.org>; Fri, 11 Sep 2009 17:22:35 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPU004000S4BV00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	11 Sep 2009 17:22:35 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPU005UO11N0600@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 11 Sep 2009 17:22:35 -0700 (PDT)
Date: Fri, 11 Sep 2009 17:20:01 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <a5d587fb0909111705we57a568u65a06e23f0e6e116@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909111710450.13483@oretfbsg.Jrfg.Fha.PBZ>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
	<1252587711.2908.38.camel@fz.local>
	<alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090911131709.GC7959@thorin>
	<alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909111705we57a568u65a06e23f0e6e116@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: PXEgrub development on grub2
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
X-List-Received-Date: Sat, 12 Sep 2009 00:22:42 -0000

>
> Real hardware drivers should provide much better functionality than
> PXE (other firmwares may do better, though).

   No argument there.  For Solaris, the PXE firmware has proven reliable enough 
for us not to investigate other alternatives.  Sure, there are ranges of 
PXE packet throughput between NICs of the same speed, but a few more 
seconds of load time are no big deal.  For what we need, PXE is sufficient.

  --S


