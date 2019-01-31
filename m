Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gpJXz-00086T-7q
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2019 16:06:55 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1gpJXx-000854-DV
	for grub-devel@gnu.org; Thu, 31 Jan 2019 16:06:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1gpJXv-00070w-8L
	for grub-devel@gnu.org; Thu, 31 Jan 2019 16:06:52 -0500
Received: from smtp1-g21.free.fr ([2a01:e0c:1:1599::10]:28552)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1gpJXs-0006xF-CB
	for grub-devel@gnu.org; Thu, 31 Jan 2019 16:06:50 -0500
Received: from [192.168.28.30] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id BA2F5B005A4;
	Thu, 31 Jan 2019 22:06:27 +0100 (CET)
Subject: Re: [PATCH v6 0/3] arm64: Support HP Envy X2
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	Leif Lindholm <leif.lindholm@linaro.org>, Peter Jones <pjones@redhat.com>, 
	Jon Masters <jcm@redhat.com>
References: <20190128133529.82445-1-agraf@suse.de>
	<20190129221115.uujczym2nxd7gnbj@tomti.i.net-space.pl>
	<496b2bc4-54c1-a3ed-33f0-486175e6fb3b@free.fr>
	<20190131145916.lmpqrcwa65lnc4bu@tomti.i.net-space.pl>
From: Julien ROBIN <julien.robin28@free.fr>
Message-ID: <6880fa60-cdda-9691-990a-c93b201b3f89@free.fr>
Date: Thu, 31 Jan 2019 22:06:25 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.0
MIME-Version: 1.0
In-Reply-To: <20190131145916.lmpqrcwa65lnc4bu@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 2a01:e0c:1:1599::10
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
X-List-Received-Date: Thu, 31 Jan 2019 21:06:54 -0000

Hi, Yes that's fine, I assume that the name of the creator of the patch=20
also deserves to appear ;) he did more than me!

Julien

Le 31/01/2019 =C3=A0 15:59, Daniel Kiper a =C3=A9crit=C2=A0:
> On Wed, Jan 30, 2019 at 03:04:08AM +0100, Julien ROBIN wrote:
>> Hi,
>>
>> Happy to give some help, so I tried with and without those patches on =
the
>> current version of Grub available trough Git here : git clone
>> git://git.savannah.gnu.org/grub.git
>>
>> I can confirm that the patch set is working fine with the Asus NovaGo
>> TP370QL (same SoC than HP Envy X2, Qualcomm Snapdragon 835) !
>>
>> It's ok with grub-mkstandalone, also ok with grub-mkrescue on a Debian
>> Installer (Buster) - on which kernel, initrd and device-tree are tuned=
 for
>> this kind of laptop
>> And even ok by completely replacing the grub files (efi file, and arm6=
4-lib
>> files) on the Ubuntu image available here
>> https://github.com/aarch64-laptops/ (I used grub-mkimage, a grub-early=
.cfg
>> file to tell him to find the filesystem by it's UUID).
>>
>> I'm also able to confirm that without the patch it doesn't work (hangs=
 up on
>> the Asus logo) so the patch is clearly doing the difference.
>>
>> Photos of it working :
>>
>>   * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-2019=
0130-021120.jpg
>>   * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-2019=
0130-021830.jpg
>>   * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-2019=
0130-024934.jpg
>>
>> Thanks again, and best regards
> Great! May I add "Tested-by: Julien ROBIN <julien.robin28@free.fr>" to =
the patches?
>
> Daniel

