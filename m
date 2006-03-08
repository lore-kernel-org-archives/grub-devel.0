Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FH2ZY-00055P-1g
	for mharc-grub-devel@gnu.org; Wed, 08 Mar 2006 12:35:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FH2ZW-0004w5-J2
	for grub-devel@gnu.org; Wed, 08 Mar 2006 12:35:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FH2ZQ-0004is-80
	for grub-devel@gnu.org; Wed, 08 Mar 2006 12:35:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FH2ZQ-0004he-1z
	for grub-devel@gnu.org; Wed, 08 Mar 2006 12:35:32 -0500
Received: from [32.97.110.151] (helo=e33.co.us.ibm.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FH2cI-0004AX-Pg
	for grub-devel@gnu.org; Wed, 08 Mar 2006 12:38:30 -0500
Received: from d03relay04.boulder.ibm.com (d03relay04.boulder.ibm.com
	[9.17.195.106])
	by e33.co.us.ibm.com (8.12.11/8.12.11) with ESMTP id k28HZTbW010513
	for <grub-devel@gnu.org>; Wed, 8 Mar 2006 12:35:29 -0500
Received: from d03av01.boulder.ibm.com (d03av01.boulder.ibm.com [9.17.195.167])
	by d03relay04.boulder.ibm.com (8.12.10/NCO/VER6.8) with ESMTP id
	k28HcJR7185660
	for <grub-devel@gnu.org>; Wed, 8 Mar 2006 10:38:19 -0700
Received: from d03av01.boulder.ibm.com (loopback [127.0.0.1])
	by d03av01.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	k28HZSPF030575
	for <grub-devel@gnu.org>; Wed, 8 Mar 2006 10:35:28 -0700
Received: from basalt.austin.ibm.com (basalt.austin.ibm.com [9.53.41.42])
	by d03av01.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	k28HZSAn030519; Wed, 8 Mar 2006 10:35:28 -0700
From: Hollis Blanchard <hollis@penguinppc.org>
To: grub-devel@gnu.org
Date: Wed, 8 Mar 2006 11:35:12 -0600
User-Agent: KMail/1.8.3
References: <200603071429.26767.cablnx@us.ibm.com>
In-Reply-To: <200603071429.26767.cablnx@us.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200603081135.12576.hollis@penguinppc.org>
Cc: 
Subject: Re: OF default catch on grub2 on 43p-260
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
X-List-Received-Date: Wed, 08 Mar 2006 17:35:38 -0000

On Tuesday 07 March 2006 14:29, Chris Abbey wrote:
> I just tried out grub2 on my ppc64 box, a 43p-260 using cvs as of 6 March=
=2E=20
It=20
> 0 > setenv debug all  ok
> 0 > 0 > 0 > printenv debug
> debug                    all
>  ok

This part here won't work. GRUB doesn't look for an OF variable named=20
"debug" (technically such a thing does not exist, according to IEEE1275), b=
ut=20
rather a commandline argument. So you would do this:
	0 > boot debug=3Dall
or even
	0 > boot floppy debug=3Dall
=2E.. but in this particular case, the crash is very very early, and also w=
e=20
already got our helpful debugging message.

> 0 > boot Failed to claim heap at 0x4000, len 0x1fb000

This is telling us that GRUB attempted to claim some memory for its heap (a=
t=20
that address and that length), but some of it was already in use, so the=20
request failed.

=46rom the OF prompt, before you boot GRUB, could you do the following and =
send=20
the output:
	0 > dev /memory@0
	0 > .properties
In particular, the "available" property is the one I'm interested in. That=
=20
will tell us what areas of memory are considered free...

=2DHollis


