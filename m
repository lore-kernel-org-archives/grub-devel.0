Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgItr-000412-9Z
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 09:50:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgItk-000402-M4
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:50:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgItd-0003yV-AP
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:50:46 -0400
Received: from [199.232.76.173] (port=50366 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgItb-0003y1-A4
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:50:39 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:51924)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MgIta-0001cf-S1
	for grub-devel@gnu.org; Wed, 26 Aug 2009 09:50:39 -0400
Received: by pxi6 with SMTP id 6so71706pxi.27
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 06:50:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=D7U7Lpkj7GiAczA7Z1q2ByBbpMKH0E7kWJMbQGvQXbk=;
	b=aicElDObAmiL0auTLhkPtq8WchgwtMKNUJpmDWgWsTxYEMjjwZQGhbEKe8p/sElfJn
	HZZU9oMSHT/AK/9XQurBfeb6iu13UcLGHkrax3Kv1SBWP2qeSdOyceprc2YCTVMoTbQT
	WiwxLQCGgH5Ool/xsTyo2teQFmuIlag/v7TAg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Yx94x8gwtxf30TbzpAP8+AtIZx8zN5jFj2aXWQ2YreD4fAWlhMNKaFuAKYc5r70I0f
	uakjJOYQ7WoKHsSUlFi6zteJfln3EUjnJFghkK6F71QJzk7XsAKBPLLm7usjXWBvEhJb
	Q2RnRdjdjUTt3TODLhVH9TUEmHiAii+IQwmvs=
MIME-Version: 1.0
Received: by 10.140.170.7 with SMTP id s7mr3517641rve.53.1251294636662; Wed, 
	26 Aug 2009 06:50:36 -0700 (PDT)
In-Reply-To: <1188e7ea0908260631w44913d9fid0253a5132940b25@mail.gmail.com>
References: <1188e7ea0908260631w44913d9fid0253a5132940b25@mail.gmail.com>
Date: Wed, 26 Aug 2009 21:50:36 +0800
Message-ID: <ca0f59980908260650g280c5cbt534ed8b4d2f8a621@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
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
X-List-Received-Date: Wed, 26 Aug 2009 13:50:50 -0000

Hi,

I suppose you're using a hfs bootcd, which uses apple partition map.
Try adding the following modules when building grub64.efi:

apple hfs hfsplus

On Wed, Aug 26, 2009 at 9:31 PM, Shkarupa Xeniya<ksenks@gmail.com> wrote:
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
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


