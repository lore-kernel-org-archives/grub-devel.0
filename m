Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RScZj-0000sR-6B
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2011 17:42:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:54109)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RScZh-0000sL-0Q
	for grub-devel@gnu.org; Mon, 21 Nov 2011 17:42:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RScZf-0002UT-Kq
	for grub-devel@gnu.org; Mon, 21 Nov 2011 17:42:52 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:63309)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RScZf-0002UG-HZ
	for grub-devel@gnu.org; Mon, 21 Nov 2011 17:42:51 -0500
Received: by vbbfq11 with SMTP id fq11so3648896vbb.0
	for <grub-devel@gnu.org>; Mon, 21 Nov 2011 14:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=p35OK4XfOB7+GKtDAzCcB7NKpx7jI7qLlejIoEw2vA0=;
	b=UP7CqfCKnPUGAoHLyl5CahId60J+TGM3n0H9pn1LmshXVRdq8h+QtU4l4WeDVzbcv/
	W16mKxIXt+5x8YIOieR2WVFHq3mUIY6OSbcvjCt+yTa/70kB63/cllv63sUIP9wucoM0
	M3SU7q2bXlB8tK6L5ozuUjhnr0eKJz9V8NJyE=
MIME-Version: 1.0
Received: by 10.182.69.52 with SMTP id b20mr3497179obu.58.1321915370576; Mon,
	21 Nov 2011 14:42:50 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Mon, 21 Nov 2011 14:42:50 -0800 (PST)
In-Reply-To: <CAAJw_ZuGatCtonAupxTRzAjr+9+rqSrh8gsMXPiE2TemWSA3pg@mail.gmail.com>
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
	<4EC14160.5020404@gmail.com>
	<CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>
	<4EC458D4.2090602@gmail.com>
	<CAAJw_ZucPUZA-r4uD7TzWSYzQhZfDTQ20JRReZVJP=jMf2keTA@mail.gmail.com>
	<4EC4DE5B.4000405@gmail.com>
	<CAAJw_ZvyjKhrwecUHyPb2y=q9P2se_D7Y2PypZJ-wUozT9B6jA@mail.gmail.com>
	<4EC53322.2070805@gmail.com>
	<CAAJw_ZuCWGiY5j-kM12uBeRcjve2mnreJ2cAUx0KFT7A=WBqew@mail.gmail.com>
	<4EC5376B.2000908@gmail.com>
	<CAAJw_ZvKvyXKs7e572Po5YmbLCEVMkHtkjTjQQv2=Y0x7vM25A@mail.gmail.com>
	<4EC549C2.7090701@gmail.com>
	<CAAJw_Zu-qa9zyFTkNKH8fTuHpTVHbkM5-gtPooF7L_brWwoyeg@mail.gmail.com>
	<4EC54FA4.4070303@gmail.com>
	<CAAJw_ZsE-x34yMw4L39v7d7BOdohpOMmgRxGfptEc7w+ci7okA@mail.gmail.com>
	<4EC55D48.5090108@gmail.com>
	<CAAJw_ZuyR+RrmE=2qbZHbEVu_OuyBD91RWpifbkxZrTD60tYwQ@mail.gmail.com>
	<CAAJw_ZuGatCtonAupxTRzAjr+9+rqSrh8gsMXPiE2TemWSA3pg@mail.gmail.com>
Date: Tue, 22 Nov 2011 06:42:50 +0800
Message-ID: <CAAJw_ZvD03qH9Wf-swWGW0hS9rHV7ZFTasAw0enqFjhocz7C-g@mail.gmail.com>
Subject: Fwd: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Mon, 21 Nov 2011 22:42:54 -0000

On Mon, Nov 21, 2011 at 3:32 PM, Jeff Chua <jeff.chua.linux@gmail.com> wrot=
e:
> 2011/11/18 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
>> Couly you try to find out the exact revision?
>
> Vladimir, the source that works for is at rev 3586.
>
>> It doesn't make any sense since there files modified since Nov 14 are
>> always compiled as 32-bit
>
> I checked further. When I ran the compiled 64-bit grub-install on an
> SD card, the SD booted fine. The same grub-install doesn't work my
> /dev/sda.

I zeroed into this problem and it's repeatable. It's the partition
table + reiserfs. Works fine except when the disk partition contains 2 or m=
ore
physical partitions and an extended partitions.

Use fdisk to create the following partitions:

1) create physical partition 1. 10MB
2) create physical partition 2. 10MB
3) create extended partition using the remaining space
4) create logical partition 5 using the remaining space
5) mkreiserfs on partition 5, mount and grub2 on it
6) reboot and it hangs


Works if:
1) Partition 1 removed or
2) use non-reiserfs for partition 5

Here's my partitions ...

Disk /dev/sda: 274.9 GB, 274877906944 bytes
   Device Boot      Start         End      Blocks   Id  System
/dev/sda1            2048       22527       10240   83  Linux
/dev/sda2           22528       43007       10240   83  Linux
/dev/sda3           43008   536870911   268413952    5  Extended
/dev/sda5           45056   536870911   268412928   83  Linux


Thanks,
Jeff

