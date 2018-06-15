Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTnU9-0004oR-KZ
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 08:05:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fTnU4-0004nu-DY
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:05:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1fTnU1-00050b-4T
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:05:40 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:36904)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1fTnU0-0004zy-SW
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:05:37 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fTnTx-0004mb-Km>; Fri, 15 Jun 2018 14:05:33 +0200
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1fTnTx-001Eyy-Dl>; Fri, 15 Jun 2018 14:05:33 +0200
Subject: Re: [PATCH v2] ieee1275: obdisk driver
To: Daniel Kiper <daniel.kiper@oracle.com>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
References: <1527724522-32305-1-git-send-email-eric.snowberg@oracle.com>
	<20180615120218.GO20016@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <1cec6d2c-38cf-7e8f-5e72-fe5e74b2a061@physik.fu-berlin.de>
Date: Fri, 15 Jun 2018 14:05:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180615120218.GO20016@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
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
X-List-Received-Date: Fri, 15 Jun 2018 12:05:43 -0000

On 06/15/2018 02:02 PM, Daniel Kiper wrote:
>> +static int disks_enumerated = 0;
>> +static struct disk_dev *disk_devs = NULL;
>> +static struct parent_dev *parent_devs = NULL;
> 
> I would drop all these 0/NULL initializations.
> Compiler will do work for you. I asked about
> that in earlier comments.

Not sure about that though. I seem to remember that newer gcc versions
were quite nitpicky about that when building with -Werror and I had
to add a NULL initialization to get it to build.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

