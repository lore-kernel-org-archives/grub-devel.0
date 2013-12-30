Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxSr4-0001tz-JG
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 21:45:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57516)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxSqz-0001tq-0n
	for grub-devel@gnu.org; Sun, 29 Dec 2013 21:45:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxSqt-0006fX-7Z
	for grub-devel@gnu.org; Sun, 29 Dec 2013 21:45:16 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:39506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxSqs-0006et-VG
	for grub-devel@gnu.org; Sun, 29 Dec 2013 21:45:11 -0500
Received: by mail-lb0-f181.google.com with SMTP id q8so5198067lbi.26
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 18:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:cc:date:in-reply-to:references
	:content-type:mime-version:content-transfer-encoding;
	bh=L3M8LeV+Tr+bTrz8ZJfH/pPy8zjv+zj+3fRWgYrArN0=;
	b=ke+p0KnS5/Ay2bos4ocQ01Shk+15AKNXTptRdEHgM3gXi/eev2fnGA/icfW/HbZkWC
	Yb8X4SocWfiDBbQPmOSEBOjZFDm1u87JYqUMc0GKc45E0ngZYlrCq8Q/WUPvI/zCLYCI
	wgoziAhPyTBoN2IVlLbatvJ8+NbmE9zcgzcgpnry9QMuU7YIsnX8xCM74yrVj9Od7Drt
	ZQeuS5zf8I9g0z4QrkTCC5xxwPhNUiUmw39UU+Qa/FUA8Pk5oQu01h2pqDdXTA1un1ln
	D8UwvWeHvl5vqGfoC72FzUNHllfiCPBUIIt1VGGucXqTGl49GHeac7Ohhi82igyHEi4n
	W9mw==
X-Received: by 10.112.157.194 with SMTP id wo2mr190022lbb.78.1388371509518;
	Sun, 29 Dec 2013 18:45:09 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	y11sm26775799lbm.13.2013.12.29.18.45.08 for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 29 Dec 2013 18:45:09 -0800 (PST)
Message-ID: <1388371508.918.122.camel@opensuse.site>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Date: Mon, 30 Dec 2013 06:45:08 +0400
In-Reply-To: <20131230004008.GD29433@bivouac.eciton.net>
References: <1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
	<CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
	<1388325687.918.107.camel@opensuse.site>
	<CAF7UmSwS9ZnSGYXxcnTBg_EADGAhuY5zw7gS04xPVJCeXTbWWQ@mail.gmail.com>
	<1388343810.918.120.camel@opensuse.site>
	<20131230004008.GD29433@bivouac.eciton.net>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::235
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 30 Dec 2013 02:45:21 -0000

В Пн, 30/12/2013 в 00:40 +0000, Leif Lindholm пишет:
> On Sun, Dec 29, 2013 at 11:03:30PM +0400, Andrey Borzenkov wrote:
> > В Вс, 29/12/2013 в 18:12 +0000, Leif Lindholm пишет:
> > > On 29 December 2013 14:01, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> > > >> On arm64_efi stripflags obviously.
> > > >
> > > > Yes, this works (i.e. - grub-mkimage does not fail). Of course, module
> > > > relocation happens at run time and I do not have hardware or software to
> > > > test it - could you do it? You can download RPM here:
> > > >
> > > > https://api.opensuse.org/build/home:arvidjaar:grub2-next:ARM/openSUSE_Factory/aarch64/grub2/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm
> > > 
> > > Unfortunately, this link appears to require authentication.
> > > 
> > 
> > Sorry.
> > 
> > https://dl.dropboxusercontent.com/u/25585681/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm
> > https://dl.dropboxusercontent.com/u/25585681/grub2-2.02~beta2-225.1.aarch64.rpm
> 
> Thanks, but lacking liblzma.so.5 and libdevmapper.so.1.03 - any chance
> you could pass those across?
> 

You can actually use your own user tools on any platform, but let's make
it simple - here is standalone image:

https://dl.dropboxusercontent.com/u/25585681/grubaarch64.efi



