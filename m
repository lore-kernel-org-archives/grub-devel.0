Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vy6jl-0006T7-6a
	for mharc-grub-devel@gnu.org; Tue, 31 Dec 2013 16:20:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50712)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vy6jd-0006S0-H3
	for grub-devel@gnu.org; Tue, 31 Dec 2013 16:20:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vy6jX-0004bc-Hj
	for grub-devel@gnu.org; Tue, 31 Dec 2013 16:20:21 -0500
Received: from [50.115.112.57] (port=60669 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1Vy6jX-0004bV-9F
	for grub-devel@gnu.org; Tue, 31 Dec 2013 16:20:15 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:62259
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1Vy6jT-002Vmg-2p; Tue, 31 Dec 2013 14:20:11 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131231075048.GA16706@linux-dsax.tai.apac.novell.com>
Date: Tue, 31 Dec 2013 14:20:10 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <A9A83CCB-3F53-4C15-90D4-6F7B9AD5435B@colorremedies.com>
References: <52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<20131230101816.GA12355@linux-dsax.tai.apac.novell.com>
	<52C158EC.1030508@gmail.com>
	<CAA91j0VfXta+pQGDgOmBEBG=VO0qre--XnfsikY=gBO47eGSXw@mail.gmail.com>
	<20131231075048.GA16706@linux-dsax.tai.apac.novell.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 31 Dec 2013 21:20:27 -0000


On Dec 31, 2013, at 12:50 AM, Michael Chang <mchang@suse.com> wrote:

> On Mon, Dec 30, 2013 at 03:52:36PM +0400, Andrey Borzenkov wrote:
>> On Mon, Dec 30, 2013 at 3:28 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko
>> <phcoder@gmail.com> wrote:
>>> On 30.12.2013 11:18, Michael Chang wrote:
>>>> On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
>>>>>=20
>>>>> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> =
wrote:
>>>>>=20
>>>>>> Now I tend to agree that supporting config for snapshot booting
>>>>>> shouldn't be upstream's consideration due to it's compliexity and
>>>>>> dependency to system, Despite on this, I still like to ask : Did
>>>>>> upstream think about any patch trying to provide relative path =
support
>>>>>> for btrfs subvolume name or id's a worthy work or not?
>>>>>=20
>>>>> My vague recollection is that it did used to work this way before =
2.00, but maybe was unintended?
>>>>=20
>>>> It used to follow relative path of set-default volume, but was =
reverted
>>>> to always use absolute path of real root. It's similar to my =
question
>>>> but mine is to have a path intepretation per any subvolume set via
>>>> environment variable or so.
>>>>=20
>>>> It will work like this way.
>>>>=20
>>>> set btrfs_subvol=3D.snapshot_1
>>>> <All path intepretation by the .snapshot_1 subvolume ..>
>>>>=20
>>>> set btrfs_subvol=3D.snapshot_2
>>>> <All path intepretation by the .snapshot_2 subvolume ..>
>>>>=20
>>>> But this would bring ambiguous path back that I'm not sure a good =
idea
>>>> or not to have such feature.
>>>>=20
>>> No. Just add $btrfs_subvol into paths that you want modified.
>>=20
>> I do not think that even this is required. We already have
>> ${config_directory} so configuraton simply can be done relative to =
it.
>=20
> Thanks for pointing me this. I think we can try to figure out
> subvolume dynamically by combining it with ${prefix}. The script would
> look like this.
>=20
> regexp --set=3Dprefix_path "(/.*)" "$prefix"
> regexp --set=3Dconfig_directory_path "(/.*)" "$config_directory"
> regexp --set=3Dsubvol "(.*)$prefix_path" "$config_directory_path"
>=20
> if [ -n "$subvol" -a -d "$subvol" ]; then
>  rootflags=3D"rootflags=3Dsubvol=3D${subvol}"
> else
>  rootflags=3D""
>  subvol=3D""
> fi
>=20
> linux ${subvol}/boot/kernel $rootflags
> initrd ${subvol}/boot/initrd

Don't those last two lines hardwire a /boot directory? To me this =
implies /boot is assumed to be a directory on a Btrfs rootfs, and will =
be snapshot along with rootfs.

To keep /boot stable it seems it should either be in a boot subvolume so =
that it's separate from rootfs, or maybe even in the short term could be =
an e.g. ext4, partition.


Chris Murphy=

