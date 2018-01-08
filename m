Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eYaDY-0004qM-Aa
	for mharc-grub-devel@gnu.org; Mon, 08 Jan 2018 11:24:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54871)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1eYa42-0004Ma-EJ
	for grub-devel@gnu.org; Mon, 08 Jan 2018 11:14:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1eYa3y-0004SA-CD
	for grub-devel@gnu.org; Mon, 08 Jan 2018 11:14:18 -0500
Received: from relay3-d.mail.gandi.net ([2001:4b98:c:538::195]:35453)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1eYa3y-0004Qn-6i
	for grub-devel@gnu.org; Mon, 08 Jan 2018 11:14:14 -0500
X-Originating-IP: 90.85.188.1
Received: from [10.0.2.15] (unknown [90.85.188.1])
	(Authenticated sender: michel@bouissou.net)
	by relay3-d.mail.gandi.net (Postfix) with ESMTPSA id 72F2BA80F5;
	Mon,  8 Jan 2018 17:14:11 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Daniel Kiper <dkiper@net-space.pl>, scdbackup@gmx.net
Cc: grub-devel@gnu.org
References: <23836782197188415519@scdbackup.webframe.org>
	<20180108124842.GB21935@router-fw-old.local.net-space.pl>
From: Michel Bouissou <michel@bouissou.net>
Message-ID: <b8df70f6-45f0-d1e3-315a-4ae720b7dc39@bouissou.net>
Date: Mon, 8 Jan 2018 17:14:05 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20180108124842.GB21935@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Language: fr-FR
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4b98:c:538::195
X-Mailman-Approved-At: Mon, 08 Jan 2018 11:24:07 -0500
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
X-List-Received-Date: Mon, 08 Jan 2018 16:14:22 -0000

Hello,

Le 08/01/2018 =C3=A0 13:48, Daniel Kiper a =C3=A9crit=C2=A0:
> On Wed, Dec 20, 2017 at 12:35:20PM +0100, Thomas Schmitt wrote:
>> Hi,
>>
>> i am unhappy about the state of the thread
>>
>>   http://lists.gnu.org/archive/html/bug-grub/2017-12/msg00010.html
>>   "HP ProBook x360 11 G1 EE incompatible with grub"
>>
>> which is about an EFI implementation which SYSLINUX for EFI can operat=
e
>> from USB stick whereas GRUB from USB stick ends up with black screen.
>>
>> An allergy of the firmware towards ISO 9660 hybrid images on USB stick=

>> can surely be ruled out by
And I believe it has been. I have made a complete Linux install on an
USB stick of the latest Manjaro, so the stick is =C2=AB setup like a hard=

disk =C2=BB. It will boot on other UEFI machines but will not boot on the=

ProBook x360 11 G1 EE.

>> The bug reporter, Michel Bouissou, seems well apt enough to do experim=
ents.
>> But i am not apt enough to propose any beyond ISO 9660.
>> Could people from this list please give Michel some hints about how to=

>> retrieve more information about the problem between GRUB and this
>> peculiar EFI ?
As a side note, this is my son's student machine, he needs it daily in
college and also often needs it at home, so I don't have it available
all day and I cannot do experiments that would break the installed
Windows (alas).

I have also been on travel between XMas and january 1st, my son at
another place with his machine, and I will be in travel again all februar=
y.

So I volunteer to perform all necessary tests to understand this issue
better, however for the reasons above it may take some time before I can
both have the machine at hand and time to work on the issue. But I will
try my best to perform all proposed tests - and already did quite a
number of them...

So far my understanding of the issue is : as soon as the computer loads
grub, it freezes, independantly of the distro, used, whether be it from
an ISO image or a "normally" installed distro, and whether grub was
directly loaded from UEFI, or chained from rEFINd.

rEFInd works, Syslinux loads and boots ; grub hangs.

Best regards.

=E0=A5=90

--=20
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C



