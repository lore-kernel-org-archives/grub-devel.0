Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eHtUR-0001AI-9h
	for mharc-grub-devel@gnu.org; Thu, 23 Nov 2017 10:32:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55084)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eHtUJ-00014C-BP
	for grub-devel@gnu.org; Thu, 23 Nov 2017 10:32:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eHtUD-0005z8-Oa
	for grub-devel@gnu.org; Thu, 23 Nov 2017 10:32:27 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:36373)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1eHtUD-0005qw-Hl
	for grub-devel@gnu.org; Thu, 23 Nov 2017 10:32:21 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eHtU9-000YDZ-Mr>; Thu, 23 Nov 2017 16:32:17 +0100
Received: from z92e7.pia.fu-berlin.de ([87.77.146.231] helo=[10.146.231.3])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eHtU9-003YXa-GW>; Thu, 23 Nov 2017 16:32:17 +0100
Subject: Re: [PATCH v2] ls: prevent double open
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	Eric Snowberg <eric.snowberg@oracle.com>
References: <1510590448-182206-1-git-send-email-eric.snowberg@oracle.com>
	<20171121132012.GI12877@olila.local.net-space.pl>
	<0B217BB5-37E9-4C16-BDA0-4CEDD3D90E53@oracle.com>
	<20171123151940.GQ12877@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <65512e8a-95f3-1df2-e950-2880393569b2@physik.fu-berlin.de>
Date: Thu, 23 Nov 2017 16:32:12 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20171123151940.GQ12877@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 87.77.146.231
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
X-List-Received-Date: Thu, 23 Nov 2017 15:32:33 -0000

On 11/23/2017 04:19 PM, Daniel Kiper wrote:
>> Is this patch causing problems on a different platform?
> 
> Nope, but I would like to be on safe side. So, I will add it and push.

Great \o/. Progress :).

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

