Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d3UL9-0005Un-8P
	for mharc-grub-devel@gnu.org; Wed, 26 Apr 2017 17:19:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1d3UL5-0005Sw-RV
	for grub-devel@gnu.org; Wed, 26 Apr 2017 17:19:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1d3UL4-0006CL-IO
	for grub-devel@gnu.org; Wed, 26 Apr 2017 17:19:07 -0400
Received: from mail-qt0-x22a.google.com ([2607:f8b0:400d:c0d::22a]:34346)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1d3UL4-0006B0-EL
	for grub-devel@gnu.org; Wed, 26 Apr 2017 17:19:06 -0400
Received: by mail-qt0-x22a.google.com with SMTP id c45so11872767qtb.1
	for <grub-devel@gnu.org>; Wed, 26 Apr 2017 14:19:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=q9Zqqo51o7AcGV25LLJB35BEXJ0DwA8gmTb5S8LPx5c=;
	b=ANPw0I1NYTAOasIaiSGa+yapwBvxCffNDCjy13KgrEUeDkfFMnVrkOO7fKgJUjpwI2
	XpGXqzT7EoC1RCFM1BrHFTmzhgZ6fsM6pkXSBDsoWiUA2MXjGWwNCA+OEjjWsrxqxCq5
	cYgaGf8lkuP/KxWCDNkmAwmhmkH3Wf5lA2E/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=q9Zqqo51o7AcGV25LLJB35BEXJ0DwA8gmTb5S8LPx5c=;
	b=E+ZYQoZq5Iq6RYfrajFEsajbtLoKQLDraNUbB/sZpqMnN6SiBel35uMvzBLfuP4L7k
	b5r1CJjnS049N+0OrBnxLLtwx0wuPAfCoLRPxPraUIIN5SI2vMLzt1hh0aRA6XaYngzr
	3kgO3O2bimfVPrMEfIL01F0NwtK27nTplmF4quCnycL4GvYMvUKrhgkqqNrgfBHRws+h
	60KgLUBrPOa3RSWiq8dBbguk03g8zkWYrLEoWmHP7Y+y+nQ2rzq3UbWIdYpmwQOCEAvy
	WMisT9R4tzeURYKZYhdXKYqdBhtU3Ln4aGK20Ycq4hgZ3pztM2TmJthgrqfMYRnEjNYP
	TWCg==
X-Gm-Message-State: AN3rC/52UQptuK6e6BgI61gng4NEOymUEF6J32RorNRFlcjzWnvIAwsN
	CFCJE0vXCy2knAdEOjEHXp3s5yxIcN3ICS9mUQ==
X-Received: by 10.200.53.65 with SMTP id z1mr1966887qtb.77.1493241545227; Wed,
	26 Apr 2017 14:19:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.237.57.163 with HTTP; Wed, 26 Apr 2017 14:19:04 -0700 (PDT)
In-Reply-To: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
References: <CAEaD8JM_qQ4OtdU1NSVH=ePOF5SOFxsxFkaTaWJKByigDWJCFg@mail.gmail.com>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Wed, 26 Apr 2017 22:19:04 +0100
Message-ID: <CALrw=nEsvXQ7C1iHuSkgssLYCNyAEP9_4NSVNSjDs-xZtER7Lw@mail.gmail.com>
Subject: Re: GRUB 2.02 release
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Apr 2017 21:19:09 -0000

Thank you very much for your effort!

Any reasons you haven't considered my bugfix for the release?
http://lists.gnu.org/archive/html/grub-devel/2016-12/msg00009.html

On Wed, Apr 26, 2017 at 12:27 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA512
>
> Hello everyone. GRUB maintainers team is proud to announce GRUB 2.02 that=
 we
> have just released. This release contains fixes for bugs uncovered in
> 2.02~rc2 and updated translations.
>
> Full list of new features since release 2.00 is available in NEWS file. T=
his
> includes improvements to GUI system originally introduced several version=
s
> ago. You just need to enable gfxmenu. We also introduced new platforms li=
ke
> arm, arm64, Xen and improved coreboot support.
>
> We would like to thank all the people who have contributed to the project=
.
>
> The tarball is available at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz =
and
> signature at http://ftp.gnu.org/gnu/grub/grub-2.02.tar.xz.sig
>
> Release is signed with the following fingerprint:
>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>
> It's also available as a signed tag grub-2.02 in official git repository.
>
> If you don't have xz support alternatively you may consider files
> http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz and signature at
> http://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz.sig
>
> If you want a binary version for windows (i386-pc, i386-efi and x86_64-ef=
i
> flavours) it=E2=80=99s available under
> http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip
> and signature at
> http://ftp.gnu.org/gnu/grub/grub-2.02-for-windows.zip.sig
> -----BEGIN PGP SIGNATURE-----
>
> iHUEAREKAB0WIQTlPUl/P6Qq2Mm00eg1qTt06C5CCQUCWQCDFgAKCRA1qTt06C5C
> CZ+SAP0bKc6USuTTg4g34K3f/BqAkbt+UMpRBIxJQyagWHOi4wD9HVRW82RcoFab
> X/EMfBOdn+9geZI2NCYLrFSIWg8vU3I=3D
> =3Dby2N
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

