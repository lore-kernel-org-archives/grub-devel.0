Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzvL1-0003hU-Kg
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 14:25:23 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51682)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1RzvKy-0003eo-CH
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:25:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1RzvKs-000476-Es
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:25:20 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:45943)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1RzvKs-00046y-AQ
	for grub-devel@gnu.org; Tue, 21 Feb 2012 14:25:14 -0500
Received: from mail-pw0-f41.google.com (mail-pw0-f41.google.com
	[209.85.160.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 03E051B401B
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 19:25:13 +0000 (UTC)
Received: by pbcwz17 with SMTP id wz17so8113146pbc.0
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 11:25:11 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.211.74 as permitted sender) client-ip=10.68.211.74; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.211.74 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.211.74])
	by 10.68.211.74 with SMTP id na10mr73286555pbc.76.1329852311538
	(num_hops = 1); Tue, 21 Feb 2012 11:25:11 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.211.74 with SMTP id na10mr60252539pbc.76.1329852311524;
	Tue, 21 Feb 2012 11:25:11 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Tue, 21 Feb 2012 11:25:11 -0800 (PST)
In-Reply-To: <4F43ED9C.9070700@gmail.com>
References: <CAJ0EP411inWBu2Hf54O=pN81SYQW2EX09e1XgM9OjEQhyER7Jg@mail.gmail.com>
	<4F43ED9C.9070700@gmail.com>
Date: Tue, 21 Feb 2012 14:25:11 -0500
Message-ID: <CAJ0EP40RiEdvaURKZqdgixU6t6uAV93YeKvEk=EYu8X2N-FD6A@mail.gmail.com>
Subject: Re: disable-libzfs configure flag (Re: Freeze on 27 February)
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Feb 2012 19:25:21 -0000

2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 21.02.2012 20:04, Mike Gilbert wrote:
>>
>> 2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko<phcoder@gmail.com>:
>>>
>>> Hello, it's to announce that from 27th of February the GRUB will be
>>> frozen
>>> for 2.00 release. From that date on, no new features will be committed
>>> only
>>> bugfixes.
>>> If you have a patch which you think should be included in 2.00 you can
>>> ping
>>> me about it but I might answer that it's postponed after 2.00
>>
>> It would be really great if you would reconsider the --disable-libzfs
>> flag that was proposed a few weeks ago.
>
> It was on my todo list to comment on it.
> The main problem is that it's not in line with other configure options: i=
t
> has to be enable/disable and show the result in the status message (see e=
.g.
> SDL support)

Ah, cool. I can look into that in the next couple of days.

