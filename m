Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md3Bn-0005oc-9D
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 10:27:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md3Bl-0005o7-Ly
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:27:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md3Bg-0005jr-Uv
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:27:57 -0400
Received: from [199.232.76.173] (port=37413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md3Bg-0005jS-NY
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:27:52 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:51485)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md3Bg-0000gc-8Z
	for grub-devel@gnu.org; Mon, 17 Aug 2009 10:27:52 -0400
Received: by bwz18 with SMTP id 18so2228344bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 07:27:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=xn/oIflaX8kPDBZ+NwQqs46MYmwAFN7Hr+CuKUYLo2Y=;
	b=O29OP4O/xoCRd+ttS97PWu0bR2k67xp2eUysGBCh3SvczkkAb9qPdLr6rvqtwMAzEf
	xZIwFRqugdLBO8NvNWSFS8j53Fjd2pWenZJKJvG29n1zS3rqfhda+/aPY1n1lMD9EW1C
	NGKAdsHI2grrWnjDWiL+X5mpOQANR6tZJLz2M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Jdxpx/avSh4bNx/Tjes24IMG5fW+UkLvPCC7dhcXOcUkWd3bd9nfQ9q4gNf4h9JxSY
	q+E0FhvOBvMtI604nErkiaJi4aaC2Wv52eklzJ97RzRUaXhHs+ITlvh9b8Uwx5NSmGsf
	Y4Q69W7kgrnbjSZGEjFKwGnJoXEkkMfvGStpI=
MIME-Version: 1.0
Received: by 10.204.161.197 with SMTP id s5mr2767295bkx.8.1250519271119; Mon, 
	17 Aug 2009 07:27:51 -0700 (PDT)
In-Reply-To: <20090817140111.GO32551@thorin>
References: <20090807121257.GA7839@thorin>
	<d7ead6de0908161229k5e3129bfpc8f741f77294820d@mail.gmail.com>
	<20090817140111.GO32551@thorin>
Date: Mon, 17 Aug 2009 16:27:51 +0200
Message-ID: <d7ead6de0908170727w66c02949o64b2449b176bdaae@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Reimplement 10_freebsd.in using 10_linux.in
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
X-List-Received-Date: Mon, 17 Aug 2009 14:27:58 -0000

On Mon, Aug 17, 2009 at 4:01 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Aug 16, 2009 at 09:29:08PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> As discussed on IRC this patch has problems on FreeBSD.
>> Among them
>> 1) stat and readlink are different. Does anyone have an idea how to
>> make scripts always use right syntax?
>
> AFAIK a custom autoconf snippet is the only way.
I would prefer it to be done on runtime if possible.
> =A0Do you know how to reliably
> identify GNU-incompatible readlink?
Perhaps "readlink --version | head -n 1 |grep GNU" ?
>=A0I'm not sure what "readlink -f /" will do
> on FreeBSD.
>
It complains about unknown option.
>> - =A0if path=3D`readlink -f $path` ; then : ; else
>> + =A0if path=3D`realpath $path` ; then : ; else
>
> Note that this introduces an external dependency on GNU systems (readlink=
 is
> part of coreutils), which better be avoided (specially since the version =
of
> realpath commonly used there has a problematic license).
>
On FreeBSD it's a part of base system AFAIR. GNU readlink is available
through ports but is named greadlink. Perhaps we should try in script
first realpath and if it's not found try readlink?
>> 2) "FreeBSD, kFreeBSD ..." isn't what FreeBSD user expects.
>
> Ok.
>
>> 3) Version isn't detected correctly.
>
> Since this part is not in your patch, can you explain the problem?
>
I haven't looked in it but I guess the problem is that the kernel is
named just "kernel" with no version string.
>> 5) device.hints are forgotten
>
> Ok.
>
>> 4) Doesn't use UUID
>> 6) Doesn't support ZFS
>
> These two are in the previous version too, so I'd fix/merge them separate=
ly
> (increasing commit granularity is a good thing).
>
ZFS in mkconfig isn't ready at all. I think it can be postponed
without any problems
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


