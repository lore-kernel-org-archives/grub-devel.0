Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eR4MQ-0003LC-OI
	for mharc-grub-devel@gnu.org; Mon, 18 Dec 2017 17:58:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46349)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eR4MO-0003Jm-Kp
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:58:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eR4MK-0001gL-Lm
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:58:12 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:50331)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1eR4MK-0001ev-FZ
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:58:08 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eR4MF-002Kqx-Ne>; Mon, 18 Dec 2017 23:58:03 +0100
Received: from p5dc15f10.dip0.t-ipconnect.de ([93.193.95.16]
	helo=[192.168.178.71]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eR4MF-003Ag0-GC>; Mon, 18 Dec 2017 23:58:03 +0100
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <1512604410-69771-1-git-send-email-eric.snowberg@oracle.com>
	<20171218152225.GY4531@olila.local.net-space.pl>
	<66985316-E572-4572-AB22-5DB1617D7B3E@oracle.com>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <c7edcdc1-f42a-6135-f980-275b4b3f4850@physik.fu-berlin.de>
Date: Mon, 18 Dec 2017 23:58:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.0
MIME-Version: 1.0
In-Reply-To: <66985316-E572-4572-AB22-5DB1617D7B3E@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Originating-IP: 93.193.95.16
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
X-List-Received-Date: Mon, 18 Dec 2017 22:58:13 -0000

On 12/18/2017 10:30 PM, Eric Snowberg wrote:
>> This is not good. It will not work if you cross compile.
> 
> What error do you see on a cross compile?  I see __sparc__ used throughout the code.

I agree. This should not cause any issues when cross-compiling, the cross-compiler
targeting __$ARCH__ always comes with the same compiler macros and definitions
as the native compiler.

>>> +static void
>>> +check_hba_identifiers (const char *sysfs_path, int *vendor, int *device_id)
>>> +{
>>> +  char *ed = strstr (sysfs_path, "host");
>>> +  size_t path_size;
>>> +  char *p = NULL, *path = NULL;
>>
>> I think that you do not need to initialize *p here.
> 
> I’ll remove the initialization. 

I think that change was suggested by me as the code wouldn't build with
-Werror without the initialization. -Werror is the default when building
GRUB, if I remember correctly.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

