Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzjX9-0004xj-HT
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 09:16:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44797)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dzjX1-0004xL-Tj
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:16:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dzjWy-0006E2-NX
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:16:11 -0400
Received: from mout.web.de ([212.227.15.3]:61314)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dzjWy-0006Cv-Da
	for grub-devel@gnu.org; Wed, 04 Oct 2017 09:16:08 -0400
Received: from [192.168.178.250] ([88.65.188.240]) by smtp.web.de (mrweb004
	[213.165.67.108]) with ESMTPSA (Nemesis) id 0Lex9L-1dWiyb1GEZ-00qm1e;
	Wed, 04 Oct 2017 15:16:02 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
	<b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
	<50dba79c-670a-25fb-3c62-764557384428@web.de>
	<98c75f8c-b825-4c1e-6c3f-012b98186b90@physik.fu-berlin.de>
	<25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <02fecbaa-bfd4-bd86-3610-5c1506702444@web.de>
Date: Wed, 4 Oct 2017 15:16:01 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <25ebb223-0db4-c8a1-5e2e-3186b2a54338@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:ZgieGDZSqhbd0NPMuO5FBFhjUZvYG46pXBJj4goj4i8UKNorZy3
	9i2sQWkB6l5rm0H98O37Wx15fLo2t8yJ2zWME/PPZJdCYgyTDRxDm/0glvZWL6+0HhhDDYE
	fuVNq6LFxdySMHjF0TW/OtvovMZytXiOhZvl0l9Zk1y4xtmLYkvokR6p0ovdlDZKj5PRnTJ
	zhmJfkfqh31Lt8k4NNvZQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:HDvxlngx0pU=:bCCmKRzjnorpv6evYq9n2I
	kvgszdsp5x8wmzYb4Hhzrw0pOJLI358gWpex3qEyMSav3U5covMRLNt78rc7i5kO8Ik+TF/Kf
	zbdcsWMAecZvui13DBqE+887P4Ch0ml5V1NDrcWsskA1CPe8g1T+afb2StDw4CqKsizswVUKn
	tmOTa8hl0aul6y9rJgSh/vuugKZOcauarNqfK+TL6uVccHJl3jL3VVO+CNGBx13U16TJXY5iC
	E6gt5mG++XRDp66uXtEbVzum+ZYtJK+ey2sbHs3KanFQKhqBW1sYNm0nO1UW9blxhul3QesSH
	b0KgUzXWQuB1WY7/ATrgYVr6MDWZWlpMTfyZ6LzjUPxmeFR5CTYj6OOdZxWvqG5iz+o6RIp9F
	+gi58MYB7sgWShEdDnTJ6b87u1ub1+UHczJ5IaI5sdYqRjT8nlvUkHjiy+ExFDP6ltNrgSX1a
	DYUzZ2HmfohvUtVIaM5enusH4Bkr/vjjYldkH/F/qti3OpWUWih+vjJlHEwKA6vUrRU5JW2QU
	DMIp+ORkZslpvTnpcsUschCzgyUl+aGPTVxPUcQE5m61hVj86lvaWdesIKfE+IzBqhiUfXs5A
	vdi8XQmRq83eBl+IvhxjyxBGYY9qWD0EHe0IoYYQdqUqmP/Cko4XX0nDJxqUw5w9AGbKBJP2H
	1sJzgw6/jLpbolFG0GPm41dBv7hBb/iG3boK42WsChXnbdTzs195mBDJGcHLf1YI0xJE46LF+
	PPoLYo+G2YpjJih+6CKI25DnUEgtfaAVdQE7iIxOGgM0vhWpFXmfYqqsJzGpENApcIt4qSuAJ
	uLsPNaA6zCodUOvjL23sE9TDfEVD/OkbK6kWJKDq5PpGQxj9ls=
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
X-List-Received-Date: Wed, 04 Oct 2017 13:16:18 -0000

On 10/04/2017 01:22 PM, John Paul Adrian Glaubitz wrote:
> [...]
> FWIW, you can modify the script in /usr/bin/grub-installer while the 
> installation
> session is running. Then you can make the necessary modifications until 
> the installation
> works by just selecting the GRUB option from the menu item.

Hey Adrian, you are really helpful! :-) I will check this out for the 
Power Macs and try to fix any issues on the way by directly adapting 
`/usr/bin/grub-installer`. But could take until the weekend to find the 
time. :-/ I'll keep you informed.

Cheers,
Frank

