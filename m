Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dne7H-0000sX-Ae
	for mharc-grub-devel@gnu.org; Wed, 29 Jun 2005 11:04:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dne6x-0000jb-Tc
	for grub-devel@gnu.org; Wed, 29 Jun 2005 11:04:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dne6g-0000bq-6h
	for grub-devel@gnu.org; Wed, 29 Jun 2005 11:04:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dne6e-0000XN-4o
	for grub-devel@gnu.org; Wed, 29 Jun 2005 11:04:04 -0400
Received: from [32.97.110.133] (helo=e35.co.us.ibm.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1Dne54-0008Q3-IR
	for grub-devel@gnu.org; Wed, 29 Jun 2005 11:02:27 -0400
Received: from westrelay02.boulder.ibm.com (westrelay02.boulder.ibm.com
	[9.17.195.11])
	by e35.co.us.ibm.com (8.12.10/8.12.9) with ESMTP id j5TEvTOM021810
	for <grub-devel@gnu.org>; Wed, 29 Jun 2005 10:57:29 -0400
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by westrelay02.boulder.ibm.com (8.12.10/NCO/VER6.6) with ESMTP id
	j5TEvSdi328510
	for <grub-devel@gnu.org>; Wed, 29 Jun 2005 08:57:28 -0600
Received: from d03av02.boulder.ibm.com (loopback [127.0.0.1])
	by d03av02.boulder.ibm.com (8.12.11/8.13.3) with ESMTP id
	j5TEvS2A000689
	for <grub-devel@gnu.org>; Wed, 29 Jun 2005 08:57:28 -0600
Received: from [192.168.0.101] (sig-9-65-60-199.mts.ibm.com [9.65.60.199])
	by d03av02.boulder.ibm.com (8.12.11/8.12.11) with ESMTP id
	j5TEvQae000577
	for <grub-devel@gnu.org>; Wed, 29 Jun 2005 08:57:28 -0600
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <20050629083358.250134cc@localhost>
References: <20050629083358.250134cc@localhost>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Message-Id: <cb58d5ffcd6caac976b89e04453e615f@penguinppc.org>
Content-Transfer-Encoding: quoted-printable
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 29 Jun 2005 09:57:34 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
Subject: Re: grub2: commands/cmp.c: grub_cmd_cmp()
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
X-List-Received-Date: Wed, 29 Jun 2005 15:04:28 -0000

On Jun 29, 2005, at 6:33 AM, Rodrigo Steinm=FCller Wanderley wrote:
>
> I'm reading grub2 commands in order to understand the syntax to add =
new
> builtins into it.  When reading the cmp commands I found some points I
> couldn't understand, think they are bugs, but maybe some of you guys=20=

> can
> prove me wrong...

I agree; these are all bugs. Good eyes.

-Hollis



