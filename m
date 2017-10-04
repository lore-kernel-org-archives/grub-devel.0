Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzhkk-0002dq-9L
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 07:22:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37196)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzhki-0002cg-C6
	for grub-devel@gnu.org; Wed, 04 Oct 2017 07:22:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzhke-00085h-BU
	for grub-devel@gnu.org; Wed, 04 Oct 2017 07:22:12 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:54370)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dzhke-00083f-41
	for grub-devel@gnu.org; Wed, 04 Oct 2017 07:22:08 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzhkb-002ixk-Ix>; Wed, 04 Oct 2017 13:22:05 +0200
Received: from charybdis-ext.suse.de ([195.135.221.2] helo=[149.44.171.159])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzhkb-002MkM-CU>; Wed, 04 Oct 2017 13:22:05 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
Message-ID: <25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
Date: Wed, 4 Oct 2017 13:22:04 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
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
X-List-Received-Date: Wed, 04 Oct 2017 11:22:13 -0000

On 10/04/2017 12:50 PM, John Paul Adrian Glaubitz wrote:
> On 10/04/2017 12:41 PM, Frank Scheiner wrote:
>> On 10/04/2017 10:50 AM, John Paul Adrian Glaubitz wrote:
>>> Thanks. Is there any specify reason why you aren't using grub-install?
>>
>> Yes - it's a known working method. I know that it worked that way on the Power Mac G5,
>> so I first tried it that way on the Xserve G4. That to be sure no errors are introduced
>> by another method of installation.
> 
> I understand. But please understand that we want to integrate the GRUB installation
> into debian-installer using the grub-installer script [1]. Thus, we should not
> deviate too much from the installation mechanism used on other architectures.

FWIW, you can modify the script in /usr/bin/grub-installer while the installation
session is running. Then you can make the necessary modifications until the installation
works by just selecting the GRUB option from the menu item.

Then we can just diff your modified grub-installer script against the currently
packaged version and eventually apply the patch necessary to make the GRUB
installation work on PPC/PPC64 (Mac).

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

