Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S10lc-0001py-NX
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 14:25:20 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56034)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S10lZ-0001nM-Bz
	for grub-devel@gnu.org; Fri, 24 Feb 2012 14:25:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S10lS-0001iX-Om
	for grub-devel@gnu.org; Fri, 24 Feb 2012 14:25:17 -0500
Received: from mandjes.xs4all.nl ([82.95.177.154]:37318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kees.bakker@xs4all.nl>) id 1S10lS-0001iN-Hn
	for grub-devel@gnu.org; Fri, 24 Feb 2012 14:25:10 -0500
Received: from profit.local (profit.local [172.29.0.17])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: kees)
	by mandjes.xs4all.nl (Postfix) with ESMTPSA id 3650119D958
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 20:25:08 +0100 (CET)
Message-ID: <4F47E414.5050107@xs4all.nl>
Date: Fri, 24 Feb 2012 20:25:08 +0100
From: Kees Bakker <kees.bakker@xs4all.nl>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.2) Gecko/20120216 Thunderbird/10.0.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mount (ubuntu) hangs with hfs+ partition
References: <4F46A5AD.5080804@xs4all.nl> <4F4767C2.5090206@gmail.com>
In-Reply-To: <4F4767C2.5090206@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 82.95.177.154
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
X-List-Received-Date: Fri, 24 Feb 2012 19:25:18 -0000

On 24-02-12 11:34, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 23.02.2012 21:46, Kees Bakker wrote:
>> I've tried to debug this problem, but I am not making any progress.
>> The program hangs in a while(1) loop at line 657 in=20
>> grub-core/fs/hfsplus.c
>>
> there is no loop at this location in the latest trunk. Could you use=20
> this please?
OK. I'll take a look (but please be patient, because I am moving
to a new location, and I won't have internet access at least until March =
19)

>   Also what is the value of currnode on every loop iteration?

I've added several print statement and limited the loop to
10 iterations. currnode has these values. So, the first time it
is 0x8d7d and all next iterations it is 0x4bdff.

    reading node currnode=3D0000000000008d7d
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff
    reading node currnode=3D000000000004bdff
    match, currkey=3D0x9e531e, pointer=3D0x9e532c, keylen=3D0c00,=20
currnode=3D000000000004bdff

--=20
Kees


