Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erQSW-0001Sg-5H
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 10:49:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56250)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQST-0001QO-Ld
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:49:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erQSO-0006Zl-PC
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:49:25 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:57629)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erQSO-0006Y1-H5
	for grub-devel@gnu.org; Thu, 01 Mar 2018 10:49:20 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQSK-001cfX-RW>; Thu, 01 Mar 2018 16:49:16 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erQSK-000SC3-L3>; Thu, 01 Mar 2018 16:49:16 +0100
Subject: Re: [PATCH] ieee1275: Fix crash in of_path_of_nvme when of_path is
	empty
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Cc: eric.snowberg@oracle.com, 891773@bugs.debian.org
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20180301154709.12412-1-glaubitz@physik.fu-berlin.de>
Message-ID: <e18d3ee1-b25e-d05a-ab4e-f60d1d78f024@physik.fu-berlin.de>
Date: Thu, 1 Mar 2018 16:49:16 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180301154709.12412-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Thu, 01 Mar 2018 15:49:26 -0000

On 03/01/2018 04:47 PM, John Paul Adrian Glaubitz wrote:
> We have recently backported the upstream changes to Debian's grub2 package
> to support modern SPARC hardware for Debian's sparc64 port.
> 
> One of the changes introduced a regression on systems with NVME devices
> but not

Sorry, that message was accidentally sent incompletely. I will re-send the
patch with a proper message. Please don't merge.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

