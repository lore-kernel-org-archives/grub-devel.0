Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg6MC-0006e6-LH
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 08:49:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6MB-0006dF-Fs
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:49:27 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:43300)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg6M5-0003R4-V0
 for grub-devel@gnu.org; Tue, 02 Jun 2020 08:49:27 -0400
Received: by mail-ed1-x543.google.com with SMTP id g9so9951101edw.10
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 05:49:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=z+FyNS8QlniwPSCqlMliGe1FfGwCrS5Azt5BywxyWS8=;
 b=R2k2jp4SmvKlEN/K31zcskeVRCaWzy6+3e3ip3RI9wLYgG+zD991fFJCRLYloQJ6/2
 rqRAebfqOMrNl3YDALPkMt7amU2YnawQLEYnx33EHEqYi5DK72UoXZ3pAMGH3FibRAv2
 9U0rdg4NkAr+a0sIzd2lRNaZ1brm7Rrgc9s7Nhz1HRctP7ecX1cYQllLvFqaX0VFJrG4
 aNxXats605eU+8/LgYmd1T3rLvhK1NqOwzX6Bl0snFwsEgGiQcpxidEd16912dQG6zdQ
 jLv5yjKTOQb1eWPmMjYH1eIsNrcCpVyz0ofJsjb7oC1E019irgeC6eJuxL7eANSGoCiG
 xeFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=z+FyNS8QlniwPSCqlMliGe1FfGwCrS5Azt5BywxyWS8=;
 b=LiiBtyUIkdVmx8awzZYN7DtAtT0GC+T+Mn7RINL/bNa7Zx9TAA+3aSRvuVZ7QQlk38
 m9KWFLyhXL4KcjApuBthRxXFu7v0FzrK9p+tnxfUFtB5ut6DOeAKW4oa7o6E7iAJI8qr
 g1gnLEKeFJFVdQsC7MYtJ8IwOH9CjpBQAvysdcaXxOs7n+5Uuqkr9ke+tSMwVeZFE4lp
 d4NIeJ7EBYYW3349NZs+bPBr9Tn+SLFfAnzVKmal6TjjLbXEnhtefGTtmLDqZJvCWRqA
 DnjUfOTxv4A6F9LUChv1gFG28DCBxBPxzbIbwV/3p6PdgTcRCltGXQfi4LtO8B3lXXHx
 6WKg==
X-Gm-Message-State: AOAM532iSQvYpmRY3UoYBAk/RjKuWznxhcC7tfZlowv5FTK5XiM77yHk
 SI34CVxUQFWUlo3gqfEUUH84bG05UoZr4xEo65TA/qrq
X-Google-Smtp-Source: ABdhPJyENDxnxxsucnZByThLIwTz2zBL1BYefpKcYnGZFahsrUacYWIWPknpjBajrCTywbaUEkimcweeSUFo7yyrlB0=
X-Received: by 2002:a05:6402:158b:: with SMTP id
 c11mr26217430edv.29.1591102159540; 
 Tue, 02 Jun 2020 05:49:19 -0700 (PDT)
MIME-Version: 1.0
References: <20200602083945.29573-1-dja@axtens.net>
In-Reply-To: <20200602083945.29573-1-dja@axtens.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 2 Jun 2020 14:49:06 +0200
Message-ID: <CAEaD8JOcsbzotDv9K2JL7RNBe-HDyx3M7+HLzQX4zzhiPNT3wQ@mail.gmail.com>
Subject: Re: [PATCH] tests: remove cmdline_cat and gfxterm_menu tests
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000553c405a7195719"
Received-SPF: pass client-ip=2a00:1450:4864:20::543;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x543.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Tue, 02 Jun 2020 12:49:27 -0000

--0000000000000553c405a7195719
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jun 2, 2020, 10:40 Daniel Axtens <dja@axtens.net> wrote:

> cmdline_cat takes a checksum of a screen that includes the grub
> version number, so it has been broken since commit 94d9926a6640
> ("Release 2.04~rc1"). That was in April 2019.
>
> I have not been able to get the gfxterm_menu tests to pass under
> any configuration.
>
> These tests aren't providing any extra information -


Run them under grub-emu and you will find all the images that you can then
check

> because they
> always fail we don't learn anything from them. They are also stopping
> 'make check' from ever passing, which means we are less likely to find
> out if anything else has broken. It also disincentives people from
> writing more tests.
>
> We could regenerate the checksums, but I don't know if the gfxterm_menu
> ones are correct - the Arabic images don't have the letters joining
> correctly, so I'm a bit suspicious!. It also puts us in the position
> where the tests could be broken again by just bumping the version number.
> Instead, remove both tests.
>
> With this, 'make check' can pass (at least on my laptop) in a number
> of configurations, including x86_64-emu and i386-pc.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
>
> ---
>
> I had a crack at getting this into Travis CI, but I had a lot of
> trouble with the existing boot test. Then I realised that there was
> a whole series of Travis improvements that never got merged. Maybe
> it would be worth reviving that at some point but I have burned up
> all the time I can afford to dedicate to Travis for now (and more!!)
> ---
>  grub-core/Makefile.core.def           |  10 --
>  grub-core/tests/checksums.h           |  98 --------------
>  grub-core/tests/cmdline_cat_test.c    | 125 ------------------
>  grub-core/tests/gfxterm_menu.c        | 180 --------------------------
>  grub-core/tests/lib/functional_test.c |   2 -
>  5 files changed, 415 deletions(-)
>  delete mode 100644 grub-core/tests/cmdline_cat_test.c
>  delete mode 100644 grub-core/tests/gfxterm_menu.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 166b444c76be..eb57a5af08a7 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2197,16 +2197,6 @@ module =3D {
>    common =3D tests/videotest_checksum.c;
>  };
>
> -module =3D {
> -  name =3D gfxterm_menu;
> -  common =3D tests/gfxterm_menu.c;
> -};
> -
> -module =3D {
> -  name =3D cmdline_cat_test;
> -  common =3D tests/cmdline_cat_test.c;
> -};
> -
>  module =3D {
>    name =3D bitmap;
>    common =3D video/bitmap.c;
> diff --git a/grub-core/tests/checksums.h b/grub-core/tests/checksums.h
> index 8273bd105dee..1d9f68ce948a 100644
> --- a/grub-core/tests/checksums.h
> +++ b/grub-core/tests/checksums.h
> @@ -1,101 +1,3 @@
> -  { "cmdline_cat", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xc69be699, 0xc69be699,
> 0xe17fc97c, 0xe17fc97c, 0xc2512486, 0xc2512486, 0x20260761, 0x20260761,
> 0xe3485349, 0xe3485349, 0x6020b4d9, 0x6020b4d9, 0x1605db98, 0x1605db98,
> 0xdca51b58, 0xdca51b58, 0xf3d66441, 0xf3d66441, 0x18cb7ce2, 0x18cb7ce2,
> 0x23b616d9, 0x23b616d9, 0xa1bf5dbf, 0xa1bf5dbf, 0x5e4a8b3d, 0x5e4a8b3d,
> 0x9933b3d8, 0x9933b3d8, 0xce7be2de, 0xce7be2de, 0x62531729, 0x62531729,
> 0xc39d3788, 0xc39d3788, 0xf7aee2fe, 0xf7aee2fe, 0xc66f4903, 0xc66f4903,
> 0x536c922f, 0x536c922f, 0xcb231652, 0x4ae07b67, 0x146816d5, 0x146816d5, }=
,
> 45 },
> -  { "cmdline_cat", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x29d0cfb7, 0x29d0cfb7,
> 0x4d57ad88, 0x4d57ad88, 0xaf7591cb, 0xaf7591cb, 0xb88e3c0, 0xb88e3c0,
> 0x5d55a031, 0x5d55a031, 0x4363bcff, 0x4363bcff, 0xe1142833, 0xe1142833,
> 0x9578c80d, 0x9578c80d, 0xff1f5174, 0xff1f5174, 0x6828d47, 0x6828d47,
> 0x2a849ae3, 0x2a849ae3, 0x27a811d9, 0x27a811d9, 0x6c42e1cb, 0x6c42e1cb,
> 0x5bba61f5, 0x5bba61f5, 0xc02ab705, 0xc02ab705, 0xeb3e0e05, 0xeb3e0e05,
> 0x6f4ce3c, 0x6f4ce3c, 0x2075c50e, 0x2075c50e, 0x54ac7fba, 0x54ac7fba,
> 0x335d1c21, 0x335d1c21, 0xf923fbd1, 0x1b489d4d, 0x1253eb5e, 0x1253eb5e, }=
,
> 45 },
> -  { "cmdline_cat", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x6ff92a98, 0x6ff92a98,
> 0xbd8264b3, 0xbd8264b3, 0x5c50282c, 0x5c50282c, 0xd18d6a5a, 0xd18d6a5a,
> 0x99cea139, 0x99cea139, 0x2590c545, 0x2590c545, 0x55c86045, 0x55c86045,
> 0xad53ef1e, 0xad53ef1e, 0x5b44a23a, 0x5b44a23a, 0xa255f863, 0xa255f863,
> 0x85b0bdca, 0x85b0bdca, 0x4220ee1f, 0x4220ee1f, 0xeb991a9f, 0xeb991a9f,
> 0x86f366dd, 0x86f366dd, 0xfa176b7d, 0xfa176b7d, 0xd7384ca9, 0xd7384ca9,
> 0xceebf5c1, 0xceebf5c1, 0xae62b268, 0xae62b268, 0x6e89bbd6, 0x6e89bbd6,
> 0x3fe07c8e, 0x3fe07c8e, 0xee5358fe, 0x162d1a8a, 0x876f8d10, 0x876f8d10, }=
,
> 45 },
> -  { "cmdline_cat", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xb96afaea,
> 0xb96afaea, 0xaa16ab1e, 0xaa16ab1e, 0x51ff382, 0x51ff382, 0xec74f127,
> 0xec74f127, 0xde4bca99, 0xde4bca99, 0x8ef3e8a5, 0x8ef3e8a5, 0x2daeb0b4,
> 0x2daeb0b4, 0x7cf5e243, 0x7cf5e243, 0x11fd57c6, 0x11fd57c6, 0x140723af,
> 0x140723af, 0x2bd93833, 0x2bd93833, 0xd731f4ac, 0xd731f4ac, 0x5fcd7114,
> 0x5fcd7114, 0xd1fea24a, 0xd1fea24a, 0x4083d53a, 0x4083d53a, 0x2e372605,
> 0x2e372605, 0x8e6316a7, 0x8e6316a7, 0x283ef6cc, 0x283ef6cc, 0x20cee9de,
> 0x20cee9de, 0xad6fa187, 0xad6fa187, 0xd691f438, 0xf3257e63, 0x4786ba7,
> 0x4786ba7, }, 45 },
> -  { "cmdline_cat", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x48acf1bf,
> 0x48acf1bf, 0xb8777469, 0xb8777469, 0xad2fad44, 0xad2fad44, 0xa415ac59,
> 0xa415ac59, 0x5a7bfb26, 0x5a7bfb26, 0xccb6016, 0xccb6016, 0x77a80cb3,
> 0x77a80cb3, 0x2034c102, 0x2034c102, 0x444b4ccd, 0x444b4ccd, 0xe6c31bea,
> 0xe6c31bea, 0x8408036e, 0x8408036e, 0x9e7c556f, 0x9e7c556f, 0x445dc388,
> 0x445dc388, 0x94b3f850, 0x94b3f850, 0xf6f15341, 0xf6f15341, 0xcb939b5f,
> 0xcb939b5f, 0xbe88067d, 0xbe88067d, 0x1efc4734, 0x1efc4734, 0x7f5dfca8,
> 0x7f5dfca8, 0xb7b10eb9, 0xb7b10eb9, 0xb94cb441, 0x9571329, 0x8a26912b,
> 0x8a26912b, }, 45 },
> -  { "cmdline_cat", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xc508d04e,
> 0xc508d04e, 0x6dbccbfe, 0x6dbccbfe, 0xbf06ff60, 0xbf06ff60, 0xbc5ab06,
> 0xbc5ab06, 0x97eeab3c, 0x97eeab3c, 0x62663589, 0x62663589, 0xb03e21e2,
> 0xb03e21e2, 0xea196bb6, 0xea196bb6, 0x672c16c4, 0x672c16c4, 0xefbca2cd,
> 0xefbca2cd, 0x1af5b410, 0x1af5b410, 0xc7a80569, 0xc7a80569, 0x4926a16,
> 0x4926a16, 0xee29c99c, 0xee29c99c, 0xffb15985, 0xffb15985, 0x4f608e46,
> 0x4f608e46, 0x3e450fd2, 0x3e450fd2, 0xac45215f, 0xac45215f, 0x789b0ce7,
> 0x789b0ce7, 0x4cedfe22, 0x4cedfe22, 0xa005588c, 0x701da05c, 0x6f25cec1,
> 0x6f25cec1, }, 45 },
> -  { "cmdline_cat", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x29e7a7f,
> 0x29e7a7f, 0xbd221052, 0xbd221052, 0x3b18b64, 0x3b18b64, 0x7f1e8462,
> 0x7f1e8462, 0xf28d5124, 0xf28d5124, 0xc336f170, 0xc336f170, 0xfe3bf988,
> 0xfe3bf988, 0x7bf89e05, 0x7bf89e05, 0x7857a3f8, 0x7857a3f8, 0x272c1a36,
> 0x272c1a36, 0xe8adb445, 0xe8adb445, 0x70cfe280, 0x70cfe280, 0x4f2b6120,
> 0x4f2b6120, 0xbaf5caa5, 0xbaf5caa5, 0x4b6bcab2, 0x4b6bcab2, 0x2bef7b92,
> 0x2bef7b92, 0x17b381dc, 0x17b381dc, 0x884c9c35, 0x884c9c35, 0x2f9eb909,
> 0x2f9eb909, 0xa811b3af, 0xa811b3af, 0x4c39478f, 0x5a72c3ab, 0x8071678a,
> 0x8071678a, }, 45 },
> -  { "gfxterm_menu", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd9f04953, 0xbf3fa5d0,
> 0xd9f04953, 0x9a068414, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620c0067,
> 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc3269013,
> 0xc3269013, 0x59c36f00, 0x9a068414, 0x9a068414, 0x59c36f00, }, 20 },
> -  { "gfxterm_menu", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x9254157f, 0x367e92c7,
> 0x9254157f, 0xbc519000, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a596c8,
> 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06,
> 0x16f0dc06, 0xaa4593fe, 0xbc519000, 0xbc519000, 0xaa4593fe, }, 20 },
> -  { "gfxterm_menu", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x354b1976, 0x8fc746ae,
> 0x354b1976, 0x685c74f2, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3ce35e1d,
> 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b18528e,
> 0x5b18528e, 0xc9cbf769, 0x685c74f2, 0x685c74f2, 0xc9cbf769, }, 20 },
> -  { "gfxterm_menu", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x1c9ec014,
> 0xaf3ec923, 0x1c9ec014, 0x43f5296, 0x9813a416, 0x9813a416, 0x43fda3fa,
> 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a,
> 0x76a62c0a, 0x76a62c0a, 0x9813a416, 0x43f5296, 0x43f5296, 0x9813a416, }, =
20
> },
> -  { "gfxterm_menu", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xa704f7ea,
> 0xb7f2ec8b, 0xa704f7ea, 0xb279bf59, 0x5fcf013d, 0x5fcf013d, 0xf3582c48,
> 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,
> 0x9c719024, 0x9c719024, 0x5fcf013d, 0xb279bf59, 0xb279bf59, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_menu", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xf293ce36,
> 0xa6eb6ae8, 0xf293ce36, 0xcd87647e, 0xdd28f52b, 0xdd28f52b, 0xb3c7ef80,
> 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2e,
> 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0xcd87647e, 0xcd87647e, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_menu", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, =
8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x31e75bd7,
> 0x9a768c6a, 0x31e75bd7, 0xa8fc31a6, 0x43d1f34, 0x43d1f34, 0xa0717008,
> 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312,
> 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xa8fc31a6, 0xa8fc31a6, 0x43d1f34, }, =
20
> },
> -  { "gfxmenu", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x1ce7bd78, 0x682580f5,
> 0x1ce7bd78, 0x490ad6fe, 0x9a2e0d26, 0x64eb71ba, 0x64eb71ba, 0x64eb71ba,
> 0x3833877a, 0x3833877a, 0x3833877a, 0xcfc14f0a, 0xcfc14f0a, 0xcfc14f0a,
> 0x59c36f00, 0x490ad6fe, 0x490ad6fe, }, 18 },
> -  { "gfxmenu", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x2b6ff87d, 0x63ce2ca2,
> 0x2b6ff87d, 0xf00f044e, 0xa9d58ccd, 0xe2c46577, 0xe2c46577, 0xe2c46577,
> 0xb79bcf7d, 0xb79bcf7d, 0xb79bcf7d, 0xbc30ed71, 0xbc30ed71, 0xbc30ed71,
> 0xaa4593fe, 0xf00f044e, 0xf00f044e, }, 18 },
> -  { "gfxmenu", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe61cadba, 0x9880b727,
> 0xe61cadba, 0xdf5f2fc0, 0x5411be8b, 0x4449774e, 0x4449774e, 0x4449774e,
> 0x3bf7d1da, 0x3bf7d1da, 0x3bf7d1da, 0xd2ddee01, 0xd2ddee01, 0xd2ddee01,
> 0xc9cbf769, 0xdf5f2fc0, 0xdf5f2fc0, }, 18 },
> -  { "gfxmenu", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x1c3742c9, 0xbe54acf7,
> 0x9b4ce770, 0xbe54acf7, 0x3111489, 0x740d78cf, 0x314c4c59, 0x314c4c59,
> 0x314c4c59, 0xdae9a625, 0xdae9a625, 0xdae9a625, 0xcbf8af57, 0xcbf8af57,
> 0xcbf8af57, 0x1c3742c9, 0x3111489, 0x3111489, }, 18 },
> -  { "gfxmenu", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0xcc5a7bed, 0xee571de5,
> 0x568aaeff, 0xee571de5, 0xe328b7a7, 0xbcda144c, 0xf56e1b60, 0xf56e1b60,
> 0xf56e1b60, 0x9a27c771, 0x9a27c771, 0x9a27c771, 0xd6d05397, 0xd6d05397,
> 0xd6d05397, 0xcc5a7bed, 0xe328b7a7, 0xe328b7a7, }, 18 },
> -  { "gfxmenu", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 1024x768xrgba8888 */, (grub_uint32_t []) { 0xef4a3312, 0x1db9877c,
> 0x7e1afeae, 0x1db9877c, 0x8fc0c430, 0x5d55a141, 0x96f335c6, 0x96f335c6,
> 0x96f335c6, 0x504171d8, 0x504171d8, 0x504171d8, 0x69f71c0, 0x69f71c0,
> 0x69f71c0, 0xef4a3312, 0x8fc0c430, 0x8fc0c430, }, 18 },
> -  { "gfxmenu", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x54e48d80, 0x151819bd,
> 0xea8d4865, 0x151819bd, 0x11d75fd2, 0x6d6bb4bc, 0x650ccd09, 0x650ccd09,
> 0x650ccd09, 0xe4ff3bd8, 0xe4ff3bd8, 0xe4ff3bd8, 0xc5308b73, 0xc5308b73,
> 0xc5308b73, 0x54e48d80, 0x11d75fd2, 0x11d75fd2, }, 18 },
> -  { "gfxterm_ar", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd0b06c3d, 0xde50d1a5,
> 0xd0b06c3d, 0x9346a17a, 0x59c36f00, 0x59c36f00, 0xacff5d47, 0xacff5d47,
> 0xacff5d47, 0xd27f3021, 0xd27f3021, 0xd27f3021, 0xdd5cd33, 0xdd5cd33,
> 0xdd5cd33, 0x59c36f00, 0x9346a17a, 0x9346a17a, 0x59c36f00, }, 20 },
> -  { "gfxterm_ar", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xf32d50c1, 0x730a7ed,
> 0xf32d50c1, 0xdd28d5be, 0xaa4593fe, 0xaa4593fe, 0xba8a2d4c, 0xba8a2d4c,
> 0xba8a2d4c, 0x1c7f202b, 0x1c7f202b, 0x1c7f202b, 0x4df6782, 0x4df6782,
> 0x4df6782, 0xaa4593fe, 0xdd28d5be, 0xdd28d5be, 0xaa4593fe, }, 20 },
> -  { "gfxterm_ar", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x711a4ac1, 0x6396f14c,
> 0x711a4ac1, 0x2c0d2745, 0xc9cbf769, 0xc9cbf769, 0x6b6ccbb0, 0x6b6ccbb0,
> 0x6b6ccbb0, 0x95b40a7c, 0x95b40a7c, 0x95b40a7c, 0xc97c723, 0xc97c723,
> 0xc97c723, 0xc9cbf769, 0x2c0d2745, 0x2c0d2745, 0xc9cbf769, }, 20 },
> -  { "gfxterm_ar", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x29baad6a,
> 0x348b1f2b, 0x29baad6a, 0x311b3fe8, 0x9813a416, 0x9813a416, 0xe8e982cc,
> 0xe8e982cc, 0xe8e982cc, 0x793204ff, 0x793204ff, 0x793204ff, 0xddb20d3c,
> 0xddb20d3c, 0xddb20d3c, 0x9813a416, 0x311b3fe8, 0x311b3fe8, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_ar", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xf834b3bb,
> 0x3951bd1a, 0xf834b3bb, 0xed49fb08, 0x5fcf013d, 0x5fcf013d, 0x5aefa2a7,
> 0x5aefa2a7, 0x5aefa2a7, 0x88ffbad1, 0x88ffbad1, 0x88ffbad1, 0x35c61ecb,
> 0x35c61ecb, 0x35c61ecb, 0x5fcf013d, 0xed49fb08, 0xed49fb08, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_ar", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x7e9a7a47,
> 0xb1651b5a, 0x7e9a7a47, 0x418ed00f, 0xdd28f52b, 0xdd28f52b, 0x83f9db69,
> 0x83f9db69, 0x83f9db69, 0xa2c5228d, 0xa2c5228d, 0xa2c5228d, 0xe1656ac7,
> 0xe1656ac7, 0xe1656ac7, 0xdd28f52b, 0x418ed00f, 0x418ed00f, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_ar", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xc6a0340,
> 0x7dd5855c, 0xc6a0340, 0x95716931, 0x43d1f34, 0x43d1f34, 0x5f1c24c0,
> 0x5f1c24c0, 0x5f1c24c0, 0x20168d68, 0x20168d68, 0x20168d68, 0x7137c7da,
> 0x7137c7da, 0x7137c7da, 0x43d1f34, 0x95716931, 0x95716931, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_cyr", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd3798aaa, 0xab48784c,
> 0xd3798aaa, 0x908f47ed, 0x59c36f00, 0x59c36f00, 0x1688ec7c, 0x1688ec7c,
> 0x1688ec7c, 0x6808811a, 0x6808811a, 0x6808811a, 0xb7a27c08, 0xb7a27c08,
> 0xb7a27c08, 0x59c36f00, 0x908f47ed, 0x908f47ed, 0x59c36f00, }, 20 },
> -  { "gfxterm_cyr", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xc30d9d2a, 0x60b9ed26,
> 0xc30d9d2a, 0xed081855, 0xaa4593fe, 0xaa4593fe, 0x3eba2192, 0x3eba2192,
> 0x3eba2192, 0x984f2cf5, 0x984f2cf5, 0x984f2cf5, 0x80ef6b5c, 0x80ef6b5c,
> 0x80ef6b5c, 0xaa4593fe, 0xed081855, 0xed081855, 0xaa4593fe, }, 20 },
> -  { "gfxterm_cyr", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe469e6af, 0x46ac2012,
> 0xe469e6af, 0xb97e8b2b, 0xc9cbf769, 0xc9cbf769, 0x60f0d993, 0x60f0d993,
> 0x60f0d993, 0x9e28185f, 0x9e28185f, 0x9e28185f, 0x70bd500, 0x70bd500,
> 0x70bd500, 0xc9cbf769, 0xb97e8b2b, 0xb97e8b2b, 0xc9cbf769, }, 20 },
> -  { "gfxterm_cyr", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x8538d2ef,
> 0xab143284, 0x8538d2ef, 0x9d99406d, 0x9813a416, 0x9813a416, 0x7e8326ec,
> 0x7e8326ec, 0x7e8326ec, 0xef58a0df, 0xef58a0df, 0xef58a0df, 0x4bd8a91c,
> 0x4bd8a91c, 0x4bd8a91c, 0x9813a416, 0x9d99406d, 0x9d99406d, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_cyr", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x8115198c,
> 0x1abdaee1, 0x8115198c, 0x9468513f, 0x5fcf013d, 0x5fcf013d, 0xa5e86484,
> 0xa5e86484, 0xa5e86484, 0x77f87cf2, 0x77f87cf2, 0x77f87cf2, 0xcac1d8e8,
> 0xcac1d8e8, 0xcac1d8e8, 0x5fcf013d, 0x9468513f, 0x9468513f, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_cyr", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xea03b805,
> 0x74148290, 0xea03b805, 0xd517124d, 0xdd28f52b, 0xdd28f52b, 0x8f6eee40,
> 0x8f6eee40, 0x8f6eee40, 0xae5217a4, 0xae5217a4, 0xae5217a4, 0xedf25fee,
> 0xedf25fee, 0xedf25fee, 0xdd28f52b, 0xd517124d, 0xd517124d, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_cyr", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xa044490f,
> 0xe23458db, 0xa044490f, 0x395f237e, 0x43d1f34, 0x43d1f34, 0xe1ca82c2,
> 0xe1ca82c2, 0xe1ca82c2, 0x9ec02b6a, 0x9ec02b6a, 0x9ec02b6a, 0xcfe161d8,
> 0xcfe161d8, 0xcfe161d8, 0x43d1f34, 0x395f237e, 0x395f237e, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_heb", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xf3259b30, 0xf1f01411,
> 0xf3259b30, 0xb0d35677, 0x59c36f00, 0x59c36f00, 0x97895f8e, 0x97895f8e,
> 0x97895f8e, 0xe90932e8, 0xe90932e8, 0xe90932e8, 0x36a3cffa, 0x36a3cffa,
> 0x36a3cffa, 0x59c36f00, 0xb0d35677, 0xb0d35677, 0x59c36f00, }, 20 },
> -  { "gfxterm_heb", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x53a43759, 0xe0f26bfa,
> 0x53a43759, 0x7da1b226, 0xaa4593fe, 0xaa4593fe, 0xbf482a4e, 0xbf482a4e,
> 0xbf482a4e, 0x19bd2729, 0x19bd2729, 0x19bd2729, 0x11d6080, 0x11d6080,
> 0x11d6080, 0xaa4593fe, 0x7da1b226, 0x7da1b226, 0xaa4593fe, }, 20 },
> -  { "gfxterm_heb", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xd7ff8d53, 0x665b2728,
> 0xd7ff8d53, 0x8ae8e0d7, 0xc9cbf769, 0xc9cbf769, 0x5a693e73, 0x5a693e73,
> 0x5a693e73, 0xa4b1ffbf, 0xa4b1ffbf, 0xa4b1ffbf, 0x3d9232e0, 0x3d9232e0,
> 0x3d9232e0, 0xc9cbf769, 0x8ae8e0d7, 0x8ae8e0d7, 0xc9cbf769, }, 20 },
> -  { "gfxterm_heb", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x99fddcbe,
> 0x6d5c8895, 0x99fddcbe, 0x815c4e3c, 0x9813a416, 0x9813a416, 0x9bcf9821,
> 0x9bcf9821, 0x9bcf9821, 0xa141e12, 0xa141e12, 0xa141e12, 0xae9417d1,
> 0xae9417d1, 0xae9417d1, 0x9813a416, 0x815c4e3c, 0x815c4e3c, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_heb", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x5797846,
> 0x25a6ad40, 0x5797846, 0x100430f5, 0x5fcf013d, 0x5fcf013d, 0xddc86daf,
> 0xddc86daf, 0xddc86daf, 0xfd875d9, 0xfd875d9, 0xfd875d9, 0xb2e1d1c3,
> 0xb2e1d1c3, 0xb2e1d1c3, 0x5fcf013d, 0x100430f5, 0x100430f5, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_heb", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x30653ae8,
> 0x7fcd187, 0x30653ae8, 0xf7190a0, 0xdd28f52b, 0xdd28f52b, 0x24c3d325,
> 0x24c3d325, 0x24c3d325, 0x5ff2ac1, 0x5ff2ac1, 0x5ff2ac1, 0x465f628b,
> 0x465f628b, 0x465f628b, 0xdd28f52b, 0xf7190a0, 0xf7190a0, 0xdd28f52b, }, =
20
> },
> -  { "gfxterm_heb", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x3bd91638,
> 0x1d74dd4a, 0x3bd91638, 0xa2c27c49, 0x43d1f34, 0x43d1f34, 0x53d1ad3d,
> 0x53d1ad3d, 0x53d1ad3d, 0x2cdb0495, 0x2cdb0495, 0x2cdb0495, 0x7dfa4e27,
> 0x7dfa4e27, 0x7dfa4e27, 0x43d1f34, 0xa2c27c49, 0xa2c27c49, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_gre", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xbe2c351a, 0x2692720,
> 0xbe2c351a, 0xfddaf85d, 0x59c36f00, 0x59c36f00, 0x1b2e2301, 0x1b2e2301,
> 0x1b2e2301, 0x65ae4e67, 0x65ae4e67, 0x65ae4e67, 0xba04b375, 0xba04b375,
> 0xba04b375, 0x59c36f00, 0xfddaf85d, 0xfddaf85d, 0x59c36f00, }, 20 },
> -  { "gfxterm_gre", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x1eca82e1, 0xe8fa59cc,
> 0x1eca82e1, 0x30cf079e, 0xaa4593fe, 0xaa4593fe, 0xaf27ddc5, 0xaf27ddc5,
> 0xaf27ddc5, 0x9d2d0a2, 0x9d2d0a2, 0x9d2d0a2, 0x1172970b, 0x1172970b,
> 0x1172970b, 0xaa4593fe, 0x30cf079e, 0x30cf079e, 0xaa4593fe, }, 20 },
> -  { "gfxterm_gre", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xa9ccd435, 0x1ac646eb,
> 0xa9ccd435, 0xf4dbb9b1, 0xc9cbf769, 0xc9cbf769, 0x86d69aa0, 0x86d69aa0,
> 0x86d69aa0, 0x780e5b6c, 0x780e5b6c, 0x780e5b6c, 0xe12d9633, 0xe12d9633,
> 0xe12d9633, 0xc9cbf769, 0xf4dbb9b1, 0xf4dbb9b1, 0xc9cbf769, }, 20 },
> -  { "gfxterm_gre", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xf96d568,
> 0x7ad05c1b, 0xf96d568, 0x173747ea, 0x9813a416, 0x9813a416, 0xacf9792a,
> 0xacf9792a, 0xacf9792a, 0x3d22ff19, 0x3d22ff19, 0x3d22ff19, 0x99a2f6da,
> 0x99a2f6da, 0x99a2f6da, 0x9813a416, 0x173747ea, 0x173747ea, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_gre", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xa0dc6b9c,
> 0xc2761148, 0xa0dc6b9c, 0xb5a1232f, 0x5fcf013d, 0x5fcf013d, 0x4e05748b,
> 0x4e05748b, 0x4e05748b, 0x9c156cfd, 0x9c156cfd, 0x9c156cfd, 0x212cc8e7,
> 0x212cc8e7, 0x212cc8e7, 0x5fcf013d, 0xb5a1232f, 0xb5a1232f, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_gre", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xcd722f7d,
> 0xe4df8d6b, 0xcd722f7d, 0xf2668535, 0xdd28f52b, 0xdd28f52b, 0xbdbb8019,
> 0xbdbb8019, 0xbdbb8019, 0x9c8779fd, 0x9c8779fd, 0x9c8779fd, 0xdf2731b7,
> 0xdf2731b7, 0xdf2731b7, 0xdd28f52b, 0xf2668535, 0xf2668535, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_gre", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xa6c99d2f,
> 0x1de04317, 0xa6c99d2f, 0x3fd2f75e, 0x43d1f34, 0x43d1f34, 0x3f85b7d3,
> 0x3f85b7d3, 0x3f85b7d3, 0x408f1e7b, 0x408f1e7b, 0x408f1e7b, 0x11ae54c9,
> 0x11ae54c9, 0x11ae54c9, 0x43d1f34, 0x3fd2f75e, 0x3fd2f75e, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_ru", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x1e35b709, 0x2683bf92,
> 0x1e35b709, 0x5dc37a4e, 0x59c36f00, 0x59c36f00, 0xd697967f, 0xd697967f,
> 0xd697967f, 0xa817fb19, 0xa817fb19, 0xa817fb19, 0x77bd060b, 0x77bd060b,
> 0x77bd060b, 0x59c36f00, 0x5dc37a4e, 0x5dc37a4e, 0x59c36f00, }, 20 },
> -  { "gfxterm_ru", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x53ff7735, 0x8cbf197c,
> 0x53ff7735, 0x7dfaf24a, 0xaa4593fe, 0xaa4593fe, 0x389a922, 0x389a922,
> 0x389a922, 0xa57ca445, 0xa57ca445, 0xa57ca445, 0xbddce3ec, 0xbddce3ec,
> 0xbddce3ec, 0xaa4593fe, 0x7dfaf24a, 0x7dfaf24a, 0xaa4593fe, }, 20 },
> -  { "gfxterm_ru", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x5217c47d, 0x7c8ae63e,
> 0x5217c47d, 0xf00a9f9, 0xc9cbf769, 0xc9cbf769, 0x3995409, 0x3995409,
> 0x3995409, 0xfd4195c5, 0xfd4195c5, 0xfd4195c5, 0x6462589a, 0x6462589a,
> 0x6462589a, 0xc9cbf769, 0xf00a9f9, 0xf00a9f9, 0xc9cbf769, }, 20 },
> -  { "gfxterm_ru", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x45b67706,
> 0x375fb5db, 0x45b67706, 0x5d17e584, 0x9813a416, 0x9813a416, 0x8195719b,
> 0x8195719b, 0x8195719b, 0x104ef7a8, 0x104ef7a8, 0x104ef7a8, 0xb4cefe6b,
> 0xb4cefe6b, 0xb4cefe6b, 0x9813a416, 0x5d17e584, 0x5d17e584, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_ru", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xfc209a25,
> 0xd5c20779, 0xfc209a25, 0xe95dd296, 0x5fcf013d, 0x5fcf013d, 0xe5699efe,
> 0xe5699efe, 0xe5699efe, 0x37798688, 0x37798688, 0x37798688, 0x8a402292,
> 0x8a402292, 0x8a402292, 0x5fcf013d, 0xe95dd296, 0xe95dd296, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_ru", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x77f956f0,
> 0xfb0cc079, 0x77f956f0, 0x48edfcb8, 0xdd28f52b, 0xdd28f52b, 0xd51b1dc9,
> 0xd51b1dc9, 0xd51b1dc9, 0xf427e42d, 0xf427e42d, 0xf427e42d, 0xb787ac67,
> 0xb787ac67, 0xb787ac67, 0xdd28f52b, 0x48edfcb8, 0x48edfcb8, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_ru", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x1d9ac82a,
> 0xa254aa53, 0x1d9ac82a, 0x8481a25b, 0x43d1f34, 0x43d1f34, 0xc304df68,
> 0xc304df68, 0xc304df68, 0xbc0e76c0, 0xbc0e76c0, 0xbc0e76c0, 0xed2f3c72,
> 0xed2f3c72, 0xed2f3c72, 0x43d1f34, 0x8481a25b, 0x8481a25b, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_fr", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xa6239a89, 0x8dc4bfbb,
> 0xa6239a89, 0xe5d557ce, 0x59c36f00, 0x59c36f00, 0x244cf807, 0x244cf807,
> 0x244cf807, 0x5acc9561, 0x5acc9561, 0x5acc9561, 0x85666873, 0x85666873,
> 0x85666873, 0x59c36f00, 0xe5d557ce, 0xe5d557ce, 0x59c36f00, }, 20 },
> -  { "gfxterm_fr", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x742cede9, 0x83bb7a50,
> 0x742cede9, 0x5a296896, 0xaa4593fe, 0xaa4593fe, 0xd83f8aeb, 0xd83f8aeb,
> 0xd83f8aeb, 0x7eca878c, 0x7eca878c, 0x7eca878c, 0x666ac025, 0x666ac025,
> 0x666ac025, 0xaa4593fe, 0x5a296896, 0x5a296896, 0xaa4593fe, }, 20 },
> -  { "gfxterm_fr", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe20a98b0, 0x7e8cedef,
> 0xe20a98b0, 0xbf1df534, 0xc9cbf769, 0xc9cbf769, 0x2748b88c, 0x2748b88c,
> 0x2748b88c, 0xd9907940, 0xd9907940, 0xd9907940, 0x40b3b41f, 0x40b3b41f,
> 0x40b3b41f, 0xc9cbf769, 0xbf1df534, 0xbf1df534, 0xc9cbf769, }, 20 },
> -  { "gfxterm_fr", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x8f911ca4,
> 0xcbf1d895, 0x8f911ca4, 0x97308e26, 0x9813a416, 0x9813a416, 0x5b359bf4,
> 0x5b359bf4, 0x5b359bf4, 0xcaee1dc7, 0xcaee1dc7, 0xcaee1dc7, 0x6e6e1404,
> 0x6e6e1404, 0x6e6e1404, 0x9813a416, 0x97308e26, 0x97308e26, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_fr", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x1bf82c82,
> 0xc7b39627, 0x1bf82c82, 0xe856431, 0x5fcf013d, 0x5fcf013d, 0xa9dbae99,
> 0xa9dbae99, 0xa9dbae99, 0x7bcbb6ef, 0x7bcbb6ef, 0x7bcbb6ef, 0xc6f212f5,
> 0xc6f212f5, 0xc6f212f5, 0x5fcf013d, 0xe856431, 0xe856431, 0x5fcf013d, }, =
20
> },
> -  { "gfxterm_fr", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xfae19a5c,
> 0xd1e8fabb, 0xfae19a5c, 0xc5f53014, 0xdd28f52b, 0xdd28f52b, 0xfa2c5565,
> 0xfa2c5565, 0xfa2c5565, 0xdb10ac81, 0xdb10ac81, 0xdb10ac81, 0x98b0e4cb,
> 0x98b0e4cb, 0x98b0e4cb, 0xdd28f52b, 0xc5f53014, 0xc5f53014, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_fr", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x9a18f7bc,
> 0x5fcecc43, 0x9a18f7bc, 0x3039dcd, 0x43d1f34, 0x43d1f34, 0x287a2b96,
> 0x287a2b96, 0x287a2b96, 0x5770823e, 0x5770823e, 0x5770823e, 0x651c88c,
> 0x651c88c, 0x651c88c, 0x43d1f34, 0x3039dcd, 0x3039dcd, 0x43d1f34, }, 20 }=
,
> -  { "gfxterm_quot", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x65112dfc, 0x3dec17f,
> 0x65112dfc, 0x26e7e0bb, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620c0067,
> 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc3269013,
> 0xc3269013, 0x59c36f00, 0x26e7e0bb, 0x26e7e0bb, 0x59c36f00, }, 20 },
> -  { "gfxterm_quot", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x2b3430fb, 0x8f1eb743,
> 0x2b3430fb, 0x531b584, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a596c8,
> 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06,
> 0x16f0dc06, 0xaa4593fe, 0x531b584, 0x531b584, 0xaa4593fe, }, 20 },
> -  { "gfxterm_quot", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xb523e920, 0xfafb6f8,
> 0xb523e920, 0xe83484a4, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3ce35e1d,
> 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b18528e,
> 0x5b18528e, 0xc9cbf769, 0xe83484a4, 0xe83484a4, 0xc9cbf769, }, 20 },
> -  { "gfxterm_quot", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xa9bf7336,
> 0x1a1f7a01, 0xa9bf7336, 0xb11ee1b4, 0x9813a416, 0x9813a416, 0x43fda3fa,
> 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a,
> 0x76a62c0a, 0x76a62c0a, 0x9813a416, 0xb11ee1b4, 0xb11ee1b4, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_quot", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xe5271912,
> 0xf5d10273, 0xe5271912, 0xf05a51a1, 0x5fcf013d, 0x5fcf013d, 0xf3582c48,
> 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,
> 0x9c719024, 0x9c719024, 0x5fcf013d, 0xf05a51a1, 0xf05a51a1, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_quot", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x66a34f49,
> 0x32dbeb97, 0x66a34f49, 0x59b7e501, 0xdd28f52b, 0xdd28f52b, 0xb3c7ef80,
> 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2e,
> 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0x59b7e501, 0x59b7e501, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_quot", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, =
8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x7c2f19da,
> 0xd7bece67, 0x7c2f19da, 0xe53473ab, 0x43d1f34, 0x43d1f34, 0xa0717008,
> 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312,
> 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xe53473ab, 0xe53473ab, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_piglatin", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0
> /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x37943894, 0x78248c7=
0,
> 0x37943894, 0x7462f5d3, 0x59c36f00, 0x59c36f00, 0xf4be229a, 0xf4be229a,
> 0xf4be229a, 0x8a3e4ffc, 0x8a3e4ffc, 0x8a3e4ffc, 0x5594b2ee, 0x5594b2ee,
> 0x5594b2ee, 0x59c36f00, 0x7462f5d3, 0x7462f5d3, 0x59c36f00, }, 20 },
> -  { "gfxterm_piglatin", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0
> /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xd5158e6c, 0xdc71ba0=
f,
> 0xd5158e6c, 0xfb100b13, 0xaa4593fe, 0xaa4593fe, 0xd3ed72a3, 0xd3ed72a3,
> 0xd3ed72a3, 0x75187fc4, 0x75187fc4, 0x75187fc4, 0x6db8386d, 0x6db8386d,
> 0x6db8386d, 0xaa4593fe, 0xfb100b13, 0xfb100b13, 0xaa4593fe, }, 20 },
> -  { "gfxterm_piglatin", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0
> /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x6277a9e6,
> 0xa3265ffb, 0x6277a9e6, 0x3f60c462, 0xc9cbf769, 0xc9cbf769, 0x2dcf8a8d,
> 0x2dcf8a8d, 0x2dcf8a8d, 0xd3174b41, 0xd3174b41, 0xd3174b41, 0x4a34861e,
> 0x4a34861e, 0x4a34861e, 0xc9cbf769, 0x3f60c462, 0x3f60c462, 0xc9cbf769, }=
,
> 20 },
> -  { "gfxterm_piglatin", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24=
,
> 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x81115dc4,
> 0xddf3f768, 0x81115dc4, 0x99b0cf46, 0x9813a416, 0x9813a416, 0x9b9d96df,
> 0x9b9d96df, 0x9b9d96df, 0xa4610ec, 0xa4610ec, 0xa4610ec, 0xaec6192f,
> 0xaec6192f, 0xaec6192f, 0x9813a416, 0x99b0cf46, 0x99b0cf46, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_piglatin", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24=
,
> 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x5e96a904,
> 0x27864d3d, 0x5e96a904, 0x4bebe1b7, 0x5fcf013d, 0x5fcf013d, 0x18cae7f4,
> 0x18cae7f4, 0x18cae7f4, 0xcadaff82, 0xcadaff82, 0xcadaff82, 0x77e35b98,
> 0x77e35b98, 0x77e35b98, 0x5fcf013d, 0x4bebe1b7, 0x4bebe1b7, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_piglatin", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8,
> 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xd00b19f=
8,
> 0xba73a9c6, 0xd00b19f8, 0xef1fb3b0, 0xdd28f52b, 0xdd28f52b, 0xb660046d,
> 0xb660046d, 0xb660046d, 0x975cfd89, 0x975cfd89, 0x975cfd89, 0xd4fcb5c3,
> 0xd4fcb5c3, 0xd4fcb5c3, 0xdd28f52b, 0xef1fb3b0, 0xef1fb3b0, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_piglatin", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8,
> 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x8b4b98c=
d,
> 0x78ddc6e4, 0x8b4b98cd, 0x1250f2bc, 0x43d1f34, 0x43d1f34, 0x4889d3fd,
> 0x4889d3fd, 0x4889d3fd, 0x37837a55, 0x37837a55, 0x37837a55, 0x66a230e7,
> 0x66a230e7, 0x66a230e7, 0x43d1f34, 0x1250f2bc, 0x1250f2bc, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_ch", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xfecb570e, 0xccb97a7a,
> 0xfecb570e, 0xbd3d9a49, 0x59c36f00, 0x59c36f00, 0x40281258, 0x40281258,
> 0x40281258, 0x3ea87f3e, 0x3ea87f3e, 0x3ea87f3e, 0xe102822c, 0xe102822c,
> 0xe102822c, 0x59c36f00, 0xbd3d9a49, 0xbd3d9a49, 0x59c36f00, }, 20 },
> -  { "gfxterm_ch", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x897d1fac, 0xaa982529,
> 0x897d1fac, 0xa7789ad3, 0xaa4593fe, 0xaa4593fe, 0xa482510, 0xa482510,
> 0xa482510, 0xacbd2877, 0xacbd2877, 0xacbd2877, 0xb41d6fde, 0xb41d6fde,
> 0xb41d6fde, 0xaa4593fe, 0xa7789ad3, 0xa7789ad3, 0xaa4593fe, }, 20 },
> -  { "gfxterm_ch", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xd02a5297, 0xe627ab58,
> 0xd02a5297, 0x8d3d3f13, 0xc9cbf769, 0xc9cbf769, 0xbf0a8b7f, 0xbf0a8b7f,
> 0xbf0a8b7f, 0x41d24ab3, 0x41d24ab3, 0x41d24ab3, 0xd8f187ec, 0xd8f187ec,
> 0xd8f187ec, 0xc9cbf769, 0x8d3d3f13, 0x8d3d3f13, 0xc9cbf769, }, 20 },
> -  { "gfxterm_ch", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xa653dcda,
> 0x3392e976, 0xa653dcda, 0xbef24e58, 0x9813a416, 0x9813a416, 0x4f2bc106,
> 0x4f2bc106, 0x4f2bc106, 0xdef04735, 0xdef04735, 0xdef04735, 0x7a704ef6,
> 0x7a704ef6, 0x7a704ef6, 0x9813a416, 0xbef24e58, 0xbef24e58, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_ch", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xe2d7b585,
> 0x35241f36, 0xe2d7b585, 0xf7aafd36, 0x5fcf013d, 0x5fcf013d, 0xf2bd04db,
> 0xf2bd04db, 0xf2bd04db, 0x20ad1cad, 0x20ad1cad, 0x20ad1cad, 0x9d94b8b7,
> 0x9d94b8b7, 0x9d94b8b7, 0x5fcf013d, 0xf7aafd36, 0xf7aafd36, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_ch", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x72ff749c,
> 0xeda8c283, 0x72ff749c, 0x4debded4, 0xdd28f52b, 0xdd28f52b, 0xb8c9cc22,
> 0xb8c9cc22, 0xb8c9cc22, 0x99f535c6, 0x99f535c6, 0x99f535c6, 0xda557d8c,
> 0xda557d8c, 0xda557d8c, 0xdd28f52b, 0x4debded4, 0x4debded4, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_ch", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xb7cac764,
> 0xeb4bf417, 0xb7cac764, 0x2ed1ad15, 0x43d1f34, 0x43d1f34, 0xce718801,
> 0xce718801, 0xce718801, 0xb17b21a9, 0xb17b21a9, 0xb17b21a9, 0xe05a6b1b,
> 0xe05a6b1b, 0xe05a6b1b, 0x43d1f34, 0x2ed1ad15, 0x2ed1ad15, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_red", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x930e8e13, 0xf5c16290,
> 0x930e8e13, 0x27f5f1c0, 0x59c36f00, 0x59c36f00, 0xbad4e11, 0xbad4e11,
> 0xbad4e11, 0x752d2377, 0x752d2377, 0x752d2377, 0xaa87de65, 0xaa87de65,
> 0xaa87de65, 0x59c36f00, 0x27f5f1c0, 0x27f5f1c0, 0x59c36f00, }, 20 },
> -  { "gfxterm_red", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xff9301f2, 0x5bb9864a,
> 0xff9301f2, 0x31c145de, 0xaa4593fe, 0xaa4593fe, 0x23bf2c32, 0x23bf2c32,
> 0x23bf2c32, 0x854a2155, 0x854a2155, 0x854a2155, 0x9dea66fc, 0x9dea66fc,
> 0x9dea66fc, 0xaa4593fe, 0x31c145de, 0x31c145de, 0xaa4593fe, }, 20 },
> -  { "gfxterm_red", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xfc5938ef, 0x46d56737,
> 0xfc5938ef, 0x23cf2668, 0xc9cbf769, 0xc9cbf769, 0xa8c549aa, 0xa8c549aa,
> 0xa8c549aa, 0x561d8866, 0x561d8866, 0x561d8866, 0xcf3e4539, 0xcf3e4539,
> 0xcf3e4539, 0xc9cbf769, 0x23cf2668, 0x23cf2668, 0xc9cbf769, }, 20 },
> -  { "gfxterm_red", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xe7160822,
> 0x54b60115, 0xe7160822, 0x168efa6f, 0x9813a416, 0x9813a416, 0xb774a5aa,
> 0xb774a5aa, 0xb774a5aa, 0x26af2399, 0x26af2399, 0x26af2399, 0x822f2a5a,
> 0x822f2a5a, 0x822f2a5a, 0x9813a416, 0x168efa6f, 0x168efa6f, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_red", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8 /=
*
> 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xf655f9b2,
> 0xe6a3e2d3, 0xf655f9b2, 0xd1d7405f, 0x5fcf013d, 0x5fcf013d, 0x2accaa08,
> 0x2accaa08, 0x2accaa08, 0xf8dcb27e, 0xf8dcb27e, 0xf8dcb27e, 0x45e51664,
> 0x45e51664, 0x45e51664, 0x5fcf013d, 0xd1d7405f, 0xd1d7405f, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_red", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x2d85ebdc,
> 0x79fd4f02, 0x2d85ebdc, 0xc48ae2b6, 0xdd28f52b, 0xdd28f52b, 0x76b28a95,
> 0x76b28a95, 0x76b28a95, 0x578e7371, 0x578e7371, 0x578e7371, 0x142e3b3b,
> 0x142e3b3b, 0x142e3b3b, 0xdd28f52b, 0xc48ae2b6, 0xc48ae2b6, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_red", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x29c00f98,
> 0x8251d825, 0x29c00f98, 0x35a750d1, 0x43d1f34, 0x43d1f34, 0x48b70bc8,
> 0x48b70bc8, 0x48b70bc8, 0x37bda260, 0x37bda260, 0x37bda260, 0x669ce8d2,
> 0x669ce8d2, 0x669ce8d2, 0x43d1f34, 0x35a750d1, 0x35a750d1, 0x43d1f34, }, =
20
> },
> -  { "gfxterm_high", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x4afab717, 0x2c355b94,
> 0x4afab717, 0x1166d9d0, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620c0067,
> 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc3269013,
> 0xc3269013, 0x59c36f00, 0x1166d9d0, 0x1166d9d0, 0x59c36f00, }, 20 },
> -  { "gfxterm_high", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xe3daadd4, 0x47f02a6c,
> 0xe3daadd4, 0x5ea9fb21, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a596c8,
> 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06,
> 0x16f0dc06, 0xaa4593fe, 0x5ea9fb21, 0x5ea9fb21, 0xaa4593fe, }, 20 },
> -  { "gfxterm_high", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xf140d1df, 0x4bcc8e07,
> 0xf140d1df, 0x7c962dcb, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3ce35e1d,
> 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b18528e,
> 0x5b18528e, 0xc9cbf769, 0x7c962dcb, 0x7c962dcb, 0xc9cbf769, }, 20 },
> -  { "gfxterm_high", 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xe709a12d,
> 0x54a9a81a, 0xe709a12d, 0xde04d65c, 0x9813a416, 0x9813a416, 0x43fda3fa,
> 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a,
> 0x76a62c0a, 0x76a62c0a, 0x9813a416, 0xde04d65c, 0xde04d65c, 0x9813a416, }=
,
> 20 },
> -  { "gfxterm_high", 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x65eff77c,
> 0x7519ec1d, 0x65eff77c, 0x1cd7d353, 0x5fcf013d, 0x5fcf013d, 0xf3582c48,
> 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,
> 0x9c719024, 0x9c719024, 0x5fcf013d, 0x1cd7d353, 0x1cd7d353, 0x5fcf013d, }=
,
> 20 },
> -  { "gfxterm_high", 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, 8
> /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x7318831a,
> 0x276027c4, 0x7318831a, 0xd7e4f5bb, 0xdd28f52b, 0xdd28f52b, 0xb3c7ef80,
> 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2e,
> 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0xd7e4f5bb, 0xd7e4f5bb, 0xdd28f52b, }=
,
> 20 },
> -  { "gfxterm_high", 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8, 24, =
8
> /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x6927a7d4,
> 0xc2b67069, 0x6927a7d4, 0xfc345163, 0x43d1f34, 0x43d1f34, 0xa0717008,
> 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312,
> 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xfc345163, 0xfc345163, 0x43d1f34, }, =
20
> },
>    { "videotest", 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 640x480xi16 */, (grub_uint32_t []) { 0xe6012f70, 0xe6012f70, 0xe6012f70,
> 0xe6012f70, 0xe6012f70, }, 5 },
>    { "videotest", 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 800x600xi16 */, (grub_uint32_t []) { 0xfb6be77b, 0xfb6be77b, 0xfb6be77b,
> 0xfb6be77b, 0xfb6be77b, }, 5 },
>    { "videotest", 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0 /*
> 1024x768xi16 */, (grub_uint32_t []) { 0x67c0629f, 0x67c0629f, 0x67c0629f,
> 0x67c0629f, 0x67c0629f, }, 5 },
> diff --git a/grub-core/tests/cmdline_cat_test.c
> b/grub-core/tests/cmdline_cat_test.c
> deleted file mode 100644
> index baea7688a1d3..000000000000
> --- a/grub-core/tests/cmdline_cat_test.c
> +++ /dev/null
> @@ -1,125 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2013 Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -/* All tests need to include test.h for GRUB testing framework.  */
> -#include <grub/test.h>
> -#include <grub/dl.h>
> -#include <grub/video.h>
> -#include <grub/video_fb.h>
> -#include <grub/command.h>
> -#include <grub/font.h>
> -#include <grub/procfs.h>
> -#include <grub/env.h>
> -#include <grub/normal.h>
> -#include <grub/time.h>
> -
> -GRUB_MOD_LICENSE ("GPLv3+");
> -
> -
> -static const char testfile[] =3D
> -  /* Chinese & UTF-8 test from Carbon Jiao. */
> -  "=E4=BB=8E=E7=A1=AC=E7=9B=98=E7=9A=84=E7=AC=AC=E4=B8=80=E4=B8=BB=E5=88=
=86=E5=8C=BA=E5=90=AF=E5=8A=A8\n"
> -  "The quick brown fox jumped over the lazy dog.\n"
> -  /* Characters used:
> -     Code point  Description                    UTF-8 encoding
> -     ----------- ------------------------------ --------------
> -     U+263A      unfilled smiley face           E2 98 BA
> -     U+00A1      inverted exclamation point     C2 A1
> -     U+00A3      British pound currency symbol  C2 A3
> -     U+03C4      Greek tau                      CF 84
> -     U+00E4      lowercase letter a with umlaut C3 A4
> -     U+2124      set 'Z' symbol (integers)      E2 84 A4
> -     U+2286      subset symbol                  E2 8A 86
> -     U+211D      set 'R' symbol (real numbers)  E2 84 9D  */
> -  "Unicode test: happy\xE2\x98\xBA \xC2\xA3 5.00"
> -  " \xC2\xA1\xCF\x84\xC3\xA4u! "
> -  " \xE2\x84\xA4\xE2\x8A\x86\xE2\x84\x9D\n"
> -  /* Test handling of bad (non-UTF8) sequences*/
> -  "\x99Hello\xc2Hello\xc1\x81Hello\n";
> -;
> -
> -static char *
> -get_test_txt (grub_size_t *sz)
> -{
> -  *sz =3D grub_strlen (testfile);
> -  return grub_strdup (testfile);
> -}
> -
> -struct grub_procfs_entry test_txt =3D
> -{
> -  .name =3D "test.txt",
> -  .get_contents =3D get_test_txt
> -};
> -
> -#define FONT_NAME "Unknown Regular 16"
> -
> -/* Functional test main method.  */
> -static void
> -cmdline_cat_test (void)
> -{
> -  unsigned i;
> -  grub_font_t font;
> -
> -  grub_dl_load ("gfxterm");
> -  grub_errno =3D GRUB_ERR_NONE;
> -
> -  font =3D grub_font_get (FONT_NAME);
> -  if (font && grub_strcmp (font->name, FONT_NAME) !=3D 0)
> -    font =3D 0;
> -  if (!font)
> -    font =3D grub_font_load ("unicode");
> -
> -  if (!font)
> -    {
> -      grub_test_assert (0, "unicode font not found: %s", grub_errmsg);
> -      return;
> -    }
> -
> -  grub_procfs_register ("test.txt", &test_txt);
> -
> -  for (i =3D 0; i < GRUB_TEST_VIDEO_SMALL_N_MODES; i++)
> -    {
> -      grub_video_capture_start (&grub_test_video_modes[i],
> -                               grub_video_fbstd_colors,
> -                               grub_test_video_modes[i].number_of_colors=
);
> -      grub_terminal_input_fake_sequence ((int [])
> -                                        {  'c', 'a', 't', ' ',
> -                                            '(', 'p', 'r', 'o', 'c', ')'=
,
> -                                            '/', 't', 'e', 's', 't', '.'=
,
> -                                            't', 'x', 't', '\n',
> -                                            GRUB_TERM_NO_KEY,
> -                                            GRUB_TERM_NO_KEY,
> GRUB_TERM_ESC},
> -                                        23);
> -
> -      grub_video_checksum ("cmdline_cat");
> -
> -      if (!grub_test_use_gfxterm ())
> -       grub_cmdline_run (1, 0);
> -
> -      grub_test_use_gfxterm_end ();
> -
> -      grub_terminal_input_fake_sequence_end ();
> -      grub_video_checksum_end ();
> -      grub_video_capture_end ();
> -    }
> -
> -  grub_procfs_unregister (&test_txt);
> -}
> -
> -/* Register example_test method as a functional test.  */
> -GRUB_FUNCTIONAL_TEST (cmdline_cat_test, cmdline_cat_test);
> diff --git a/grub-core/tests/gfxterm_menu.c
> b/grub-core/tests/gfxterm_menu.c
> deleted file mode 100644
> index 12836fb96598..000000000000
> --- a/grub-core/tests/gfxterm_menu.c
> +++ /dev/null
> @@ -1,180 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2013 Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -/* All tests need to include test.h for GRUB testing framework.  */
> -#include <grub/test.h>
> -#include <grub/dl.h>
> -#include <grub/video.h>
> -#include <grub/video_fb.h>
> -#include <grub/command.h>
> -#include <grub/font.h>
> -#include <grub/procfs.h>
> -#include <grub/env.h>
> -#include <grub/normal.h>
> -#include <grub/time.h>
> -
> -GRUB_MOD_LICENSE ("GPLv3+");
> -
> -
> -static const char testfile[] =3D
> -  "menuentry \"test\" {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  "menuentry \"s=CC=9B o=CC=9B t o=CC=92 s=CC=92 u o=CC=95=CC=9A 8.04 m=
=CC=82n=CC=83a=CC=8Ah=CC=8Az=CC=86x=CC=A3 a=CC=A1 b=CC=A2g=CC=A2 u=E1=B7=8E=
o=E1=B7=8E=CC=82 o=CC=82=E1=B7=8E O=CC=B7
> a=CC=96=CC=A3 a=CC=91=CC=90\" --class ubuntu --class linux --class os {\n=
"
> -  "\ttrue\n"
> -  "}\n"
> -  "menuentry \" =D7=94=D6=B7=D7=A8=D7=9E=D7=9C=D7=9C(=D7=98=D7=95=D6=B9=
=D7=91=D6=B8) =D7=9C=D6=B6=D7=9A=D6=B0\" --class opensuse --class linux
> --class os {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  "menuentry \"=D8=A7=D9=84=D8=B1=D9=85=D9=84=D9=84 =D8=AC=D9=90=D8=AF=
=D8=A7=D9=8B =D9=84=D9=90=D9=83=D9=8E\" --class gentoo --class linux --clas=
s
> os {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  "menuentry \"=E1=BD=91=CF=80=CF=8C=CE=B3=CF=85=CD=85=CE=BF=CE=BD\" --c=
lass kubuntu --class linux --class os {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  "menuentry \"=D8=B3=D9=91=D9=8E =D9=86=D9=91=D9=90 =D9=86=D9=8E=D9=91 =
=D9=86=D9=91=D9=8C =D9=86=D9=91=D9=92\" --class linuxmint --class linux
> --class os {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  /* Chinese & UTF-8 test from Carbon Jiao. */
> -  "menuentry \"=E4=BB=8E=E7=A1=AC=E7=9B=98=E7=9A=84=E7=AC=AC=E4=B8=80=E4=
=B8=BB=E5=88=86=E5=8C=BA=E5=90=AF=E5=8A=A8\" --class \"windows xp\" --class=
 windows
> --class os {\n"
> -  "\ttrue\n"
> -  "}\n"
> -  "timeout=3D3\n";
> -
> -static char *
> -get_test_cfg (grub_size_t *sz)
> -{
> -  *sz =3D grub_strlen (testfile);
> -  return grub_strdup (testfile);
> -}
> -
> -struct grub_procfs_entry test_cfg =3D
> -{
> -  .name =3D "test.cfg",
> -  .get_contents =3D get_test_cfg
> -};
> -
> -struct
> -{
> -  const char *name;
> -  const char *var;
> -  const char *val;
> -} tests[] =3D
> -  {
> -    { "gfxterm_menu", NULL, NULL },
> -    { "gfxmenu", "theme", "starfield/theme.txt" },
> -    { "gfxterm_ar", "lang", "en@arabic" },
> -    { "gfxterm_cyr", "lang", "en@cyrillic" },
> -    { "gfxterm_heb", "lang", "en@hebrew" },
> -    { "gfxterm_gre", "lang", "en@greek" },
> -    { "gfxterm_ru", "lang", "ru" },
> -    { "gfxterm_fr", "lang", "fr" },
> -    { "gfxterm_quot", "lang", "en@quot" },
> -    { "gfxterm_piglatin", "lang", "en@piglatin" },
> -    { "gfxterm_ch", "lang", "de_CH" },
> -    { "gfxterm_red", "menu_color_normal", "red/blue" },
> -    { "gfxterm_high", "menu_color_highlight", "blue/red" },
> -  };
> -
> -#define FONT_NAME "Unknown Regular 16"
> -
> -/* Functional test main method.  */
> -static void
> -gfxterm_menu (void)
> -{
> -  unsigned i, j;
> -  grub_font_t font;
> -
> -  grub_dl_load ("png");
> -  grub_dl_load ("gettext");
> -  grub_dl_load ("gfxterm");
> -
> -  grub_errno =3D GRUB_ERR_NONE;
> -
> -  grub_dl_load ("gfxmenu");
> -
> -  font =3D grub_font_get (FONT_NAME);
> -  if (font && grub_strcmp (font->name, FONT_NAME) !=3D 0)
> -    font =3D 0;
> -  if (!font)
> -    font =3D grub_font_load ("unicode");
> -
> -  if (!font)
> -    {
> -      grub_test_assert (0, "unicode font not found: %s", grub_errmsg);
> -      return;
> -    }
> -
> -  grub_procfs_register ("test.cfg", &test_cfg);
> -
> -  for (j =3D 0; j < ARRAY_SIZE (tests); j++)
> -    for (i =3D 0; i < GRUB_TEST_VIDEO_SMALL_N_MODES; i++)
> -      {
> -       grub_uint64_t start;
> -
> -#if defined (GRUB_MACHINE_MIPS_QEMU_MIPS) || defined
> (GRUB_MACHINE_IEEE1275)
> -       if (grub_test_video_modes[i].width > 1024)
> -         continue;
> -       if (grub_strcmp (tests[j].name, "gfxmenu") =3D=3D 0
> -           && grub_test_video_modes[i].width > 800)
> -         continue;
> -#endif
> -       start =3D grub_get_time_ms ();
> -
> -       grub_video_capture_start (&grub_test_video_modes[i],
> -                                 grub_video_fbstd_colors,
> -
>  grub_test_video_modes[i].number_of_colors);
> -       if (grub_errno)
> -         {
> -           grub_test_assert (0, "can't start capture: %d: %s",
> -                             grub_errno, grub_errmsg);
> -           return;
> -         }
> -       grub_terminal_input_fake_sequence ((int []) { -1, -1, -1,
> GRUB_TERM_KEY_DOWN, -1, 'e',
> -             -1, GRUB_TERM_KEY_RIGHT, -1, 'x', -1,  GRUB_TERM_ESC, -1,
> GRUB_TERM_ESC }, 14);
> -
> -       grub_video_checksum (tests[j].name);
> -
> -       if (grub_test_use_gfxterm ())
> -         return;
> -
> -       grub_env_context_open ();
> -       if (tests[j].var)
> -         grub_env_set (tests[j].var, tests[j].val);
> -       grub_normal_execute ("(proc)/test.cfg", 1, 0);
> -       grub_env_context_close ();
> -
> -       grub_test_use_gfxterm_end ();
> -
> -       grub_terminal_input_fake_sequence_end ();
> -       grub_video_checksum_end ();
> -       grub_video_capture_end ();
> -
> -       if (tests[j].var)
> -         grub_env_unset (tests[j].var);
> -       grub_printf ("%s %dx%dx%s done %lld ms\n", tests[j].name,
> -                    grub_test_video_modes[i].width,
> -                    grub_test_video_modes[i].height,
> -                    grub_video_checksum_get_modename (), (long long)
> (grub_get_time_ms () - start));
> -      }
> -
> -  grub_procfs_unregister (&test_cfg);
> -}
> -
> -/* Register example_test method as a functional test.  */
> -GRUB_FUNCTIONAL_TEST (gfxterm_menu, gfxterm_menu);
> diff --git a/grub-core/tests/lib/functional_test.c
> b/grub-core/tests/lib/functional_test.c
> index 96781fb39b5f..587c320f5e69 100644
> --- a/grub-core/tests/lib/functional_test.c
> +++ b/grub-core/tests/lib/functional_test.c
> @@ -66,9 +66,7 @@ grub_functional_all_tests (grub_extcmd_context_t ctxt
> __attribute__ ((unused)),
>    grub_errno =3D GRUB_ERR_NONE;
>    grub_dl_load ("exfctest");
>    grub_dl_load ("videotest_checksum");
> -  grub_dl_load ("gfxterm_menu");
>    grub_dl_load ("setjmp_test");
> -  grub_dl_load ("cmdline_cat_test");
>    grub_dl_load ("div_test");
>    grub_dl_load ("xnu_uuid_test");
>    grub_dl_load ("pbkdf2_test");
> --
> 2.20.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000553c405a7195719
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, Jun 2, 2020, 10:40 Daniel Axtens &lt;<a href=
=3D"mailto:dja@axtens.net">dja@axtens.net</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">cmdline_cat takes a checksum of a screen that include=
s the grub<br>
version number, so it has been broken since commit 94d9926a6640<br>
(&quot;Release 2.04~rc1&quot;). That was in April 2019.<br>
<br>
I have not been able to get the gfxterm_menu tests to pass under<br>
any configuration.<br>
<br>
These tests aren&#39;t providing any extra information -</blockquote></div>=
</div><div dir=3D"auto"><br></div><div dir=3D"auto">Run them under grub-emu=
 and you will find all the images that you can then check</div><div dir=3D"=
auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"> because th=
ey<br>
always fail we don&#39;t learn anything from them. They are also stopping<b=
r>
&#39;make check&#39; from ever passing, which means we are less likely to f=
ind<br>
out if anything else has broken. It also disincentives people from<br>
writing more tests.<br>
<br>
We could regenerate the checksums, but I don&#39;t know if the gfxterm_menu=
<br>
ones are correct - the Arabic images don&#39;t have the letters joining<br>
correctly, so I&#39;m a bit suspicious!. It also puts us in the position<br=
>
where the tests could be broken again by just bumping the version number.<b=
r>
Instead, remove both tests.<br>
<br>
With this, &#39;make check&#39; can pass (at least on my laptop) in a numbe=
r<br>
of configurations, including x86_64-emu and i386-pc.<br>
<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
<br>
---<br>
<br>
I had a crack at getting this into Travis CI, but I had a lot of<br>
trouble with the existing boot test. Then I realised that there was<br>
a whole series of Travis improvements that never got merged. Maybe<br>
it would be worth reviving that at some point but I have burned up<br>
all the time I can afford to dedicate to Travis for now (and more!!)<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 10 --<br>
=C2=A0grub-core/tests/checksums.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 98 --------------<br>
=C2=A0grub-core/tests/cmdline_cat_test.c=C2=A0 =C2=A0 | 125 ---------------=
---<br>
=C2=A0grub-core/tests/gfxterm_menu.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 180 -----=
---------------------<br>
=C2=A0grub-core/tests/lib/functional_test.c |=C2=A0 =C2=A02 -<br>
=C2=A05 files changed, 415 deletions(-)<br>
=C2=A0delete mode 100644 grub-core/tests/cmdline_cat_test.c<br>
=C2=A0delete mode 100644 grub-core/tests/gfxterm_menu.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 166b444c76be..eb57a5af08a7 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -2197,16 +2197,6 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D tests/videotest_checksum.c;<br>
=C2=A0};<br>
<br>
-module =3D {<br>
-=C2=A0 name =3D gfxterm_menu;<br>
-=C2=A0 common =3D tests/gfxterm_menu.c;<br>
-};<br>
-<br>
-module =3D {<br>
-=C2=A0 name =3D cmdline_cat_test;<br>
-=C2=A0 common =3D tests/cmdline_cat_test.c;<br>
-};<br>
-<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D bitmap;<br>
=C2=A0 =C2=A0common =3D video/bitmap.c;<br>
diff --git a/grub-core/tests/checksums.h b/grub-core/tests/checksums.h<br>
index 8273bd105dee..1d9f68ce948a 100644<br>
--- a/grub-core/tests/checksums.h<br>
+++ b/grub-core/tests/checksums.h<br>
@@ -1,101 +1,3 @@<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xc69be699, 0xc=
69be699, 0xe17fc97c, 0xe17fc97c, 0xc2512486, 0xc2512486, 0x20260761, 0x2026=
0761, 0xe3485349, 0xe3485349, 0x6020b4d9, 0x6020b4d9, 0x1605db98, 0x1605db9=
8, 0xdca51b58, 0xdca51b58, 0xf3d66441, 0xf3d66441, 0x18cb7ce2, 0x18cb7ce2, =
0x23b616d9, 0x23b616d9, 0xa1bf5dbf, 0xa1bf5dbf, 0x5e4a8b3d, 0x5e4a8b3d, 0x9=
933b3d8, 0x9933b3d8, 0xce7be2de, 0xce7be2de, 0x62531729, 0x62531729, 0xc39d=
3788, 0xc39d3788, 0xf7aee2fe, 0xf7aee2fe, 0xc66f4903, 0xc66f4903, 0x536c922=
f, 0x536c922f, 0xcb231652, 0x4ae07b67, 0x146816d5, 0x146816d5, }, 45 },<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x29d0cfb7, 0x2=
9d0cfb7, 0x4d57ad88, 0x4d57ad88, 0xaf7591cb, 0xaf7591cb, 0xb88e3c0, 0xb88e3=
c0, 0x5d55a031, 0x5d55a031, 0x4363bcff, 0x4363bcff, 0xe1142833, 0xe1142833,=
 0x9578c80d, 0x9578c80d, 0xff1f5174, 0xff1f5174, 0x6828d47, 0x6828d47, 0x2a=
849ae3, 0x2a849ae3, 0x27a811d9, 0x27a811d9, 0x6c42e1cb, 0x6c42e1cb, 0x5bba6=
1f5, 0x5bba61f5, 0xc02ab705, 0xc02ab705, 0xeb3e0e05, 0xeb3e0e05, 0x6f4ce3c,=
 0x6f4ce3c, 0x2075c50e, 0x2075c50e, 0x54ac7fba, 0x54ac7fba, 0x335d1c21, 0x3=
35d1c21, 0xf923fbd1, 0x1b489d4d, 0x1253eb5e, 0x1253eb5e, }, 45 },<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x6ff92a98, 0=
x6ff92a98, 0xbd8264b3, 0xbd8264b3, 0x5c50282c, 0x5c50282c, 0xd18d6a5a, 0xd1=
8d6a5a, 0x99cea139, 0x99cea139, 0x2590c545, 0x2590c545, 0x55c86045, 0x55c86=
045, 0xad53ef1e, 0xad53ef1e, 0x5b44a23a, 0x5b44a23a, 0xa255f863, 0xa255f863=
, 0x85b0bdca, 0x85b0bdca, 0x4220ee1f, 0x4220ee1f, 0xeb991a9f, 0xeb991a9f, 0=
x86f366dd, 0x86f366dd, 0xfa176b7d, 0xfa176b7d, 0xd7384ca9, 0xd7384ca9, 0xce=
ebf5c1, 0xceebf5c1, 0xae62b268, 0xae62b268, 0x6e89bbd6, 0x6e89bbd6, 0x3fe07=
c8e, 0x3fe07c8e, 0xee5358fe, 0x162d1a8a, 0x876f8d10, 0x876f8d10, }, 45 },<b=
r>
-=C2=A0 { &quot;cmdline_cat&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xb96a=
faea, 0xb96afaea, 0xaa16ab1e, 0xaa16ab1e, 0x51ff382, 0x51ff382, 0xec74f127,=
 0xec74f127, 0xde4bca99, 0xde4bca99, 0x8ef3e8a5, 0x8ef3e8a5, 0x2daeb0b4, 0x=
2daeb0b4, 0x7cf5e243, 0x7cf5e243, 0x11fd57c6, 0x11fd57c6, 0x140723af, 0x140=
723af, 0x2bd93833, 0x2bd93833, 0xd731f4ac, 0xd731f4ac, 0x5fcd7114, 0x5fcd71=
14, 0xd1fea24a, 0xd1fea24a, 0x4083d53a, 0x4083d53a, 0x2e372605, 0x2e372605,=
 0x8e6316a7, 0x8e6316a7, 0x283ef6cc, 0x283ef6cc, 0x20cee9de, 0x20cee9de, 0x=
ad6fa187, 0xad6fa187, 0xd691f438, 0xf3257e63, 0x4786ba7, 0x4786ba7, }, 45 }=
,<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x48ac=
f1bf, 0x48acf1bf, 0xb8777469, 0xb8777469, 0xad2fad44, 0xad2fad44, 0xa415ac5=
9, 0xa415ac59, 0x5a7bfb26, 0x5a7bfb26, 0xccb6016, 0xccb6016, 0x77a80cb3, 0x=
77a80cb3, 0x2034c102, 0x2034c102, 0x444b4ccd, 0x444b4ccd, 0xe6c31bea, 0xe6c=
31bea, 0x8408036e, 0x8408036e, 0x9e7c556f, 0x9e7c556f, 0x445dc388, 0x445dc3=
88, 0x94b3f850, 0x94b3f850, 0xf6f15341, 0xf6f15341, 0xcb939b5f, 0xcb939b5f,=
 0xbe88067d, 0xbe88067d, 0x1efc4734, 0x1efc4734, 0x7f5dfca8, 0x7f5dfca8, 0x=
b7b10eb9, 0xb7b10eb9, 0xb94cb441, 0x9571329, 0x8a26912b, 0x8a26912b, }, 45 =
},<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xc5=
08d04e, 0xc508d04e, 0x6dbccbfe, 0x6dbccbfe, 0xbf06ff60, 0xbf06ff60, 0xbc5ab=
06, 0xbc5ab06, 0x97eeab3c, 0x97eeab3c, 0x62663589, 0x62663589, 0xb03e21e2, =
0xb03e21e2, 0xea196bb6, 0xea196bb6, 0x672c16c4, 0x672c16c4, 0xefbca2cd, 0xe=
fbca2cd, 0x1af5b410, 0x1af5b410, 0xc7a80569, 0xc7a80569, 0x4926a16, 0x4926a=
16, 0xee29c99c, 0xee29c99c, 0xffb15985, 0xffb15985, 0x4f608e46, 0x4f608e46,=
 0x3e450fd2, 0x3e450fd2, 0xac45215f, 0xac45215f, 0x789b0ce7, 0x789b0ce7, 0x=
4cedfe22, 0x4cedfe22, 0xa005588c, 0x701da05c, 0x6f25cec1, 0x6f25cec1, }, 45=
 },<br>
-=C2=A0 { &quot;cmdline_cat&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x2=
9e7a7f, 0x29e7a7f, 0xbd221052, 0xbd221052, 0x3b18b64, 0x3b18b64, 0x7f1e8462=
, 0x7f1e8462, 0xf28d5124, 0xf28d5124, 0xc336f170, 0xc336f170, 0xfe3bf988, 0=
xfe3bf988, 0x7bf89e05, 0x7bf89e05, 0x7857a3f8, 0x7857a3f8, 0x272c1a36, 0x27=
2c1a36, 0xe8adb445, 0xe8adb445, 0x70cfe280, 0x70cfe280, 0x4f2b6120, 0x4f2b6=
120, 0xbaf5caa5, 0xbaf5caa5, 0x4b6bcab2, 0x4b6bcab2, 0x2bef7b92, 0x2bef7b92=
, 0x17b381dc, 0x17b381dc, 0x884c9c35, 0x884c9c35, 0x2f9eb909, 0x2f9eb909, 0=
xa811b3af, 0xa811b3af, 0x4c39478f, 0x5a72c3ab, 0x8071678a, 0x8071678a, }, 4=
5 },<br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd9f04953, 0x=
bf3fa5d0, 0xd9f04953, 0x9a068414, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620=
c0067, 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc32690=
13, 0xc3269013, 0x59c36f00, 0x9a068414, 0x9a068414, 0x59c36f00, }, 20 },<br=
>
-=C2=A0 { &quot;gfxterm_menu&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x9254157f, 0x=
367e92c7, 0x9254157f, 0xbc519000, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a=
596c8, 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06,=
 0x16f0dc06, 0xaa4593fe, 0xbc519000, 0xbc519000, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0=
, 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x354b1976, =
0x8fc746ae, 0x354b1976, 0x685c74f2, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3=
ce35e1d, 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b18=
528e, 0x5b18528e, 0xc9cbf769, 0x685c74f2, 0x685c74f2, 0xc9cbf769, }, 20 },<=
br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x1c9=
ec014, 0xaf3ec923, 0x1c9ec014, 0x43f5296, 0x9813a416, 0x9813a416, 0x43fda3f=
a, 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a, =
0x76a62c0a, 0x76a62c0a, 0x9813a416, 0x43f5296, 0x43f5296, 0x9813a416, }, 20=
 },<br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xa70=
4f7ea, 0xb7f2ec8b, 0xa704f7ea, 0xb279bf59, 0x5fcf013d, 0x5fcf013d, 0xf3582c=
48, 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,=
 0x9c719024, 0x9c719024, 0x5fcf013d, 0xb279bf59, 0xb279bf59, 0x5fcf013d, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xf=
293ce36, 0xa6eb6ae8, 0xf293ce36, 0xcd87647e, 0xdd28f52b, 0xdd28f52b, 0xb3c7=
ef80, 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2=
e, 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0xcd87647e, 0xcd87647e, 0xdd28f52b, =
}, 20 },<br>
-=C2=A0 { &quot;gfxterm_menu&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, =
8, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x=
31e75bd7, 0x9a768c6a, 0x31e75bd7, 0xa8fc31a6, 0x43d1f34, 0x43d1f34, 0xa0717=
008, 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312=
, 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xa8fc31a6, 0xa8fc31a6, 0x43d1f34, }, =
20 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0=
, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x1ce7bd78, 0x68258=
0f5, 0x1ce7bd78, 0x490ad6fe, 0x9a2e0d26, 0x64eb71ba, 0x64eb71ba, 0x64eb71ba=
, 0x3833877a, 0x3833877a, 0x3833877a, 0xcfc14f0a, 0xcfc14f0a, 0xcfc14f0a, 0=
x59c36f00, 0x490ad6fe, 0x490ad6fe, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, 0=
, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x2b6ff87d, 0x63ce2=
ca2, 0x2b6ff87d, 0xf00f044e, 0xa9d58ccd, 0xe2c46577, 0xe2c46577, 0xe2c46577=
, 0xb79bcf7d, 0xb79bcf7d, 0xb79bcf7d, 0xbc30ed71, 0xbc30ed71, 0xbc30ed71, 0=
xaa4593fe, 0xf00f044e, 0xf00f044e, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0, =
0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe61cadba, 0x988=
0b727, 0xe61cadba, 0xdf5f2fc0, 0x5411be8b, 0x4449774e, 0x4449774e, 0x444977=
4e, 0x3bf7d1da, 0x3bf7d1da, 0x3bf7d1da, 0xd2ddee01, 0xd2ddee01, 0xd2ddee01,=
 0xc9cbf769, 0xdf5f2fc0, 0xdf5f2fc0, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8=
, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x1c3742c9, 0xbe54acf7=
, 0x9b4ce770, 0xbe54acf7, 0x3111489, 0x740d78cf, 0x314c4c59, 0x314c4c59, 0x=
314c4c59, 0xdae9a625, 0xdae9a625, 0xdae9a625, 0xcbf8af57, 0xcbf8af57, 0xcbf=
8af57, 0x1c3742c9, 0x3111489, 0x3111489, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, 8=
, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0xcc5a7bed, 0xee571de5=
, 0x568aaeff, 0xee571de5, 0xe328b7a7, 0xbcda144c, 0xf56e1b60, 0xf56e1b60, 0=
xf56e1b60, 0x9a27c771, 0x9a27c771, 0x9a27c771, 0xd6d05397, 0xd6d05397, 0xd6=
d05397, 0xcc5a7bed, 0xe328b7a7, 0xe328b7a7, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, 0, =
8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xef4a3312, 0x1db987=
7c, 0x7e1afeae, 0x1db9877c, 0x8fc0c430, 0x5d55a141, 0x96f335c6, 0x96f335c6,=
 0x96f335c6, 0x504171d8, 0x504171d8, 0x504171d8, 0x69f71c0, 0x69f71c0, 0x69=
f71c0, 0xef4a3312, 0x8fc0c430, 0x8fc0c430, }, 18 },<br>
-=C2=A0 { &quot;gfxmenu&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8, 0,=
 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x54e48d80, 0x1518=
19bd, 0xea8d4865, 0x151819bd, 0x11d75fd2, 0x6d6bb4bc, 0x650ccd09, 0x650ccd0=
9, 0x650ccd09, 0xe4ff3bd8, 0xe4ff3bd8, 0xe4ff3bd8, 0xc5308b73, 0xc5308b73, =
0xc5308b73, 0x54e48d80, 0x11d75fd2, 0x11d75fd2, }, 18 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd0b06c3d, 0xde=
50d1a5, 0xd0b06c3d, 0x9346a17a, 0x59c36f00, 0x59c36f00, 0xacff5d47, 0xacff5=
d47, 0xacff5d47, 0xd27f3021, 0xd27f3021, 0xd27f3021, 0xdd5cd33, 0xdd5cd33, =
0xdd5cd33, 0x59c36f00, 0x9346a17a, 0x9346a17a, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xf32d50c1, 0x73=
0a7ed, 0xf32d50c1, 0xdd28d5be, 0xaa4593fe, 0xaa4593fe, 0xba8a2d4c, 0xba8a2d=
4c, 0xba8a2d4c, 0x1c7f202b, 0x1c7f202b, 0x1c7f202b, 0x4df6782, 0x4df6782, 0=
x4df6782, 0xaa4593fe, 0xdd28d5be, 0xdd28d5be, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x711a4ac1, 0x=
6396f14c, 0x711a4ac1, 0x2c0d2745, 0xc9cbf769, 0xc9cbf769, 0x6b6ccbb0, 0x6b6=
ccbb0, 0x6b6ccbb0, 0x95b40a7c, 0x95b40a7c, 0x95b40a7c, 0xc97c723, 0xc97c723=
, 0xc97c723, 0xc9cbf769, 0x2c0d2745, 0x2c0d2745, 0xc9cbf769, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x29baa=
d6a, 0x348b1f2b, 0x29baad6a, 0x311b3fe8, 0x9813a416, 0x9813a416, 0xe8e982cc=
, 0xe8e982cc, 0xe8e982cc, 0x793204ff, 0x793204ff, 0x793204ff, 0xddb20d3c, 0=
xddb20d3c, 0xddb20d3c, 0x9813a416, 0x311b3fe8, 0x311b3fe8, 0x9813a416, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xf834b=
3bb, 0x3951bd1a, 0xf834b3bb, 0xed49fb08, 0x5fcf013d, 0x5fcf013d, 0x5aefa2a7=
, 0x5aefa2a7, 0x5aefa2a7, 0x88ffbad1, 0x88ffbad1, 0x88ffbad1, 0x35c61ecb, 0=
x35c61ecb, 0x35c61ecb, 0x5fcf013d, 0xed49fb08, 0xed49fb08, 0x5fcf013d, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x7e9=
a7a47, 0xb1651b5a, 0x7e9a7a47, 0x418ed00f, 0xdd28f52b, 0xdd28f52b, 0x83f9db=
69, 0x83f9db69, 0x83f9db69, 0xa2c5228d, 0xa2c5228d, 0xa2c5228d, 0xe1656ac7,=
 0xe1656ac7, 0xe1656ac7, 0xdd28f52b, 0x418ed00f, 0x418ed00f, 0xdd28f52b, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_ar&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xc6=
a0340, 0x7dd5855c, 0xc6a0340, 0x95716931, 0x43d1f34, 0x43d1f34, 0x5f1c24c0,=
 0x5f1c24c0, 0x5f1c24c0, 0x20168d68, 0x20168d68, 0x20168d68, 0x7137c7da, 0x=
7137c7da, 0x7137c7da, 0x43d1f34, 0x95716931, 0x95716931, 0x43d1f34, }, 20 }=
,<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xd3798aaa, 0xa=
b48784c, 0xd3798aaa, 0x908f47ed, 0x59c36f00, 0x59c36f00, 0x1688ec7c, 0x1688=
ec7c, 0x1688ec7c, 0x6808811a, 0x6808811a, 0x6808811a, 0xb7a27c08, 0xb7a27c0=
8, 0xb7a27c08, 0x59c36f00, 0x908f47ed, 0x908f47ed, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xc30d9d2a, 0x6=
0b9ed26, 0xc30d9d2a, 0xed081855, 0xaa4593fe, 0xaa4593fe, 0x3eba2192, 0x3eba=
2192, 0x3eba2192, 0x984f2cf5, 0x984f2cf5, 0x984f2cf5, 0x80ef6b5c, 0x80ef6b5=
c, 0x80ef6b5c, 0xaa4593fe, 0xed081855, 0xed081855, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe469e6af, 0=
x46ac2012, 0xe469e6af, 0xb97e8b2b, 0xc9cbf769, 0xc9cbf769, 0x60f0d993, 0x60=
f0d993, 0x60f0d993, 0x9e28185f, 0x9e28185f, 0x9e28185f, 0x70bd500, 0x70bd50=
0, 0x70bd500, 0xc9cbf769, 0xb97e8b2b, 0xb97e8b2b, 0xc9cbf769, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x8538=
d2ef, 0xab143284, 0x8538d2ef, 0x9d99406d, 0x9813a416, 0x9813a416, 0x7e8326e=
c, 0x7e8326ec, 0x7e8326ec, 0xef58a0df, 0xef58a0df, 0xef58a0df, 0x4bd8a91c, =
0x4bd8a91c, 0x4bd8a91c, 0x9813a416, 0x9d99406d, 0x9d99406d, 0x9813a416, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x8115=
198c, 0x1abdaee1, 0x8115198c, 0x9468513f, 0x5fcf013d, 0x5fcf013d, 0xa5e8648=
4, 0xa5e86484, 0xa5e86484, 0x77f87cf2, 0x77f87cf2, 0x77f87cf2, 0xcac1d8e8, =
0xcac1d8e8, 0xcac1d8e8, 0x5fcf013d, 0x9468513f, 0x9468513f, 0x5fcf013d, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xea=
03b805, 0x74148290, 0xea03b805, 0xd517124d, 0xdd28f52b, 0xdd28f52b, 0x8f6ee=
e40, 0x8f6eee40, 0x8f6eee40, 0xae5217a4, 0xae5217a4, 0xae5217a4, 0xedf25fee=
, 0xedf25fee, 0xedf25fee, 0xdd28f52b, 0xd517124d, 0xd517124d, 0xdd28f52b, }=
, 20 },<br>
-=C2=A0 { &quot;gfxterm_cyr&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xa=
044490f, 0xe23458db, 0xa044490f, 0x395f237e, 0x43d1f34, 0x43d1f34, 0xe1ca82=
c2, 0xe1ca82c2, 0xe1ca82c2, 0x9ec02b6a, 0x9ec02b6a, 0x9ec02b6a, 0xcfe161d8,=
 0xcfe161d8, 0xcfe161d8, 0x43d1f34, 0x395f237e, 0x395f237e, 0x43d1f34, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xf3259b30, 0xf=
1f01411, 0xf3259b30, 0xb0d35677, 0x59c36f00, 0x59c36f00, 0x97895f8e, 0x9789=
5f8e, 0x97895f8e, 0xe90932e8, 0xe90932e8, 0xe90932e8, 0x36a3cffa, 0x36a3cff=
a, 0x36a3cffa, 0x59c36f00, 0xb0d35677, 0xb0d35677, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x53a43759, 0xe=
0f26bfa, 0x53a43759, 0x7da1b226, 0xaa4593fe, 0xaa4593fe, 0xbf482a4e, 0xbf48=
2a4e, 0xbf482a4e, 0x19bd2729, 0x19bd2729, 0x19bd2729, 0x11d6080, 0x11d6080,=
 0x11d6080, 0xaa4593fe, 0x7da1b226, 0x7da1b226, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xd7ff8d53, 0=
x665b2728, 0xd7ff8d53, 0x8ae8e0d7, 0xc9cbf769, 0xc9cbf769, 0x5a693e73, 0x5a=
693e73, 0x5a693e73, 0xa4b1ffbf, 0xa4b1ffbf, 0xa4b1ffbf, 0x3d9232e0, 0x3d923=
2e0, 0x3d9232e0, 0xc9cbf769, 0x8ae8e0d7, 0x8ae8e0d7, 0xc9cbf769, }, 20 },<b=
r>
-=C2=A0 { &quot;gfxterm_heb&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x99fd=
dcbe, 0x6d5c8895, 0x99fddcbe, 0x815c4e3c, 0x9813a416, 0x9813a416, 0x9bcf982=
1, 0x9bcf9821, 0x9bcf9821, 0xa141e12, 0xa141e12, 0xa141e12, 0xae9417d1, 0xa=
e9417d1, 0xae9417d1, 0x9813a416, 0x815c4e3c, 0x815c4e3c, 0x9813a416, }, 20 =
},<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x5797=
846, 0x25a6ad40, 0x5797846, 0x100430f5, 0x5fcf013d, 0x5fcf013d, 0xddc86daf,=
 0xddc86daf, 0xddc86daf, 0xfd875d9, 0xfd875d9, 0xfd875d9, 0xb2e1d1c3, 0xb2e=
1d1c3, 0xb2e1d1c3, 0x5fcf013d, 0x100430f5, 0x100430f5, 0x5fcf013d, }, 20 },=
<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x30=
653ae8, 0x7fcd187, 0x30653ae8, 0xf7190a0, 0xdd28f52b, 0xdd28f52b, 0x24c3d32=
5, 0x24c3d325, 0x24c3d325, 0x5ff2ac1, 0x5ff2ac1, 0x5ff2ac1, 0x465f628b, 0x4=
65f628b, 0x465f628b, 0xdd28f52b, 0xf7190a0, 0xf7190a0, 0xdd28f52b, }, 20 },=
<br>
-=C2=A0 { &quot;gfxterm_heb&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x3=
bd91638, 0x1d74dd4a, 0x3bd91638, 0xa2c27c49, 0x43d1f34, 0x43d1f34, 0x53d1ad=
3d, 0x53d1ad3d, 0x53d1ad3d, 0x2cdb0495, 0x2cdb0495, 0x2cdb0495, 0x7dfa4e27,=
 0x7dfa4e27, 0x7dfa4e27, 0x43d1f34, 0xa2c27c49, 0xa2c27c49, 0x43d1f34, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xbe2c351a, 0x2=
692720, 0xbe2c351a, 0xfddaf85d, 0x59c36f00, 0x59c36f00, 0x1b2e2301, 0x1b2e2=
301, 0x1b2e2301, 0x65ae4e67, 0x65ae4e67, 0x65ae4e67, 0xba04b375, 0xba04b375=
, 0xba04b375, 0x59c36f00, 0xfddaf85d, 0xfddaf85d, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x1eca82e1, 0xe=
8fa59cc, 0x1eca82e1, 0x30cf079e, 0xaa4593fe, 0xaa4593fe, 0xaf27ddc5, 0xaf27=
ddc5, 0xaf27ddc5, 0x9d2d0a2, 0x9d2d0a2, 0x9d2d0a2, 0x1172970b, 0x1172970b, =
0x1172970b, 0xaa4593fe, 0x30cf079e, 0x30cf079e, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xa9ccd435, 0=
x1ac646eb, 0xa9ccd435, 0xf4dbb9b1, 0xc9cbf769, 0xc9cbf769, 0x86d69aa0, 0x86=
d69aa0, 0x86d69aa0, 0x780e5b6c, 0x780e5b6c, 0x780e5b6c, 0xe12d9633, 0xe12d9=
633, 0xe12d9633, 0xc9cbf769, 0xf4dbb9b1, 0xf4dbb9b1, 0xc9cbf769, }, 20 },<b=
r>
-=C2=A0 { &quot;gfxterm_gre&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xf96d=
568, 0x7ad05c1b, 0xf96d568, 0x173747ea, 0x9813a416, 0x9813a416, 0xacf9792a,=
 0xacf9792a, 0xacf9792a, 0x3d22ff19, 0x3d22ff19, 0x3d22ff19, 0x99a2f6da, 0x=
99a2f6da, 0x99a2f6da, 0x9813a416, 0x173747ea, 0x173747ea, 0x9813a416, }, 20=
 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xa0dc=
6b9c, 0xc2761148, 0xa0dc6b9c, 0xb5a1232f, 0x5fcf013d, 0x5fcf013d, 0x4e05748=
b, 0x4e05748b, 0x4e05748b, 0x9c156cfd, 0x9c156cfd, 0x9c156cfd, 0x212cc8e7, =
0x212cc8e7, 0x212cc8e7, 0x5fcf013d, 0xb5a1232f, 0xb5a1232f, 0x5fcf013d, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xcd=
722f7d, 0xe4df8d6b, 0xcd722f7d, 0xf2668535, 0xdd28f52b, 0xdd28f52b, 0xbdbb8=
019, 0xbdbb8019, 0xbdbb8019, 0x9c8779fd, 0x9c8779fd, 0x9c8779fd, 0xdf2731b7=
, 0xdf2731b7, 0xdf2731b7, 0xdd28f52b, 0xf2668535, 0xf2668535, 0xdd28f52b, }=
, 20 },<br>
-=C2=A0 { &quot;gfxterm_gre&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xa=
6c99d2f, 0x1de04317, 0xa6c99d2f, 0x3fd2f75e, 0x43d1f34, 0x43d1f34, 0x3f85b7=
d3, 0x3f85b7d3, 0x3f85b7d3, 0x408f1e7b, 0x408f1e7b, 0x408f1e7b, 0x11ae54c9,=
 0x11ae54c9, 0x11ae54c9, 0x43d1f34, 0x3fd2f75e, 0x3fd2f75e, 0x43d1f34, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x1e35b709, 0x26=
83bf92, 0x1e35b709, 0x5dc37a4e, 0x59c36f00, 0x59c36f00, 0xd697967f, 0xd6979=
67f, 0xd697967f, 0xa817fb19, 0xa817fb19, 0xa817fb19, 0x77bd060b, 0x77bd060b=
, 0x77bd060b, 0x59c36f00, 0x5dc37a4e, 0x5dc37a4e, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x53ff7735, 0x8c=
bf197c, 0x53ff7735, 0x7dfaf24a, 0xaa4593fe, 0xaa4593fe, 0x389a922, 0x389a92=
2, 0x389a922, 0xa57ca445, 0xa57ca445, 0xa57ca445, 0xbddce3ec, 0xbddce3ec, 0=
xbddce3ec, 0xaa4593fe, 0x7dfaf24a, 0x7dfaf24a, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x5217c47d, 0x=
7c8ae63e, 0x5217c47d, 0xf00a9f9, 0xc9cbf769, 0xc9cbf769, 0x3995409, 0x39954=
09, 0x3995409, 0xfd4195c5, 0xfd4195c5, 0xfd4195c5, 0x6462589a, 0x6462589a, =
0x6462589a, 0xc9cbf769, 0xf00a9f9, 0xf00a9f9, 0xc9cbf769, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x45b67=
706, 0x375fb5db, 0x45b67706, 0x5d17e584, 0x9813a416, 0x9813a416, 0x8195719b=
, 0x8195719b, 0x8195719b, 0x104ef7a8, 0x104ef7a8, 0x104ef7a8, 0xb4cefe6b, 0=
xb4cefe6b, 0xb4cefe6b, 0x9813a416, 0x5d17e584, 0x5d17e584, 0x9813a416, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xfc209=
a25, 0xd5c20779, 0xfc209a25, 0xe95dd296, 0x5fcf013d, 0x5fcf013d, 0xe5699efe=
, 0xe5699efe, 0xe5699efe, 0x37798688, 0x37798688, 0x37798688, 0x8a402292, 0=
x8a402292, 0x8a402292, 0x5fcf013d, 0xe95dd296, 0xe95dd296, 0x5fcf013d, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x77f=
956f0, 0xfb0cc079, 0x77f956f0, 0x48edfcb8, 0xdd28f52b, 0xdd28f52b, 0xd51b1d=
c9, 0xd51b1dc9, 0xd51b1dc9, 0xf427e42d, 0xf427e42d, 0xf427e42d, 0xb787ac67,=
 0xb787ac67, 0xb787ac67, 0xdd28f52b, 0x48edfcb8, 0x48edfcb8, 0xdd28f52b, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_ru&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x1d=
9ac82a, 0xa254aa53, 0x1d9ac82a, 0x8481a25b, 0x43d1f34, 0x43d1f34, 0xc304df6=
8, 0xc304df68, 0xc304df68, 0xbc0e76c0, 0xbc0e76c0, 0xbc0e76c0, 0xed2f3c72, =
0xed2f3c72, 0xed2f3c72, 0x43d1f34, 0x8481a25b, 0x8481a25b, 0x43d1f34, }, 20=
 },<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xa6239a89, 0x8d=
c4bfbb, 0xa6239a89, 0xe5d557ce, 0x59c36f00, 0x59c36f00, 0x244cf807, 0x244cf=
807, 0x244cf807, 0x5acc9561, 0x5acc9561, 0x5acc9561, 0x85666873, 0x85666873=
, 0x85666873, 0x59c36f00, 0xe5d557ce, 0xe5d557ce, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x742cede9, 0x83=
bb7a50, 0x742cede9, 0x5a296896, 0xaa4593fe, 0xaa4593fe, 0xd83f8aeb, 0xd83f8=
aeb, 0xd83f8aeb, 0x7eca878c, 0x7eca878c, 0x7eca878c, 0x666ac025, 0x666ac025=
, 0x666ac025, 0xaa4593fe, 0x5a296896, 0x5a296896, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xe20a98b0, 0x=
7e8cedef, 0xe20a98b0, 0xbf1df534, 0xc9cbf769, 0xc9cbf769, 0x2748b88c, 0x274=
8b88c, 0x2748b88c, 0xd9907940, 0xd9907940, 0xd9907940, 0x40b3b41f, 0x40b3b4=
1f, 0x40b3b41f, 0xc9cbf769, 0xbf1df534, 0xbf1df534, 0xc9cbf769, }, 20 },<br=
>
-=C2=A0 { &quot;gfxterm_fr&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0x8f911=
ca4, 0xcbf1d895, 0x8f911ca4, 0x97308e26, 0x9813a416, 0x9813a416, 0x5b359bf4=
, 0x5b359bf4, 0x5b359bf4, 0xcaee1dc7, 0xcaee1dc7, 0xcaee1dc7, 0x6e6e1404, 0=
x6e6e1404, 0x6e6e1404, 0x9813a416, 0x97308e26, 0x97308e26, 0x9813a416, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x1bf82=
c82, 0xc7b39627, 0x1bf82c82, 0xe856431, 0x5fcf013d, 0x5fcf013d, 0xa9dbae99,=
 0xa9dbae99, 0xa9dbae99, 0x7bcbb6ef, 0x7bcbb6ef, 0x7bcbb6ef, 0xc6f212f5, 0x=
c6f212f5, 0xc6f212f5, 0x5fcf013d, 0xe856431, 0xe856431, 0x5fcf013d, }, 20 }=
,<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0xfae=
19a5c, 0xd1e8fabb, 0xfae19a5c, 0xc5f53014, 0xdd28f52b, 0xdd28f52b, 0xfa2c55=
65, 0xfa2c5565, 0xfa2c5565, 0xdb10ac81, 0xdb10ac81, 0xdb10ac81, 0x98b0e4cb,=
 0x98b0e4cb, 0x98b0e4cb, 0xdd28f52b, 0xc5f53014, 0xc5f53014, 0xdd28f52b, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_fr&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x9a=
18f7bc, 0x5fcecc43, 0x9a18f7bc, 0x3039dcd, 0x43d1f34, 0x43d1f34, 0x287a2b96=
, 0x287a2b96, 0x287a2b96, 0x5770823e, 0x5770823e, 0x5770823e, 0x651c88c, 0x=
651c88c, 0x651c88c, 0x43d1f34, 0x3039dcd, 0x3039dcd, 0x43d1f34, }, 20 },<br=
>
-=C2=A0 { &quot;gfxterm_quot&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x65112dfc, 0x=
3dec17f, 0x65112dfc, 0x26e7e0bb, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620c=
0067, 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc326901=
3, 0xc3269013, 0x59c36f00, 0x26e7e0bb, 0x26e7e0bb, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_quot&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x2b3430fb, 0x=
8f1eb743, 0x2b3430fb, 0x531b584, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a5=
96c8, 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06, =
0x16f0dc06, 0xaa4593fe, 0x531b584, 0x531b584, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_quot&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0=
, 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xb523e920, =
0xfafb6f8, 0xb523e920, 0xe83484a4, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3c=
e35e1d, 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b185=
28e, 0x5b18528e, 0xc9cbf769, 0xe83484a4, 0xe83484a4, 0xc9cbf769, }, 20 },<b=
r>
-=C2=A0 { &quot;gfxterm_quot&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xa9b=
f7336, 0x1a1f7a01, 0xa9bf7336, 0xb11ee1b4, 0x9813a416, 0x9813a416, 0x43fda3=
fa, 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a,=
 0x76a62c0a, 0x76a62c0a, 0x9813a416, 0xb11ee1b4, 0xb11ee1b4, 0x9813a416, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_quot&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xe52=
71912, 0xf5d10273, 0xe5271912, 0xf05a51a1, 0x5fcf013d, 0x5fcf013d, 0xf3582c=
48, 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,=
 0x9c719024, 0x9c719024, 0x5fcf013d, 0xf05a51a1, 0xf05a51a1, 0x5fcf013d, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_quot&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x6=
6a34f49, 0x32dbeb97, 0x66a34f49, 0x59b7e501, 0xdd28f52b, 0xdd28f52b, 0xb3c7=
ef80, 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2=
e, 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0x59b7e501, 0x59b7e501, 0xdd28f52b, =
}, 20 },<br>
-=C2=A0 { &quot;gfxterm_quot&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, =
8, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x=
7c2f19da, 0xd7bece67, 0x7c2f19da, 0xe53473ab, 0x43d1f34, 0x43d1f34, 0xa0717=
008, 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312=
, 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xe53473ab, 0xe53473ab, 0x43d1f34, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0=
, 0, 0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x37943894=
, 0x78248c70, 0x37943894, 0x7462f5d3, 0x59c36f00, 0x59c36f00, 0xf4be229a, 0=
xf4be229a, 0xf4be229a, 0x8a3e4ffc, 0x8a3e4ffc, 0x8a3e4ffc, 0x5594b2ee, 0x55=
94b2ee, 0x5594b2ee, 0x59c36f00, 0x7462f5d3, 0x7462f5d3, 0x59c36f00, }, 20 }=
,<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0=
, 0, 0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xd5158e6c=
, 0xdc71ba0f, 0xd5158e6c, 0xfb100b13, 0xaa4593fe, 0xaa4593fe, 0xd3ed72a3, 0=
xd3ed72a3, 0xd3ed72a3, 0x75187fc4, 0x75187fc4, 0x75187fc4, 0x6db8386d, 0x6d=
b8386d, 0x6db8386d, 0xaa4593fe, 0xfb100b13, 0xfb100b13, 0xaa4593fe, }, 20 }=
,<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, =
0, 0, 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0x6277a9=
e6, 0xa3265ffb, 0x6277a9e6, 0x3f60c462, 0xc9cbf769, 0xc9cbf769, 0x2dcf8a8d,=
 0x2dcf8a8d, 0x2dcf8a8d, 0xd3174b41, 0xd3174b41, 0xd3174b41, 0x4a34861e, 0x=
4a34861e, 0x4a34861e, 0xc9cbf769, 0x3f60c462, 0x3f60c462, 0xc9cbf769, }, 20=
 },<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8=
, 8, 0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0=
x81115dc4, 0xddf3f768, 0x81115dc4, 0x99b0cf46, 0x9813a416, 0x9813a416, 0x9b=
9d96df, 0x9b9d96df, 0x9b9d96df, 0xa4610ec, 0xa4610ec, 0xa4610ec, 0xaec6192f=
, 0xaec6192f, 0xaec6192f, 0x9813a416, 0x99b0cf46, 0x99b0cf46, 0x9813a416, }=
, 20 },<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8=
, 8, 0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0=
x5e96a904, 0x27864d3d, 0x5e96a904, 0x4bebe1b7, 0x5fcf013d, 0x5fcf013d, 0x18=
cae7f4, 0x18cae7f4, 0x18cae7f4, 0xcadaff82, 0xcadaff82, 0xcadaff82, 0x77e35=
b98, 0x77e35b98, 0x77e35b98, 0x5fcf013d, 0x4bebe1b7, 0x4bebe1b7, 0x5fcf013d=
, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, =
8, 8, 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b,=
 0xd00b19f8, 0xba73a9c6, 0xd00b19f8, 0xef1fb3b0, 0xdd28f52b, 0xdd28f52b, 0x=
b660046d, 0xb660046d, 0xb660046d, 0x975cfd89, 0x975cfd89, 0x975cfd89, 0xd4f=
cb5c3, 0xd4fcb5c3, 0xd4fcb5c3, 0xdd28f52b, 0xef1fb3b0, 0xef1fb3b0, 0xdd28f5=
2b, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_piglatin&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8,=
 8, 8, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34=
, 0x8b4b98cd, 0x78ddc6e4, 0x8b4b98cd, 0x1250f2bc, 0x43d1f34, 0x43d1f34, 0x4=
889d3fd, 0x4889d3fd, 0x4889d3fd, 0x37837a55, 0x37837a55, 0x37837a55, 0x66a2=
30e7, 0x66a230e7, 0x66a230e7, 0x43d1f34, 0x1250f2bc, 0x1250f2bc, 0x43d1f34,=
 }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0xfecb570e, 0xcc=
b97a7a, 0xfecb570e, 0xbd3d9a49, 0x59c36f00, 0x59c36f00, 0x40281258, 0x40281=
258, 0x40281258, 0x3ea87f3e, 0x3ea87f3e, 0x3ea87f3e, 0xe102822c, 0xe102822c=
, 0xe102822c, 0x59c36f00, 0xbd3d9a49, 0xbd3d9a49, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, 0=
, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0x897d1fac, 0xaa=
982529, 0x897d1fac, 0xa7789ad3, 0xaa4593fe, 0xaa4593fe, 0xa482510, 0xa48251=
0, 0xa482510, 0xacbd2877, 0xacbd2877, 0xacbd2877, 0xb41d6fde, 0xb41d6fde, 0=
xb41d6fde, 0xaa4593fe, 0xa7789ad3, 0xa7789ad3, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xd02a5297, 0x=
e627ab58, 0xd02a5297, 0x8d3d3f13, 0xc9cbf769, 0xc9cbf769, 0xbf0a8b7f, 0xbf0=
a8b7f, 0xbf0a8b7f, 0x41d24ab3, 0x41d24ab3, 0x41d24ab3, 0xd8f187ec, 0xd8f187=
ec, 0xd8f187ec, 0xc9cbf769, 0x8d3d3f13, 0x8d3d3f13, 0xc9cbf769, }, 20 },<br=
>
-=C2=A0 { &quot;gfxterm_ch&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xa653d=
cda, 0x3392e976, 0xa653dcda, 0xbef24e58, 0x9813a416, 0x9813a416, 0x4f2bc106=
, 0x4f2bc106, 0x4f2bc106, 0xdef04735, 0xdef04735, 0xdef04735, 0x7a704ef6, 0=
x7a704ef6, 0x7a704ef6, 0x9813a416, 0xbef24e58, 0xbef24e58, 0x9813a416, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, 0=
, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xe2d7b=
585, 0x35241f36, 0xe2d7b585, 0xf7aafd36, 0x5fcf013d, 0x5fcf013d, 0xf2bd04db=
, 0xf2bd04db, 0xf2bd04db, 0x20ad1cad, 0x20ad1cad, 0x20ad1cad, 0x9d94b8b7, 0=
x9d94b8b7, 0x9d94b8b7, 0x5fcf013d, 0xf7aafd36, 0xf7aafd36, 0x5fcf013d, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x72f=
f749c, 0xeda8c283, 0x72ff749c, 0x4debded4, 0xdd28f52b, 0xdd28f52b, 0xb8c9cc=
22, 0xb8c9cc22, 0xb8c9cc22, 0x99f535c6, 0x99f535c6, 0x99f535c6, 0xda557d8c,=
 0xda557d8c, 0xda557d8c, 0xdd28f52b, 0x4debded4, 0x4debded4, 0xdd28f52b, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_ch&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0xb7=
cac764, 0xeb4bf417, 0xb7cac764, 0x2ed1ad15, 0x43d1f34, 0x43d1f34, 0xce71880=
1, 0xce718801, 0xce718801, 0xb17b21a9, 0xb17b21a9, 0xb17b21a9, 0xe05a6b1b, =
0xe05a6b1b, 0xe05a6b1b, 0x43d1f34, 0x2ed1ad15, 0x2ed1ad15, 0x43d1f34, }, 20=
 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x930e8e13, 0xf=
5c16290, 0x930e8e13, 0x27f5f1c0, 0x59c36f00, 0x59c36f00, 0xbad4e11, 0xbad4e=
11, 0xbad4e11, 0x752d2377, 0x752d2377, 0x752d2377, 0xaa87de65, 0xaa87de65, =
0xaa87de65, 0x59c36f00, 0x27f5f1c0, 0x27f5f1c0, 0x59c36f00, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0, =
0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xff9301f2, 0x5=
bb9864a, 0xff9301f2, 0x31c145de, 0xaa4593fe, 0xaa4593fe, 0x23bf2c32, 0x23bf=
2c32, 0x23bf2c32, 0x854a2155, 0x854a2155, 0x854a2155, 0x9dea66fc, 0x9dea66f=
c, 0x9dea66fc, 0xaa4593fe, 0x31c145de, 0x31c145de, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xfc5938ef, 0=
x46d56737, 0xfc5938ef, 0x23cf2668, 0xc9cbf769, 0xc9cbf769, 0xa8c549aa, 0xa8=
c549aa, 0xa8c549aa, 0x561d8866, 0x561d8866, 0x561d8866, 0xcf3e4539, 0xcf3e4=
539, 0xcf3e4539, 0xc9cbf769, 0x23cf2668, 0x23cf2668, 0xc9cbf769, }, 20 },<b=
r>
-=C2=A0 { &quot;gfxterm_red&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xe716=
0822, 0x54b60115, 0xe7160822, 0x168efa6f, 0x9813a416, 0x9813a416, 0xb774a5a=
a, 0xb774a5aa, 0xb774a5aa, 0x26af2399, 0x26af2399, 0x26af2399, 0x822f2a5a, =
0x822f2a5a, 0x822f2a5a, 0x9813a416, 0x168efa6f, 0x168efa6f, 0x9813a416, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8, =
0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0xf655=
f9b2, 0xe6a3e2d3, 0xf655f9b2, 0xd1d7405f, 0x5fcf013d, 0x5fcf013d, 0x2accaa0=
8, 0x2accaa08, 0x2accaa08, 0xf8dcb27e, 0xf8dcb27e, 0xf8dcb27e, 0x45e51664, =
0x45e51664, 0x45e51664, 0x5fcf013d, 0xd1d7405f, 0xd1d7405f, 0x5fcf013d, }, =
20 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x2d=
85ebdc, 0x79fd4f02, 0x2d85ebdc, 0xc48ae2b6, 0xdd28f52b, 0xdd28f52b, 0x76b28=
a95, 0x76b28a95, 0x76b28a95, 0x578e7371, 0x578e7371, 0x578e7371, 0x142e3b3b=
, 0x142e3b3b, 0x142e3b3b, 0xdd28f52b, 0xc48ae2b6, 0xc48ae2b6, 0xdd28f52b, }=
, 20 },<br>
-=C2=A0 { &quot;gfxterm_red&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x2=
9c00f98, 0x8251d825, 0x29c00f98, 0x35a750d1, 0x43d1f34, 0x43d1f34, 0x48b70b=
c8, 0x48b70bc8, 0x48b70bc8, 0x37bda260, 0x37bda260, 0x37bda260, 0x669ce8d2,=
 0x669ce8d2, 0x669ce8d2, 0x43d1f34, 0x35a750d1, 0x35a750d1, 0x43d1f34, }, 2=
0 },<br>
-=C2=A0 { &quot;gfxterm_high&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0x59c36f00, 0x4afab717, 0x=
2c355b94, 0x4afab717, 0x1166d9d0, 0x59c36f00, 0x59c36f00, 0x620c0067, 0x620=
c0067, 0x620c0067, 0x1c8c6d01, 0x1c8c6d01, 0x1c8c6d01, 0xc3269013, 0xc32690=
13, 0xc3269013, 0x59c36f00, 0x1166d9d0, 0x1166d9d0, 0x59c36f00, }, 20 },<br=
>
-=C2=A0 { &quot;gfxterm_high&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, 0,=
 0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xaa4593fe, 0xe3daadd4, 0x=
47f02a6c, 0xe3daadd4, 0x5ea9fb21, 0xaa4593fe, 0xaa4593fe, 0xa8a596c8, 0xa8a=
596c8, 0xa8a596c8, 0xe509baf, 0xe509baf, 0xe509baf, 0x16f0dc06, 0x16f0dc06,=
 0x16f0dc06, 0xaa4593fe, 0x5ea9fb21, 0x5ea9fb21, 0xaa4593fe, }, 20 },<br>
-=C2=A0 { &quot;gfxterm_high&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0, 0=
, 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0xc9cbf769, 0xf140d1df, =
0x4bcc8e07, 0xf140d1df, 0x7c962dcb, 0xc9cbf769, 0xc9cbf769, 0x3ce35e1d, 0x3=
ce35e1d, 0x3ce35e1d, 0xc23b9fd1, 0xc23b9fd1, 0xc23b9fd1, 0x5b18528e, 0x5b18=
528e, 0x5b18528e, 0xc9cbf769, 0x7c962dcb, 0x7c962dcb, 0xc9cbf769, }, 20 },<=
br>
-=C2=A0 { &quot;gfxterm_high&quot;, 640, 480, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 640x480xrgba8888 */, (grub_uint32_t []) { 0x9813a416, 0xe70=
9a12d, 0x54a9a81a, 0xe709a12d, 0xde04d65c, 0x9813a416, 0x9813a416, 0x43fda3=
fa, 0x43fda3fa, 0x43fda3fa, 0xd22625c9, 0xd22625c9, 0xd22625c9, 0x76a62c0a,=
 0x76a62c0a, 0x76a62c0a, 0x9813a416, 0xde04d65c, 0xde04d65c, 0x9813a416, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_high&quot;, 800, 600, 0x1, 256, 32, 4, 16, 8, 8, 8,=
 0, 8, 24, 8 /* 800x600xrgba8888 */, (grub_uint32_t []) { 0x5fcf013d, 0x65e=
ff77c, 0x7519ec1d, 0x65eff77c, 0x1cd7d353, 0x5fcf013d, 0x5fcf013d, 0xf3582c=
48, 0xf3582c48, 0xf3582c48, 0x2148343e, 0x2148343e, 0x2148343e, 0x9c719024,=
 0x9c719024, 0x9c719024, 0x5fcf013d, 0x1cd7d353, 0x1cd7d353, 0x5fcf013d, },=
 20 },<br>
-=C2=A0 { &quot;gfxterm_high&quot;, 1024, 768, 0x1, 256, 32, 4, 16, 8, 8, 8=
, 0, 8, 24, 8 /* 1024x768xrgba8888 */, (grub_uint32_t []) { 0xdd28f52b, 0x7=
318831a, 0x276027c4, 0x7318831a, 0xd7e4f5bb, 0xdd28f52b, 0xdd28f52b, 0xb3c7=
ef80, 0xb3c7ef80, 0xb3c7ef80, 0x92fb1664, 0x92fb1664, 0x92fb1664, 0xd15b5e2=
e, 0xd15b5e2e, 0xd15b5e2e, 0xdd28f52b, 0xd7e4f5bb, 0xd7e4f5bb, 0xdd28f52b, =
}, 20 },<br>
-=C2=A0 { &quot;gfxterm_high&quot;, 2560, 1440, 0x1, 256, 32, 4, 16, 8, 8, =
8, 0, 8, 24, 8 /* 2560x1440xrgba8888 */, (grub_uint32_t []) { 0x43d1f34, 0x=
6927a7d4, 0xc2b67069, 0x6927a7d4, 0xfc345163, 0x43d1f34, 0x43d1f34, 0xa0717=
008, 0xa0717008, 0xa0717008, 0xdf7bd9a0, 0xdf7bd9a0, 0xdf7bd9a0, 0x8e5a9312=
, 0x8e5a9312, 0x8e5a9312, 0x43d1f34, 0xfc345163, 0xfc345163, 0x43d1f34, }, =
20 },<br>
=C2=A0 =C2=A0{ &quot;videotest&quot;, 640, 480, 0x2, 16, 8, 1, 0, 0, 0, 0, =
0, 0, 0, 0 /* 640x480xi16 */, (grub_uint32_t []) { 0xe6012f70, 0xe6012f70, =
0xe6012f70, 0xe6012f70, 0xe6012f70, }, 5 },<br>
=C2=A0 =C2=A0{ &quot;videotest&quot;, 800, 600, 0x2, 16, 8, 1, 0, 0, 0, 0, =
0, 0, 0, 0 /* 800x600xi16 */, (grub_uint32_t []) { 0xfb6be77b, 0xfb6be77b, =
0xfb6be77b, 0xfb6be77b, 0xfb6be77b, }, 5 },<br>
=C2=A0 =C2=A0{ &quot;videotest&quot;, 1024, 768, 0x2, 16, 8, 1, 0, 0, 0, 0,=
 0, 0, 0, 0 /* 1024x768xi16 */, (grub_uint32_t []) { 0x67c0629f, 0x67c0629f=
, 0x67c0629f, 0x67c0629f, 0x67c0629f, }, 5 },<br>
diff --git a/grub-core/tests/cmdline_cat_test.c b/grub-core/tests/cmdline_c=
at_test.c<br>
deleted file mode 100644<br>
index baea7688a1d3..000000000000<br>
--- a/grub-core/tests/cmdline_cat_test.c<br>
+++ /dev/null<br>
@@ -1,125 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2013 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-/* All tests need to include test.h for GRUB testing framework.=C2=A0 */<b=
r>
-#include &lt;grub/test.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/video.h&gt;<br>
-#include &lt;grub/video_fb.h&gt;<br>
-#include &lt;grub/command.h&gt;<br>
-#include &lt;grub/font.h&gt;<br>
-#include &lt;grub/procfs.h&gt;<br>
-#include &lt;grub/env.h&gt;<br>
-#include &lt;grub/normal.h&gt;<br>
-#include &lt;grub/time.h&gt;<br>
-<br>
-GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
-<br>
-<br>
-static const char testfile[] =3D<br>
-=C2=A0 /* Chinese &amp; UTF-8 test from Carbon Jiao. */<br>
-=C2=A0 &quot;=E4=BB=8E=E7=A1=AC=E7=9B=98=E7=9A=84=E7=AC=AC=E4=B8=80=E4=B8=
=BB=E5=88=86=E5=8C=BA=E5=90=AF=E5=8A=A8\n&quot;<br>
-=C2=A0 &quot;The quick brown fox jumped over the lazy dog.\n&quot;<br>
-=C2=A0 /* Characters used:<br>
-=C2=A0 =C2=A0 =C2=A0Code point=C2=A0 Description=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 UTF-8 encoding<br>
-=C2=A0 =C2=A0 =C2=A0----------- ------------------------------ -----------=
---<br>
-=C2=A0 =C2=A0 =C2=A0U+263A=C2=A0 =C2=A0 =C2=A0 unfilled smiley face=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0E2 98 BA<br>
-=C2=A0 =C2=A0 =C2=A0U+00A1=C2=A0 =C2=A0 =C2=A0 inverted exclamation point=
=C2=A0 =C2=A0 =C2=A0C2 A1<br>
-=C2=A0 =C2=A0 =C2=A0U+00A3=C2=A0 =C2=A0 =C2=A0 British pound currency symb=
ol=C2=A0 C2 A3<br>
-=C2=A0 =C2=A0 =C2=A0U+03C4=C2=A0 =C2=A0 =C2=A0 Greek tau=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CF 84<br>
-=C2=A0 =C2=A0 =C2=A0U+00E4=C2=A0 =C2=A0 =C2=A0 lowercase letter a with uml=
aut C3 A4<br>
-=C2=A0 =C2=A0 =C2=A0U+2124=C2=A0 =C2=A0 =C2=A0 set &#39;Z&#39; symbol (int=
egers)=C2=A0 =C2=A0 =C2=A0 E2 84 A4<br>
-=C2=A0 =C2=A0 =C2=A0U+2286=C2=A0 =C2=A0 =C2=A0 subset symbol=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 E2 8A 86<br>
-=C2=A0 =C2=A0 =C2=A0U+211D=C2=A0 =C2=A0 =C2=A0 set &#39;R&#39; symbol (rea=
l numbers)=C2=A0 E2 84 9D=C2=A0 */<br>
-=C2=A0 &quot;Unicode test: happy\xE2\x98\xBA \xC2\xA3 5.00&quot;<br>
-=C2=A0 &quot; \xC2\xA1\xCF\x84\xC3\xA4u! &quot;<br>
-=C2=A0 &quot; \xE2\x84\xA4\xE2\x8A\x86\xE2\x84\x9D\n&quot;<br>
-=C2=A0 /* Test handling of bad (non-UTF8) sequences*/<br>
-=C2=A0 &quot;\x99Hello\xc2Hello\xc1\x81Hello\n&quot;;<br>
-;<br>
-<br>
-static char *<br>
-get_test_txt (grub_size_t *sz)<br>
-{<br>
-=C2=A0 *sz =3D grub_strlen (testfile);<br>
-=C2=A0 return grub_strdup (testfile);<br>
-}<br>
-<br>
-struct grub_procfs_entry test_txt =3D <br>
-{<br>
-=C2=A0 .name =3D &quot;test.txt&quot;,<br>
-=C2=A0 .get_contents =3D get_test_txt<br>
-};<br>
-<br>
-#define FONT_NAME &quot;Unknown Regular 16&quot;<br>
-<br>
-/* Functional test main method.=C2=A0 */<br>
-static void<br>
-cmdline_cat_test (void)<br>
-{<br>
-=C2=A0 unsigned i;<br>
-=C2=A0 grub_font_t font;<br>
-<br>
-=C2=A0 grub_dl_load (&quot;gfxterm&quot;);<br>
-=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-<br>
-=C2=A0 font =3D grub_font_get (FONT_NAME);<br>
-=C2=A0 if (font &amp;&amp; grub_strcmp (font-&gt;name, FONT_NAME) !=3D 0)<=
br>
-=C2=A0 =C2=A0 font =3D 0;<br>
-=C2=A0 if (!font)<br>
-=C2=A0 =C2=A0 font =3D grub_font_load (&quot;unicode&quot;);<br>
-<br>
-=C2=A0 if (!font)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_test_assert (0, &quot;unicode font not found: %s=
&quot;, grub_errmsg);<br>
-=C2=A0 =C2=A0 =C2=A0 return;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_procfs_register (&quot;test.txt&quot;, &amp;test_txt);<br>
-=C2=A0 <br>
-=C2=A0 for (i =3D 0; i &lt; GRUB_TEST_VIDEO_SMALL_N_MODES; i++)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_video_capture_start (&amp;grub_test_video_modes[=
i],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_fbstd_colors,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_test_video_modes[i].number_of_co=
lors);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_terminal_input_fake_sequence ((int []) <br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {=C2=A0 =
&#39;c&#39;, &#39;a&#39;, &#39;t&#39;, &#39; &#39;, <br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &#39;(&#39;, &#39;p&#39;, &#39;r&#39;, &#39;o&#39;, &#39;c&#39;, &#3=
9;)&#39;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &#39;/&#39;, &#39;t&#39;, &#39;e&#39;, &#39;s&#39;, &#39;t&#39;, &#3=
9;.&#39;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &#39;t&#39;, &#39;x&#39;, &#39;t&#39;, &#39;\n&#39;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 GRUB_TERM_NO_KEY,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 GRUB_TERM_NO_KEY, GRUB_TERM_ESC},<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 23);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 grub_video_checksum (&quot;cmdline_cat&quot;);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (!grub_test_use_gfxterm ())<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cmdline_run (1, 0);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 grub_test_use_gfxterm_end ();<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 grub_terminal_input_fake_sequence_end ();<br>
-=C2=A0 =C2=A0 =C2=A0 grub_video_checksum_end ();<br>
-=C2=A0 =C2=A0 =C2=A0 grub_video_capture_end ();<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_procfs_unregister (&amp;test_txt);<br>
-}<br>
-<br>
-/* Register example_test method as a functional test.=C2=A0 */<br>
-GRUB_FUNCTIONAL_TEST (cmdline_cat_test, cmdline_cat_test);<br>
diff --git a/grub-core/tests/gfxterm_menu.c b/grub-core/tests/gfxterm_menu.=
c<br>
deleted file mode 100644<br>
index 12836fb96598..000000000000<br>
--- a/grub-core/tests/gfxterm_menu.c<br>
+++ /dev/null<br>
@@ -1,180 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2013 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
- */<br>
-<br>
-/* All tests need to include test.h for GRUB testing framework.=C2=A0 */<b=
r>
-#include &lt;grub/test.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-#include &lt;grub/video.h&gt;<br>
-#include &lt;grub/video_fb.h&gt;<br>
-#include &lt;grub/command.h&gt;<br>
-#include &lt;grub/font.h&gt;<br>
-#include &lt;grub/procfs.h&gt;<br>
-#include &lt;grub/env.h&gt;<br>
-#include &lt;grub/normal.h&gt;<br>
-#include &lt;grub/time.h&gt;<br>
-<br>
-GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
-<br>
-<br>
-static const char testfile[] =3D<br>
-=C2=A0 &quot;menuentry \&quot;test\&quot; {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;menuentry \&quot;s=CC=9B o=CC=9B t o=CC=92 s=CC=92 u o=CC=95=
=CC=9A 8.04 m=CC=82n=CC=83a=CC=8Ah=CC=8Az=CC=86x=CC=A3 a=CC=A1 b=CC=A2g=CC=
=A2 u=E1=B7=8Eo=E1=B7=8E=CC=82 o=CC=82=E1=B7=8E O=CC=B7 a=CC=96=CC=A3 a=CC=
=91=CC=90\&quot; --class ubuntu --class linux --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;menuentry \&quot; =D7=94=D6=B7=D7=A8=D7=9E=D7=9C=D7=9C(=D7=98=
=D7=95=D6=B9=D7=91=D6=B8) =D7=9C=D6=B6=D7=9A=D6=B0\&quot; --class opensuse =
--class linux --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;menuentry \&quot;=D8=A7=D9=84=D8=B1=D9=85=D9=84=D9=84 =D8=AC=
=D9=90=D8=AF=D8=A7=D9=8B =D9=84=D9=90=D9=83=D9=8E\&quot; --class gentoo --c=
lass linux --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;menuentry \&quot;=E1=BD=91=CF=80=CF=8C=CE=B3=CF=85=CD=85=CE=
=BF=CE=BD\&quot; --class kubuntu --class linux --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;menuentry \&quot;=D8=B3=D9=91=D9=8E =D9=86=D9=91=D9=90 =D9=86=
=D9=8E=D9=91 =D9=86=D9=91=D9=8C =D9=86=D9=91=D9=92\&quot; --class linuxmint=
 --class linux --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 /* Chinese &amp; UTF-8 test from Carbon Jiao. */<br>
-=C2=A0 &quot;menuentry \&quot;=E4=BB=8E=E7=A1=AC=E7=9B=98=E7=9A=84=E7=AC=
=AC=E4=B8=80=E4=B8=BB=E5=88=86=E5=8C=BA=E5=90=AF=E5=8A=A8\&quot; --class \&=
quot;windows xp\&quot; --class windows --class os {\n&quot;<br>
-=C2=A0 &quot;\ttrue\n&quot;<br>
-=C2=A0 &quot;}\n&quot;<br>
-=C2=A0 &quot;timeout=3D3\n&quot;;<br>
-<br>
-static char *<br>
-get_test_cfg (grub_size_t *sz)<br>
-{<br>
-=C2=A0 *sz =3D grub_strlen (testfile);<br>
-=C2=A0 return grub_strdup (testfile);<br>
-}<br>
-<br>
-struct grub_procfs_entry test_cfg =3D <br>
-{<br>
-=C2=A0 .name =3D &quot;test.cfg&quot;,<br>
-=C2=A0 .get_contents =3D get_test_cfg<br>
-};<br>
-<br>
-struct<br>
-{<br>
-=C2=A0 const char *name;<br>
-=C2=A0 const char *var;<br>
-=C2=A0 const char *val;=C2=A0 <br>
-} tests[] =3D<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_menu&quot;, NULL, NULL },<br>
-=C2=A0 =C2=A0 { &quot;gfxmenu&quot;, &quot;theme&quot;, &quot;starfield/th=
eme.txt&quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_ar&quot;, &quot;lang&quot;, &quot;en@arabic&=
quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_cyr&quot;, &quot;lang&quot;, &quot;en@cyrill=
ic&quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_heb&quot;, &quot;lang&quot;, &quot;en@hebrew=
&quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_gre&quot;, &quot;lang&quot;, &quot;en@greek&=
quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_ru&quot;, &quot;lang&quot;, &quot;ru&quot; }=
,<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_fr&quot;, &quot;lang&quot;, &quot;fr&quot; }=
,<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_quot&quot;, &quot;lang&quot;, &quot;en@quot&=
quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_piglatin&quot;, &quot;lang&quot;, &quot;en@p=
iglatin&quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_ch&quot;, &quot;lang&quot;, &quot;de_CH&quot=
; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_red&quot;, &quot;menu_color_normal&quot;, &q=
uot;red/blue&quot; },<br>
-=C2=A0 =C2=A0 { &quot;gfxterm_high&quot;, &quot;menu_color_highlight&quot;=
, &quot;blue/red&quot; },<br>
-=C2=A0 };<br>
-<br>
-#define FONT_NAME &quot;Unknown Regular 16&quot;<br>
-<br>
-/* Functional test main method.=C2=A0 */<br>
-static void<br>
-gfxterm_menu (void)<br>
-{<br>
-=C2=A0 unsigned i, j;<br>
-=C2=A0 grub_font_t font;<br>
-<br>
-=C2=A0 grub_dl_load (&quot;png&quot;);<br>
-=C2=A0 grub_dl_load (&quot;gettext&quot;);<br>
-=C2=A0 grub_dl_load (&quot;gfxterm&quot;);<br>
-<br>
-=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
-<br>
-=C2=A0 grub_dl_load (&quot;gfxmenu&quot;);<br>
-<br>
-=C2=A0 font =3D grub_font_get (FONT_NAME);<br>
-=C2=A0 if (font &amp;&amp; grub_strcmp (font-&gt;name, FONT_NAME) !=3D 0)<=
br>
-=C2=A0 =C2=A0 font =3D 0;<br>
-=C2=A0 if (!font)<br>
-=C2=A0 =C2=A0 font =3D grub_font_load (&quot;unicode&quot;);<br>
-<br>
-=C2=A0 if (!font)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_test_assert (0, &quot;unicode font not found: %s=
&quot;, grub_errmsg);<br>
-=C2=A0 =C2=A0 =C2=A0 return;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_procfs_register (&quot;test.cfg&quot;, &amp;test_cfg);<br>
-=C2=A0 <br>
-=C2=A0 for (j =3D 0; j &lt; ARRAY_SIZE (tests); j++)<br>
-=C2=A0 =C2=A0 for (i =3D 0; i &lt; GRUB_TEST_VIDEO_SMALL_N_MODES; i++)<br>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t start;<br>
-<br>
-#if defined (GRUB_MACHINE_MIPS_QEMU_MIPS) || defined (GRUB_MACHINE_IEEE127=
5)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_test_video_modes[i].width &gt; 1024)<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp (tests[j].name, &quot;gfxmenu&q=
uot;) =3D=3D 0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; grub_test_video_modes[=
i].width &gt; 800)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-#endif<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0start =3D grub_get_time_ms ();<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_capture_start (&amp;grub_test_video_=
modes[i],<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_fbstd_colors,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_test_video_modes[i].numbe=
r_of_colors);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_errno)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_test_assert (0, &quot;can&#3=
9;t start capture: %d: %s&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno, grub_errmsg);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_terminal_input_fake_sequence ((int []) { -=
1, -1, -1, GRUB_TERM_KEY_DOWN, -1, &#39;e&#39;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-1, GRUB_TERM_KEY_RIGHT, -=
1, &#39;x&#39;, -1,=C2=A0 GRUB_TERM_ESC, -1, GRUB_TERM_ESC }, 14);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_checksum (tests[j].name);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_test_use_gfxterm ())<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_context_open ();<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (tests[j].var)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (tests[j].var, tests[j].val=
);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_normal_execute (&quot;(proc)/test.cfg&quot=
;, 1, 0);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_context_close ();<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_test_use_gfxterm_end ();<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_terminal_input_fake_sequence_end ();<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_checksum_end ();<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_capture_end ();<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (tests[j].var)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_unset (tests[j].var);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%s %dx%dx%s done %lld ms\n&q=
uot;, tests[j].name,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub=
_test_video_modes[i].width,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub=
_test_video_modes[i].height,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub=
_video_checksum_get_modename (), (long long) (grub_get_time_ms () - start))=
;<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_procfs_unregister (&amp;test_cfg);<br>
-}<br>
-<br>
-/* Register example_test method as a functional test.=C2=A0 */<br>
-GRUB_FUNCTIONAL_TEST (gfxterm_menu, gfxterm_menu);<br>
diff --git a/grub-core/tests/lib/functional_test.c b/grub-core/tests/lib/fu=
nctional_test.c<br>
index 96781fb39b5f..587c320f5e69 100644<br>
--- a/grub-core/tests/lib/functional_test.c<br>
+++ b/grub-core/tests/lib/functional_test.c<br>
@@ -66,9 +66,7 @@ grub_functional_all_tests (grub_extcmd_context_t ctxt __a=
ttribute__ ((unused)),<br>
=C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0grub_dl_load (&quot;exfctest&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;videotest_checksum&quot;);<br>
-=C2=A0 grub_dl_load (&quot;gfxterm_menu&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;setjmp_test&quot;);<br>
-=C2=A0 grub_dl_load (&quot;cmdline_cat_test&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;div_test&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;xnu_uuid_test&quot;);<br>
=C2=A0 =C2=A0grub_dl_load (&quot;pbkdf2_test&quot;);<br>
-- <br>
2.20.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000553c405a7195719--

