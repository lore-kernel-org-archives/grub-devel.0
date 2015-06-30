Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9wXt-0004Vo-KH
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 10:29:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9wXq-0004SZ-JO
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:29:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9wXp-0002VN-Eb
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:29:54 -0400
Received: from mail-la0-x235.google.com ([2a00:1450:4010:c03::235]:33312)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9wXo-0002UB-Ut
	for grub-devel@gnu.org; Tue, 30 Jun 2015 10:29:53 -0400
Received: by laar3 with SMTP id r3so16052463laa.0
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 07:29:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=zP5YfmAvEYCfbfBjQdeY4xPpePxaq1/0XSLDU3QpbV8=;
	b=UvScvq/g6HXM0z4QUT227L4I4pNEJi40bV6yaWSG7cMLkUAVgM2wnXgt8sFI5+KooK
	wrTvVLMlqKqvBBngxuUmFD3EcvpYPfSTA5I2yU7HsqnALU18noxmEBlHbXYSTKy5zQic
	qnx9WqjGfDqaHrMjfSbtkMTAvBZmrylYhDUekxrHerw/bWt7ZhBXEguJwtWoIUsVLkJI
	7+6eDW4zAtWMaf/1o4og8nzM/DPuRCS+5CERhPE4rrLIK0PpxWh3qhzxt8C1uaPXQenP
	CuNjfLw//rJNz+N9JQVsXBoKLPV6uPuIHqkKVFCpv76SGsC2N2iBWmnXIeg8C73NwkB7
	/1yQ==
MIME-Version: 1.0
X-Received: by 10.152.19.35 with SMTP id b3mr19734857lae.92.1435674590241;
	Tue, 30 Jun 2015 07:29:50 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Tue, 30 Jun 2015 07:29:50 -0700 (PDT)
In-Reply-To: <CAEaD8JP0asKdZy82WRmMRX+uLviKGzTPeFUVfD5o8yqJM_eZUQ@mail.gmail.com>
References: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1435669013-3741-2-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<CAEaD8JP0asKdZy82WRmMRX+uLviKGzTPeFUVfD5o8yqJM_eZUQ@mail.gmail.com>
Date: Tue, 30 Jun 2015 17:29:50 +0300
Message-ID: <CAA91j0Vfr0a95nfA5mwqUZarP-VC=8QnKz6SOeMVzThqRyxfFA@mail.gmail.com>
Subject: Re: [PATCH 1/2] Add powerpc little-endian (ppc64le) flags
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::235
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 30 Jun 2015 14:29:55 -0000

On Tue, Jun 30, 2015 at 5:03 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Which compilers support these flags? I'm concerned of breaking old compil=
ers
>

-static and -mbig-endian are listed in gcc 2.95.3 documentation for PPC.

> Le 30 juin 2015 14:57, "Paulo Flabiano Smorigo"
> <pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>>
>> libgcc dependency was removed *just* for this target because
>> the distros that use ppc64el doesn't have 32-bit support on it.
>>
>> * configure.ac: Add targets for powerpc64el and skip libgcc.
>> * Makefile.am: Likewise.
>> ---
>>  configure.ac | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/configure.ac b/configure.ac
>> index fd8a62e..0a79fad 100644
>> --- a/configure.ac
>> +++ b/configure.ac
>> @@ -116,6 +116,7 @@ if test "x$with_platform" =3D x; then
>>      x86_64-*) platform=3Dpc ;;
>>      powerpc-*) platform=3Dieee1275 ;;
>>      powerpc64-*) platform=3Dieee1275 ;;
>> +    powerpc64le-*) platform=3Dieee1275 ;;
>>      sparc64-*) platform=3Dieee1275 ;;
>>      mipsel-*) platform=3Dloongson ;;
>>      mips-*) platform=3Darc ;;
>> @@ -138,6 +139,7 @@ case "$target_cpu"-"$platform" in
>>    x86_64-none) ;;
>>    x86_64-*) target_cpu=3Di386 ;;
>>    powerpc64-ieee1275) target_cpu=3Dpowerpc ;;
>> +  powerpc64le-ieee1275) target_cpu=3Dpowerpc ;;
>>  esac
>>
>>  # Check if the platform is supported, make final adjustments.
>> @@ -601,6 +603,12 @@ if test "x$target_cpu" =3D xi386 && test "x$platfor=
m"
>> !=3D xemu; then
>>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -march=3Di386"
>>  fi
>>
>> +if test x$target_cpu =3D xpowerpc; then
>> +  TARGET_CFLAGS=3D"$TARGET_CFLAGS -mbig-endian"
>> +  TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -mbig-endian"
>> +  TARGET_LDFLAGS=3D"$TARGET_LDFLAGS -static -mbig-endian"
>> +fi
>> +
>>  if test "x$target_m32" =3D x1; then
>>    # Force 32-bit mode.
>>    TARGET_CFLAGS=3D"$TARGET_CFLAGS -m32"
>> --
>> 2.1.0
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

