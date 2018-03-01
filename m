Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erRmI-00049N-2X
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 12:13:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35734)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erRmE-00048R-7g
	for grub-devel@gnu.org; Thu, 01 Mar 2018 12:13:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1erRmB-0004LD-JV
	for grub-devel@gnu.org; Thu, 01 Mar 2018 12:13:54 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:53116)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1erRmB-0004Jm-BU
	for grub-devel@gnu.org; Thu, 01 Mar 2018 12:13:51 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erRm9-002CkQ-GZ>; Thu, 01 Mar 2018 18:13:49 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1erRm9-000gNa-BZ>; Thu, 01 Mar 2018 18:13:49 +0100
Subject: Re: Bug#891773: [PATCH] ieee1275: Fix crash in of_path_of_nvme when
	of_path is empty
To: James Clarke <jrtc27@debian.org>, 891773@bugs.debian.org
Cc: grub-devel@gnu.org, eric.snowberg@oracle.com
References: <20180301160028.13057-1-glaubitz@physik.fu-berlin.de>
	<151984246001.8316.8960051675655488899.reportbug@bagend.home.cknow.org>
	<20180301160028.13057-2-glaubitz@physik.fu-berlin.de>
	<20180301165955.GA3579@Jamess-MacBook.local>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <d87df02e-41d9-f323-66dc-467243517c72@physik.fu-berlin.de>
Date: Thu, 1 Mar 2018 18:13:49 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180301165955.GA3579@Jamess-MacBook.local>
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
X-List-Received-Date: Thu, 01 Mar 2018 17:13:57 -0000

On 03/01/2018 05:59 PM, James Clarke wrote:
> Whitespace issues aside, should it not be returning NULL if of_path is
> NULL, like the other users of find_obppath, such as of_path_of_scsi?

Hmm. Good point.

> This should restore the behaviour from before of_path_of_nvme was added,
> as grub_util_devname_to_ofpath would have previously returned NULL due
> to the unknown type?

Right. I'll wait for some comments from Daniel and Eric first though.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

