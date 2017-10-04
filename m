Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzh82-0001Cx-AV
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 06:42:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53146)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dzh7z-0001BG-3b
	for grub-devel@gnu.org; Wed, 04 Oct 2017 06:42:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dzh7w-0006t5-1q
	for grub-devel@gnu.org; Wed, 04 Oct 2017 06:42:11 -0400
Received: from mout.web.de ([212.227.15.3]:57388)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dzh7v-0006rJ-OD
	for grub-devel@gnu.org; Wed, 04 Oct 2017 06:42:07 -0400
Received: from [192.168.178.250] ([88.65.188.240]) by smtp.web.de (mrweb001
	[213.165.67.108]) with ESMTPSA (Nemesis) id 0M4qsv-1d5mc94Bv3-00yzgc;
	Wed, 04 Oct 2017 12:42:01 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <50dba79c-670a-25fb-3c62-764557384428@web.de>
Date: Wed, 4 Oct 2017 12:41:59 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:oaVl4bBwzzzJ5k1ZrAYpcAp9iHDMDQJaeRfvAOd5QI3p5r+Mwsu
	B/JqnySZcIO7z0pfa2C6WAZcbLs94WgLaNftC0d0HLsqWW5EokDeqoYorA1dHaHhF+v/iRI
	8z+13OOeKZ7/qfGh3/ycZBXKK53vNugwnE6ResovNevwEwtvs9/WGNbS2CllvcfvWS36QSw
	J7LHeA2Zjdc2KByPNz9YQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:CcZkkUJR09o=:6ZdWlfYg6winuwlZ3iLd66
	AcepibCnQf14CZpC0+D4iuoZL9cOdIxYCVAJoH/N6xhstO34nkGLjgKBUl67bL3Fzk62ajR54
	hRyHQiVb70HJJhtjLusgTiCWhsifatTZepDsCKpso7YDHknBwhRI8DZqPljrcyf94FM8oa97O
	DZAcvNwqXcnISFoGwT/FSvEWDRUb1viijy8yVi/pqNva96K1062Sj0EDbwR1tVVEDRHX2LolF
	c8WoxSe1l2cFSuYhVXl0FzimehAQuC1Ya4NlUSABmNao41n6nBsgOzJzeCf8GHV6oaAwpJZcl
	uUEx2RUT9GNy0jA/0Mx9bg764ZsX4Y9mbQ/EbvuG33o8lBaWZRRfbQNhVk57ej8V7T3R/Hzcb
	CsV7RCjju++krrxpohUI/AFvI/sLinympC/oK8VWhq/I9fGl1HwdmVT8YJ4T4vkLtB8Q8ouW0
	roq9Bolg0ZTsl+lUE6cenvjQcxvSnh9vLBg0s8acpoXyrmQa5U6CHxlOZ/+XAUAOF6zzX2h0g
	psyrhDac/PiK1hQKGz1UQhd5//YxmDvOwCPei8Ts/A6Zz+2g9+IM5QHbcD0oA0cYZuK5zUsF+
	OHUCWACsj9LfUOqyaN+XBL91MmqrCbSvOSQc3ATU6rkBjC6sExTMAhUYOs7uYowJ99glNwWzg
	S8dmK0z+3OHdaHdpqk4DaKhZMcP+wBhj/7+FRk0Uqc7NQwPfM5bpGQ8wPDVcvVwih5o0pA992
	b/c4HkRvCHxLnzM42E3EYk8niLF/NwOBbyZC4TmVz7KEcKGgGWYo7PDPKjcu7t5ostEhjZmK4
	A0QYWDj/WyhKWezBqv6EKKdPbEr+XpALX/ev1HVInVDG2NJAo8=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 212.227.15.3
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
X-List-Received-Date: Wed, 04 Oct 2017 10:42:12 -0000

On 10/04/2017 10:50 AM, John Paul Adrian Glaubitz wrote:
> On 10/02/2017 05:04 PM, Frank Scheiner wrote:
>> As a follow-up to [1] but maybe better placed under the subject of 
>> this thread,
>> the promised details for the Grub installation on an Xserve G4 with 
>> Debian Sid.
> 
> Thanks. Is there any specify reason why you aren't using grub-install?

Yes - it's a known working method. I know that it worked that way on the 
Power Mac G5, so I first tried it that way on the Xserve G4. That to be 
sure no errors are introduced by another method of installation.

> 
> If I remember correctly, most of the steps you went through above should
> actually be performed by single invocation of grub-install which is what
> debian-installer is doing as well.

I can retry this on the G5 with an installer that has Grub included. 
IIRC that wasn't the case, the last time I installed the G5 in late 
September (with the installer ISO with SHA256 hash: 
46844b4c8da76c3fb18d3d350b1262b9938c8b8ff8a85bd193d76ac7e33b5dc9) - or I 
just didn't notice it.

And I can also try to use grub-install on the Xserve G4 from the already 
installed OS. If there is also a Sid installer image available for 
powerpc I can also do that from the Debian installer.

Cheers,
Frank

