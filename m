Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YeV0X-0007OB-B3
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2015 16:49:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YeV0V-0007O0-C4
	for grub-devel@gnu.org; Sat, 04 Apr 2015 16:49:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YeV0U-0005kQ-H7
	for grub-devel@gnu.org; Sat, 04 Apr 2015 16:49:31 -0400
Received: from mail-la0-x22f.google.com ([2a00:1450:4010:c03::22f]:35366)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YeV0U-0005kE-9a
	for grub-devel@gnu.org; Sat, 04 Apr 2015 16:49:30 -0400
Received: by lahf3 with SMTP id f3so938381lah.2
	for <grub-devel@gnu.org>; Sat, 04 Apr 2015 13:49:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=264Ptn8QjXo5jw/0o7nS42nIYFFy7yzgJp+myyTuiho=;
	b=h+mk57fGMkr6PL9uTW/ULB0+JEu7AR9DfB7h7SUn2Hr58oDHkj0zxJM0aNRNcBJLJe
	Kaox4p6xAUchrhxodeTkktBf8pXnLg6Tp90ZVIBwdrj0ktb5xjMKWeQV+Eh5qjbdmHoI
	0H8DUiuHcxHQxubGbbkYvw8OnSlHASS5Ze2Urv1mw7TswZnDIiCBQfqZW6LHrZtDuRaZ
	o1VUgSrFJBYUYaZ3yYEAGS+OFITQnINo4ZUZl3GRfW0gVTh5g86Fj8O8z7jiIY9IYGJq
	4sox1OHV5F0c9au84SNbF40ZHGZhobbVHqSVpXm+TOhrlsQNVJ13fGxOVLHXexJWd8mL
	Ofcg==
MIME-Version: 1.0
X-Received: by 10.112.48.107 with SMTP id k11mr7102880lbn.92.1428180568634;
	Sat, 04 Apr 2015 13:49:28 -0700 (PDT)
Received: by 10.114.198.165 with HTTP; Sat, 4 Apr 2015 13:49:28 -0700 (PDT)
Date: Sat, 4 Apr 2015 22:49:28 +0200
Message-ID: <CAN9vWDK97uG8aZXBuuUxP=FrR2_y7=MiypJ4H5gJdmV_LmHxxg@mail.gmail.com>
Subject: Division Bugs
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22f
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
X-List-Received-Date: Sat, 04 Apr 2015 20:49:32 -0000

I think I found a bug but I'm not sure.

http://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob;f=grub-core/lib/division.c;h=920a79f18b7a7180bc5bcf18987c043b1df56687;hb=refs/heads/master#l53
at line 53 u write a value to ro:
*ro = r;

now take a look at the callers:
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob;f=grub-core/kern/compiler-rt.c;h=d4cc15513aabea3061bd2dddc896b105bb180a5b;hb=refs/heads/master

some look like this which should be ok:
grub_divmod64s (a, b, &ret);

but there are others like this:
grub_divmod64s (a, b, 0);

I got a "data abort, translation fault on write" exception after
compiling a lib which uses that division function.

