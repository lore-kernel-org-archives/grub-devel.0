Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XJs22-0006t2-CR
	for mharc-grub-devel@gnu.org; Tue, 19 Aug 2014 18:37:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1XJs1v-0006sM-Tp
	for grub-devel@gnu.org; Tue, 19 Aug 2014 18:37:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1XJs1r-0004GE-A1
	for grub-devel@gnu.org; Tue, 19 Aug 2014 18:37:27 -0400
Received: from r12.unimplemented.org ([141.0.20.126]:38994)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1XJs1r-0004Fk-3Y
	for grub-devel@gnu.org; Tue, 19 Aug 2014 18:37:23 -0400
Content-Type: text/plain; charset=windows-1252
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.6\))
Subject: Re: [PATCH] Fix ACPI halt for certain DSDTs
From: Valentin Dornauer <valentin@unimplemented.org>
In-Reply-To: <2BBD5AEB-2337-4C89-8ADF-B92BDBD11CBF@unimplemented.org>
Date: Wed, 20 Aug 2014 00:30:13 +0200
Content-Transfer-Encoding: quoted-printable
Message-Id: <CFA9E243-2F0B-469C-96C7-982B9CDDAD6E@unimplemented.org>
References: <3DE0DB36-391C-4CC0-8285-7CFDC56287EC@unimplemented.org>
	<20140702215620.1d67dd4c@opensuse.site>
	<2BBD5AEB-2337-4C89-8ADF-B92BDBD11CBF@unimplemented.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 141.0.20.126
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Tue, 19 Aug 2014 22:37:32 -0000

Hello GRUB people,
any news on this patch? I=92d be glad to clarify any open issues.

Thanks!
Valentin

On 3 Jul 2014, at 16:00, Valentin Dornauer <valentin@unimplemented.org> =
wrote:

> Thanks for the review, Andrey.
>=20
> On 2 Jul 2014, at 19:56, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
>>> +	in skip_ext_op(), correctly parse OpRegionOp (TermArgs aren't =
always
>>> +	simply strings!); add function to skip TermArgs.
>>=20
>> It does not really parse every possible value of Type2Opcode, so =
commit
>> message should probably reflect it.
> Done, I hope it=92s clearer now.
>=20
>>=20
>>> +    case GRUB_ACPI_OPCODE_ADD:
>>> +    case GRUB_ACPI_OPCODE_CONCAT:
>>> +    case GRUB_ACPI_OPCODE_SUBTRACT:
>>> +    case GRUB_ACPI_OPCODE_MULTIPLY:
>>> ...
>>=20
>> Sort by name?
> Done.
>=20
>>=20
>>> +      if (add =3D=3D 0)
>>> +        return 0;
>>=20
>> You use if (!add) in another places. Let's be consistent :)
> Right, done.
>=20
>>=20
>>>    GRUB_ACPI_OPCODE_NAME =3D 8, GRUB_ACPI_OPCODE_BYTE_CONST =3D =
0x0a,
>>> +    GRUB_ACPI_OPCODE_ALIAS =3D 0x06,
>>=20
>> Looks like list is ordered by opcode value, so it should go between
>> GRUB_ACPI_OPCODE_NAME and GRUB_ACPI_OPCODE_BYTE_CONST. Same also next =
hunk.
> Done.
>=20
>>=20
>>> +    GRUB_ACPI_OPCODE_CONCATRES =3D 0x80,
>>=20
>> In my copy of ACPI spec ConcatRes has opcode 0x84.
> Good catch, don=92t know how that slipped through. While verifying the =
other opcodes
> I stumbled upon some additional opcodes with the same operands: ModOp, =
IndexOp,
> ToStringOp. I also included them in the new patch set.
>=20
> - Valentin
>=20
> <0001-Fix-ACPI-halt-for-certain-DSDTs.patch>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


