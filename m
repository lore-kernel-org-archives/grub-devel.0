Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2ohO-0006mb-Ej
	for mharc-grub-devel@gnu.org; Sat, 09 May 2009 11:42:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2ohK-0006mT-PX
	for grub-devel@gnu.org; Sat, 09 May 2009 11:42:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2ohF-0006mE-1u
	for grub-devel@gnu.org; Sat, 09 May 2009 11:42:45 -0400
Received: from [199.232.76.173] (port=45758 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2ohE-0006mB-Ry
	for grub-devel@gnu.org; Sat, 09 May 2009 11:42:40 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:48583)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1M2ohD-0001ZU-DZ
	for grub-devel@gnu.org; Sat, 09 May 2009 11:42:40 -0400
Received: by bwz5 with SMTP id 5so1950405bwz.42
	for <grub-devel@gnu.org>; Sat, 09 May 2009 08:42:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=JY/ZIGEIW6vgQ+HBeVGos+hLx37wB+g3lDaWv5DuyFQ=;
	b=tad1GX08g/AkTqA0gHnMtL5aJjmZMUn91RrTSTKhkAZT/okekUuI4w3oC4TN/ppTmh
	mhNjB4O3xlAt5st5th0+RdTvmqis0pFJG5tqIq9Wigk6zLLOGiO+S0V50QtGrEyii9nP
	VRjV4EFIkSY3/0s0lLow2VvuEIoBh56qOAjac=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=saL4SaOxqJjYJCRkZyAqvGvtnaVYun1M6LfoppUSDz35XsN7hz1OyEVlMXEn54qq6l
	+IQVxBUO5g62iTPgQN7Nkc/4jPI6lCXQW5yGPyOJoZ6Bf3aTIo9jlW2W9t8dU8c0suvE
	uPJVLEdJi8K9y6H1wiRFGcHouqltthNWxTBPI=
Received: by 10.103.105.1 with SMTP id h1mr3080874mum.13.1241883757582;
	Sat, 09 May 2009 08:42:37 -0700 (PDT)
Received: from ?192.168.1.104? (213.37.226.100.dyn.user.ono.com
	[213.37.226.100])
	by mx.google.com with ESMTPS id y2sm2090344mug.43.2009.05.09.08.42.35
	(version=SSLv3 cipher=RC4-MD5); Sat, 09 May 2009 08:42:36 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
References: <49E3E0FB.1070907@verizon.net>
	<1240021094.19677.29.camel@accesodirecto.casa>
	<d7ead6de0904171936s12bf8b65h2e8dec77513eee2e@mail.gmail.com>
	<1241308934.4290.79.camel@accesodirecto.casa>
	<1241384352.2442.133.camel@ct>
	<1241393832.6586.35.camel@accesodirecto.casa>
	<1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-4JMU3OR/5fESuQBvNvnS"
Date: Sat, 09 May 2009 17:42:41 +0200
Message-Id: <1241883761.22837.97.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sat, 09 May 2009 15:42:47 -0000


--=-4JMU3OR/5fESuQBvNvnS
Content-Type: multipart/mixed; boundary="=-++VLAvFMfMOA3R3y7dZR"


--=-++VLAvFMfMOA3R3y7dZR
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El s=C3=A1b, 09-05-2009 a las 16:04 +0200, Vladimir 'phcoder' Serbinenko
escribi=C3=B3:
> Hello
>=20
> 2009/5/9 Javier Mart=C3=ADn <lordhabbit@gmail.com>
>         El s=C3=A1b, 09-05-2009 a las 11:17 +0200, Vladimir 'phcoder'
>         Serbinenko
>         escribi=C3=B3:
>         > +/* Realmode far ptr (2 * 16b) to the previous INT13h
>         handler.  */
>         > +extern grub_uint32_t grub_drivemap_int13_oldhandler;
>         > I prefer it to be 2 variables because of the way they
>         interract so
>         > nobody would do something like (char *)
>         > grub_drivemap_int13_oldhandler;
>        =20
>         Two variables? I don't understand. You want the CS and IP
>         parts of the
>         far pointer separated?=20
> Yes. Especially that in .S you declared it as two words. But it's not
> an absolute must=20
I don't see the advantage, particularly taking into account that the
current code is very happy to treat it as a black box that is taken from
the IVT and not touch it. However, if you insist, I'll change it.

>=20
>         Why would anyone try to use it like you said? The
>         comment explicits that it is a realmode pointer, and as such
>         it is not
>         usable as a linear pmode pointer.
>        =20
>         > +/* The type "void" is used for imported assembly labels,
>         takes no
>         > storage and
>         > +   serves just to take the address with &label.  Do NOT put
>         void*
>         > here.  */
>         > +/* Start of the handler bundle.  */
>         > +extern void grub_drivemap_int13_handler_base;
>         > The common practice is to use declarations like
>         > extern char grub_drivemap_int13_handler_base[];
>         > it makes pointer arithmetics easy
>        =20
>         That variable is used only twice in the code: one in a call to
>         memcpy
>         and another one inside the macro INT13_OFFSET. It would still
>         be so even
>         if it were changed to a char array, with the added risk that a
>         char
>         array can be modified with almost nothing to gain (as casts
>         would still
>         be needed).=20
> The casts are needed if you declare it as char foo[];
> If someone modifies an array he does it on purpose=20
I guess you were trying to say that the casts are _not_ needed if I
declared it as such. What I'm trying to say is that in its only _direct_
use (in memcpy), its "const void" signature is perfectly fine for the
callee. All other uses are hidden within a nasty macro "INT13_OFFSET",
which would still be used with your proposed change. Thus, nothing is
gained, but a way to modify the int13h handler code on memory opens,
without requiring a cast. Thus, I think such a change would be for the
worse.

>         > It's not necessary to try to open the disk actually because
>         for some
>         > reason biosdisk module may be not loaded (e.g. grub may use
>         ata) and
>         > loading it may cause nasty effects (e.g. conflict between
>         ata and
>         > biosdisk)
>         > Same applies for revparse_biosdisk. And if user wants to map
>         to
>         > unexistant disk it's ok. So just use tryparse_diskstring
>        =20
>         Hmm... this is a profound design issue: you are arguing that
>         drivemap
>         should not care about actual BIOS disks, but just their drive
>         numbers,
>         and let you map 0x86 to 0x80 even if you have no (hd6). I do
>         not agree,
>         since the main use for GRUB is a bootloader, not a test
>         platform (which
>         would be the only reason to perform that kind of mappings
>         which are sure
>         to cause havoc). Thus, by default drivemap only lets you
>         perform
>         mappings that will work - any stress tester is free to modify
>         the code.
>=20
>        =20
>         Regarding opening the disk, the biosdisk interface does not
>         assure in
>         any way (and again there is almost no API documentation) that
>         hd0 will
>         be 0x80, though it's the sensible thing to expect. However,
>         expecting
>         sensible things from an unstable API prone to redesigns (like
>         the
>         command API, for example)
> Mapping something to non-existant drive makes the drive non-existant.
>  I think it's fair
> It's almost guaranteed that numbering of disks won't change=20
AfaIr, most operating systems only implement very basic support for BIOS
disks (because they switch to their own drivers as soon as possible).
Many, among them Linux iIrc, just probe them sequentially and stop when
they find the first non-existant drive, while others probe hd0 thru hd7
and ignore the rest of them. In the first kind of OSes, mapping hd0=3Dhd6
when you have no hd6 will make hd1 disappear along with hd0, which may
be very confusing to the user. Also, making a BIOS disk disappear will
not banish it from being detected by the OS normal drivers, so the
utility of this is pretty much restricted to DOS-like systems.

>=20
> =20
>         usually leads to nasty surprises later on, so
>         unless 1) the biosdisk interface so specifies and 2) hdN will
>         _always_
>         refer to biosdisk and not another possible handler, I think
>         the check is
>         a Good Thing (tm).
> It's not if it may hang when you use ata.mod=20
Well, I don't like to put things like this, but then biosdisk and ata
should be fixed to avoid these kind of bugs.

>=20
>        =20
>        =20
>         > +  if ((str[0] =3D=3D 'f' || str[0] =3D=3D 'h') && str[1] =3D=
=3D 'd')
>         > change this to something like
>         > if (! ((str[0] =3D=3D 'f' || str[0] =3D=3D 'h') && str[1] =3D=
=3D 'd'))
>         >    return ...
>         > It makes code nicer by avoiding unnecessary long else
>        =20
>         I think the "else" you were talking about was one line long,
>         but it was
>         not needed anyways and so I've removed it.
>=20
>        =20
>         > +      grub_errno =3D GRUB_ERR_NONE;
>         > No need to set grub_errno explicitely unless you want to
>         ignore an
>         > error
>        =20
>         I may have got it wrong, but I think that functions like
>         strtoul only
>         _set_ errno if there _has_ been an error, but leave it
>         unchanged if
>         there hasn't. As I want to check if the conversion failed, I
>         need to
>         have the variable to check in a known pre-state.
> If grub_errno is set at the begining of the function then either
> scripting or your code has a bug
So... I can assume that errno=3DGRUB_ERR_NONE at the start of my function,
right? Ok then, I'll remove that extra line. The check, however, has to
remain, since a failed call to strtoul can return either ULONG_MAX (on
an overflow) or 0 (if the conversion could not be performed), and 0 is
one of our acceptable values.

>=20
>        =20
>         > +      unsigned long drivenum =3D grub_strtoul (str + 2, 0,
>         0);
>         > +      if (grub_errno !=3D GRUB_ERR_NONE || drivenum > 127)
>         > I think it's enough to just check the range
>        =20
>         See above.
>        =20
>         > +    {
>         > +      /* N not a number or out of range.  */
>         > +      goto fail;
>         > Since at fail you have just a return, just put a return here
>         with
>         > informative error message
>        =20
>         The function was rearranged so only the first goto is required
>         now.
> +fail:=20
> +  return grub_error (GRUB_ERR_BAD_ARGUMENT, "device format \"%s\" "=20
> +             "invalid: must be (f|h)dN, with 0 <=3D N < 128", str);
> I don't see a clear benefit of using goto here. Perhaps providing a
> separate informative messages for 2 fail cases is a better option=20
After a more thorough analysis, the initial check is not necessary
because the caller never passes a null pointer and the second check will
fail with the empty string. Removed initial "if", the goto and the
label.

>=20
> =20
>        =20
>         > +    }
>         > +      else
>         > else is unnecessary, just continue with the code
>        =20
>         I fear you don't give me enough context to find this one. If
>         it was
>         inside tryparse_diskstring, it has been removed.
>        =20
>         > +  if (cmd->state[OPTIDX_LIST].set || 0 =3D=3D argc)
>         > argc =3D=3D 0 sounds better. Also moving list function to a
>         separate
>         > function is a good idea
>        =20
>         Ok, changed. I'd just like to remark that if someone slipped
>         and changed
>         the line to "argc =3D 0" it would pass unnoticed by the
>         compiler, while "0
>         =3D argc" would create a compile-time error.=20
> It's what warnings are for=20
This kind of construct:
	if (argc =3D 0)
is allowed by the standard, even if it seems nonsensical, to allow for
things like:
	if (! (hFile =3D fopen("my_file.txt")) )
		exit(2);
Thus most compilers will give no warning even with their maximum warning
settings. On the other hand, this:
	if (0 =3D argc)
is guaranteed to cause a compile-time error. However, the code has
already been changed to what you requested.

>=20
>         Regarding slicing the listing
>         functionality, I don't see the advantages.
> It makes code more readable and avoids long else clause=20
The else clause was removed.

>=20
>         > +       push    %bp
>         > +       mov     %sp, %bp
>         > You don't need to change bp. Just use sp. In this case it
>         makes code
>         > easier
>        =20
>         That would make it more difficult to address passed parameters
>         like the
>         flags at [BP+6] because their location would depend on the
>         current
>         status of SP (which might change depending on code above the
>         relevant
>         lines).=20
> I checked and can say that removing bp code makes the rest actually
> easier. If you don't see how tell me I'll modify it=20
>         I think that trying to shave off those 4 or so bytes would
>         make
>         the code unnecessarily more complicated, which is usually a
>         no-no when
>         assembly is involved. Besides, this prolog sequence and the
>         corresponding epilog before returning is practically a
>         standard in x86.
>        =20
>         > +       lcall   *%
>         >
>         cs:GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_oldhandler)
>         > +       pop     %bp /* The pushed flags were removed by
>         iret.  */
>         > Use rather:
>         > pushf
>         > lcall   *%
>         >
>         cs:GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_oldhandler)
>        =20
>         Why would we want to save our current flags? We want the old
>         int13
>         handler to receive the flags it would have received if the
>         drivemap
>         int13 handler were not present, that is, the original caller
>         flags which
>         were stored above CS:IP in the stack when the "int $0x13" call
>         was
>         issued. The comment means that "iret" pops not just CS:IP but
>         also the
>         flags, so we can proceed directly to popping %bp.
>        =20
>        =20
>         > Also remember to restore original %dl after the call
>        =20
>         I think there is no need to do so, because BIOS calls modify %
>         dl anyway.
>        =20
> Then you can remove %bp and just make a long jump. This way int 13
> handler recieves the original stack intact
So what you want is to make control flow return to the caller directly
and seamlessly... Let's see if you like the new version of the handler
better. The con here is that we lost its "normal-function" structure, so
any modification to check anything after the BIOS handler returns would
require its complete revamping into a form... just like what I had been
using. I can't say that I don't like the elegance of your idea, but in
non performance-critical assembly code I usually prefer standard forms
to structural beauty.

>=20
>        =20
>        =20
>         > Could you also prepare a changelog entry for it?
>        =20
>         Hmm... I don't really know how to write it, given that both
>         files are
>         new and the patch does not modify any other GRUB function. Am
>         I supposed
>         to also declare the modifications in the rmk files?
> (written in mailer so identation is wrong)=20
>=20
> <your contact line>
>=20
>    <short description>
> * conf/i386-pc.rmk (pkglib_MODULES): add drivemap.mod
> (drivemap_mod_SOURCES): new variable
> (drivemap_mod_CFLAGS): likewise
> (drivemap_mod_LDFLAGS): likewise
> (drivemap_mod_ASFLAGS): likewise
>=20
> * commands/i386/pc/drivemap.c: new file
> * commands/i386/pc/drivemap_int13h.S: likewise

Ok then, I'm copying your template:

2009-05-09 Javier Martin <lordhabbit@gmail.com>

	New module drivemap: allows remapping of BIOS disks
=09
	* conf/i386-pc.rmk (pkglib_MODULES): add drivemap.mod
	(drivemap_mod_SOURCES): new variable
	(drivemap_mod_CFLAGS): likewise
	(drivemap_mod_LDFLAGS): likewise
	(drivemap_mod_ASFLAGS): likewise
	* commands/i386/pc/drivemap.c: new file
	* commands/i386/pc/drivemap_int13h.S: likewise

OK, I have a good feeling about this version of the patch. Most
importantly, it still works!!

Cheers!

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-++VLAvFMfMOA3R3y7dZR
Content-Disposition: attachment; filename="drivemap.12.patch"
Content-Type: text/x-patch; name="drivemap.12.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

SW5kZXg6IGNvbmYvaTM4Ni1wYy5ybWsNCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NCi0tLSBjb25mL2kzODYtcGMucm1r
CShyZXZpc2lvbiAyMjAxKQ0KKysrIGNvbmYvaTM4Ni1wYy5ybWsJKHdvcmtpbmcgY29weSkNCkBA
IC0xODUsOCArMTg1LDE1IEBADQogCWFvdXQubW9kIGJzZC5tb2QgcHhlLm1vZCBweGVjbWQubW9k
IGRhdGV0aW1lLm1vZCBkYXRlLm1vZCBcDQogCWRhdGVob29rLm1vZCBsc21tYXAubW9kIGF0YV9w
dGhydS5tb2QgaGRwYXJtLm1vZCBcDQogCXVzYi5tb2QgdWhjaS5tb2Qgb2hjaS5tb2QgdXNidGVz
dC5tb2QgdXNibXMubW9kIHVzYl9rZXlib2FyZC5tb2QgXA0KLQllZmllbXUubW9kIG1tYXAubW9k
IGFjcGkubW9kDQorCWVmaWVtdS5tb2QgbW1hcC5tb2QgYWNwaS5tb2QgZHJpdmVtYXAubW9kDQog
DQorIyBGb3IgZHJpdmVtYXAubW9kLg0KK2RyaXZlbWFwX21vZF9TT1VSQ0VTID0gY29tbWFuZHMv
aTM4Ni9wYy9kcml2ZW1hcC5jIFwNCisgICAgICAgICAgICAgICAgICAgICAgIGNvbW1hbmRzL2kz
ODYvcGMvZHJpdmVtYXBfaW50MTNoLlMNCitkcml2ZW1hcF9tb2RfQVNGTEFHUyA9ICQoQ09NTU9O
X0FTRkxBR1MpDQorZHJpdmVtYXBfbW9kX0NGTEFHUyA9ICQoQ09NTU9OX0NGTEFHUykNCitkcml2
ZW1hcF9tb2RfTERGTEFHUyA9ICQoQ09NTU9OX0xERkxBR1MpDQorDQogIyBGb3IgZWZpZW11Lm1v
ZC4NCiBlZmllbXVfbW9kX1NPVVJDRVMgPSBlZmllbXUvbWFpbi5jIGVmaWVtdS9pMzg2L2xvYWRj
b3JlMzIuYyBcDQogCQkgICAgIGVmaWVtdS9pMzg2L2xvYWRjb3JlNjQuYyBlZmllbXUvaTM4Ni9w
Yy9jZmd0YWJsZXMuYyBcDQpJbmRleDogY29tbWFuZHMvaTM4Ni9wYy9kcml2ZW1hcC5jDQo9PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09DQotLS0gY29tbWFuZHMvaTM4Ni9wYy9kcml2ZW1hcC5jCShyZXZpc2lvbiAwKQ0KKysr
IGNvbW1hbmRzL2kzODYvcGMvZHJpdmVtYXAuYwkocmV2aXNpb24gMCkNCkBAIC0wLDAgKzEsNDQz
IEBADQorLyogZHJpdmVtYXAuYyAtIGNvbW1hbmQgdG8gbWFuYWdlIHRoZSBCSU9TIGRyaXZlIG1h
cHBpbmdzLiAgKi8NCisvKg0KKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVy
DQorICogIENvcHlyaWdodCAoQykgMjAwOCwgMjAwOSAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuDQorICoNCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJp
YnV0ZSBpdCBhbmQvb3IgbW9kaWZ5DQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5DQorICogIHRoZSBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yDQor
ICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uDQorICoNCisgKiAgR1JVQiBp
cyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLA0KKyAqICBi
dXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50
eSBvZg0KKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBV
UlBPU0UuICBTZWUgdGhlDQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3Jl
IGRldGFpbHMuDQorICoNCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UNCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYg
bm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Lg0KKyAqLw0KKw0KKyNpbmNs
dWRlIDxncnViL2V4dGNtZC5oPg0KKyNpbmNsdWRlIDxncnViL2RsLmg+DQorI2luY2x1ZGUgPGdy
dWIvbW0uaD4NCisjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+DQorI2luY2x1ZGUgPGdydWIvZGlzay5o
Pg0KKyNpbmNsdWRlIDxncnViL21hY2hpbmUvYmlvc2Rpc2suaD4NCisjaW5jbHVkZSA8Z3J1Yi9s
b2FkZXIuaD4NCisjaW5jbHVkZSA8Z3J1Yi9tYWNoaW5lL21lbW9yeS5oPg0KKw0KKw0KKyNkZWZp
bmUgTU9ETkFNRSAiZHJpdmVtYXAiDQorDQorc3RhdGljIGdydWJfZXh0Y21kX3QgY21kX3JlZ2hh
bmRsZTsNCisNCisvKiBSZW1lbWJlciB0byB1cGRhdGUgZW51bSBvcHRfaWR4cyBhY2NvcmRpbmds
eS4gICovDQorc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0g
ew0KKyAgeyJsaXN0IiwgJ2wnLCAwLCAic2hvdyB0aGUgY3VycmVudCBtYXBwaW5ncyIsIDAsIDB9
LA0KKyAgeyJyZXNldCIsICdyJywgMCwgInJlc2V0IGFsbCBtYXBwaW5ncyB0byB0aGUgZGVmYXVs
dCB2YWx1ZXMiLCAwLCAwfSwNCisgIHsic3dhcCIsICdzJywgMCwgInBlcmZvcm0gYm90aCBkaXJl
Y3QgYW5kIHJldmVyc2UgbWFwcGluZ3MiLCAwLCAwfSwNCisgIHswLCAwLCAwLCAwLCAwLCAwfQ0K
K307DQorDQorLyogUmVtZW1iZXIgdG8gdXBkYXRlIG9wdGlvbnNbXSBhY2NvcmRpbmdseS4gICov
DQorZW51bSBvcHRfaWR4cw0KK3sNCisgIE9QVElEWF9MSVNUID0gMCwNCisgIE9QVElEWF9SRVNF
VCwNCisgIE9QVElEWF9TV0FQLA0KK307DQorDQorLyogUmVhbG1vZGUgZmFyIHB0ciAoMiAqIDE2
YikgdG8gdGhlIHByZXZpb3VzIElOVDEzaCBoYW5kbGVyLiAgKi8NCitleHRlcm4gZ3J1Yl91aW50
MzJfdCBncnViX2RyaXZlbWFwX2ludDEzX29sZGhhbmRsZXI7DQorDQorLyogVGhlIHR5cGUgInZv
aWQiIGlzIHVzZWQgZm9yIGltcG9ydGVkIGFzc2VtYmx5IGxhYmVscywgdGFrZXMgbm8gc3RvcmFn
ZSBhbmQNCisgICBzZXJ2ZXMganVzdCB0byB0YWtlIHRoZSBhZGRyZXNzIHdpdGggJmxhYmVsLiAg
RG8gTk9UIHB1dCB2b2lkKiBoZXJlLiAgKi8NCisvKiBTdGFydCBvZiB0aGUgaGFuZGxlciBidW5k
bGUuICAqLw0KK2V4dGVybiBjb25zdCB2b2lkIGdydWJfZHJpdmVtYXBfaW50MTNfaGFuZGxlcl9i
YXNlOw0KKy8qIFN0YXJ0IG9mIHRoZSBkcml2ZSBtYXBwaW5ncyBhcmVhIChzcGFjZSByZXNlcnZl
ZCBhdCBydW50aW1lKS4gICovDQorZXh0ZXJuIGNvbnN0IHZvaWQgZ3J1Yl9kcml2ZW1hcF9pbnQx
M19tYXBzdGFydDsNCisvKiBUaGUgYXNzZW1ibHkgZnVuY3Rpb24gdG8gcmVwbGFjZSB0aGUgb2xk
IElOVDEzaCBoYW5kbGVyLiBJdCBzaG91bGQgbm90IGJlDQorICAgY2FsbGVkIGJlY2F1c2UgaXQg
ZG9lcyBub3QgZm9sbG93IGFueSBDIGNhbGxzcGVjcyBhbmQgcmV0dXJucyB3aXRoIElSRVQuICAq
Lw0KK2V4dGVybiBjb25zdCB2b2lkIGdydWJfZHJpdmVtYXBfaW50MTNfaGFuZGxlcjsNCisNCit0
eXBlZGVmIHN0cnVjdCBkcml2ZW1hcF9ub2RlDQorew0KKyAgc3RydWN0IGRyaXZlbWFwX25vZGUg
Km5leHQ7DQorICBncnViX3VpbnQ4X3QgbmV3ZHJpdmU7DQorICBncnViX3VpbnQ4X3QgcmVkaXJ0
bzsNCit9IGRyaXZlbWFwX25vZGVfdDsNCisNCitzdGF0aWMgZHJpdmVtYXBfbm9kZV90ICptYXBf
aGVhZDsNCitzdGF0aWMgdm9pZCAqaW5zdGhhbmRsZXJfaG9vazsNCitzdGF0aWMgaW50IGhhbmRs
ZXJtZW1faG5kOw0KK3N0YXRpYyBncnViX2Vycl90IGluc3RhbGxfaW50MTNfaGFuZGxlciAoaW50
IG5vcmV0IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSk7DQorc3RhdGljIGdydWJfZXJyX3QgdW5p
bnN0YWxsX2ludDEzX2hhbmRsZXIgKHZvaWQpOw0KKw0KKy8qIFB1dHMgdGhlIHNwZWNpZmllZCBt
YXBwaW5nIGludG8gdGhlIHRhYmxlLCByZXBsYWNpbmcgYW4gZXhpc3RpbmcgbWFwcGluZw0KKyAg
IGZvciBuZXdkcml2ZSBvciBhZGRpbmcgYSBuZXcgb25lIGlmIHJlcXVpcmVkLiAgKi8NCitzdGF0
aWMgZ3J1Yl9lcnJfdA0KK2RyaXZlbWFwX3NldCAoZ3J1Yl91aW50OF90IG5ld2RyaXZlLCBncnVi
X3VpbnQ4X3QgcmVkaXJ0bykNCit7DQorICBkcml2ZW1hcF9ub2RlX3QgKm1hcHBpbmcgPSAwOw0K
KyAgZHJpdmVtYXBfbm9kZV90ICpzZWFyY2ggPSBtYXBfaGVhZDsNCisgIHdoaWxlIChzZWFyY2gp
DQorICAgIHsNCisgICAgICBpZiAoc2VhcmNoLT5uZXdkcml2ZSA9PSBuZXdkcml2ZSkNCisJew0K
KwkgIG1hcHBpbmcgPSBzZWFyY2g7DQorCSAgYnJlYWs7DQorCX0NCisgICAgICBzZWFyY2ggPSBz
ZWFyY2gtPm5leHQ7DQorICAgIH0NCisNCisgIC8qIENoZWNrIGZvciBwcmUtZXhpc3RpbmcgbWFw
cGluZ3MgdG8gbW9kaWZ5IGJlZm9yZSBjcmVhdGluZyBhIG5ldyBvbmUuICAqLw0KKyAgaWYgKG1h
cHBpbmcpDQorICAgIG1hcHBpbmctPnJlZGlydG8gPSByZWRpcnRvOw0KKyAgZWxzZQ0KKyAgICB7
DQorICAgICAgbWFwcGluZyA9IGdydWJfbWFsbG9jIChzaXplb2YgKGRyaXZlbWFwX25vZGVfdCkp
Ow0KKyAgICAgIGlmICghIG1hcHBpbmcpDQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfTUVNT1JZLA0KKwkJCSAgICJjYW5ub3QgYWxsb2NhdGUgbWFwIGVudHJ5LCBub3QgZW5v
dWdoIG1lbW9yeSIpOw0KKyAgICAgIG1hcHBpbmctPm5ld2RyaXZlID0gbmV3ZHJpdmU7DQorICAg
ICAgbWFwcGluZy0+cmVkaXJ0byA9IHJlZGlydG87DQorICAgICAgbWFwcGluZy0+bmV4dCA9IG1h
cF9oZWFkOw0KKyAgICAgIG1hcF9oZWFkID0gbWFwcGluZzsNCisgICAgfQ0KKyAgcmV0dXJuIEdS
VUJfRVJSX05PTkU7DQorfQ0KKw0KKy8qIFJlbW92ZXMgdGhlIG1hcHBpbmcgZm9yIG5ld2RyaXZl
IGZyb20gdGhlIHRhYmxlLiAgSWYgdGhlcmUgaXMgbm8gbWFwcGluZywNCisgICB0aGVuIHRoaXMg
ZnVuY3Rpb24gYmVoYXZlcyBsaWtlIGEgbm8tb3Agb24gdGhlIG1hcC4gICovDQorc3RhdGljIHZv
aWQNCitkcml2ZW1hcF9yZW1vdmUgKGdydWJfdWludDhfdCBuZXdkcml2ZSkNCit7DQorICBkcml2
ZW1hcF9ub2RlX3QgKm1hcHBpbmcgPSAwOw0KKyAgZHJpdmVtYXBfbm9kZV90ICpzZWFyY2ggPSBt
YXBfaGVhZDsNCisgIGRyaXZlbWFwX25vZGVfdCAqcHJldmlvdXMgPSAwOw0KKw0KKyAgd2hpbGUg
KHNlYXJjaCkNCisgICAgew0KKyAgICAgIGlmIChzZWFyY2gtPm5ld2RyaXZlID09IG5ld2RyaXZl
KQ0KKwl7DQorCSAgbWFwcGluZyA9IHNlYXJjaDsNCisJICBicmVhazsNCisJfQ0KKyAgICAgIHBy
ZXZpb3VzID0gc2VhcmNoOw0KKyAgICAgIHNlYXJjaCA9IHNlYXJjaC0+bmV4dDsNCisgICAgfQ0K
Kw0KKyAgaWYgKG1hcHBpbmcpDQorICAgIHsNCisgICAgICBpZiAocHJldmlvdXMpDQorCXByZXZp
b3VzLT5uZXh0ID0gbWFwcGluZy0+bmV4dDsNCisgICAgICBlbHNlDQorCW1hcF9oZWFkID0gbWFw
cGluZy0+bmV4dDsNCisgICAgICBncnViX2ZyZWUgKG1hcHBpbmcpOw0KKyAgICB9DQorfQ0KKw0K
Ky8qIEdpdmVuIGEgZGV2aWNlIG5hbWUsIHJlc29sdmVzIGl0cyBCSU9TIGRpc2sgbnVtYmVyIGFu
ZCBzdG9yZXMgaXQgaW4gdGhlDQorICAgcGFzc2VkIGxvY2F0aW9uLCB3aGljaCBzaG91bGQgb25s
eSBiZSB0cnVzdGVkIGlmIEVSUl9OT05FIGlzIHJldHVybmVkLiAgKi8NCitzdGF0aWMgZ3J1Yl9l
cnJfdA0KK3BhcnNlX2Jpb3NkaXNrIChjb25zdCBjaGFyICpuYW1lLCBncnViX3VpbnQ4X3QgKiBk
aXNrbnVtKQ0KK3sNCisgIGdydWJfZGlza190IGRpc2s7DQorICAvKiBTa2lwIHRoZSBmaXJzdCAo
IGluIChoZDApIC0gZGlza19vcGVuIHdhbnRzIGp1c3QgdGhlIG5hbWUuICAqLw0KKyAgaWYgKCpu
YW1lID09ICcoJykNCisgICAgbmFtZSsrOw0KKw0KKyAgZGlzayA9IGdydWJfZGlza19vcGVuIChu
YW1lKTsNCisgIGlmICghIGRpc2spDQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9V
TktOT1dOX0RFVklDRSwgInVua25vd24gZGV2aWNlIFwiJXNcIiIsIG5hbWUpOw0KKyAgY29uc3Qg
ZW51bSBncnViX2Rpc2tfZGV2X2lkIGlkID0gZGlzay0+ZGV2LT5pZDsNCisgIC8qIFRoZSBmb2xs
b3dpbmcgYXNzaWdubWVudCBpcyBvbmx5IHNvdW5kIGlmIHRoZSBkZXZpY2UgaXMgaW5kZWVkIGEN
CisgICAgIGJpb3NkaXNrLiAgVGhlIGNhbGxlciBtdXN0IGNoZWNrIHRoZSByZXR1cm4gdmFsdWUu
ICAqLw0KKyAgaWYgKGRpc2tudW0pDQorICAgICpkaXNrbnVtID0gZGlzay0+aWQ7DQorICBncnVi
X2Rpc2tfY2xvc2UgKGRpc2spOw0KKyAgaWYgKGlkICE9IEdSVUJfRElTS19ERVZJQ0VfQklPU0RJ
U0tfSUQpDQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCAiJXMg
aXMgbm90IGEgQklPUyBkaXNrIiwgbmFtZSk7DQorICByZXR1cm4gR1JVQl9FUlJfTk9ORTsNCit9
DQorDQorLyogR2l2ZW4gYSBCSU9TIGRpc2sgbnVtYmVyLCByZXR1cm5zIGl0cyBHUlVCIGRldmlj
ZSBuYW1lIGlmIGl0IGV4aXN0cy4gIA0KKyAgIElmIHRoZSBjYWxsIHN1Y2NlZWRzLCB0aGUgcmVz
dWx0aW5nIGRldmljZSBzdHJpbmcgbXVzdCBiZSBmcmVlZC4gIA0KKyAgIEZvciBub25leGlzdGlu
ZyBCSU9TIGRpc2sgbnVtYmVycywgdGhpcyBmdW5jdGlvbiByZXR1cm5zDQorICAgR1JVQl9FUlJf
VU5LTk9XTl9ERVZJQ0UuICAqLw0KK3N0YXRpYyBncnViX2Vycl90DQorcmV2cGFyc2VfYmlvc2Rp
c2sgKGNvbnN0IGdydWJfdWludDhfdCBkbnVtLCBjb25zdCBjaGFyICoqb3V0cHV0KQ0KK3sNCisg
IGludCBmb3VuZCA9IDA7DQorICBhdXRvIGludCBmaW5kIChjb25zdCBjaGFyICpuYW1lKTsNCisg
IGludCBmaW5kIChjb25zdCBjaGFyICpuYW1lKQ0KKyAgew0KKyAgICBjb25zdCBncnViX2Rpc2tf
dCBkaXNrID0gZ3J1Yl9kaXNrX29wZW4gKG5hbWUpOw0KKyAgICBpZiAoISBkaXNrKQ0KKyAgICAg
IHJldHVybiAwOw0KKyAgICBpZiAoZGlzay0+aWQgPT0gZG51bSAmJiBkaXNrLT5kZXYtPmlkID09
IEdSVUJfRElTS19ERVZJQ0VfQklPU0RJU0tfSUQpDQorICAgICAgew0KKwlmb3VuZCA9IDE7DQor
CWlmIChvdXRwdXQpDQorCSAgKm91dHB1dCA9IGdydWJfc3RyZHVwIChuYW1lKTsNCisgICAgICB9
DQorICAgIGdydWJfZGlza19jbG9zZSAoZGlzayk7DQorICAgIHJldHVybiBmb3VuZDsNCisgIH0N
CisNCisgIGdydWJfZGlza19kZXZfaXRlcmF0ZSAoZmluZCk7DQorICBpZiAoZm91bmQpDQorICAg
IHJldHVybiBHUlVCX0VSUl9OT05FOw0KKyAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX1VO
S05PV05fREVWSUNFLCAiQklPUyBkaXNrICUwMnggbm90IGZvdW5kIiwgZG51bSk7DQorfQ0KKw0K
Ky8qIEdpdmVuIGEgR1JVQi1saWtlIGRldmljZSBuYW1lIGFuZCBhIGNvbnZlbmllbnQgbG9jYXRp
b24sIHN0b3JlcyB0aGUNCisgICByZWxhdGVkIEJJT1MgZGlzayBudW1iZXIuICBBY2NlcHRzIGRl
dmljZXMgbGlrZSBcKChmfGgpZE5cKSwgd2l0aA0KKyAgIDAgPD0gTiA8IDEyOC4gICovDQorc3Rh
dGljIGdydWJfZXJyX3QNCit0cnlwYXJzZV9kaXNrc3RyaW5nIChjb25zdCBjaGFyICpzdHIsIGdy
dWJfdWludDhfdCAqIG91dHB1dCkNCit7DQorICAvKiBTa2lwIG9wZW5pbmcgcGFyZW4gaW4gb3Jk
ZXIgdG8gYWxsb3cgYm90aCAoaGQwKSBhbmQgaGQwLiAgKi8NCisgIGlmICgqc3RyID09ICcoJykN
CisgICAgc3RyKys7DQorICBpZiAoKHN0clswXSA9PSAnZicgfHwgc3RyWzBdID09ICdoJykgJiYg
c3RyWzFdID09ICdkJykNCisgICAgew0KKyAgICAgIGdydWJfdWludDhfdCBiaW9zX251bSA9IChz
dHJbMF0gPT0gJ2gnKSA/IDB4ODAgOiAweDAwOw0KKyAgICAgIHVuc2lnbmVkIGxvbmcgZHJpdmVu
dW0gPSBncnViX3N0cnRvdWwgKHN0ciArIDIsIDAsIDApOw0KKyAgICAgIGlmIChncnViX2Vycm5v
ID09IEdSVUJfRVJSX05PTkUgJiYgZHJpdmVudW0gPCAxMjgpDQorCXsNCisJICBiaW9zX251bSB8
PSBkcml2ZW51bTsNCisJICBpZiAob3V0cHV0KQ0KKwkgICAgKm91dHB1dCA9IGJpb3NfbnVtOw0K
KwkgIHJldHVybiBHUlVCX0VSUl9OT05FOw0KKwl9DQorICAgIH0NCisgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJkZXZpY2UgZm9ybWF0IFwiJXNcIiAiDQorCQkg
ICAgICJpbnZhbGlkOiBtdXN0IGJlIChmfGgpZE4sIHdpdGggMCA8PSBOIDwgMTI4Iiwgc3RyKTsN
Cit9DQorDQorc3RhdGljIGdydWJfZXJyX3QNCitncnViX2NtZF9kcml2ZW1hcCAoc3RydWN0IGdy
dWJfZXh0Y21kICpjbWQsIGludCBhcmdjLCBjaGFyICoqYXJncykNCit7DQorICBpZiAoY21kLT5z
dGF0ZVtPUFRJRFhfTElTVF0uc2V0IHx8IGFyZ2MgPT0gMCkNCisgICAgew0KKyAgICAgIC8qIFNo
b3c6IGxpc3QgbWFwcGluZ3MuICAqLw0KKyAgICAgIGlmICghIG1hcF9oZWFkKQ0KKyAgICAgICAg
ew0KKwkgIGdydWJfcHJpbnRmICgiTm8gZHJpdmVzIGhhdmUgYmVlbiByZW1hcHBlZCIpOw0KKwkg
IHJldHVybiBHUlVCX0VSUl9OT05FOw0KKwl9DQorICAgICAgZ3J1Yl9wcmludGYgKCJTaG93aW5n
IG9ubHkgcmVtYXBwZWQgZHJpdmVzLlxuIik7DQorICAgICAgZ3J1Yl9wcmludGYgKCJCSU9TIGRp
c2sgI251bSAtLS0tPiBHUlVCIGRldmljZVxuIik7DQorICAgICAgZHJpdmVtYXBfbm9kZV90ICpj
dXJub2RlID0gbWFwX2hlYWQ7DQorICAgICAgd2hpbGUgKGN1cm5vZGUpDQorCXsNCisJICBjb25z
dCBjaGFyICpkbmFtZSA9IDA7DQorCSAgZ3J1Yl9lcnJfdCBlcnIgPSByZXZwYXJzZV9iaW9zZGlz
ayAoY3Vybm9kZS0+cmVkaXJ0bywgJmRuYW1lKTsNCisJICBpZiAoZXJyICE9IEdSVUJfRVJSX05P
TkUpDQorCSAgICByZXR1cm4gZXJyOw0KKwkgIGdydWJfcHJpbnRmICgiJWNEICMlLTN1ICgweCUw
MngpICAgICAgICVzXG4iLA0KKwkJICAgICAgIChjdXJub2RlLT5uZXdkcml2ZSAmIDB4ODApID8g
J0gnIDogJ0YnLA0KKwkJICAgICAgIGN1cm5vZGUtPm5ld2RyaXZlICYgMHg3RiwgY3Vybm9kZS0+
bmV3ZHJpdmUsDQorCQkgICAgICAgZG5hbWUpOw0KKwkgIGN1cm5vZGUgPSBjdXJub2RlLT5uZXh0
Ow0KKwkgIGdydWJfZnJlZSAoKGNoYXIgKikgZG5hbWUpOw0KKwl9DQorICAgICAgcmV0dXJuIEdS
VUJfRVJSX05PTkU7DQorICAgIH0NCisgIGVsc2UgaWYgKGNtZC0+c3RhdGVbT1BUSURYX1JFU0VU
XS5zZXQpDQorICAgIHsNCisgICAgICAvKiBSZXNldDoganVzdCBkZWxldGUgYWxsIG1hcHBpbmdz
LCBmcmVlaW5nIHRoZWlyIG1lbW9yeS4gICovDQorICAgICAgZHJpdmVtYXBfbm9kZV90ICpjdXJu
b2RlID0gbWFwX2hlYWQ7DQorICAgICAgZHJpdmVtYXBfbm9kZV90ICpwcmV2bm9kZSA9IDA7DQor
ICAgICAgd2hpbGUgKGN1cm5vZGUpDQorCXsNCisJICBwcmV2bm9kZSA9IGN1cm5vZGU7DQorCSAg
Y3Vybm9kZSA9IGN1cm5vZGUtPm5leHQ7DQorCSAgZ3J1Yl9mcmVlIChwcmV2bm9kZSk7DQorCX0N
CisgICAgICBtYXBfaGVhZCA9IDA7DQorICAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7DQorICAg
IH0NCisgICAgDQorICAvKiBOZWl0aGVyIGZsYWc6IHB1dCBtYXBwaW5nLiAgKi8NCisgIGdydWJf
dWludDhfdCBtYXBmcm9tID0gMDsNCisgIGdydWJfdWludDhfdCBtYXB0byA9IDB4RkY7DQorICBn
cnViX2Vycl90IGVycjsNCisNCisgIGlmIChhcmdjICE9IDIpDQorICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJ0d28gYXJndW1lbnRzIHJlcXVpcmVkIik7DQor
DQorICBlcnIgPSBwYXJzZV9iaW9zZGlzayAoYXJnc1swXSwgJm1hcGZyb20pOw0KKyAgaWYgKGVy
ciAhPSBHUlVCX0VSUl9OT05FKQ0KKyAgICByZXR1cm4gZXJyOw0KKw0KKyAgLyogV2hlbiBzd2Fw
cGluZyB3ZSByZXF1aXJlIGJvdGggZGV2aWNlcyB0byBiZSBCSU9TIGRpc2tzLCBidXQgd2hlbg0K
KyAgICAgcGVyZm9ybWluZyBkaXJlY3QgbWFwcGluZ3Mgd2Ugb25seSByZXF1aXJlIHRoZSAybmQg
YXJndW1lbnQgdG8gbG9vaw0KKyAgICAgbGlrZSBhIEJJT1MgZGlzayBpbiBvcmRlciB0byByZXNv
bHZlIGl0IGludG8gYSBCSU9TIGRpc2sgbnVtYmVyLiAgKi8NCisgIGlmIChjbWQtPnN0YXRlW09Q
VElEWF9TV0FQXS5zZXQpDQorICAgIGVyciA9IHBhcnNlX2Jpb3NkaXNrIChhcmdzWzFdLCAmbWFw
dG8pOw0KKyAgZWxzZQ0KKyAgICBlcnIgPSB0cnlwYXJzZV9kaXNrc3RyaW5nIChhcmdzWzFdLCAm
bWFwdG8pOw0KKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQ0KKyAgICByZXR1cm4gZXJyOw0K
Kw0KKyAgaWYgKG1hcHRvID09IG1hcGZyb20pDQorICAgIHsNCisgICAgICAvKiBSZXNldCB0byBk
ZWZhdWx0LiAgKi8NCisgICAgICBncnViX2RwcmludGYgKE1PRE5BTUUsICJSZW1vdmluZyB0aGUg
bWFwcGluZyBmb3IgJXMgKCUwMngpIiwNCisJCSAgICBhcmdzWzBdLCBtYXBmcm9tKTsNCisgICAg
ICBkcml2ZW1hcF9yZW1vdmUgKG1hcGZyb20pOw0KKyAgICAgIHJldHVybiBHUlVCX0VSUl9OT05F
Ow0KKyAgICB9DQorICAvKiBTZXQgdGhlIG1hcHBpbmcgZm9yIHRoZSBkaXNrIChvdmVyd3JpdGVz
IGFueSBleGlzdGluZyBtYXBwaW5nKS4gICovDQorICBncnViX2RwcmludGYgKE1PRE5BTUUsICIl
cyAlcyAoJTAyeCkgPSAlcyAoJTAyeClcbiIsDQorCQljbWQtPnN0YXRlW09QVElEWF9TV0FQXS5z
ZXQgPyAiU3dhcHBpbmciIDogIk1hcHBpbmciLA0KKwkJYXJnc1sxXSwgbWFwdG8sIGFyZ3NbMF0s
IG1hcGZyb20pOw0KKyAgZXJyID0gZHJpdmVtYXBfc2V0IChtYXB0bywgbWFwZnJvbSk7DQorICAv
KiBJZiAtcywgcGVyZm9ybSB0aGUgcmV2ZXJzZSBtYXBwaW5nIHRvbyAob25seSBpZiB0aGUgZmly
c3Qgd2FzIE9LKS4gICovDQorICBpZiAoY21kLT5zdGF0ZVtPUFRJRFhfU1dBUF0uc2V0ICYmIGVy
ciA9PSBHUlVCX0VSUl9OT05FKQ0KKyAgICBlcnIgPSBkcml2ZW1hcF9zZXQgKG1hcGZyb20sIG1h
cHRvKTsNCisgIHJldHVybiBlcnI7DQorfQ0KKw0KK3R5cGVkZWYgc3RydWN0IF9fYXR0cmlidXRl
X18gKChwYWNrZWQpKSBpbnQxM21hcF9ub2RlDQorew0KKyAgZ3J1Yl91aW50OF90IGRpc2tudW07
DQorICBncnViX3VpbnQ4X3QgbWFwdG87DQorfSBpbnQxM21hcF9ub2RlX3Q7DQorDQorI2RlZmlu
ZSBJTlQxM0hfT0ZGU0VUKHgpICggKChncnViX3VpbnQ4X3QqKSh4KSkgLSAoKGdydWJfdWludDhf
dCopJmdydWJfZHJpdmVtYXBfaW50MTNfaGFuZGxlcl9iYXNlKSApDQorI2RlZmluZSBJTlQxM0hf
UkVCQVNFKHgpICggKHZvaWQqKSAoaGFuZGxlcl9iYXNlICsgKHgpKSApDQorI2RlZmluZSBJTlQx
M0hfVE9ORVdBRERSKHgpIElOVDEzSF9SRUJBU0UoIElOVDEzSF9PRkZTRVQoIHggKSApDQorDQor
LyogSW50MTNoIGhhbmRsZXIgaW5zdGFsbGVyIC0gcmVzZXJ2ZXMgY29udmVudGlvbmFsIG1lbW9y
eSBmb3IgdGhlIGhhbmRsZXIsDQorICAgY29waWVzIGl0IG92ZXIgYW5kIHNldHMgdGhlIElWVCBl
bnRyeSBmb3IgaW50MTNoLiAgDQorICAgVGhpcyBjb2RlIHJlc3RzIG9uIHRoZSBhc3N1bXB0aW9u
IHRoYXQgR1JVQiBkb2VzIG5vdCBhY3RpdmF0ZSBhbnkga2luZA0KKyAgIG9mIG1lbW9yeSBtYXBw
aW5nIGFwYXJ0IGZyb20gaWRlbnRpdHkgcGFnaW5nLCBzaW5jZSBpdCBhY2Nlc3Nlcw0KKyAgIHJl
YWxtb2RlIHN0cnVjdHVyZXMgYnkgdGhlaXIgYWJzb2x1dGUgYWRkcmVzc2VzLCBsaWtlIHRoZSBJ
VlQgYXQgMDsNCisgICBhbmQgdHJhbnNmb3JtcyBhIHBtb2RlIHBvaW50ZXIgaW50byBhIHJtb2Rl
IHNlZzpvZmYgZmFyIHB0ci4gICovDQorc3RhdGljIGdydWJfZXJyX3QNCitpbnN0YWxsX2ludDEz
X2hhbmRsZXIgKGludCBub3JldCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpDQorew0KKyAgZ3J1
Yl9zaXplX3QgZW50cmllcyA9IDA7DQorICBkcml2ZW1hcF9ub2RlX3QgKmN1cmVudHJ5ID0gbWFw
X2hlYWQ7DQorDQorICAvKiBDb3VudCBlbnRyaWVzIHRvIHByZXBhcmUgYSBjb250aWd1b3VzIG1h
cCBibG9jay4gICovDQorICB3aGlsZSAoY3VyZW50cnkpDQorICAgIHsNCisgICAgICBlbnRyaWVz
Kys7DQorICAgICAgY3VyZW50cnkgPSBjdXJlbnRyeS0+bmV4dDsNCisgICAgfQ0KKyAgaWYgKGVu
dHJpZXMgPT0gMCkNCisgICAgew0KKyAgICAgIC8qIE5vIG5lZWQgdG8gaW5zdGFsbCB0aGUgaW50
MTNoIGhhbmRsZXIuICAqLw0KKyAgICAgIGdydWJfZHByaW50ZiAoTU9ETkFNRSwgIk5vIGRyaXZl
cyBtYXJrZWQgYXMgcmVtYXBwZWQsIGluc3RhbGxhdGlvbiAiDQorCQkgICAgIm9mIGFuIGludDEz
aCBoYW5kbGVyIGlzIG5vdCByZXF1aXJlZC4iKTsNCisgICAgICByZXR1cm4gR1JVQl9FUlJfTk9O
RTsNCisgICAgfQ0KKyAgZWxzZQ0KKyAgICB7DQorICAgICAgLyogUmVhbCBtb2RlIElWVCBzbG90
IChzZWc6b2ZmIGZhciBwb2ludGVyKSBmb3IgaW50ZXJydXB0IDB4MTMuICAqLw0KKyAgICAgIGdy
dWJfdWludDMyX3QgKml2dHNsb3QgPSBVSU5UX1RPX1BUUiAoMHgwMDAwMDA0Yyk7DQorICAgICAg
LyogU2l6ZSBvZiB0aGUgZnVsbCBpbnQxMyBoYW5kbGVyICJidW5kbGUiLCBpbmNsdWRpbmcgY29k
ZSBhbmQgbWFwLiAgKi8NCisgICAgICBncnViX3VpbnQ2NF90IHRvdGFsX3NpemU7DQorICAgICAg
LyogQmFzZSBhZGRyZXNzIG9mIHRoZSBzcGFjZSByZXNlcnZlZCBmb3IgdGhlIGhhbmRsZXIgYnVu
ZGxlLiAgKi8NCisgICAgICBncnViX3VpbnQ4X3QgKmhhbmRsZXJfYmFzZSA9IDA7DQorICAgICAg
LyogQWRkcmVzcyBvZiB0aGUgbWFwIHdpdGhpbiB0aGUgZGVwbG95ZWQgYnVuZGxlLiAgKi8NCisg
ICAgICBpbnQxM21hcF9ub2RlX3QgKmhhbmRsZXJfbWFwOw0KKyAgICAgIC8qIFJlYWwgbW9kZSBJ
VlQgZW50cnkgKHNlZzpvZmYgZmFyIHBvaW50ZXIpIGZvciB0aGUgbmV3IGhhbmRsZXIuICAqLw0K
KyAgICAgIGdydWJfdWludDMyX3QgaXZ0ZW50cnk7DQorDQorICAgICAgZ3J1Yl9kcHJpbnRmIChN
T0ROQU1FLCAiSW5zdGFsbGluZyBpbnQxM2ggaGFuZGxlci4uLlxuIik7DQorDQorICAgICAgLyog
U2F2ZSB0aGUgcG9pbnRlciB0byB0aGUgb2xkIGhhbmRsZXIuICAqLw0KKyAgICAgIGdydWJfZHJp
dmVtYXBfaW50MTNfb2xkaGFuZGxlciA9ICppdnRzbG90Ow0KKyAgICAgIGdydWJfZHByaW50ZiAo
TU9ETkFNRSwgIk9sZCBpbnQxMyBoYW5kbGVyIGF0ICUwNHg6JTA0eFxuIiwNCisJCSAgICAoZ3J1
Yl9kcml2ZW1hcF9pbnQxM19vbGRoYW5kbGVyID4+IDE2KSAmIDB4MGZmZmYsDQorCQkgICAgZ3J1
Yl9kcml2ZW1hcF9pbnQxM19vbGRoYW5kbGVyICYgMHgwZmZmZik7DQorDQorICAgICAgLyogRmlu
ZCBhIHJtb2RlLXNlZ21lbnQtYWxpZ25lZCB6b25lIGluIGNvbnZlbnRpb25hbCBtZW1vcnkgYmln
DQorICAgICAgICAgZW5vdWdoIHRvIGhvbGQgdGhlIGhhbmRsZXIgYW5kIGl0cyBkYXRhLiAgKi8N
CisgICAgICB0b3RhbF9zaXplID0gSU5UMTNIX09GRlNFVCgmZ3J1Yl9kcml2ZW1hcF9pbnQxM19t
YXBzdGFydCkNCisJKyAoZW50cmllcyArIDEpICogc2l6ZW9mIChpbnQxM21hcF9ub2RlX3QpOw0K
KyAgICAgIGdydWJfZHByaW50ZiAoTU9ETkFNRSwgIlBheWxvYWQgaXMgJWxsdSBieXRlcyBsb25n
XG4iLCB0b3RhbF9zaXplKTsNCisgICAgICBoYW5kbGVyX2Jhc2UgPSBncnViX21tYXBfbWFsaWdu
X2FuZF9yZWdpc3RlciAoMTYsIHRvdGFsX3NpemUsDQorCQkJCQkJICAgICZoYW5kbGVybWVtX2hu
ZCwNCisJCQkJCQkgICAgR1JVQl9NQUNISU5FX01FTU9SWV9SRVNFUlZFRCwNCisJCQkJCQkgICAg
R1JVQl9NTUFQX01BTExPQ19MT1cpOw0KKyAgICAgIGlmICghIGhhbmRsZXJfYmFzZSkNCisJcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJDb3VsZCBub3QgcmVzZXJ2
ZSAiDQorCQkJICAgIm1lbW9yeSBmb3IgdGhlIGludDEzaCBoYW5kbGVyIik7DQorDQorICAgICAg
LyogQ29weSBpbnQxM2ggaGFuZGxlciBidW5kbGUgdG8gcmVzZXJ2ZWQgYXJlYS4gICovDQorICAg
ICAgZ3J1Yl9kcHJpbnRmIChNT0ROQU1FLCAiUmVzZXJ2ZWQgbWVtb3J5IGF0ICVwLCBjb3B5aW5n
IGhhbmRsZXIuLi5cbiIsDQorCQkgICAgaGFuZGxlcl9iYXNlKTsNCisgICAgICBncnViX21lbWNw
eSAoaGFuZGxlcl9iYXNlLCAmZ3J1Yl9kcml2ZW1hcF9pbnQxM19oYW5kbGVyX2Jhc2UsDQorCQkg
ICBJTlQxM0hfT0ZGU0VUICgmZ3J1Yl9kcml2ZW1hcF9pbnQxM19tYXBzdGFydCkpOw0KKw0KKyAg
ICAgIC8qIENvcHkgdGhlIG1hcHBpbmdzIHRvIHRoZSByZXNlcnZlZCBhcmVhLiAgKi8NCisgICAg
ICBjdXJlbnRyeSA9IG1hcF9oZWFkOw0KKyAgICAgIGdydWJfc2l6ZV90IGk7DQorICAgICAgaGFu
ZGxlcl9tYXAgPSBJTlQxM0hfVE9ORVdBRERSICgmZ3J1Yl9kcml2ZW1hcF9pbnQxM19tYXBzdGFy
dCk7DQorICAgICAgZ3J1Yl9kcHJpbnRmIChNT0ROQU1FLCAiVGFyZ2V0IG1hcCBhdCAlcCwgY29w
eWluZyBtYXBwaW5ncy4uLlxuIiwNCisJCSAgICBoYW5kbGVyX21hcCk7DQorICAgICAgZm9yIChp
ID0gMDsgaSA8IGVudHJpZXM7ICsraSwgY3VyZW50cnkgPSBjdXJlbnRyeS0+bmV4dCkNCisJew0K
KwkgIGhhbmRsZXJfbWFwW2ldLmRpc2tudW0gPSBjdXJlbnRyeS0+bmV3ZHJpdmU7DQorCSAgaGFu
ZGxlcl9tYXBbaV0ubWFwdG8gPSBjdXJlbnRyeS0+cmVkaXJ0bzsNCisJICBncnViX2RwcmludGYg
KE1PRE5BTUUsICJcdCMlZDogMHglMDJ4IDwtIDB4JTAyeFxuIiwgaSwNCisJCQloYW5kbGVyX21h
cFtpXS5kaXNrbnVtLCBoYW5kbGVyX21hcFtpXS5tYXB0byk7DQorCX0NCisgICAgICAvKiBTaWdu
YWwgZW5kLW9mLW1hcC4gICovDQorICAgICAgaGFuZGxlcl9tYXBbaV0uZGlza251bSA9IDA7DQor
ICAgICAgaGFuZGxlcl9tYXBbaV0ubWFwdG8gPSAwOw0KKyAgICAgIGdydWJfZHByaW50ZiAoTU9E
TkFNRSwgIlx0IyVkOiAweDAwIDwtIDB4MDAgKGVuZClcbiIsIGkpOw0KKw0KKyAgICAgIC8qIElu
c3RhbGwgb3VyIGZ1bmN0aW9uIGFzIHRoZSBpbnQxM2ggaGFuZGxlciBpbiB0aGUgSVZULiAgKi8N
CisgICAgICBpdnRlbnRyeSA9ICgoZ3J1Yl91aW50MzJfdCkgaGFuZGxlcl9iYXNlKSA8PCAxMjsJ
LyogU2VnbWVudCBhZGRyZXNzLiAgKi8NCisgICAgICBpdnRlbnRyeSB8PQ0KKwkoZ3J1Yl91aW50
MTZfdCkgSU5UMTNIX09GRlNFVCAoJmdydWJfZHJpdmVtYXBfaW50MTNfaGFuZGxlcik7DQorICAg
ICAgZ3J1Yl9kcHJpbnRmIChNT0ROQU1FLCAiTmV3IGludDEzIGhhbmRsZXIgSVZUIHBvaW50ZXI6
ICUwNHg6JTA0eFxuIiwNCisJCSAgICAoaXZ0ZW50cnkgPj4gMTYpICYgMHgwZmZmZiwgaXZ0ZW50
cnkgJiAweDBmZmZmKTsNCisgICAgICAqaXZ0c2xvdCA9IGl2dGVudHJ5Ow0KKw0KKyAgICAgIHJl
dHVybiBHUlVCX0VSUl9OT05FOw0KKyAgICB9DQorfQ0KKw0KK3N0YXRpYyBncnViX2Vycl90DQor
dW5pbnN0YWxsX2ludDEzX2hhbmRsZXIgKHZvaWQpDQorew0KKyAgZ3J1Yl91aW50MzJfdCAqaXZ0
c2xvdCA9IFVJTlRfVE9fUFRSICgweDAwMDAwMDRjKTsNCisNCisgIGlmIChncnViX2RyaXZlbWFw
X2ludDEzX29sZGhhbmRsZXIgIT0gMCkNCisgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7DQorDQor
ICAqaXZ0c2xvdCA9IGdydWJfZHJpdmVtYXBfaW50MTNfb2xkaGFuZGxlcjsNCisgIGdydWJfbW1h
cF9mcmVlX2FuZF91bnJlZ2lzdGVyIChoYW5kbGVybWVtX2huZCk7DQorICBncnViX2RyaXZlbWFw
X2ludDEzX29sZGhhbmRsZXIgPSAwOw0KKw0KKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7DQorfQ0K
Kw0KK0dSVUJfTU9EX0lOSVQgKGRyaXZlbWFwKQ0KK3sNCisgIGNtZF9yZWdoYW5kbGUgPSBncnVi
X3JlZ2lzdGVyX2V4dGNtZCAoTU9ETkFNRSwgZ3J1Yl9jbWRfZHJpdmVtYXAsDQorCQkJCQlHUlVC
X0NPTU1BTkRfRkxBR19CT1RILA0KKwkJCQkJTU9ETkFNRQ0KKwkJCQkJIiAtbCB8IC1yIHwgWy1z
XSBncnViZGV2IGJpb3NkaXNrIiwNCisJCQkJCSJNYW5hZ2UgdGhlIEJJT1MgZHJpdmUgbWFwcGlu
Z3MiLA0KKwkJCQkJb3B0aW9ucyk7DQorICBpbnN0aGFuZGxlcl9ob29rID0NCisgICAgZ3J1Yl9s
b2FkZXJfcmVnaXN0ZXJfcHJlYm9vdF9ob29rICgmaW5zdGFsbF9pbnQxM19oYW5kbGVyLA0KKwkJ
CQkgICAgICAgJnVuaW5zdGFsbF9pbnQxM19oYW5kbGVyLA0KKwkJCQkgICAgICAgR1JVQl9MT0FE
RVJfUFJFQk9PVF9IT09LX1BSSU9fTk9STUFMKTsNCit9DQorDQorR1JVQl9NT0RfRklOSSAoZHJp
dmVtYXApDQorew0KKyAgZ3J1Yl9sb2FkZXJfdW5yZWdpc3Rlcl9wcmVib290X2hvb2sgKGluc3Ro
YW5kbGVyX2hvb2spOw0KKyAgaW5zdGhhbmRsZXJfaG9vayA9IDA7DQorICBncnViX3VucmVnaXN0
ZXJfZXh0Y21kIChjbWRfcmVnaGFuZGxlKTsNCit9DQpJbmRleDogY29tbWFuZHMvaTM4Ni9wYy9k
cml2ZW1hcF9pbnQxM2guUw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIGNvbW1hbmRzL2kzODYvcGMvZHJpdmVt
YXBfaW50MTNoLlMJKHJldmlzaW9uIDApDQorKysgY29tbWFuZHMvaTM4Ni9wYy9kcml2ZW1hcF9p
bnQxM2guUwkocmV2aXNpb24gMCkNCkBAIC0wLDAgKzEsNzAgQEANCisvKiBkcml2ZW1hcF9pbnQx
M2guUyAtIGludGVycnVwdCBoYW5kbGVyIGZvciB0aGUgQklPUyBkcml2ZSByZW1hcHBlciAqLw0K
Ky8qDQorICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXINCisgKiAgQ29weXJp
Z2h0IChDKSAyMDA4LCAyMDA5ICBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4NCisgKg0K
KyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkNCisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkNCisgKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3INCisgKiAgKGF0IHlvdXIg
b3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4NCisgKg0KKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVk
IGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsDQorICogIGJ1dCBXSVRIT1VUIEFO
WSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mDQorICogIE1F
UkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0
aGUNCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4NCisg
Kg0KKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZQ0KKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0
cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uDQorICovDQorDQorI2luY2x1ZGUgPGdydWIvc3lt
Ym9sLmg+DQorDQorI2RlZmluZSBJTlQxM0hfT0ZGU0VUKHgpICgoeCkgLSBncnViX2RyaXZlbWFw
X2ludDEzX2hhbmRsZXJfYmFzZSkNCisNCisuY29kZTE2DQorDQorLyogQ29weSBzdGFydHMgaGVy
ZS4gIFdoZW4gZGVwbG95ZWQsIHRoaXMgbGFiZWwgbXVzdCBiZSBzZWdtZW50LWFsaWduZWQuICAq
Lw0KK1ZBUklBQkxFKGdydWJfZHJpdmVtYXBfaW50MTNfaGFuZGxlcl9iYXNlKQ0KKw0KKy8qIEZh
ciBwb2ludGVyIHRvIHRoZSBvbGQgaGFuZGxlci4gIFN0b3JlZCBhcyBhIENTOklQIGluIHRoZSBz
dHlsZSBvZiByZWFsLW1vZGUNCisgICBJVlQgZW50cmllcyAodGh1cyBQSTpTQyBpbiBtZW0pLiAg
Ki8NCitWQVJJQUJMRShncnViX2RyaXZlbWFwX2ludDEzX29sZGhhbmRsZXIpDQorICAgICAgIC53
b3JkIDB4MCwgMHgwDQorDQorLyogQWN0dWFsIGludDEzIGhhbmRsZXIuICBXZSB1c2UgcmVsYXRp
dmUgYWRkcmVzc2luZyB3aXRoIENTIGluIG9yZGVyIHRvIGJlIGFzDQorICAgdW5pbnRydXNpdmUg
YXMgcG9zc2libGUgd2l0aCByZWdpc3RlcnMgYW5kIHRoZSBzdGFjay4gICovDQorRlVOQ1RJT04o
Z3J1Yl9kcml2ZW1hcF9pbnQxM19oYW5kbGVyKQ0KKyAgICAgICAvKiBNYXAgdGhlIGRyaXZlIG51
bWJlciAoYWx3YXlzIGluIERMKS4gICovDQorICAgICAgIHB1c2gJJWF4DQorICAgICAgIHB1c2gJ
JWJ4DQorICAgICAgIHB1c2gJJXNpDQorICAgICAgIG1vdncJJElOVDEzSF9PRkZTRVQoZ3J1Yl9k
cml2ZW1hcF9pbnQxM19tYXBzdGFydCksICVieA0KKyAgICAgICB4b3J3CSVzaSwgJXNpDQorDQor
bW9yZV9yZW1haW5pbmc6DQorICAgICAgIG1vdncJJWNzOiglYngsJXNpKSwgJWF4DQorICAgICAg
IGNtcGIJJWFoLCAlYWwNCisgICAgICAganoJbm90X2ZvdW5kIC8qIERSVj1EU1QgPT4gbWFwIGVu
ZCAtIGRyaXZlIG5vdCByZW1hcHBlZCwga2VlcCBETC4gICovDQorICAgICAgIGNtcGIJJWRsLCAl
YWwNCisgICAgICAganoJZm91bmQgLyogRm91bmQgLSBkcml2ZSByZW1hcHBlZCwgbW9kaWZ5IERM
LiAgKi8NCisgICAgICAgYWRkdwkkMiwgJXNpDQorICAgICAgIGptcAltb3JlX3JlbWFpbmluZyAv
KiBOb3QgZm91bmQsIGJ1dCBtb3JlIHJlbWFpbmluZywgbG9vcC4gICovDQorDQorZm91bmQ6DQor
ICAgICAgIG1vdmIJJWFoLCAlZGwNCisNCitub3RfZm91bmQ6DQorICAgICAgIHBvcAklc2kNCisg
ICAgICAgcG9wCSVieA0KKyAgICAgICBwb3AJJWF4DQorICAgICAgIA0KKyAgICAgICAvKiBVcG9u
IGFycml2YWwgdG8gdGhpcyBwb2ludCB0aGUgc3RhY2sgbXVzdCBiZSBleGFjdGx5IGxpa2UgYXQg
ZW50cnkuICANCisgICAgICAgICAgVGhpcyBsb25nIGp1bXAgd2lsbCB0cmFuc2ZlciB0aGUgY2Fs
bGVyJ3Mgc3RhY2sgdG8gdGhlIG9sZCBJTlQxMw0KKyAgICAgICAgICBoYW5kbGVyLCB0aHVzIG1h
a2luZyBpdCByZXR1cm4gZGlyZWN0bHkgdG8gdGhlIG9yaWdpbmFsIGNhbGxlci4gICovDQorICAg
ICAgIGxqbXAJKiVjczpJTlQxM0hfT0ZGU0VUKGdydWJfZHJpdmVtYXBfaW50MTNfb2xkaGFuZGxl
cikNCisNCisNCisvKiBUaGlzIGxhYmVsIE1VU1QgYmUgYXQgdGhlIGVuZCBvZiB0aGUgY29waWVk
IGJsb2NrLCBzaW5jZSB0aGUgaW5zdGFsbGVyIGNvZGUNCisgICByZXNlcnZlcyBhZGRpdGlvbmFs
IHNwYWNlIGZvciBtYXBwaW5ncyBhdCBydW50aW1lIGFuZCBjb3BpZXMgdGhlbSBvdmVyIGl0LiAg
Ki8NCisuYWxpZ24gMg0KK1ZBUklBQkxFKGdydWJfZHJpdmVtYXBfaW50MTNfbWFwc3RhcnQpDQo=


--=-++VLAvFMfMOA3R3y7dZR--

--=-4JMU3OR/5fESuQBvNvnS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKBaRtAAoJEKSl+Fbdeo72tvEP/0Rj1uNgew2QQbkiOKHdCmFt
4hVzNFJ7lx1VQyI/n+E7cc1vfiW8MPoSTnzr3TBJKVOtrzeNTttZ+M3S7VFimwbC
p9whs+y9oOLZU2+iBGY6Y/Rc5aJdiAMLQ/Tl6NR4ceYZFtPsjmXR+GCr+bnSPSuR
S/OXTiU6VSB+r6rZC/poAlOJcXkZCcopKa8ov9MMcQosvjPuJpMGwb93CiLgrKj8
j4bdX3+PUhCgNZLGyqporRUsgNiwXszrxG0OnwOHzQaHq217xGx3DHF9d3iQZqS3
/l432R5CTzxbo9dOfxRnuRwtCmNSkPS2EF0/w7/13YMDrjuu35vzcgu6QRAagt3O
ZX2G8f+xlraiLlY7a6W4tvm7N2a9RRkm6jJb5EpdiPg8Dkv2FPBARFCi3NKcnVAu
p/XlmUChIwEBkJUq96/5VvAp1/40mMrSJxMhj8GZd0kp7cpCvr93vQke8Yy3ZKAW
wSC8ublRtbTsxZmkpKbalFf/Mvm9RJ5NDamE04MnoSxQoNu0hMtIhRbMy08zXQdb
UK6Wgr82ii78gyihzMKDZniRiLG/KFMbSQnw2TCSVAQL2Fqmg9LRT2aE6k6itIkk
g0SR1Stut9bVjVR9FKUZtYF1rWaeqMf4gp4PxXxqBvAQhsvFbbOgVcJHseuQmkjp
3G+jqjIMKd74lGD8VfNK
=jYfw
-----END PGP SIGNATURE-----

--=-4JMU3OR/5fESuQBvNvnS--



