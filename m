Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMKn6-00005i-8F
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 11:03:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45920)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMKmy-000057-Tq
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:02:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMKmt-00063i-LY
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:02:52 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:55046)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMKmt-00063d-FA
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:02:47 -0400
Received: by qam2 with SMTP id 2so1756429qam.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 08:02:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=RGOVc5EOtQ7YC3WU313hJp5dOOAPDenqDmEqvNf0SWU=;
	b=bzMabZiHJGGy8MMP4K438cnulC/Y+i2Ma/bmQW7mTsy+5lrgtiIizdPKFEqrxTTY7e
	nkl/Q2oSm90gxYBJJNbmWT2Dz5L6DaNvO1ZoCESI01hMOYOr+In5smKehZoPVGadlDlt
	+SNpmzaxwr3LH9XJOItxV3fSQhgxCrTk5FrhajwYVI9KLjKcjPiML+YU8f8Qs6WWHcnW
	8jXNTMwqgqSifMDxmm1VkKpJj5lsD5nNPrBoG5DWsayyzdTsJjybWl8u0YXqesxiaEdZ
	ZSwGcDksVZ+VVzBStsBItKerASZYAlsYLbUnuNboGU/4xwkboVvdWkYU8Q0NFljqB7PJ
	ZXyg==
MIME-Version: 1.0
Received: by 10.224.182.75 with SMTP id cb11mr10639848qab.26.1335193365778;
	Mon, 23 Apr 2012 08:02:45 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 08:02:45 -0700 (PDT)
In-Reply-To: <20120423142543.GD31280@omroep.nl>
References: <20120423131942.GB31280@omroep.nl> <4F95607A.8070300@kiilerich.com>
	<20120423142543.GD31280@omroep.nl>
Date: Mon, 23 Apr 2012 23:02:45 +0800
Message-ID: <CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
Subject: Re: grub2 md-linear unsupported?
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Mon, 23 Apr 2012 15:02:59 -0000

Hi,

I believe it only support raid level 0/1/4/5/6/10. It's easy to add
linear support, but i guess grub2 is currently in frozen state so you
might need to wait a bit.

On Mon, Apr 23, 2012 at 10:25 PM, Leo Baltus
<Leo.Baltus+grub2@tech.omroep.nl> wrote:
> Op 23/04/2012 om 16:00:26 +0200, schreef Mads Kiilerich:
>> On 04/23/2012 03:19 PM, Leo Baltus wrote:
>> >Hi,
>> >
>> >I just tested with grub2-1.99-13 (fedora16) on an md-device with raid-
>> >level 'linear'.
>> >
>> >On grub2-install is says:
>>
>> Exactly which full command is it that fails?
>
> Im am working from a busybox shell, prepare my disk, mount on /mnt,
> polulate it with rsync, bind mount dev on it and do
>
> =A0 =A0 =A0 =A0chroot /mnt grub2-install /dev/sda
>>
>> What do you have in /boot/grub2/device.map?
>>
>
> I'm not using a device.map
>
>>
>> >error: unsupported RAID level: -1.
>> >/sbin/grub2-probe: error: no such disk.
>> >Auto-detection of a filesystem of /dev/md0 failed.
>> >
>> >Is this really unsupported?
>> >
>>
>
> --
> Leo Baltus, internetbeheerder =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 /\
> NPO ICT Internet Services =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0/NPO/\
> Sumatralaan 45, 1217 GP Hilversum, Filmcentrum, west \ =A0/\/
> beheer@omroep.nl, 035-6773555 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 \/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Best wishes
Bean

