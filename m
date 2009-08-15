Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McDiC-0002TH-BJ
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2009 03:30:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McDiA-0002T8-4A
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:29:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McDi4-0002Sw-21
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:29:56 -0400
Received: from [199.232.76.173] (port=40432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McDi3-0002St-Vn
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:29:52 -0400
Received: from mx20.gnu.org ([199.232.41.8]:47943)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <blusseau@zetam.org>) id 1McDi3-0002lh-F0
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:29:51 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1McDi2-0004qM-F7
	for grub-devel@gnu.org; Sat, 15 Aug 2009 03:29:51 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 5E8C04C8118
	for <grub-devel@gnu.org>; Sat, 15 Aug 2009 09:29:46 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 6F90E4C80C9
	for <grub-devel@gnu.org>; Sat, 15 Aug 2009 09:29:44 +0200 (CEST)
Message-Id: <FD1B353D-831A-49BB-A56D-E68E63E68F9C@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908140858j4e2268f4q991bc8599a92d415@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 15 Aug 2009 09:29:48 +0200
References: <d7ead6de0908140858j4e2268f4q991bc8599a92d415@mail.gmail.com>
X-Mailer: Apple Mail (2.935.3)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] make search faster by first trying without module
	autoloading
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
X-List-Received-Date: Sat, 15 Aug 2009 07:29:58 -0000


Le 14 ao=FBt 09 =E0 17:58, Vladimir 'phcoder' Serbinenko a =E9crit :

> Hello. When search encounters an unknown filesystem or filesystem
> without partition it triggers fs module autoload which takes
> noticeable time. To improve the situation I propose (after discussing
> with Robert Millan) to first search without autoloading modules if we
> need to find only one device (with --set ) and retry with autoloading
> if without autoloading the search failed. Additionally I modify
> grub-mkconfig to load correct module manually before issuing search to
> decrease booting time if filesystem is different that our boot one.

Very good idea vladimir, but can you rename the var variable with =20
something more "speaking" ?

Regards,
Yves=


