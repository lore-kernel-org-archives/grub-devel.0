Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McDdU-0000pe-Mg
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2009 03:25:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McDdS-0000pY-Ht
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:25:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McDdO-0000pM-6X
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:25:06 -0400
Received: from [199.232.76.173] (port=37344 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McDdO-0000pJ-1J
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:25:02 -0400
Received: from mx20.gnu.org ([199.232.41.8]:47753)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <blusseau@zetam.org>) id 1McDdN-0002IB-7n
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:25:01 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1McDdK-0004fI-Ua
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:24:59 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 1549C4C8113
	for <grub-devel@gnu.org>; Sat, 15 Aug 2009 09:24:53 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id C1D794C80D2
	for <grub-devel@gnu.org>; Sat, 15 Aug 2009 09:24:50 +0200 (CEST)
Message-Id: <0A94656C-D942-4506-ABE0-D3C422A8B333@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1250286908.8137.61.camel@mj>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 15 Aug 2009 09:24:53 +0200
References: <CC8519A0-7C50-49A5-8682-5046A23F0689@zetam.org>
	<1248932253.19712.20.camel@ct>
	<d7ead6de0907300257q70e102edufc70d1db61f7fb56@mail.gmail.com>
	<1250144693.2352.36.camel@ct> <1250286908.8137.61.camel@mj>
X-Mailer: Apple Mail (2.935.3)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Patch to compile boot.img properly on OSX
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
X-List-Received-Date: Sat, 15 Aug 2009 07:25:06 -0000


Le 14 ao=FBt 09 =E0 23:55, Pavel Roskin a =E9crit :

> On Thu, 2009-08-13 at 02:24 -0400, Pavel Roskin wrote:
>
>>> Since Yves is interested perhaps he could do the "dirty job" of
>>> applying repetitive fixes and testing different images? And submit a
>>> patch then?
>>
>> Fine with me.
>
> I have fixed the *.img files other than kernel.img, but there is =20
> still a
> lot of APPLE_CC in other *.S files, so there is enough work for =20
> everyone
> interested.
>
> Fixings lnxboot.S wasn't exactly trivial.
>
> By the way, it should be possible to remove -static from
> TARGET_IMG_CFLAGS if some data labels in lnxboot.S are also marked
> local.  That's a good thing since my Darwin cross-compiler fails
> silently with -static trying to link kernel.exec.  But I'd like to
> understand it better first.

I will try to remove apple specific declarations with the LOCAL macro =20=

in others files like:

./commands/i386/pc/drivemap_int13h.S
./kern/i386/pc/startup.S
./kern/i386/qemu/startup.S
./loader/i386/linux_trampoline.S
./loader/i386/xnu_helper.S
./mmap/i386/pc/mmap_helper.S

and send the patch on the ML for testing.

Regards,
Yves=


