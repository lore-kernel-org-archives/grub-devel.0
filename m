Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jsat9-0005jc-4v
	for mharc-grub-devel@gnu.org; Sun, 04 May 2008 05:52:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jsat7-0005jC-7y
	for grub-devel@gnu.org; Sun, 04 May 2008 05:52:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jsat2-0005hI-SC
	for grub-devel@gnu.org; Sun, 04 May 2008 05:52:07 -0400
Received: from [199.232.76.173] (port=55215 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jsat2-0005hF-L8
	for grub-devel@gnu.org; Sun, 04 May 2008 05:52:04 -0400
Received: from mx.gbnetc.it ([62.123.21.220] helo=firemaiden.gbnetc.it)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vega+grub@gbnetc.it>) id 1Jsat2-0007Co-4E
	for grub-devel@gnu.org; Sun, 04 May 2008 05:52:04 -0400
Received: from localhost (localhost [127.0.0.1])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id A62F447AD18
	for <grub-devel@gnu.org>; Sun,  4 May 2008 12:01:53 +0200 (CEST)
X-Virus-Scanned: amavisd-new at gbnetc.it
Received: from firemaiden.gbnetc.it ([127.0.0.1])
	by localhost (firemaiden.gbnetc.it [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ykx0uKeU1ZqQ for <grub-devel@gnu.org>;
	Sun,  4 May 2008 12:01:48 +0200 (CEST)
Received: from posta.micomnet.it (unknown [62.123.21.221])
	by firemaiden.gbnetc.it (Postfix) with ESMTP id 42C6E3981CC
	for <grub-devel@gnu.org>; Sun,  4 May 2008 12:01:48 +0200 (CEST)
MIME-Version: 1.0
Date: Sun, 04 May 2008 11:54:54 +0200
From: Marco "Vega" Trucillo <vega+grub@gbnetc.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080504015839.782a64a1@kris.mk.net>
References: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
	<1209855784.24895.8.camel@dv> <20080504015839.782a64a1@kris.mk.net>
Message-ID: <841337e7dbcc72222dd7858f56bcf574@62.123.21.220>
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
X-List-Received-Date: Sun, 04 May 2008 09:52:09 -0000

On Sun, 4 May 2008 01:58:39 +0200, Christoph Peltz <admin@keeg.de> wrote:
> I think he has done that already (he just misspelled cvs as csv).
> The problem seems to be, that the chainloader  does not work for him
> with grub 2 alone. He has to use grub 1 to load grub2 and then he can
> use chainloader with grub 2.


Yes. I'm using last CVS version fo grub 2 and Chainloader does not work i=
f
I boot with it. But if I use grub1 to load grub2 (the same "core"), then
chainloader works.


> As me limited understanding goes: THAT is wierd.

oh..forgive me, I'll try to write better.=20
Thanks=20

Marco



