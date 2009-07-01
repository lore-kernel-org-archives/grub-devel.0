Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLsHH-0007Cc-Kk
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 01:22:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLsHE-00079I-7o
	for grub-devel@gnu.org; Wed, 01 Jul 2009 01:22:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLsH8-00072x-Gg
	for grub-devel@gnu.org; Wed, 01 Jul 2009 01:22:34 -0400
Received: from [199.232.76.173] (port=46453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLsH8-00072u-9y
	for grub-devel@gnu.org; Wed, 01 Jul 2009 01:22:30 -0400
Received: from mail-gx0-f211.google.com ([209.85.217.211]:60218)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MLsH7-0002Ek-SQ
	for grub-devel@gnu.org; Wed, 01 Jul 2009 01:22:30 -0400
Received: by gxk7 with SMTP id 7so1072238gxk.18
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 22:22:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gTfY1uqO0FfqEVek0vWDx+sPVX0bCdU079/f8k0MI24=;
	b=wuKNdWWwNfZTUulzFThVSZg6h2s7YuihUCW/HAyQbRJn3nkd2+WGhvgQ0GayGjx49b
	wdy5mvxBm+u6/8nlkxGviGdbQy44VljjOQPA5JIV+zAPA0drBB7sMr8Cueyyb7ROotl8
	34IRi7xmYhQcYCYApdHDDDHlvyrcK/A2itJxY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lLddlh1kjB39AXJpjVihEF74RuU9aAgCSSPSdQLPR0G19qEeAXRCv3ZPjOG2h5fOKB
	HXMxYxpSvN/2343OO4eHEjDXu9RNKLm53T+WOubNeEsuzcHVfiGdontEhLwvF4oDtFyf
	lbdP588iaRSsjrtHSEPjqBj92MvXGKBLCqAL8=
MIME-Version: 1.0
Received: by 10.90.55.3 with SMTP id d3mr7945379aga.100.1246425749290; Tue, 30 
	Jun 2009 22:22:29 -0700 (PDT)
In-Reply-To: <20090701005154.bax5rnpc9cc04g8w-cebfxv@webmail.spamcop.net>
References: <20090701003502.25373.82948.stgit@mj.roinet.com>
	<ca0f59980906302044n7bdc8610uc9408b81d3d0a5b4@mail.gmail.com>
	<20090701005154.bax5rnpc9cc04g8w-cebfxv@webmail.spamcop.net>
Date: Wed, 1 Jul 2009 13:22:29 +0800
Message-ID: <ca0f59980906302222v267addcdr849808d0fbbb87fc@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Wed, 01 Jul 2009 05:22:36 -0000

On Wed, Jul 1, 2009 at 12:51 PM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> Perhaps you could also take a look at my previous patch
>>
>> [PATCH] Use symbol database to maintain module dependence
>>
>> It add a program grub-symdb to maintain symbol database and therefore
>> eliminate def- and unf- files, it also allows incremental build.
>
> grub-symdb would need to be compiled by a native C compiler. =A0Otherwise=
, it
> won't work when cross-compiling the utilities.
>
> It's not that it's a big deal per se, but it is will add complexity if we
> try to use autoconf to look for it.
>
> Adding grub-symdb to bin_UTILITIES would result in it being installed alo=
ng
> with the utilities that are actually used after the build. =A0I think it'=
s
> wrong. =A0Temporary build tools don't belong there.

Hi,

Actually, that's the intention. grub-symdb and the symbol database is
supposed to be installed in the target system. They can be used to
support external grub modules. To install new package, we can just
copy the modules files and use rerun grub-symdb to update the
database.

>
> I think awk is a better choice than native C, as it's assumed to be
> available on the build system. =A0I could rewrite genmoddep.awk in shell
> script, if we want to eliminate awk from the build. =A0But I'm not sure e=
very
> shell would handle the needed amount of environment variables to emulate
> arrays. =A0And it would be almost certainly slower.
>
> The awk script could be changed to run nm and to parse output of differen=
t
> kinds on nm. =A0We could probably remove another Apple hack from the make=
files
> by having awk do the parsing.

With grub-symdb, there is no need to relied on nm, I think this would
make it more portable.

>
> I think we could specify the dependencies manually and have the script ch=
eck
> them rather than generate them. =A0That would mean that no dependencies w=
ill
> be created unknowingly. =A0Chances are it will allow more incremental bui=
lds.

With the build system, there is a lot of unnecessary rebuilds, as it
relies on a central moddep.lst:

pre-*.o =3D> moddep.lst =3D> mod-*.c =3D> *.mod

As you can see, modification to any source file would cause all the
modules files to be rebuild. Although for most of them, it's only the
trunk, but there is still a lot of necessary work.

--=20
Bean


