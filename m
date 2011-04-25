Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QEDCA-0007RX-3r
	for mharc-grub-devel@gnu.org; Mon, 25 Apr 2011 00:14:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53170)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEDC8-0007QW-0l
	for grub-devel@gnu.org; Mon, 25 Apr 2011 00:14:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEDC6-0006g0-Vv
	for grub-devel@gnu.org; Mon, 25 Apr 2011 00:14:43 -0400
Received: from mail-pw0-f41.google.com ([209.85.160.41]:48720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QEDC6-0006fr-O2
	for grub-devel@gnu.org; Mon, 25 Apr 2011 00:14:42 -0400
Received: by pwi10 with SMTP id 10so1707989pwi.0
	for <grub-devel@gnu.org>; Sun, 24 Apr 2011 21:14:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=q/utOWJJaRq3CZkG+sv7feeNF7gU03oLypww5uEAGdU=;
	b=Zybcp0aGV8lKl29fxjRKeT1iXUay17l+x4/RZmKr8RGYbw6w16uBCM8+eRFyTgwzmq
	Gq9x+DHDeqlUJdHdLvAAi9Gve6uEo1d57SCkxo04Ni9E6Bm/zyY7qHY9SBDa4klC/vax
	lqmx1M8lTnbNU7A4ycc8lnbw88HIm3d5FBBrw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=K6WntnzjFvfa60onrDu1kZX3P3U6RF9RWFZrYnaKzw351qPy9fZRWHi5kdT7ygLviZ
	sYGLrUH6DTMIuSPTgI4/CIx4xCMA9go55J7I1AgDPu5VejTQ72c7tJ4I5+ghYIt27HeR
	W1Nr7VwQu/dTvou03lU1ril8IQn3EYvd1JeDc=
MIME-Version: 1.0
Received: by 10.68.23.74 with SMTP id k10mr5235077pbf.400.1303704880957; Sun,
	24 Apr 2011 21:14:40 -0700 (PDT)
Received: by 10.68.58.103 with HTTP; Sun, 24 Apr 2011 21:14:40 -0700 (PDT)
In-Reply-To: <4DA7EBF3.8090007@gmail.com>
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
	<4D9F38C9.3090203@gmail.com>
	<BANLkTimtBiZAf6D8P5RC=Mbwa_KFDbW2zA@mail.gmail.com>
	<4DA7EBF3.8090007@gmail.com>
Date: Mon, 25 Apr 2011 12:14:40 +0800
Message-ID: <BANLkTi=CB9Xc68Lp10ML8noTp7fVS0XJvw@mail.gmail.com>
Subject: Re: Grub2 EFI: Image loading from USB takes too long
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Mon, 25 Apr 2011 04:14:45 -0000

Hi,

This effects ALL fs since grub_disk_read will break it into 8192
blocks, regardless of what the upper fs asks. In burg, I add another
function to read the blocks directly and skip the cache, which results
in much faster reads for large continuous file.

2011/4/15 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 15.04.2011 04:45, Bean wrote:
>> Hi,
>>
>> I believe this is caused by the read algorithm of grub2. If the file
>> is continuous, grub legacy will read it in one pass, while grub2 will
>> break it up into small blocks, this will slow it down dramatically. I
>> haven't tested efi, but in bios mode, sometimes it takes twice as long
>> for grub2 to read the same file.
>>
> That's why I asked which fs it is. On an FS like ext2 or fat Both GRUBs
> are limited by the need of rereading indirect blocks or FAT chain (sure
> this can be aleviated by buffering and merging the nodes but neither
> GRUB Legacy nor GRUB2 does it). Currently it makes difference only on
> extent-based filesystems like ext, xfs or btrfs. I don't want to embark
> on adding another code path in grub_disk_read before having enough info
> to confirm this theory yet neither the original reporter nor the others
> answered which FS they conducted experiments on.
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean

