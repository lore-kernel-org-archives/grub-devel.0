Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fcjtm-00028m-IO
	for mharc-grub-devel@gnu.org; Sun, 07 May 2006 10:06:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fcjtk-00027z-CS
	for grub-devel@gnu.org; Sun, 07 May 2006 10:06:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fcjtj-00027n-Nw
	for grub-devel@gnu.org; Sun, 07 May 2006 10:06:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fcjtj-00027k-LT
	for grub-devel@gnu.org; Sun, 07 May 2006 10:06:11 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FcjuM-0004fD-5l
	for grub-devel@gnu.org; Sun, 07 May 2006 10:06:50 -0400
Received: from [192.168.0.15] (did75-13-82-243-217-90.fbx.proxad.net
	[82.243.217.90])
	by smtp1-g19.free.fr (Postfix) with ESMTP id 8D9C19AAC4
	for <grub-devel@gnu.org>; Sun,  7 May 2006 16:06:10 +0200 (CEST)
Mime-Version: 1.0 (Apple Message framework v749.3)
In-Reply-To: <286475F7-05D3-41E4-A3A0-7A76E920FD27@laposte.net>
References: <1147008423.5354.1.camel@localhost> <87d5eqndp0.fsf@xs4all.nl>
	<286475F7-05D3-41E4-A3A0-7A76E920FD27@laposte.net>
Content-Type: text/plain; charset=ISO-8859-1; delsp=yes; format=flowed
Message-Id: <40121130-B532-4E5C-9DC2-71E3178DF2D0@laposte.net>
Content-Transfer-Encoding: quoted-printable
From: =?ISO-8859-1?Q?=C9tienne_Bersac?= <bersace03@laposte.net>
Date: Sun, 7 May 2006 16:06:10 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.749.3)
Subject: Re: Compile error on powerpc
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
X-List-Received-Date: Sun, 07 May 2006 14:06:13 -0000

Okey,

It seems that i needed to re run ../configure an recompile the =20
project after installing libncurses5-dev . That would be great if ./=20
configure check for ncurses headers.

=C9tienne.=


