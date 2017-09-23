Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dvjVZ-0005IR-7g
	for mharc-grub-devel@gnu.org; Sat, 23 Sep 2017 08:26:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39548)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dvjVW-0005I9-Af
	for grub-devel@gnu.org; Sat, 23 Sep 2017 08:26:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dvjVS-0007A7-8I
	for grub-devel@gnu.org; Sat, 23 Sep 2017 08:26:06 -0400
Received: from mout.web.de ([217.72.192.78]:64746)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dvjVR-00077h-Kw
	for grub-devel@gnu.org; Sat, 23 Sep 2017 08:26:01 -0400
Received: from [172.16.1.1] ([94.216.164.72]) by smtp.web.de (mrweb101
	[213.165.67.124]) with ESMTPSA (Nemesis) id 0M1X0v-1d7UOM2XUH-00tWsm;
	Sat, 23 Sep 2017 14:25:35 +0200
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org, matorola@gmail.com
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
From: Frank Scheiner <frank.scheiner@web.de>
Message-ID: <d83c7c80-8936-f512-eaed-aed9f74fbb2b@web.de>
Date: Sat, 23 Sep 2017 14:25:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:lDTf25z9Rk06QDNSwaDtpIjqsiKww1RknlxjT90LZsPp9/Nj+iD
	MxiqtTFxyouDfEM+WWI9wXYQGEDjCv53942dvIpu3Mk3m+OW2HaiHNFu3igAXwoqI2j+qMv
	o9NQ7fUhYrBdMRK9uamAoDoNrJCD2fDkVmp3Ha3DsIzTrHv5ROKEXDGefLeti1WzvN1zENr
	NZ2cOYIVZ/0lG30oCczQQ==
X-UI-Out-Filterresults: notjunk:1;V01:K0:e1sovZiSTco=:2m6cW2XbFoywp2j/QhlADZ
	9IOmjY6a817mx8xErH6cMsCiP1P37qo+ebGdoY5fj5LL3Xj6g9+UWERC/h1Gde6BX5C3idhtn
	GV4eKZDWDtoBok9w6HqB6g5Uuju55i6jjsM0tShQ2z2A2VlUQqZnZx73ad/90OdksvIU/zpJi
	Q2LFrIQ31qMIdTjBG597euBWDT4+fsFVOQuIT6zf4+ZqKQbHj1fAvJQwsn33gKmxoUIQXPAMn
	59Bwy/8ON82aVdrCEPxuYt0bgQjmPw0vvi+S86HFpMJwgh42fqUOK+hOZIJBi6K23pDr+Hfoz
	4CBO26lEcw5HvuYU7uG61VCLWqx4yIbPw56js5M4j9NGff4YJNCms/0/uiJ1FuQkNJwp6kQ74
	y+7lOq9+D+Qvsuh3ppcA0EoDW+70IhZDoXU4EH3lfZP6wM8UR0YpDCqBnRD2qg3Ldggee6yrl
	QkRU+zRbA5Dst0Q0A09+IthdjzVzQ0l95J33f/ig3TcC7/EadhEprC1f7JYEK3dHPBgwzFBHN
	Re/FfY/zuuSMIUVVoeBAonJdbmAb8Q51cHp20mfqNQzvPwfCOxEgkReTwdVeWbWOOw4Tmh9h8
	KVciesB1dUX03L81upIaNs1+Ln1/HhTi8g700RO1qV/91wm7ZT1n+rgODeYf/qdzbCzy6RGzg
	+ah9qe8wN7htFB7TXhLyX//9BJRBoyb0VOULTWPvhn1/BKQnrs+8z79hcBZjS2CofDmZ3qhgv
	67WTVKJpUFnAd+5hVB+vHgDX3kDToJpvX3KWEat6oIdppq2QX2aA8mBVoma11ODLtr9pjNfrE
	k+Vu8f3PaM/VqtPlObdtIgZR59L1ceol50BzFazflu8mGM63SM=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.72.192.78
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
X-List-Received-Date: Sat, 23 Sep 2017 12:26:07 -0000

On 09/21/2017 10:37 PM, John Paul Adrian Glaubitz wrote:
> [...]
> I have one POWER7 machine that has been provided to me by IBM for testing
> purposes and to host one of our buildds. I have performed a test installation
> of openSUSE Tumbleweed on it.
> 
> Here's the partitioning scheme that is being used:
> 
> (parted) p
> Model: Virtio Block Device (virtblk)
> Disk /dev/vda: 42.9GB
> Sector size (logical/physical): 512B/512B
> Partition Table: msdos
> Disk Flags:
> 
> Number  Start   End     Size    Type     File system     Flags
>   1      1049kB  2097kB  1049kB  primary                  boot, prep, type=41
>   2      2097kB  2163MB  2161MB  primary  linux-swap(v1)  type=82
>   3      2163MB  18.9GB  16.7GB  primary  btrfs           type=83
>   4      18.9GB  42.9GB  24.0GB  primary  xfs             type=83
> 
> (parted)
> 
> Interestingly, /boot is part of the btrfs filesystem:
> 
> linux-mfl2:~ # mount | grep boot
> /dev/vda3 on /boot/grub2/powerpc-ieee1275 type btrfs (rw,relatime,space_cache,subvolid=261,subvol=/@/boot/grub2/powerpc-ieee1275)
> linux-mfl2:~ #

Do we have information about how it looks (e.g. is it Grub by default 
and then, where is it installed?) for a POWER8 machine with Debian 
Stretch (ppc64le) installed from an installer image?

If also working for ppc64 and powerpc architecture machines that way it 
could be straight-forward to use the same method (with respective 
partitioning schemes for Apple and IBM machines) there, too.

****

I'm currently updating my Xserve G4 from Wheezy over Jessie to Sid. From 
where I will install Grub. I thought it would be useful to first check 
if what I described in [1] for ppc64 will also work for powerpc with the 
"latest" Grub.

[1]: https://lists.debian.org/debian-powerpc/2017/09/msg00034.html

