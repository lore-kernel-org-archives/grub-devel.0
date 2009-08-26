Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgJ02-0005NA-T2
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 09:57:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgIzt-0005Jc-B8
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:57:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgIzn-0005HD-J4
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:57:08 -0400
Received: from [199.232.76.173] (port=53953 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgIzk-0005Gk-Nr
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:57:00 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:33802)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MgIzk-0002b2-54
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:57:00 -0400
Received: by bwz22 with SMTP id 22so166616bwz.42
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 06:56:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5qGjzQph2taRnFmIPAHmEKYDCFO6yGKFjQYTTLUZv2o=;
	b=sRZxg/e53azHbnoae211zPriC9XUWzwRmgywLiDUlUoeSTIYvxPDsDquc5EPi6lQza
	c6UdWxqglYet6plVo3DSXWN8btNq2r67Ip1CyQnIgZWCi3KxvLO1bKOZ4cjHovWFh2dC
	lJEcbhhqeRoN0ORdEAOU78h+sLzDY60E8EhHs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=T6dzXmuGjDhFWqNIOk/i0vCaJezKu/ESsxt9AwCIxL8BqmW6G5w5r1KvZA2fBL9ytr
	WIbpAFjEazS8iA/hswRQCG+OfFtG227rMM3jeYUU8tC/1O3lv071hSWksabjIOFgqAlx
	xYdfQoM2B4peCN9NtuEvW/+yK1XssAL/mH+1Y=
MIME-Version: 1.0
Received: by 10.204.18.145 with SMTP id w17mr2304608bka.42.1251295017395; Wed, 
	26 Aug 2009 06:56:57 -0700 (PDT)
In-Reply-To: <1188e7ea0908260631w44913d9fid0253a5132940b25@mail.gmail.com>
References: <1188e7ea0908260631w44913d9fid0253a5132940b25@mail.gmail.com>
Date: Wed, 26 Aug 2009 15:56:57 +0200
Message-ID: <d7ead6de0908260656ha3c12bev747f549335bfbce3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot XServe 2.1 from Grub2 on bootable CD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Aug 2009 13:57:10 -0000

On Wed, Aug 26, 2009 at 3:31 PM, Shkarupa Xeniya<ksenks@gmail.com> wrote:
> I want to install linux on XServe 2.1 using grub2 as bootloader.
>
> I created bootable CD and blessed directory with grub64.efi in it on CD.
>
> XServe can boot from grub64.efi and show grub prompt. Problem is grub can
> not detect data on CD.
>
> Grub output:
>
> grub> ls
>
> (hd0) (hd1) (hd1,5) (hd1,4) (hd1,3) (hd1,2) (hd1,1)
>
> grub> ls -l
>
> Device hd0: Partition table
>
> Device hd1: Partition table
>
> =A0=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,5: Unknown filesystem
>
> =A0=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,4: Filesystem type ext2, Lab=
el /, Last
> modification...
>
> =A0=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,3: Filesystem type ext2, Lab=
el /boot1, Last
> modification...
>
> =A0=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,2: Filesystem type hfsplus, =
Last
> modification...
>
> =A0=A0 =A0 =A0 =A0 =A0 =A0 =A0 Partition hd1,1: Filesystem type fat, UUID=
 ...
>
> grub> ls (hd0)/
>
> error: unknown filesystem
>
> Question: Does grub work with Apple Partition Map? Or in other words: wha=
t
> modules need to include to grub detect data from bootable Mac OS CD?
You need apple.mod.
>
> PS: I try to use hybrid CD, grub2 detects them as ISO9660 can see data on
> them. But XServe doesn't detect hybrid CD as bootable. Any help will be
> appreciated.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


