Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmDNh-0005y8-98
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 17:10:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmDNf-0005wN-Hh
	for grub-devel@gnu.org; Fri, 11 Sep 2009 17:10:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmDNa-0005sx-N7
	for grub-devel@gnu.org; Fri, 11 Sep 2009 17:10:07 -0400
Received: from [199.232.76.173] (port=59372 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmDNa-0005sm-ES
	for grub-devel@gnu.org; Fri, 11 Sep 2009 17:10:02 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:51325)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MmDNZ-0006uM-Sd
	for grub-devel@gnu.org; Fri, 11 Sep 2009 17:10:02 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8BL9lA1000829
	for <grub-devel@gnu.org>; Fri, 11 Sep 2009 14:10:00 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPT00C00RNFJV00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	11 Sep 2009 14:09:47 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPT0087XS4642C0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 11 Sep 2009 14:09:43 -0700 (PDT)
Date: Fri, 11 Sep 2009 14:07:10 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090911131709.GC7959@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
	<1252587711.2908.38.camel@fz.local>
	<alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090911131709.GC7959@thorin>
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
X-List-Received-Date: Fri, 11 Sep 2009 21:10:07 -0000

Hi,

Quoting Robert Millan, who wrote the following on Fri, 11 Sep 2009:

> On Thu, Sep 10, 2009 at 02:17:56PM -0700, Seth Goldberg wrote:
>>
>>>> It sounds good. Looks like gPXE should work on EFI.
>>>>
>>>> I will try to build an image.
>>>>
>>>
>>> Though that doestn't change that pxe.mod is currently only build for
>>> i386-pc and nothing else
>>
>>  Does anyone have any patches that enable PXE on EFI-firmware-based systems?
>
> What we need is firmware-independant support.  I can live with the PXE-on-BIOS
> hack if it's useful, but what we're supposed to have is a driver framework like
> the one in GRUB Legacy, not a stub for each firmware type.
>
> Reliing on firmware is problematic, because it's usually proprietary and buggy,
> we shouldn't do it if it can be avoided.


   I strongly disagree with you in this specific case.  Our experience in 
Solaris has demonstrated that PXE firmware is surprisingly robust (when the 
right combination of API calls (i.e. those tested by Windows) are used).  We 
have been successfully using PXE-based firmware for netbooting for many years 
now, and we would like to continue to do so.  Maintaining a driver collection 
for NICs is futile, IMHO.  Using the firmware that's there, and that's 
reliable should be the goal.  Not all firmware is our enemy :).

  --S


