Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQiyk-0006Sm-OJ
	for mharc-grub-devel@gnu.org; Wed, 25 Feb 2015 15:54:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQiyi-0006RS-54
	for grub-devel@gnu.org; Wed, 25 Feb 2015 15:54:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQiyh-0001y0-24
	for grub-devel@gnu.org; Wed, 25 Feb 2015 15:54:44 -0500
Received: from mail-we0-x230.google.com ([2a00:1450:400c:c03::230]:43263)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQiyg-0001xs-Rw
	for grub-devel@gnu.org; Wed, 25 Feb 2015 15:54:42 -0500
Received: by wesu56 with SMTP id u56so6116583wes.10
	for <grub-devel@gnu.org>; Wed, 25 Feb 2015 12:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rbzjdxs7o9Um4xor+h3mHH3QHoQ8hyBEkE/zVUMqe/0=;
	b=SKK/hJqcT33HTrBMcLHdP8EUhBz/KEK1YB8eR6JnlvqlwUN9tuRcSq/mRmiGKyHvuZ
	rhgrTMx9nvy8ZLfYu1b32mrhXkgF1Dbi1GvpPHyk4fseeiys2PmdDoBeNquruLSTB7AO
	/aW/vmW8lZ7NCcxU7Nm18QgLxUiJtuWWaNntQofvLLgW5lkllb+EBMkMkvRSUUQi5Nx4
	Q/8VAGytFf5tdXSP+rSYczP9snUUc9eOuyPJAHLLzVuwmYV6PBPUAf1z4BwHAL5wo5of
	fkdC6PAEHr+jCPfwOgEPas/BRhAAzeUk29IkBtt+PlaKISI5c03k8nJBRec/zdqfLA5K
	5xEw==
MIME-Version: 1.0
X-Received: by 10.194.6.70 with SMTP id y6mr9626775wjy.97.1424897682173; Wed,
	25 Feb 2015 12:54:42 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Wed, 25 Feb 2015 12:54:42 -0800 (PST)
In-Reply-To: <54EE351B.6050605@gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
	<CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
	<CAN9vWDJxY5qgvBrtHXkT5jdYNGO9nsjp7Ud2axku=1yndWUOpA@mail.gmail.com>
	<54EE351B.6050605@gmail.com>
Date: Wed, 25 Feb 2015 21:54:42 +0100
Message-ID: <CAN9vWDL7k1WqmD+pU9JG3ujyu_KvX_8E8EZVGG_ZW=SyQnnWLQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::230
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
X-List-Received-Date: Wed, 25 Feb 2015 20:54:45 -0000

the latest patch works just fine. even bi-linear scaling is fast :D

On Wed, Feb 25, 2015 at 9:48 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 25.02.2015 19:46, Michael Zimmermann wrote:
>>
>> oh ok so linux's div/mod/... assembler is as slow/fast as grub's code?
>> Linux uses armv5>=3D ifdefs. Maybe we could optimized things a little :)
>
> maintaining optimised asm routines is a lot of burden. You'll get more bu=
gs
> than speedup. It's possible to use sdiv/udiv after checking CPU model
> properly but it doesn't cover 64-bit division and usable only on few cpus
> anyway.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

