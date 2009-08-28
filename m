Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh1gA-0002ex-Q3
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:39:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh1g9-0002do-Dy
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:39:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh1g4-0002bL-T1
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:39:44 -0400
Received: from [199.232.76.173] (port=48798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh1g4-0002b6-HH
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:39:40 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:38945)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1Mh1g3-0006oC-Tc
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:39:40 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id C11C44C80AD
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 15:39:36 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 64B3A4C8165
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 15:39:33 +0200 (CEST)
Message-Id: <80E316A9-4376-444F-969E-235D247DBE78@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908221243k61235abbw46ee870aae6b019@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Fri, 28 Aug 2009 15:39:30 +0200
References: <d7ead6de0908221243k61235abbw46ee870aae6b019@mail.gmail.com>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix hfsplus.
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
X-List-Received-Date: Fri, 28 Aug 2009 13:39:45 -0000


Le 22 ao=FBt 09 =E0 21:43, Vladimir 'phcoder' Serbinenko a =E9crit :

> Hello. In multiple places hfsplus aborts if read_file returns 0. But
> in this case grub_error isn't set so the errors aren't propagated.
> Here is fix.

Compiled and checked on OSX: great job, no more grub crash in case of =20=

AppleRaid partitions.

Regards,
Yves=


