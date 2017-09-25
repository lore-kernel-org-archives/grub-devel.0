Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dwUib-0004B9-80
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2017 10:50:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52650)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwUiX-00049o-RZ
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:50:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dwUiS-0000Ps-Ve
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:50:41 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:47442)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dwUiS-0000Ks-OX
	for grub-devel@gnu.org; Mon, 25 Sep 2017 10:50:36 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwUiP-002V8W-51>; Mon, 25 Sep 2017 16:50:33 +0200
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dwUiO-003fJc-Ut>; Mon, 25 Sep 2017 16:50:33 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
	Frank Scheiner <frank.scheiner@web.de>
Cc: Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org, matorola@gmail.com
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
	<d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
	<20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <6888c490-8d24-ccd7-9357-553077cc7ad5@physik.fu-berlin.de>
Date: Mon, 25 Sep 2017 16:50:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <20170925144848.5m727j5wbtqymafi@csclub.uwaterloo.ca>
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
X-List-Received-Date: Mon, 25 Sep 2017 14:50:43 -0000

On 09/25/2017 04:48 PM, Lennart Sorensen wrote:
> Well I think at this point it seems the only option is:
> 
> powerpc/ppc64:
> On IBM use DOS partition table with a prep boot partition for grub.
> On Apple use Apple partition table (I don't know where grub is installed
> on those).

I thought we already agreed on this?

> ppc64el:
> On IBM use GPT and install grub there as is already the case.

I don't know why you keep mentioning ppc64el. ppc64el is completely
out of the question for any efforts made within Debian Ports.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

