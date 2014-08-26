Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XM8k1-0005JB-Cc
	for mharc-grub-devel@gnu.org; Tue, 26 Aug 2014 00:52:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39431)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XM8jy-0005IM-GJ
	for grub-devel@gnu.org; Tue, 26 Aug 2014 00:52:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XM8jx-0000XK-8S
	for grub-devel@gnu.org; Tue, 26 Aug 2014 00:52:18 -0400
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:63739)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XM8jx-0000W5-0f
	for grub-devel@gnu.org; Tue, 26 Aug 2014 00:52:17 -0400
Received: by mail-la0-f46.google.com with SMTP id b8so14340804lan.19
	for <grub-devel@gnu.org>; Mon, 25 Aug 2014 21:52:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=8vLysDj0IZ5urECBfIHrxc43U9LwZyYNuU7p5Ph+5sA=;
	b=Rzil2O89BVGT67L1WNm7JD675W49o3Ewh0FdQ+ngchI7AWPWTo9HtOGWeQC1f2kdnH
	kZB8xcsvrBkI7VYJjHdw33DLnb32mb+WRCgJ1Ysu2WFA2x4ChRewRxXSEiQjGx/9aEFW
	7sFile4Nghpt+LCA1AO5d/cvYhpHXDZ+1qQ/uClnmkYRY5VG5d2U3Y8IySGgEJadpocU
	9b4q2CwpuVZy1gIAZHt36XXWBRKRHomYUXhNTorLNAmqkDLGE1Wc/o25vpdMhNpD9ue8
	Twsj6nxbEjyF/NTax3MMPBVOM4ehbvhqT9u6TlLlq98e2W496RznVh0uJftm/NFirVL3
	Zimg==
MIME-Version: 1.0
X-Received: by 10.112.135.230 with SMTP id pv6mr150401lbb.105.1409028735205;
	Mon, 25 Aug 2014 21:52:15 -0700 (PDT)
Received: by 10.112.123.212 with HTTP; Mon, 25 Aug 2014 21:52:15 -0700 (PDT)
In-Reply-To: <20140825222907.GA22063@riva.ucam.org>
References: <20140825222907.GA22063@riva.ucam.org>
Date: Tue, 26 Aug 2014 08:52:15 +0400
Message-ID: <CAA91j0VwwNrjc4Tjzyx=NUqyXU0-AJge_FEeLiPMWk4auy2utw@mail.gmail.com>
Subject: Re: mips-arc build failure on xz_decompress.img
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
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
X-List-Received-Date: Tue, 26 Aug 2014 04:52:20 -0000

On Tue, Aug 26, 2014 at 2:29 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> I tried to enable the mips-arc platform in Debian.  When test-building,
> I first ran into a GCC uninitialised warning (promoted to an error by
> -Werror), which I fixed in
> http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dcommitdiff;h=3D1de3a=
48098053aaebd35232bd73e3ce3f3fdf51c.
> Following that, I get:
>
>   if test x0 =3D x1; then   ../grub-macho2img xz_decompress.image xz_deco=
mpress.img; else   objcopy  -O binary  --strip-unneeded -R .note -R .commen=
t -R .note.gnu.build-id -R .reginfo -R .rel.dyn -R .note.gnu.gold-version x=
z_decompress.image xz_decompress.img; fi
>   BFD: Warning: Writing section `.text' to huge (ie negative) file offset=
 0x87cfff48.
>   BFD: Warning: Writing section `.rodata' to huge (ie negative) file offs=
et 0x87d027b8.
>   BFD: Warning: Writing section `.data.rel.ro' to huge (ie negative) file=
 offset 0x87d02834.
>   BFD: Warning: Writing section `.data' to huge (ie negative) file offset=
 0x87d02898.
>   BFD: Warning: Writing section `.got' to huge (ie negative) file offset =
0x87d028a8.
>   objcopy:xz_decompress.img[.text]: File truncated
>   Makefile:41738: recipe for target 'xz_decompress.img' failed
>   make[5]: *** [xz_decompress.img] Error 1
>
> Any idea what's going on here?  Let me know if I need to provide more
> information.
>


Looks similar to
http://www.linux-mips.org/archives/linux-mips/2006-06/msg00028.html.

