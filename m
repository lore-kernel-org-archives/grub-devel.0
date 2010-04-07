Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzbkO-0005BE-Gu
	for mharc-grub-devel@gnu.org; Wed, 07 Apr 2010 16:21:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzbkL-0005Ak-Ny
	for grub-devel@gnu.org; Wed, 07 Apr 2010 16:21:09 -0400
Received: from [140.186.70.92] (port=48522 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzbkI-0005AQ-Oa
	for grub-devel@gnu.org; Wed, 07 Apr 2010 16:21:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1NzbkF-0007Bd-Lh
	for grub-devel@gnu.org; Wed, 07 Apr 2010 16:21:05 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:55671)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <nparhar@gmail.com>) id 1NzbkF-0007BW-Gz
	for grub-devel@gnu.org; Wed, 07 Apr 2010 16:21:03 -0400
Received: by pwi2 with SMTP id 2so1733266pwi.0
	for <grub-devel@gnu.org>; Wed, 07 Apr 2010 13:21:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=L0qDqVFKxbr6iOo39448O4ksJrVXiFcaHwEZi2XFhI4=;
	b=lwePnSHvydnaUDghFBl4VEYhFghh7J3CqXzxgtbJmUC2PBcXIUj4R6h6Pk72HPRcvo
	o8TYM7H8gltuM13yG4jTrG8N2Fx/D/lM7eHG2PFYMJFKKe7ff7KNYpr5Q34fGQzbNiOi
	4yr7Bzn2/9/YJOHKOghVXDTPfMYaff5PBrnhI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Z1KTu4LgkndKc3u2La1PXhbpUbcUqSozp1/QV3Rdj3gKqieOen6WWJ8V6RRXKNWHT/
	2EZqaAgLU/0qBl++hHwoyG4VNZP8stgaxA17ofLICDUukDOr26g/OUyfFFiRHIEboDhk
	W6Ft1G5OiGIcA7f0A6zIh8izAKJwohuLSmgXc=
MIME-Version: 1.0
Received: by 10.231.213.16 with HTTP; Wed, 7 Apr 2010 13:21:01 -0700 (PDT)
In-Reply-To: <4BBC5E39.7070007@gmail.com>
References: <d04e16b71002221540p5664441auc4b1deb61839ecfd@mail.gmail.com>
	<4BBC5E39.7070007@gmail.com>
Date: Wed, 7 Apr 2010 13:21:01 -0700
Received: by 10.140.57.7 with SMTP id f7mr8118517rva.201.1270671661810; Wed, 
	07 Apr 2010 13:21:01 -0700 (PDT)
Message-ID: <g2hd04e16b71004071321t2e249d7czeab9400ef428e337@mail.gmail.com>
From: Navdeep Parhar <nparhar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] grub + FreeBSD's loader(8) + ZFS root
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Apr 2010 20:21:10 -0000

2010/4/7 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Navdeep Parhar wrote:
>> Hello grub-devel,
>>
>> Right now it's not possible to boot using FreeBSD's loader(8) from a ZFS
>> root filesystem. =A0Grub doesn't indicate to the loader that there is a
>> ZFS root involved and consequently the loader fails to find the kernel.
>> The attached patch fixes this. =A0It does not affect those that boot the
>> kernel directly. =A0This is only for users that want to boot using
>> FreeBSD's loader.
>>
>> Why would you want to? =A0IMHO it is much simpler to boot indirectly usi=
ng
>> the loader because in that case grub does not have to deal with
>> device.hints, kernel modules, kFreeBSD.xxx style variables,
>> /boot/zfs/zpool.cache, etc. =A0As a FreeBSD user, I'm used to putting th=
is
>> information in the "normal" config files (/boot/loader.conf, device.hint=
s,
>> etc.) and not in a grub.cfg file. Grub only needs to know where the load=
er
>> is, nothing else:
>>
>> menuentry "FreeBSD 8" {
>> =A0 =A0 =A0 =A0search -s -l fbsd8
>> =A0 =A0 =A0 =A0kfreebsd -D /@/boot/zfsloader
>> }
>> (fbsd8 is the name of the ZFS root pool)
>>
>>
> Eternal chainloading isn't the way to go. It limits grub usefullness and
> scope and is to be used only when no alternative exists. In this case
> the right direction would be to make a small C module to parse boot(8)
> config or a shell script for 30_osprober.in to do the same job

Sure, chainloading doesn't have to be the preferred way of booting an
OS, but it shouldn't fail without a good reason either.  Right now
FreeBSD can be chainloaded from a UFS root but not from ZFS root.
That's all that I'm trying to fix here.  This patch doesn't imply that
chainloading is *the* way to load FreeBSD - just that it is a usable
alternate to direct loading, even from a ZFS root.

Regards,
Navdeep


