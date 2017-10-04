Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzjg0-00070E-VY
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 09:25:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47625)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzjfy-000707-JG
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:25:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzjfv-00028u-Eo
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:25:26 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:44493)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dzjfv-000258-7g
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:25:23 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzjft-003eXw-7z>; Wed, 04 Oct 2017 15:25:21 +0200
Received: from charybdis-ext.suse.de ([195.135.221.2] helo=[149.44.171.159])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzjft-002aX3-06>; Wed, 04 Oct 2017 15:25:21 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
	<25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
	<02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <6ce73d98-33fc-1cb9-e9ff-1d7f3b77a0a7@physik.fu-berlin.de>
Date: Wed, 4 Oct 2017 15:25:20 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 195.135.221.2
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
X-List-Received-Date: Wed, 04 Oct 2017 13:25:27 -0000

On 10/04/2017 03:16 PM, Frank Scheiner wrote:
> Hey Adrian, you are really helpful! :-)

So are all your tests. Your input is really appreciated, thank you!

> I will check this out for the Power Macs and try to fix any issues on
> the way by directly adapting `/usr/bin/grub-installer`.

Yep, that's the idea. I assume there are only minor changes necessary
to be made until everything works as intended.

I still haven't managed to fully fix GRUB on POWER-based systems though
as I cannot get partman to flag the boot partition as PREP. And without
that flag, grub-installer is unable to find the target partition for
installing GRUB.

I have to dig into the partman source code more to be able to find
the problem.

> But could take until the weekend to find the time. :-/ I'll keep you informed.

No worries, take your time.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

