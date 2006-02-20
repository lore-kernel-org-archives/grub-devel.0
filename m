Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FBJY4-0006yB-Vy
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2006 17:30:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FBJY0-0006td-51
	for grub-devel@gnu.org; Mon, 20 Feb 2006 17:30:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FBJXj-0006jC-Kx
	for grub-devel@gnu.org; Mon, 20 Feb 2006 17:30:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FBJTu-0003c8-Kw
	for grub-devel@gnu.org; Mon, 20 Feb 2006 17:26:14 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FBJa2-0000CC-6d
	for grub-devel@gnu.org; Mon, 20 Feb 2006 17:32:30 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 94DEA701BD
	for <grub-devel@gnu.org>; Tue, 21 Feb 2006 00:26:07 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 00712-06 for <grub-devel@gnu.org>;
	Tue, 21 Feb 2006 00:26:07 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 50974701B2
	for <grub-devel@gnu.org>; Tue, 21 Feb 2006 00:26:06 +0200 (EET)
Message-ID: <43FA420E.4000400@nic.fi>
Date: Tue, 21 Feb 2006 00:26:22 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1140362299.14276.188.camel@hurina> <43F8DD9E.4020403@nic.fi>
	<878xs6z1hd.fsf@xs4all.nl>
In-Reply-To: <878xs6z1hd.fsf@xs4all.nl>
X-Enigmail-Version: 0.93.2.0
Content-Type: text/plain; charset=ISO-8859-1
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: [Fte-devel] unicode support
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
X-List-Received-Date: Mon, 20 Feb 2006 22:30:26 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
>> Timo Sirainen wrote:
>=20
> [...]
>=20
>>> I don't think it's such a good idea to start moving to C++ strings or
>>> wxWindows or any of that yet. Those would be pretty huge changes and =
I
>>> fear they would just never get finished.
>=20
> [...]
>=20
>> The problem here is that you can't change only one component, you have
>> to change them all if you want to test it out. So braking it to smalle=
r
>> components was my idea on previous mails. But if you are also willing =
to
>> work on this it would be nice. I can manage the Win32 specific console
>> code, but we need people for other areas. And that UTF-8 is not the on=
ly
>> target formatting we need to think about.
>=20
> Ehm, I assume you posted this on the wrong list?  Or is there anything
> relevant for us in this email?

umh. no :) Sorry.


