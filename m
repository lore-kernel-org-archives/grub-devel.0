Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ek7W7-0000lx-T3
	for mharc-grub-devel@gnu.org; Fri, 09 Feb 2018 07:10:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1ek7W2-0000lC-SV
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:10:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1ek7Vx-00025L-TW
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:10:54 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:53986)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1ek7Vx-00024R-M2
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:10:49 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1ek7Vu-002tyS-0l>; Fri, 09 Feb 2018 13:10:46 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1ek7Vt-0015uO-Q6>; Fri, 09 Feb 2018 13:10:45 +0100
Subject: Re: [PATCH V2] sparc64: fix OF path names for sun4v systems
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	Eric Snowberg <eric.snowberg@oracle.com>
References: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
	<20180207115313.GB31868@olila.local.net-space.pl>
	<8E3B6E60-0D25-45AB-8CDC-0EB149FCB95D@oracle.com>
	<20180208151134.GW31868@olila.local.net-space.pl>
	<C6ADE67F-92BC-4542-9FCE-D0E08E0EA6F4@oracle.com>
	<20180209110456.GC31868@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <49698f66-602e-10c3-6120-7e836b734a80@physik.fu-berlin.de>
Date: Fri, 9 Feb 2018 13:10:45 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180209110456.GC31868@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 160.45.32.140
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
X-List-Received-Date: Fri, 09 Feb 2018 12:10:58 -0000

On 02/09/2018 12:04 PM, Daniel Kiper wrote:
>> Ok, do you want to remove it?  Or should I send out an updated patch?
> 
> I will remove it before commit.

Is it going in today? ;-)

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

