Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JscGb-0004eH-0U
	for mharc-grub-devel@gnu.org; Sun, 04 May 2008 07:20:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JscGY-0004de-WF
	for grub-devel@gnu.org; Sun, 04 May 2008 07:20:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JscGX-0004d1-Bz
	for grub-devel@gnu.org; Sun, 04 May 2008 07:20:26 -0400
Received: from [199.232.76.173] (port=36963 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JscGX-0004cu-1f
	for grub-devel@gnu.org; Sun, 04 May 2008 07:20:25 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1JscGW-0005rP-Gp
	for grub-devel@gnu.org; Sun, 04 May 2008 07:20:24 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 2CE3192B1DD
	for <grub-devel@gnu.org>; Sun,  4 May 2008 13:30:14 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 4F8LNxl6SN-P for <grub-devel@gnu.org>;
	Sun,  4 May 2008 13:30:02 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id D3244945D25
	for <grub-devel@gnu.org>; Sun,  4 May 2008 13:30:02 +0200 (CEST)
MIME-Version: 1.0
Date: Sun, 04 May 2008 13:23:09 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <481D8AFB.8010103@nic.fi>
References: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
	<481D8AFB.8010103@nic.fi>
Message-ID: <d2ddb422e8f3a8ffeba39e45313f8747@62.123.21.220>
X-Sender: vega+grub@gbnetc.it
User-Agent: RoundCube Webmail/0.1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: chainloader problem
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
X-List-Received-Date: Sun, 04 May 2008 11:20:27 -0000

On Sun, 04 May 2008 13:07:55 +0300, Vesa J=C3=A4=C3=A4skel=C3=A4inen <cha=
ac@nic.fi>
wrote:
> Marco Vega Trucillo wrote:
>> Hi to all,
>>
>> I'm marco and I'm new to grub-devel maling list. Forgive me for my bad
>> English. I have a strange issue with chainloader both with 1.96 and la=
st
>> csv version.
>> I've compiled grub2 and I installed it on a usb stick with
>>
>> dd if=3Dboot.img of=3D/dev/sdc
>> dd if=3Dmycore.img of=3D/dev/sdc seek=3D1
>=20
> Use grub-setup/grub-install

Ok thanks I will try this.
=20
But actualy on my usb stick there isn't any partition table nor filesyste=
m.
mycore.img is grub2 "core" with a memdisk embedded that contains linux's
kernel and few other files.
All the remaining space on the usb stick are raw data: this is the reason
because I boot grub in that way without use grub-setup/grub-install




