Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PPVMS-0007rr-Oe
	for mharc-grub-devel@gnu.org; Mon, 06 Dec 2010 02:19:48 -0500
Received: from [140.186.70.92] (port=59635 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PPVMQ-0007rf-6I
	for grub-devel@gnu.org; Mon, 06 Dec 2010 02:19:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PPVMO-00039E-DK
	for grub-devel@gnu.org; Mon, 06 Dec 2010 02:19:46 -0500
Received: from rcsinet10.oracle.com ([148.87.113.121]:56134)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1PPVMO-00038s-8V
	for grub-devel@gnu.org; Mon, 06 Dec 2010 02:19:44 -0500
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	oB67JdTl024193
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 6 Dec 2010 07:19:41 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	oB67Cf00008827 for <grub-devel@gnu.org>; Mon, 6 Dec 2010 07:19:38 GMT
Received: from abhmt005.oracle.com by acsmt354.oracle.com
	with ESMTP id 828426411291619967; Sun, 05 Dec 2010 23:19:27 -0800
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 05 Dec 2010 23:19:27 -0800
Date: Sun, 5 Dec 2010 23:18:27 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20101204152533.GZ21862@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1012052313050.101625@oretfbsg.ybpny>
References: <4CF66EFE.4030400@gmail.com> <4CF7B02F.1020105@gmail.com>
	<alpine.GSO.2.00.1012021312070.101625@oretfbsg.ybpny>
	<alpine.GSO.2.00.1012031312250.101625@oretfbsg.ybpny>
	<20101204152533.GZ21862@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Need LARGEFILE_SOURCE && _FILE_OFFSET_BITS=64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Dec 2010 07:19:47 -0000

Hi,

Quoting Colin Watson, who wrote the following on Sat, 4 Dec 2010:

> On Fri, Dec 03, 2010 at 01:20:13PM -0800, Seth Goldberg wrote:
>>   In testing grub-emu after a merge, I was getting weird behavior whereby
>> a zfs volume could not be properly read.  It was failing because, after a
>> lot of painful debugging, I discovered that the offsets issued to the
>> underlying host disk device were wrong, because the grub-emu was not
>> build largefile-aware on platform on which I was testing.  grub-emu
>> should be built with -DLARGEFILE_SOURCE and _FILE_OFFSET_BITS=64 so that
>> off_t will be defined as a 64-bit type and calls like lseek will work
>> with large files (and devices).  So, I think a configure test for this
>> for the emu target is essential.
>
> We actually have AC_SYS_LARGEFILE in configure.ac already, which is
> supposed to append appropriate options to (slightly oddly) CC.  Now,
> hostdisk.c is built with TARGET_CC instead; but TARGET_CC should be set
> to CC when building the emu target, if I'm reading this right, because
> it doesn't count as cross-compilation.
>
> Are you setting CC by hand?  Could I see the output of configure?

   Sorry about that -- I did a bit more digging and now I think I've found the 
true culprit.  When building hostdisk.c for use in grub-emu, GRUB_UTIL is not 
defined AND GRUB_MACHINE *is* defined (to I386_EMU).  This causes the config.h 
test (below) to fail, and, consequently config-util.h is not #included when 
building the actual emulator (this explains why grub-fstest continued to work 
properly, even when built while configured for an emulator build).

#if defined (GRUB_UTIL) || !defined (GRUB_MACHINE) <-- But unsatisfied
#include <config-util.h>
#define NESTED_FUNC_ATTR
#else
...

  --S

