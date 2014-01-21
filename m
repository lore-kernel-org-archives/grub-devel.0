Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5feq-0006n6-Gx
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 13:02:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47551)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W5fei-0006m2-RQ
	for grub-devel@gnu.org; Tue, 21 Jan 2014 13:02:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W5fec-0007YZ-Mc
	for grub-devel@gnu.org; Tue, 21 Jan 2014 13:02:32 -0500
Received: from [50.115.112.57] (port=41750 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W5fec-0007VJ-Di
	for grub-devel@gnu.org; Tue, 21 Jan 2014 13:02:26 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:63009
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1W5feX-0009Fk-Hz
	for grub-devel@gnu.org; Tue, 21 Jan 2014 11:02:22 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: [RFC] Allow separate boot block and core.img location?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20140117120107.316960@gmx.com>
Date: Tue, 21 Jan 2014 11:02:20 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <BA69B461-B885-425D-B596-7F84BD35883C@colorremedies.com>
References: <20140117120107.316960@gmx.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Jan 2014 18:02:39 -0000


On Jan 17, 2014, at 5:01 AM, joe faith <dzrdmwjx@gmx.com> wrote:

> =20
>>=20
>> ----- Original Message -----
>> From: Chris Murphy
>> Sent: 01/16/14 11:55 PM
>> To: The development of GNU GRUB
>> Subject: Re: [RFC] Allow separate boot block and core.img location?
>> =20
>> I must be having a problem counting:
>> =20
>> 1. GRUB
>> 2. unencrypted "boot" for Windows/Truecrypt
>> 3. Truecrypt encrypted "primary" for Windows
>> 4. extended
>> =20
>> =20
>> Chris Murphy
> =20
> Everyone else may not necessaily have the same requirements as you.

No I'm suggesting fairness, that GRUB get its own partition for those =
layouts that can support it.=20


> Some of us might want to have a separate partition for data or even =
additional OSs.

Nothing I said is incompatible with partition lunacy.

> Also, I think I mentioned earlier that TrueCrypt FDE doesn't allow =
extended/logical partitions (with XP).
> =20
> How about:
> 1. Unencrypted boot
> 2. Windows XP (truecrypt)
> 3. Windows 7 (truecrypt)
> 4. Linux root

Adding Windows 7 is changing the goal posts. The context was one linux =
and one Windows with TrueCrypt. So please explain how GRUB can't or =
shouldn't have its own partition. And also if you can, clarify that =
TrueCrypt really writes important metadata to the unallocated space in =
the MBR gap - because that seems like a really ill conceived design.

Also, linux root does not require a primary partition. If you're using =
GRUB it can even find /boot on something exotic like an XFS formatted =
LVM2 LV.


Chris Murphy=

