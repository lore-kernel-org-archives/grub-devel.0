Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j5Fy4-00011b-4Y
	for mharc-grub-devel@gnu.org; Fri, 21 Feb 2020 16:36:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34757)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pjones@redhat.com>) id 1j5Fxx-0000xS-TB
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:36:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pjones@redhat.com>) id 1j5Fxu-0008C7-QY
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:36:08 -0500
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:21377)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pjones@redhat.com>) id 1j5Fxu-0008AM-Kp
 for grub-devel@gnu.org; Fri, 21 Feb 2020 16:36:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1582320964;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VHfempg+EAq2xVeAhAQBZ4Qtdppuq2DBbx8yqOsiISw=;
 b=EmscqfD9+ShCsSXk6VnNiV6MVqrGvjJcrsR4vnE2av4evgc9lB02O2Lsqjku036TIlWxqm
 9g8hBoGahxwv1uHXA/nsD37ZmS9QiWDa3fhdo5m9zMUkDO9Y97iluOzRXQlOM5SQoyhfuj
 EOc9I3M5neowNkW+Fx/nmi5wQC7zvU8=
Received: from mimecast-mx01.redhat.com (mimecast-mx01.redhat.com
 [209.132.183.4]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-13-pSsgnwbjOUyCcpHJq6tdmQ-1; Fri, 21 Feb 2020 16:36:02 -0500
X-MC-Unique: pSsgnwbjOUyCcpHJq6tdmQ-1
Received: from smtp.corp.redhat.com (int-mx05.intmail.prod.int.phx2.redhat.com
 [10.5.11.15])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx01.redhat.com (Postfix) with ESMTPS id 2ABE4107ACC9
 for <grub-devel@gnu.org>; Fri, 21 Feb 2020 21:36:01 +0000 (UTC)
Received: from redhat.com (dhcp-10-20-1-15.bss.redhat.com [10.20.1.15])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id C563591828
 for <grub-devel@gnu.org>; Fri, 21 Feb 2020 21:36:00 +0000 (UTC)
Date: Fri, 21 Feb 2020 16:35:59 -0500
From: Peter Jones <pjones@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Make grub_strtoul() "end" pointer have the right const
 params.
Message-ID: <20200221213559.7s3slg3vjmr34g5c@redhat.com>
References: <20200204210206.1256169-1-pjones@redhat.com>
 <2f461a03-8bbd-e3b7-0bdf-390beb74d73b@gmail.com>
 <20200219003211.lfwfmcjce2hpndzb@redhat.com>
 <b84f9663-d44d-5565-8469-7825e83ff318@gmail.com>
MIME-Version: 1.0
In-Reply-To: <b84f9663-d44d-5565-8469-7825e83ff318@gmail.com>
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.15
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 207.211.31.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 21 Feb 2020 21:36:13 -0000

On Tue, Feb 18, 2020 at 10:39:07PM -0500, Nicholas Vinson wrote:
> On 2/18/20 19:32, Peter Jones wrote:
> > On Tue, Feb 04, 2020 at 08:04:30PM -0500, Nicholas Vinson wrote:
> > > On 2/4/20 16:02, Peter Jones wrote:
> > > > grub_strtoul() and grub_strtoull() don't make the /pointer/ to "end=
" be
> > > > const like normal implementations do, and as a result, at many plac=
es in
> > >=20
> > > grub_strtoul() and grub_strtoull() appear to be patterned after the C
> > > standard functions strtoul() and strtoull().
> > >=20
> > > According to C18, the signatures for those functions are:
> > >=20
> > >      unsigned long int strtoul(const char * restrict nptr,
> > >                                char ** restrict endptr, int base);
> > >=20
> > >      unsigned long long int strtoull(const char * restrict nptr,
> > >                                      char ** restrict endptr, int bas=
e);
> >=20
> > It's true that the standard does not mandate any const usage on the
> > endptr parameter, and it does have restrict.  I'm happy to add restrict=
,
> > though I'm going to ignore it for the rest of this email, because the
> > standard literally says it changes no semantics.  Having "const" on bot=
h the
> > object pointed to by **endptr and on the outer pointer is still
> > compatible with the standard, though - nothing that's allowed by the
> > standard isn't allowed with those qualifiers.  Semantically, the
> > behavior is described in a way that is compatible with making those
> > const as well: the value written to *endptr must point inside the objec=
t
>=20
> I'm afraid that's not true.  That interpretation ignores the fact that th=
e
> caller is permitted to use both nptr (provided the first argument is not
> const char *) and endptr to modify the underlying object. For example, th=
e
> standard allows:
>=20
>     char *num =3D "12345_";
>     char *end;
>     unsigned long long l;
>=20
>     l =3D strtoull(num, &end, 10); // returns 12,345. end points to '_'
>=20
>     **endptr =3D '6';
(assuming you mean *end not **endptr)
>=20
>     l =3D strtoull(num, &end, 10); // returns 123,456. end points to '\0'
>=20
> With the proposed modifications all such use cases would require explicit
> casts to suppress the warning gcc would generate.

That's a fair point, this usage will get you a warning - but this is
another case where having to cast it to const for the call is a giant
flag saying "I'm doing something really weird" to anyone reading the
code.  This is also something that currently occurs in our moderately
large source tree exactly zero times, though there are five cases (three
in grub-core/lib/syslinux_parse.c , two in grub-core/net/http.c ) that
look vaguely similar to that, without actually changing the character
objects.

> > pointed to by nptr, and neither function is allowed to modify that
> > object. >
> > Adding the const requirement does give us benefits though:
> > - It means when someone is modifying grub_strtoul() or grub_strtoull(),
> >    as inevitably happens every once in a while, making an error which
> >    would violate those requirements will cause an error building that
> >    change, rather than making it in to the tree.  That is, "const char =
**"
> >    protects us from making an error that writes modifies the object npt=
r
> >    points at, and "char ** const" protects us from accidentally changin=
g
> >    the local pointer instead of the caller's pointer
>=20
> 'const char **' also requires the caller to cast away the const or use
> strange pointer arithmetic to modify the underlying object.

That's true, but it's also the case that since grub_strtoul() is not
strtoul(), neither having it or not having it is "right" or "wrong", but
just slightly different.  Looking at the code we've got, that gives us five=
 cases
where we have to do that cast, versus 26 cases where we currently have
to cast pointers to const char * objects by using (char **).  Between
that being a pretty big ratio and the actual advantages we get, I'd much
prefer to have this problem over what we've already got.

> 'char ** const' is probably OK semantically.

Yes, this part constrains behavior that is implicitly required of
upstream strtoul() implementations anyway.

> > - Likewise, if someone isn't thinking through what they're doing and
> >    takes the const out in order to "fix" some perceived problem, that
> >    should alert whomever is reviewing the code.  In both of these
>=20
> agreed.
>=20
> >    regards, having the const qualifiers helps us trust that our
> >    implementation is correct.
> > - It lets us pass in pointers that we *want* to be const from the
> >    caller's point of view.  It means that if a function calling strtoul=
()
> >    has a "const char *" argument, it can safely pass that as nptr as we=
ll
> >    as passing its address as endptr; without making the object const (i=
.e
>=20
> If you add the 'restrict' keyword, then endptr cannot point to any part o=
f
> the object nptr points to.

Assuming you meant that *endptr can't (endptr shouldn't even without
restrict, it's a pointer to a pointer), this is incorrect for several
reasons.  Firstly, because the type qualifier places restrictions on
*accesses* of objects referred to by the pointer, not on the *values* of
that pointer or any other.  Secondly, because of the type qualifier
syntax for * (see original commit message), with this declaration (and
the matching definition):

  unsigned long strtoul(const char * restrict nptr,
                        char ** restrict endptr, int base);
=20
the second argument declares the symbol endptr, which represents a
restrict-qualified pointer to a pointer to a character object.  Accesses
to the character object, i.e. *nptr=3D... or eventually **endptr=3D...) are
not restricted via the *second* argument's declaration, only the
accesses to *endptr are.  This qualifier says that nothing strtoul()
does will change the value of *endptr except assigning to *endptr,
either directly or indirectly.  That is, strtoul() can still do the
slightly obnoxious:

  char ** restrict * endptrptr =3D &endptr;
  **endptrptr =3D nptr;

but it can't do the rather insane:

  /* assume the caller did:
   *   char *ptrs[2] =3D { "12345_", NULL };
   *   unsigned long l =3D strtoul(ptrs[0], &ptrs[1], 10);
   */
  char **nptrptr =3D &nptr;
  *endptr =3D NULL;
  nptrptr[1] =3D nptr;

This code is horrifying, but without restrict on the second argument
(given that there are no other callers of strtoul()) the behavior is
defined and even correct.  In the presence of restrict it will result in
undefined behavior - but it's strtoul()'s behavior that's undefined, not
that of the caller.

There are also several behaviors banned by the restrict parameter on
nptr.

I can go into significantly more detail here, but the point is that
restrict doesn't actually matter to the "const" parts at all, and it
also doesn't really change much practically in terms of strtoul().

> The standard C functions have never allowed this
> usage which is why 'restrict' was added to the declarations in C99.

Again, no, that's not correct, it just wasn't ever a good idea, and in
an API it can lead to undesired or undefined behavior; with restrict
both of those cases become undefined.
=20
> It's syntactically valid to do this with the GRUB variants (just like
> it is with C89), but it's not logically valid.
>=20
> >    at least "const char ** endptr"), that'll get you a warning about
> >    discarding the type qualifier.  That applies equally to cases that
> >    want to wrap these functions with another function that has similar
> >    semantics; having const qualifiers allows that function to declare
> >    those things const or not.  Not having the qualifiers here means the
> >    calling function also can't, which is where we wind up having a lot =
of
> >    the ugly code.
>=20
> The wrapping functions can have all const parameters and still use the
> strto* functions without casting.  Example below:
>=20
>     long foo(const char *nptr, const char ** const endptr) {
>         char *tmp
>         long l;
>=20
>         l =3D strtoul(nptr, &tmp, 10);
>         *endptr =3D tmp;
>         return l;
>     }
>=20
> Are there functions in GRUB that attempt to do this?

Well, of course both grub_strtol() and grub_strtoul() just call into
grub_strtoull().

> > - The same applies to cases where the object is (or should be) genuinel=
y
> >    immutable - for instance, data that's in .rodata, in data provided
> >    by an option ROM, or firmware configuration table.  It is better to =
be
> >    able to keep the type qualifier throughout the whole stack.
> > - It allows the optimizer to make assumptions about how we're using it
> >    which may allow it to generate more efficient output without having =
to
> >    analyze the caller.
> >=20
> > > Therefore, I recommend the GRUB maintainers keep the existing signatu=
res for
> > > grub_strtoul() and grub_strtoull() as they more closely follow the
> > > signatures of the standard functions.
> >=20
> > Obviously, I don't agree.
> >=20
> > > I also skimmed through the rest of the changes and it seems to me mos=
t of
> > > the misuse of these calls could be solved simply by doing some variat=
ion of:
> > >=20
> > >      const char *ptr =3D ...;
> > >      char *end;
> > >=20
> > >      strtoul(ptr, &end, 10);
> > >      ptr =3D end;
> >=20
> > While this is valid in many of the existing cases, it's not as good in
> > several ways.  In addition to the last three points I made above, this
> > also creates an unnecessary alias into the character object, which the
> > compiler then has to track.  In this case, since it is both a qualified
> > type of the same type of object and a character object, it doesn't
> > violate the aliasing rules ("-fstrict-aliasing -Wstrict-aliasing" isn't
> > allowed to complain), but it can cause the compiler to both take longer
> > and generate more, slower code than if that were:
> >=20
> >    const char *ptr =3D ...;
> >    unsigned long val;
> >=20
> >    val =3D strtoul(ptr, &ptr, 10);
> >=20
>=20
> As I stated above this is not logically valid.

Again I don't agree; the compiler does the expected thing with it, and
we use it usefully already in many places.  It appears to comply with
the standard in every way *except* that it discards the const qualifier,
though the called function does in fact treat the character array and
the local endptr as if they are const.

> > That's true for both the caller and in the implementation of strtoul()
> > itself - though I don't think with current GCC it *will* cause the
> > strtoul() output to be much different, because it's pretty simple, but
> > for a more complex function like sscanf() calling it, the chances are a
> > bit rougher.  Hypothetically, it can also reduce the chances that it
> > winds up getting inlined if we were to use -flto.
>=20
> It's also not logically valid to use sscanf() that way either.  The only
> standard C function I can think of where it is logically valid to have
> source and destination buffers overlap is memmove().

None of these examples are of buffers overlapping.  They have one
argument that points to a buffer as an input parameter and one that
points to a pointer, which is an output parameter and is not allowed to
be inside the buffer the other one points to.  They don't write to the
buffer.

--=20
  Peter


