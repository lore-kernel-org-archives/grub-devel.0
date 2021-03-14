Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLIzq-0005We-Lk
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2021 00:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36104)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLIzo-0005WS-4a
 for grub-devel@gnu.org; Sun, 14 Mar 2021 00:08:56 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633]:40425)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLIzk-0002qz-O0
 for grub-devel@gnu.org; Sun, 14 Mar 2021 00:08:55 -0500
Received: by mail-pl1-x633.google.com with SMTP id n17so10191869plc.7
 for <grub-devel@gnu.org>; Sat, 13 Mar 2021 21:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=vherwZYiabhWKqTGuNc+q/O06HzqQEm3LrzMJffudgA=;
 b=rMTCBvPuc/S+ZTolwovNGP1aEe6AcNku/oxcVyvSnjfHnlY6M4Q8NhwG/rBkVUMjqR
 vQHhWQqal2z2xlOU7Fv1I9YfaILHDi7Z6QKRkvSzNmJLXXhLtEkFXrbXt3HHTuhN4xLV
 gBujnmLZsayUUSGDAXFwpHe6k6iVNFpnlYseJS6HCjR6gvJVTbD2VTNT9f/wFB0GVymH
 C84u9uNgpRgbFqALizlTB0ofdUIM+NoJyOGdERMv1FDTi4yRmOEQGXrZLNmmWX4xQVQv
 lr5YCawnXfF/Ai0mpO7XAB+4VN/O1Ked4LAEXwr31WFVTYWPIuSLtQzFFqvzw/JAHwwa
 hd8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=vherwZYiabhWKqTGuNc+q/O06HzqQEm3LrzMJffudgA=;
 b=HI6PQWlp/UBrn9Qj5hEEGpkTore7MupHwZMpBcYT8XS5XZBX50z5or327/UIJGhS4O
 CK75mocmX5304jDR76acwnfaoQbbM3y+hkbsT3cxpu/XzqpiSwgcIx3lprszbbJy0Ak9
 nhNj4lFWgIYDAlTJGrGG/MdhcHEDbOojg4ovNfOaRHsVl6YEI8adkJnchApwtjATb4YM
 EXl9RdS3pQzeQIhPlZ1+9nm0ZZBOQ7oVNcnxp/YC0ScAp2utlU9ZpwUkIus5GCQUKtVn
 K8BnmulCtlBbh8M4IiFYjqLBCiX+EVthEODLSGWLxf9woyM0c4/kjUC4QnNRl8uZl7bn
 bDgg==
X-Gm-Message-State: AOAM531mJgJbmDT+kX8pCYB2ivoRCEq7xHJwe8W5dyWjJYFJRDpF1MEz
 fJZO98rWKUyXHCouloSzk4wsaQ==
X-Google-Smtp-Source: ABdhPJyAjifTPB+JxF9r+VtOdc3BQ7uJGLCuAv1N6OMDLCeh6r/ezdfoDP8a5IHJGkexjJ+GxKsKjQ==
X-Received: by 2002:a17:90b:4a4c:: with SMTP id
 lb12mr6432387pjb.133.1615698530838; 
 Sat, 13 Mar 2021 21:08:50 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:50f4:438b:7680:95a3])
 by smtp.gmail.com with ESMTPSA id i10sm18508248pjm.1.2021.03.13.21.08.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 Mar 2021 21:08:50 -0800 (PST)
Date: Sat, 13 Mar 2021 23:08:44 -0600
From: Glenn Washburn <development@efficientek.com>
To: Bruce Dubbs <bruce.dubbs@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06~rc1 released
Message-ID: <20210313230844.7d4eadc5@crass-HP-ZBook-15-G2>
In-Reply-To: <caf05cb1-8232-d004-e712-96a0c5797af4@gmail.com>
References: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
 <7784ab76-673e-23b4-80d7-6a8a9456bf8d@gmail.com>
 <20210312171530.405df327@crass-HP-ZBook-15-G2>
 <95f2e6a5-1715-389b-73fe-6d3dea97369a@gmail.com>
 <caf05cb1-8232-d004-e712-96a0c5797af4@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=development@efficientek.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 14 Mar 2021 05:08:56 -0000

On Sat, 13 Mar 2021 16:13:54 -0600
Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> On 3/12/21 5:48 PM, Bruce Dubbs wrote:
> > On 3/12/21 5:25 PM, Glenn Washburn wrote:
> >> Hi Bruce,
> >>
> >> On Fri, 12 Mar 2021 15:30:01 -0600
> >> Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> >>
> >>> On 3/12/21 1:57 PM, Daniel Kiper wrote:
>=20
> [snip]
>=20
> >>> For LFS, we do a very simple build in a sparse environment.=C2=A0 Here
> >>> are a few observations.
> >>>
> >>> We use:
> >>>
> >>> ./configure --prefix=3D/usr=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 \
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 --sbindir=3D/sbin=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 --sysconfdir=3D/etc=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 --disable-efiemu=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 --disable-werror
>=20
> [snip]
>=20
> >> I'm curious, what compiler and version are you using?
> >=20
> > $ gcc --version
> > gcc (GCC) 10.2.0

That might be why I haven't caught it then. The GitLab CI is using at
most 10.1.0, until the kernel.org prebuilt binaries get added for more
recent versions.

> > $ bison --version
> > bison (GNU Bison) 3.7.5
> >=20
> >>> For make check, I get 43 failures.=C2=A0 Many appear to be due to our
> >>> sparse environment.=C2=A0 In most cases I think these tests should be
> >>> SKIP instead of FAIL, but I'll follow up with a more detailed
> >>> report later.
> >>
> >> I'm looking forward to the report. I think ideally the tests
> >> should use a very minimal common set of utilities (with some
> >> obvious exceptions like qemu and mkfs.*). The tests should only
> >> SKIP if its not an appropriate test for the configured target.
> >> More likely, they should ERROR to indicated that there was a
> >> failure to run the test, not a failure of what the test was
> >> testing. This lets the tester know that there's likely an
> >> environmental issue that needs to be fixed to get tests working as
> >> they should.
>=20
> I'll note that several tests require being run as the root user.  I=20
> cannot find where that is specified.  I only figured that out by=20
> directly looking at the test scripts.

I don't think running the test suite is documented anywhere, and it
should be (likely in the developer manual). Is there some documentation
that I'm not aware of?

> When I build in a full LFS/BLFS system I get:
>=20
> # TOTAL: 82
> # PASS:  67
> # SKIP:  11
> # XFAIL: 0
> # FAIL:  4
> # XPASS: 0
> # ERROR: 0
>=20
> The SKIPs are due to not having the expected executables.
> squashfs_test
> hfsplus_test
> minixfs_test
> f2fs_test
> nilfs2_test
> romfs_test
> exfat_test
> udf_test
> hfs_test
> zfs_test

Yes, and they should be ERRORs so that folks testing understand that
there's an unexpected issue.

> lzocompress_test
>    This test depends on an lzop executable which in not a part of the
>    xz-5.2.5 distribution.  I found it is from a lzop source package
> which is new to us at LFS.
>=20
> I doubt many systems will have most of the the software needed for
> these tests, but perhaps a listing of what GRUB expects would be
> useful.

The GitLab integration config that I created has a list of
ubuntu/debian packages that I needed to get these tests running. And
due to some limitations of GitLab shared runners there are a few tests
that don't run (like zfs).

The list of packages start at this line in the config:
https://gitlab.com/gnu-grub/grub/-/blob/a971d40f5d31b8f9ddec3eabfac1c232ca1=
cf240/.gitlab-ci.yml#L457

> The FAILing tests are a bit more troubling:
> reiserfs_test
>    mount: /tmp/tmp.t6gBOmoH4g/reiserfs_old_rw: can't read superblock
> on /dev/loop0.
>    MOUNT FAILED.
>=20
>    I have reiserfsprogs-3.6.27 installed.

Its not easy to instrument the tests currently to provide shell tracing,
which would help here. Though I have some patches in the pipeline that
will help in this regard. Do you have loopback devices working
correctly and available?

>    ----
> fat_test
>    mkfs.vfat: Labels with characters *?.,;:/\|+=3D<>[]" are not allowed
>    mkfs.fat 4.2 (2021-01-31)
>    FAIL fat_test (exit status: 1)
>=20
>    I have dosfstools-4.2 installed.

I wonder if this is due to a newer version dosfstools? The GitLab CI
was setup to test on Ubuntu xenial which is using dosfstools version
3.0.28 and is not hitting this issue. I did this to help make sure
we're maintaining backward compatibility with older systems.=20

>    ----
> btrfs_test
>    ERROR: invalid sectorsize 256, expected range is [4K, 64K]
>    btrfs-progs v5.10.1
>    See http://btrfs.wiki.kernel.org for more information.
>    FAIL btrfs_test (exit status: 1)
>=20
>    I have btrfs-progs-v5.10.1 installed.

Again, haven't seen this either and perhaps due to a newer version.
GitLab CI is using version 4.4.

>    ----
> grub_func_test
>    FAIL grub_func_test (exit status: 1)
>=20
>    I cannot determine from the test what is expected.
>    ----

grub_func_test is a suite of functional tests. All tests should pass.
Currently several do not, and it is known that the tests need to be
updated. So some of these tests are not valid. The GitLab CI
currently ignores the result of videotest_checksum, gfxterm_menu, and
cmdline_cat_test [1].

>=20
> It would appear that many of the GRUB regression test results are
> distro specific and not really GRUB tests.

At a minimum, I don't think any of these indicate issues in the GRUB
code. But I think they indicate that some tests will need to be
upgraded in the future to account for changes in test dependencies.

Glenn

[1]
https://gitlab.com/gnu-grub/grub/-/blob/a971d40f5d31b8f9ddec3eabfac1c232ca1=
cf240/.gitlab-ci.yml#L160

