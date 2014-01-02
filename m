Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vyaee-0002GY-IB
	for mharc-grub-devel@gnu.org; Thu, 02 Jan 2014 00:17:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vyaeb-0002Fy-1y
	for grub-devel@gnu.org; Thu, 02 Jan 2014 00:17:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VyaeZ-0000MH-Nu
	for grub-devel@gnu.org; Thu, 02 Jan 2014 00:17:08 -0500
Received: from mail-ie0-x234.google.com ([2607:f8b0:4001:c03::234]:44642)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VyaeZ-0000MC-Iy
	for grub-devel@gnu.org; Thu, 02 Jan 2014 00:17:07 -0500
Received: by mail-ie0-f180.google.com with SMTP id tp5so14349092ieb.39
	for <grub-devel@gnu.org>; Wed, 01 Jan 2014 21:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=yCbrCrN0wL16p8i29s22KCksbjs6evh2qyPuWdV+NHE=;
	b=lj/dGfnExx/tTKDIcAK/9tZjqBqdh2YYMsBlIXEvdFWCMAFSgDsJE2lxgmzs+6dUGQ
	G6JbIPdD5x4/1FlKcJdQDRhAyAdkrY994hVy6CljhEEV9aNX7AIZ1nUwmyG6yl719qtS
	ChthTs3Q+rXzEhW6NS7LycrDrJnZkp+lBScwlavKp7EODZ9CAFLM1ObdWiGi4dQjMrz7
	K3DWCKLfPrJAwR0/6SmKGseX83ad+ru0TIdWKA5hcj0wMlx01z6N3zWtNNKQf9PSY320
	4LUQKC9DGycg3QVsrKiVQmv/VJ9aqFyVYcC5PLELVQIeCkwb8ZfofftvbuQX4iQnOgxY
	+f/A==
MIME-Version: 1.0
X-Received: by 10.50.117.5 with SMTP id ka5mr56678007igb.3.1388639826776; Wed,
	01 Jan 2014 21:17:06 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Wed, 1 Jan 2014 21:17:06 -0800 (PST)
In-Reply-To: <A9A83CCB-3F53-4C15-90D4-6F7B9AD5435B@colorremedies.com>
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
	<A9A83CCB-3F53-4C15-90D4-6F7B9AD5435B@colorremedies.com>
Date: Thu, 2 Jan 2014 13:17:06 +0800
X-Google-Sender-Auth: Q1JlSFtQLd_Drh2qQLC3uK1HtOA
Message-ID: <CAOx4COWjCAWbGyq3=miMArgfq67CF_kAJhbzj_80gB1XWZ1FxA@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::234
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
X-List-Received-Date: Thu, 02 Jan 2014 05:17:10 -0000

2014/1/1 Chris Murphy <lists@colorremedies.com>:
>
> On Dec 31, 2013, at 12:50 AM, Michael Chang <mchang@suse.com> wrote:
>
>> On Mon, Dec 30, 2013 at 03:52:36PM +0400, Andrey Borzenkov wrote:
>>> On Mon, Dec 30, 2013 at 3:28 PM, Vladimir '=F6-coder/phcoder' Serbinenk=
o
>>> <phcoder@gmail.com> wrote:
>>>> On 30.12.2013 11:18, Michael Chang wrote:
>>>>> On Mon, Dec 23, 2013 at 08:43:34PM -0700, Chris Murphy wrote:
>>>>>>
>>>>>> On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:
>>>>>>
>>>>>>> Now I tend to agree that supporting config for snapshot booting
>>>>>>> shouldn't be upstream's consideration due to it's compliexity and
>>>>>>> dependency to system, Despite on this, I still like to ask : Did
>>>>>>> upstream think about any patch trying to provide relative path supp=
ort
>>>>>>> for btrfs subvolume name or id's a worthy work or not?
>>>>>>
>>>>>> My vague recollection is that it did used to work this way before 2.=
00, but maybe was unintended?
>>>>>
>>>>> It used to follow relative path of set-default volume, but was revert=
ed
>>>>> to always use absolute path of real root. It's similar to my question
>>>>> but mine is to have a path intepretation per any subvolume set via
>>>>> environment variable or so.
>>>>>
>>>>> It will work like this way.
>>>>>
>>>>> set btrfs_subvol=3D.snapshot_1
>>>>> <All path intepretation by the .snapshot_1 subvolume ..>
>>>>>
>>>>> set btrfs_subvol=3D.snapshot_2
>>>>> <All path intepretation by the .snapshot_2 subvolume ..>
>>>>>
>>>>> But this would bring ambiguous path back that I'm not sure a good ide=
a
>>>>> or not to have such feature.
>>>>>
>>>> No. Just add $btrfs_subvol into paths that you want modified.
>>>
>>> I do not think that even this is required. We already have
>>> ${config_directory} so configuraton simply can be done relative to it.
>>
>> Thanks for pointing me this. I think we can try to figure out
>> subvolume dynamically by combining it with ${prefix}. The script would
>> look like this.
>>
>> regexp --set=3Dprefix_path "(/.*)" "$prefix"
>> regexp --set=3Dconfig_directory_path "(/.*)" "$config_directory"
>> regexp --set=3Dsubvol "(.*)$prefix_path" "$config_directory_path"
>>
>> if [ -n "$subvol" -a -d "$subvol" ]; then
>>  rootflags=3D"rootflags=3Dsubvol=3D${subvol}"
>> else
>>  rootflags=3D""
>>  subvol=3D""
>> fi
>>
>> linux ${subvol}/boot/kernel $rootflags
>> initrd ${subvol}/boot/initrd
>
> Don't those last two lines hardwire a /boot directory? To me this implies=
 /boot is assumed to be a directory on a Btrfs rootfs, and will be snapshot=
 along with rootfs.
>
> To keep /boot stable it seems it should either be in a boot subvolume so =
that it's separate from rootfs, or maybe even in the short term could be an=
 e.g. ext4, partition.

We snapshot /boot for kernel and initrd, otherwise the rollback would
encounter problem of incompatible userland and kernel/kernel modules.
And we need the ability to rollback them in terms of usefulness.

Regards,
Michael

>
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

