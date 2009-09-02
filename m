Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mii45-0002hL-LG
	for mharc-grub-devel@gnu.org; Wed, 02 Sep 2009 01:07:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mii43-0002h9-8y
	for grub-devel@gnu.org; Wed, 02 Sep 2009 01:07:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mii3x-0002gx-DP
	for grub-devel@gnu.org; Wed, 02 Sep 2009 01:07:21 -0400
Received: from [199.232.76.173] (port=59481 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mii3x-0002gu-BA
	for grub-devel@gnu.org; Wed, 02 Sep 2009 01:07:17 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:60795)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mii3w-00081F-PW
	for grub-devel@gnu.org; Wed, 02 Sep 2009 01:07:17 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n82572Bd013539
	for <grub-devel@gnu.org>; Tue, 1 Sep 2009 22:07:15 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPB00500VAF8U00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Tue,
	01 Sep 2009 22:07:02 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPB003T6VJQJW90@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Tue, 01 Sep 2009 22:07:02 -0700 (PDT)
Date: Tue, 01 Sep 2009 22:04:49 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909012156230.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Module autoloading?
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
X-List-Received-Date: Wed, 02 Sep 2009 05:07:23 -0000

Hi,

   Has the idea come up of having a file that maps commands to module names 
along with the required code to autoload the corresponding module(s) when the 
corresponding commands are used (something like:

<commandname>:	<modulename>.mod [, <modulename>.mod ...]

i.e.:

multiboot:	multiboot.mod
linux:		linux.mod
...
\


(Obviously, we could also have the convention of trying to load 
<commandname>.mod, but having an explicit mapping would remove the overhead of 
trying to find a module that doesn't exist, and loading multiple modules may 
not be needed as well).

  --S


