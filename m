Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy46O-0004jg-T9
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 10:45:48 -0400
Received: from [140.186.70.92] (port=41154 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy46G-0004RB-1A
	for grub-devel@gnu.org; Tue, 21 Sep 2010 10:45:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oy45Z-0007Lj-Nt
	for grub-devel@gnu.org; Tue, 21 Sep 2010 10:44:59 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:49250)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oy45Z-0007LX-Gz
	for grub-devel@gnu.org; Tue, 21 Sep 2010 10:44:57 -0400
Received: by wwb24 with SMTP id 24so6525245wwb.30
	for <grub-devel@gnu.org>; Tue, 21 Sep 2010 07:44:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=xgS8O469KXONiRVyhz5C+eqHPlly/rc0PtOitBqEW4k=;
	b=Gq3WYo/qOC1PEPI97e9NngLCI+VuXLzOU4eecXJNduqdapjrWfZSpsGh7F1mhZs/pp
	1ERQB9FUk8NU3AB6SnA+nXsvHngYr238Twk5YMe5wMYxgWG2J38WAJpym4ITPcsoOIxr
	GV4a99YL6HxounjH7ExdpIPVz8RepUnUxuK54=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=uwzzhTjTBLR5mYa8LLBP5G3dob0dk3SKbRczeJuiGrns+XJAJEnWcHjW7K8L9oagT4
	ueXhueP7SHiqhITxW/nxxZLzumR58nvWoGuw9bn78f8f3vanuHe056oZC4WbaxIksP79
	GU93qz4av3nD/pPFmhCXMECL87ibA6wHueZ5Y=
Received: by 10.227.157.13 with SMTP id z13mr3392101wbw.184.1285080296604;
	Tue, 21 Sep 2010 07:44:56 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.69.209 with HTTP; Tue, 21 Sep 2010 07:41:08 -0700 (PDT)
In-Reply-To: <20100921133835.GN21862@riva.ucam.org>
References: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
	<4C98854C.6030002@zetam.org>
	<AANLkTinTYFrij1QiE95EXE+DT7AB7DUWeXdzvKeHGc3-@mail.gmail.com>
	<20100921133835.GN21862@riva.ucam.org>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 21 Sep 2010 20:11:08 +0530
Message-ID: <AANLkTi=kRt6QYZPEL1wh3NxAmYv6O5xzXyiUR5O2atNY@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 bzr mainline make error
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
X-List-Received-Date: Tue, 21 Sep 2010 14:45:46 -0000

On Tue, Sep 21, 2010 at 19:08, Colin Watson <cjwatson@ubuntu.com> wrote:
>
> All fixed, and I've tested an out-of-tree build of x86-64_efi now.
> Please try revision 2839.
>

Again the build (rev 2839) fails, but this time not due to gnulib

gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W
-I../../include -I../include  -DGRUB_MACHINE_EFI=3D1
-DGRUB_MACHINE=3DX86_64_EFI -nostdinc -isystem
/usr/lib/gcc/x86_64-unknown-linux-gnu/4.5.1/include
-DGRUB_FILE=3D\"bus/usb/usbhub.c\" -I. -I../../grub-core -I.. -I../..
-I../../include -I../include     -Os -Wall -W -Wshadow -Wpointer-arith
-Wmissing-prototypes -Wundef -Wstrict-prototypes -g
-fno-dwarf2-cfi-asm -m64 -mcmodel=3Dlarge -mno-red-zone
-fno-stack-protector -mno-stack-arg-probe -Werror
-ffreestanding   -MT bus/usb/usb_module-usbhub.o -MD -MP -MF
bus/usb/.deps-core/usb_module-usbhub.Tpo -c -o
bus/usb/usb_module-usbhub.o `test -f 'bus/usb/usbhub.c' || echo
'../../grub-core/'`bus/usb/usbhub.c
cc1: warnings being treated as errors
../../grub-core/bus/usb/usbhub.c: In function =E2=80=98poll_nonroot_hub=E2=
=80=99:
../../grub-core/bus/usb/usbhub.c:323:11: error: comparison between
=E2=80=98grub_err_t=E2=80=99 and =E2=80=98enum <anonymous>=E2=80=99
make[3]: *** [bus/usb/usb_module-usbhub.o] Error 1
make[3]: Leaving directory
`/home/keshav_pr/Desktop/grub2-efi/grub2-efi/src/grub2_1/BUILD_x86_64/grub-=
core'
make[2]: *** [all] Error 2
make[2]: Leaving directory
`/home/keshav_pr/Desktop/grub2-efi/grub2-efi/src/grub2_1/BUILD_x86_64/grub-=
core'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory
`/home/keshav_pr/Desktop/grub2-efi/grub2-efi/src/grub2_1/BUILD_x86_64'
make: *** [all] Error 2
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>

Regards.

Keshav

