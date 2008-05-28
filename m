Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1Oyk-0002ar-52
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 12:58:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1Oyi-0002aQ-QD
	for grub-devel@gnu.org; Wed, 28 May 2008 12:58:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1Oyi-0002a6-4l
	for grub-devel@gnu.org; Wed, 28 May 2008 12:58:20 -0400
Received: from [199.232.76.173] (port=41501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1Oyh-0002a1-Vk
	for grub-devel@gnu.org; Wed, 28 May 2008 12:58:20 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:36025
	helo=jenni2.rokki.sonera.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1K1Oyh-00046X-G2
	for grub-devel@gnu.org; Wed, 28 May 2008 12:58:19 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.rokki.sonera.fi (8.5.014)
	id 483BB47A00170A9A for grub-devel@gnu.org;
	Wed, 28 May 2008 19:58:18 +0300
Message-ID: <483D8F2C.3040903@nic.fi>
Date: Wed, 28 May 2008 19:58:20 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.14 (Windows/20080421)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200805221557.00974.michael@gorven.za.net>	<200805281630.10598.michael@gorven.za.net>	<483D87A1.4090201@nic.fi>
	<200805281841.52752.michael@gorven.za.net>
In-Reply-To: <200805281841.52752.michael@gorven.za.net>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: LUKS Cryptography Support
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
X-List-Received-Date: Wed, 28 May 2008 16:58:20 -0000

Michael Gorven wrote:
> On Wednesday 28 May 2008 18:26:09 Vesa J=E4=E4skel=E4inen wrote:
>> Michael Gorven wrote:
>>> Numerous ciphers and hashes from libgcrypt: Copyright FSF and LGPL 2.=
1
>>> AES cipher from Simon's patch: LGPL 2.1
>> If we are to go with libgcrypt way... why you are not using AES from
>> there? (or is it not available for some reason?)
>=20
> Because Simon had an AES implementation in his patch already. I can rep=
lace it=20
> with libgcrypt's implementation if necessary.

My point being that, if we have minimal set of dependencies to elsewhere=20
it is easier to upgrade code to newer version if there is a need to.=20
Also now you only have to monitor one software source for changes. Using=20
more common implementation also benefits for some extra eyes looking at=20
the code.

I know that ppl here prefer to write code from scratch, but perhaps in=20
this case it would be good idea to use another GNU project for=20
additional code. Security is not the easiest topic in there to write=20
properly.


