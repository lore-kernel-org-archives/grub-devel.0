Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mlr4G-0006YS-L3
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 17:20:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mlr4F-0006WC-7X
	for grub-devel@gnu.org; Thu, 10 Sep 2009 17:20:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mlr4A-0006Rs-7h
	for grub-devel@gnu.org; Thu, 10 Sep 2009 17:20:34 -0400
Received: from [199.232.76.173] (port=43579 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mlr4A-0006RQ-27
	for grub-devel@gnu.org; Thu, 10 Sep 2009 17:20:30 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:39751)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mlr49-0000de-Nd
	for grub-devel@gnu.org; Thu, 10 Sep 2009 17:20:29 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8ALKRQA005277
	for <grub-devel@gnu.org>; Thu, 10 Sep 2009 14:20:27 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPR00A00XJAFI00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	10 Sep 2009 14:20:27 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPR00GXFXY3TZ10@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 10 Sep 2009 14:20:27 -0700 (PDT)
Date: Thu, 10 Sep 2009 14:17:56 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <1252587711.2908.38.camel@fz.local>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
	<1252587711.2908.38.camel@fz.local>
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
X-List-Received-Date: Thu, 10 Sep 2009 21:20:35 -0000


>> It sounds good. Looks like gPXE should work on EFI.
>>
>> I will try to build an image.
>>
>
> Though that doestn't change that pxe.mod is currently only build for
> i386-pc and nothing else

  Does anyone have any patches that enable PXE on EFI-firmware-based systems?

  --S


