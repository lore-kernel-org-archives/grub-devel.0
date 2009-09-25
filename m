Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrJRM-0006XO-8t
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 18:39:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrJRL-0006XA-14
	for grub-devel@gnu.org; Fri, 25 Sep 2009 18:38:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrJRF-0006Wy-Ga
	for grub-devel@gnu.org; Fri, 25 Sep 2009 18:38:57 -0400
Received: from [199.232.76.173] (port=36483 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrJRF-0006Wv-DC
	for grub-devel@gnu.org; Fri, 25 Sep 2009 18:38:53 -0400
Received: from mx20.gnu.org ([199.232.41.8]:15007)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Seth.Goldberg@Sun.COM>)
	id 1MrJRE-00085W-VH
	for grub-devel@gnu.org; Fri, 25 Sep 2009 18:38:53 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MrJRE-0000qZ-9f
	for grub-devel@gnu.org; Fri, 25 Sep 2009 18:38:52 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8PMcoJH005356
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 15:38:50 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KQJ00600THL2X00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Fri,
	25 Sep 2009 15:38:50 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KQJ00HTUTKQYKA0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Fri, 25 Sep 2009 15:38:50 -0700 (PDT)
Date: Fri, 25 Sep 2009 15:35:57 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <alpine.GSO.2.00.0909251527250.1162@oretfbsg.Jrfg.Fha.PBZ>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909251534330.1162@oretfbsg.Jrfg.Fha.PBZ>
References: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
	<alpine.GSO.2.00.0909251410330.1162@oretfbsg.Jrfg.Fha.PBZ>
	<alpine.GSO.2.00.0909251527250.1162@oretfbsg.Jrfg.Fha.PBZ>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: configure does not honor CC when testing for -mcmodel=large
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
X-List-Received-Date: Fri, 25 Sep 2009 22:38:59 -0000


  Ok, setting TARGET_CC to gcc-4.3.2 works around this.  My assumption was that 
CC was the right environment variable (technically, it is, since I'm not 
"cross-compiling".  This going back to the core problem of all autoconf 
detecting Solaris as i386-pc-solaris and not x86_64-pc-solaris.

  --S

Quoting Seth Goldberg, who wrote the following on Fri, 25 Sep 2009:

> Hi,
>
> Setting $CC to another gcc (not in the path) fails when attempting to 
> configure for 64-bit EFI if the installed gcc cannot handle -mcmodel=large. 
> configure.in should be changed to honor $CC.  I'm horrible at m4 / autoconf, 
> so I'm not sure what needs to be changed (otherwise, I'd provide a patch :)).
>
> From config.log after running ( setenv CC gcc-4.3.2; ./configure 
> --with-platform=efi --target=x86_64):
>
> configure:6612: result: no
> configure:6617: WARNING: -mcmodel=large not supported. You won't be able to 
> use the memory over 4GiB. Upgrade your gcc
> configure:6624: checking whether option -mno-red-zone works
> configure:6652: gcc -c -Os -m64 -DMCMODEL_SMALL=1 -m64 -mno-red-zone 
> conftest.c >&5
> conftest.c:1: sorry, unimplemented: 64-bit mode not compiled in
>
>
> --S
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


