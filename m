Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ3nd-0005St-NI
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 04:27:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ3nb-0005Sj-2b
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:27:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ3nZ-0005SN-KV
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:27:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ3nY-0005SH-QV
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:27:33 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JJ3nY-00088X-HX
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:27:32 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 27 Jan 2008 04:27:31 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 27 Jan 2008
	04:27:31 -0500
Message-ID: <20080127042731.4y2181hfk04so848@webmail.spamcop.net>
Date: Sun, 27 Jan 2008 04:27:31 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080126232811.19279.49191.stgit@dv.roinet.com>
	<20080126232823.19279.25498.stgit@dv.roinet.com>
	<20080127090233.GC11381@thorin>
In-Reply-To: <20080127090233.GC11381@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH 3/3] Work around "CLAIM failed" on PowerMac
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
X-List-Received-Date: Sun, 27 Jan 2008 09:27:35 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Sat, Jan 26, 2008 at 06:28:23PM -0500, Pavel Roskin wrote:
>> -  return ALIGN_UP(_end, GRUB_MOD_ALIGN);
>> +  return ALIGN_UP(_end + GRUB_MOD_GAP, GRUB_MOD_ALIGN);
>
> Did you check if the requirement is just a bigger alignment rather than
> a gap?

Yes, I checked that.  I wish it would be bigger alignment, but it's not.

_end is 0x29NNN, so the module base 0x32000 is OK, but 0x31000 or =20
0x30000 is not OK.  0x30000 is better aligned than 0x32000.

I also tried adding more code to the core image, and the 0x8000 gap =20
was still OK.

We could increase GRUB_MOD_ALIGN, say, to 0x40000 (256k), but we could =20
eventually hit the limit for the code and have this problem again.  =20
I'll rather add a couple of lines and avoid a problem that could =20
re-appear suddenly and for no obvious reason.

Of course, we would be very unlikely to hit a higher limit, like =20
0x100000 (1Mb).  After all, 640k should be enough for everyone ;-)

It's your call.

--=20
Regards,
Pavel Roskin


