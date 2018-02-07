Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ejUPk-0007M2-67
	for mharc-grub-devel@gnu.org; Wed, 07 Feb 2018 13:25:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35532)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1ejUPg-0007Ia-FM
	for grub-devel@gnu.org; Wed, 07 Feb 2018 13:25:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1ejUPd-0001M7-B1
	for grub-devel@gnu.org; Wed, 07 Feb 2018 13:25:44 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:54300)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1ejUPd-0001KP-1y
	for grub-devel@gnu.org; Wed, 07 Feb 2018 13:25:41 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1ejUPZ-000lPi-EX>; Wed, 07 Feb 2018 19:25:37 +0100
Received: from p5dc15542.dip0.t-ipconnect.de ([93.193.85.66]
	helo=[192.168.178.74]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1ejUPZ-001BrS-6y>; Wed, 07 Feb 2018 19:25:37 +0100
Subject: Re: [PATCH V2] sparc64: fix OF path names for sun4v systems
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
	<20180207115313.GB31868@olila.local.net-space.pl>
	<8E3B6E60-0D25-45AB-8CDC-0EB149FCB95D@oracle.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <b07a0eef-daa8-ef66-31c2-c3192a9fbf93@physik.fu-berlin.de>
Date: Wed, 7 Feb 2018 19:25:36 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <8E3B6E60-0D25-45AB-8CDC-0EB149FCB95D@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 93.193.85.66
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Feb 2018 18:25:45 -0000

On 02/07/2018 06:39 PM, Eric Snowberg wrote:
> Is there some reason this patch is being held up too?
> 
> http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00045.html
> 
> This is where things last left off:
> 
> http://lists.gnu.org/archive/html/grub-devel/2017-10/msg00046.html
> 
> We really need minimal GPT support in there for many of the follow on patches in my queue.

FWIW, we have received lots of positive feedback from Debian users on
sparc64 with Eric's patches applied to the Debian GRUB package:

> https://lists.debian.org/debian-sparc/2018/02/msg00015.html
> https://lists.debian.org/debian-sparc/2017/12/msg00027.html
> https://lists.debian.org/debian-sparc/2017/12/msg00050.html
> https://lists.debian.org/debian-sparc/2017/12/msg00053.html
> https://lists.debian.org/debian-sparc/2017/12/msg00074.html

Even machines reported as old as the Ultra10 are reported to
work fine.

I am mentioning this because I talked to Vladimir and Daniel
at FOSDEM and there was concern whether this patch series would
break GRUB on old SPARC machines.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

