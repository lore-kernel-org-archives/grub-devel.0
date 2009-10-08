Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mw2TL-00037i-3t
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2009 19:32:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mw2TJ-000369-Dx
	for grub-devel@gnu.org; Thu, 08 Oct 2009 19:32:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mw2TE-000315-GU
	for grub-devel@gnu.org; Thu, 08 Oct 2009 19:32:33 -0400
Received: from [199.232.76.173] (port=47038 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mw2TE-00030n-77
	for grub-devel@gnu.org; Thu, 08 Oct 2009 19:32:28 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:36011)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mw2TD-0003Dd-Oy
	for grub-devel@gnu.org; Thu, 08 Oct 2009 19:32:27 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n98NWPAQ011095
	for <grub-devel@gnu.org>; Thu, 8 Oct 2009 16:32:25 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KR700500YJIIR00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Thu,
	08 Oct 2009 16:32:25 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KR700I8YYQ0GN40@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Thu, 08 Oct 2009 16:32:25 -0700 (PDT)
Date: Thu, 08 Oct 2009 16:29:21 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <219513.91960.qm@web37103.mail.mud.yahoo.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910081628150.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <219513.91960.qm@web37103.mail.mud.yahoo.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Fw: 16-bit bootloader support?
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
X-List-Received-Date: Thu, 08 Oct 2009 23:32:33 -0000


Quoting Bogdan, who wrote the following on Thu, 8 Oct 2009:

> I'm sorry for the top-down mail but Yahoo! Mail is gay. No, I don't mean 
> virtual 8086 mode, I mean the 16-bit protected mode - which is 16-bit and 
> not 32-bit. Protected mode was introduced on the Intel 80286 which was still 
> a 16-bit CPU. Protected mode was later extended for 32-bit allowing of 
> course for backward compatibility. Windows 3.1 is a good example of an OS 
> capable of handling 16-bit pmode.
>
> It's not legacy code I'm talking about.


   Do you seriously have an OS you want to boot that starts in 16-bit 
protected mode?  Or is this just an academic question? You're free to add 
support for such a system, but IMHO, its usefulness is dubious, at best.

  --S


