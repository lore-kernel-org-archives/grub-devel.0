Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLz27-0007ia-H5
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 08:35:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLz25-0007hK-RT
	for grub-devel@gnu.org; Wed, 01 Jul 2009 08:35:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLz20-0007bY-Iw
	for grub-devel@gnu.org; Wed, 01 Jul 2009 08:35:25 -0400
Received: from [199.232.76.173] (port=39455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLz20-0007bF-B8
	for grub-devel@gnu.org; Wed, 01 Jul 2009 08:35:20 -0400
Received: from c60.cesmail.net ([216.154.195.49]:53208)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MLz1z-0000eX-So
	for grub-devel@gnu.org; Wed, 01 Jul 2009 08:35:20 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 08:35:17 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 01 Jul 2009
	08:35:17 -0400
Message-ID: <20090701083517.lpxc3f5ft44488wo-cebfxv@webmail.spamcop.net>
Date: Wed, 01 Jul 2009 08:35:17 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090701003502.25373.82948.stgit@mj.roinet.com>
	<ca0f59980906302044n7bdc8610uc9408b81d3d0a5b4@mail.gmail.com>
	<20090701005154.bax5rnpc9cc04g8w-cebfxv@webmail.spamcop.net>
	<ca0f59980906302222v267addcdr849808d0fbbb87fc@mail.gmail.com>
In-Reply-To: <ca0f59980906302222v267addcdr849808d0fbbb87fc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 1/3] Improve genmoddep.awk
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
X-List-Received-Date: Wed, 01 Jul 2009 12:35:26 -0000

Quoting Bean <bean123ch@gmail.com>:

> On Wed, Jul 1, 2009 at 12:51 PM, Pavel Roskin<proski@gnu.org> wrote:
>> Quoting Bean <bean123ch@gmail.com>:
>>
>>> Perhaps you could also take a look at my previous patch
>>>
>>> [PATCH] Use symbol database to maintain module dependence
>>>
>>> It add a program grub-symdb to maintain symbol database and therefore
>>> eliminate def- and unf- files, it also allows incremental build.
>>
>> grub-symdb would need to be compiled by a native C compiler. =A0Otherwise=
, it
>> won't work when cross-compiling the utilities.
>>
>> It's not that it's a big deal per se, but it is will add complexity if we
>> try to use autoconf to look for it.
>>
>> Adding grub-symdb to bin_UTILITIES would result in it being installed alo=
ng
>> with the utilities that are actually used after the build. =A0I think it'=
s
>> wrong. =A0Temporary build tools don't belong there.
>
> Hi,
>
> Actually, that's the intention. grub-symdb and the symbol database is
> supposed to be installed in the target system. They can be used to
> support external grub modules. To install new package, we can just
> copy the modules files and use rerun grub-symdb to update the
> database.

Oh, I see!  I'll need to take a closer look.

> With the build system, there is a lot of unnecessary rebuilds, as it
> relies on a central moddep.lst:
>
> pre-*.o =3D> moddep.lst =3D> mod-*.c =3D> *.mod
>
> As you can see, modification to any source file would cause all the
> modules files to be rebuild. Although for most of them, it's only the
> trunk, but there is still a lot of necessary work.

Then moddep.lst should not be touched if the result is the same.  That =20
shouldn't be hard to do.

--=20
Regards,
Pavel Roskin


