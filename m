Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eg8Qs-0006xL-Di
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 07:21:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eg8Qp-0006us-VU
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:21:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eg8Ql-0002yX-16
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:21:03 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:49228)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1eg8Qk-0002wf-PY
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:20:58 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eg8Qh-001gCv-JI>; Mon, 29 Jan 2018 13:20:55 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eg8Qh-001ZQC-Bn>; Mon, 29 Jan 2018 13:20:55 +0100
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
References: <1512604410-69771-1-git-send-email-eric.snowberg@oracle.com>
	<20171218152225.GY4531@olila.local.net-space.pl>
	<66985316-E572-4572-AB22-5DB1617D7B3E@oracle.com>
	<c7edcdc1-f42a-6135-f980-275b4b3f4850@physik.fu-berlin.de>
	<20171219213645.GL4531@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <49c07133-49ea-f6c1-656f-b9c8484ac9fe@physik.fu-berlin.de>
Date: Mon, 29 Jan 2018 13:20:55 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20171219213645.GL4531@olila.local.net-space.pl>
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
X-List-Received-Date: Mon, 29 Jan 2018 12:21:05 -0000

Hi!

On 12/19/2017 10:36 PM, Daniel Kiper wrote:
>> I think that change was suggested by me as the code wouldn't build with
>> -Werror without the initialization. -Werror is the default when building
>> GRUB, if I remember correctly.
> 
> Eric, if it is true please leave the initialization otherwise drop it.

Any chance we can continue with this patch series?

Thanks,

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

