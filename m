Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZo8h-0007q0-NG
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 11:47:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZo8f-0007oN-7Z
	for grub-devel@gnu.org; Sat, 08 Aug 2009 11:47:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZo8Y-0007lA-VY
	for grub-devel@gnu.org; Sat, 08 Aug 2009 11:47:19 -0400
Received: from [199.232.76.173] (port=44869 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZo8Y-0007l4-Ln
	for grub-devel@gnu.org; Sat, 08 Aug 2009 11:47:14 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:44159)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MZo8X-0002iF-DL
	for grub-devel@gnu.org; Sat, 08 Aug 2009 11:47:14 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id C4F584C8105
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 17:47:08 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 06A154C8114
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 17:47:04 +0200 (CEST)
Message-Id: <49AD3D22-4DD0-418D-80BD-AFBF6E02FE9C@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908080755g703eedb5s757f3431540e5c22@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 8 Aug 2009 17:47:05 +0200
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<0EAFAFCD-18DB-46F1-905D-30AF8B743D13@zetam.org>
	<d7ead6de0908080755g703eedb5s757f3431540e5c22@mail.gmail.com>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] RFT: Rename local labels with a macro from
	boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 08 Aug 2009 15:47:22 -0000

Le 8 ao=FBt 09 =E0 16:55, Vladimir 'phcoder' Serbinenko a =E9crit :

> On Sat, Aug 8, 2009 at 4:48 PM, Yves Blusseau<blusseau@zetam.org> =20
> wrote:
>> Here a patch to be apply after the 2 pavel's patch (Eliminate Apple =20=

>> specific
>> code and Remove ABS macro). This patch create a new macro LOCAL to =20=

>> define
>> local labels and rename all labels starting with "L_" with the new =20=

>> macro.
>>
> Nice. I will submit later the patch to eliminate a lot of APPLE_CC
> using LOCAL() macro. Could you test it on cygwin, linux and FreeBSD
> and confirm that three patches together don't break anything?

I have compil and test on OSX and Linux:  "boot.img" load perfectly.
Need someonelse to test on cygwin and FreeBSD because i don't have =20
this "OS".

Yves Blusseau=


