Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q70WT-0005nc-JO
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 03:17:57 -0400
Received: from [140.186.70.92] (port=54743 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q70WP-0005it-Ip
	for grub-devel@gnu.org; Tue, 05 Apr 2011 03:17:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Q70WO-0002P3-9K
	for grub-devel@gnu.org; Tue, 05 Apr 2011 03:17:53 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49798)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Q70WO-0002NL-4q
	for grub-devel@gnu.org; Tue, 05 Apr 2011 03:17:52 -0400
Received: by fxm18 with SMTP id 18so99189fxm.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 00:17:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=umMZ/7XB4ZmfEiHQCwlqF3MjpNLscNkKKlqe9XrvW0Y=;
	b=SZ3/6adOkQH8Nk8e9Ti6jt9j2axA3V66MS51PMStopqNONCZY4AEEnIknXrxp2pF7d
	e3i5g60OMS89Bou8xfHfJ+JUfWD8Sg/LX9sjkiyLFYu7y3fhtTdPp6sJf+/m0udX45p9
	7ypAlXdgUcwewPP/I9I/Y6NSrKKJrmZy0hAVY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=hnyf/zh+G0ox4ijl+zZl9spa5XlXhaKqaK1CDReHvcqAZ8fh8kWFJmyMLHBcDrlCMp
	ulIBOIak3KX/FP9J66/q4NQQ4mm6nxF7VjmiHtZU6H58KAnGNOyl8+dKNxErSOM5H1h2
	vyOOkwqPacPPcNjFCLXQ62L0l6YRrIS1vW2Zs=
Received: by 10.223.9.137 with SMTP id l9mr1569086fal.25.1301987870164; Tue,
	05 Apr 2011 00:17:50 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.71.203 with HTTP; Tue, 5 Apr 2011 00:17:30 -0700 (PDT)
In-Reply-To: <620C372B-B2A3-40DE-BA70-2475DF052A89@oracle.com>
References: <202218.1487.qm@web120001.mail.ne1.yahoo.com>
	<620C372B-B2A3-40DE-BA70-2475DF052A89@oracle.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 5 Apr 2011 12:47:30 +0530
Message-ID: <BANLkTim+kOePQw9+ZdXCjLCo1am03C7Zjg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Subject: Re: Grub2 EFI: Image loading from USB takes too long
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Apr 2011 07:17:55 -0000

On Tue, Apr 5, 2011 at 12:02, Seth Goldberg <seth.goldberg@oracle.com> wrot=
e:
> It's not just USB. =C2=A0Loading large files via UEFI with GRUB2 takes an=
 extremely long time. =C2=A0One of the things phcoder suggested was changin=
g the cache size, which you've done. =C2=A0Od love to see a larger cache co=
mmitted to the trunk so UEFI platforms can benefit when large files need to=
 be read by GRUB2 (assuming no other side effects)!
>
> =C2=A0--S
>
> On Apr 4, 2011, at 10:33 PM, Aravind Srinivasan <aravind_s_873@yahoo.com>=
 wrote:
>
>>
>> Hi,
>>
>> I am trying Grub2 EFI - this is on a custom platform. On 1.99-rc1, compa=
red to
>> Legacy grub, loading image, in particular initrd image from a USB takes =
a very
>> long. =C2=A0Our initrd image is about 160M and it is taking about 2 mins=
 to load this
>> image. Turning on "set debug=3Dall" in the grub.cfg file, I see that all=
 the time
>> is being spent in reading the USB. Looking at the source, I think the is=
sue is
>> the value set for GRUB_DISK_CACHE_SIZE in include/grub/disk.h
>> Currently this is what it is set to:
>>
>> include/grub/disk.h
>> <snip>
>> /* The size of a disk cache in sector units. =C2=A0*/
>> #define GRUB_DISK_CACHE_SIZE =C2=A0 8
>> #define GRUB_DISK_CACHE_BITS =C2=A0 3
>> <snip>
>>
>> I tried changing this value to 8192 - and the time it took to load the s=
ame
>> image came down to 10 secs !
>> /* The size of a disk cache in sector units. =C2=A0*/
>> #define GRUB_DISK_CACHE_SIZE =C2=A0 8192
>> #define GRUB_DISK_CACHE_BITS =C2=A0 13
>>
>> I am not sure of the reason for setting the cache size to a low value an=
d any
>> possible issues in increasing this size. Appreciate any input on this.
>>
>> Thanks,
>> -Aravind
>> Insert mode
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

I can confirm that grub2 x86_64-efi is very slow in loading initramfs
files. I did my testing in VirtualBox 4.0.4 (VBox patched OVMF, quite
old compared to updated OVMF) using an iso mounted in a virtual SATA
AHCI CD drive and 1 GiB RAM alloted to the virtual machine. Intel VT
extension was enabled. In a crude benchmarking using s top watch, the
time between selection of menuentry to seeing the kernel boot messages
is approx 4 minutes (236 seconds) measured using a stop watch. I have
not yet tested with an updated ovmf in qemu or in duet. I guess
accessing from HDDs is faster in UEFI systems. Its the CDs and USB
which seem to take a lot of time.

The kernel loaded by grub2 during the test and the initramfs can be
downloaded from

ftp://ftp.archlinux.org/iso/archboot/2011.02/boot/vm64  - kernel (lzma
compressed)
ftp://ftp.archlinux.org/iso/archboot/2011.02/boot/initrd64.img  -
initramfs (lzma -9 compressed cpio archive).

Regards.

Keshav

