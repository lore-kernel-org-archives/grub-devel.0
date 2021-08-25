Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIzzl-0004Lw-8u
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 16:59:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mIzzj-0004JV-Oa
 for grub-devel@gnu.org; Wed, 25 Aug 2021 16:59:35 -0400
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b]:37665)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mIzzh-0001Yt-Qt
 for grub-devel@gnu.org; Wed, 25 Aug 2021 16:59:35 -0400
Received: by mail-qv1-xf2b.google.com with SMTP id j9so788240qvt.4
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 13:59:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=t39ds4ovkaRIqiswOt6urxMHVoqoBM3CY+g8D0ozaOY=;
 b=gjG53LBQIwdo3fXtFdA3P4v3cgwKDd7W/Y55NMTl9J7qRZbGICX0dmjRxYw72P/YY/
 //jwFoWyxEEnAji9Em2tE55wnu5mFmypHxo1gN74W8emaRa6l94PgcQTbmgmsURmgrbC
 5cVD4PQiPy8jNiPs2lQn8/LiTiKDEB1HyME+XaAt2z9uvLfo+6d5oS/f6sm2K94OLqtO
 T8Y4j64R/yLmBzRMFx3wZ3rlIMsNIKSc8s0PzrOJygfRwP1K3c6BZ653SlAFpZOrz1N6
 +KsTCLbCjoPhZJo52uKxz/d8dKKekT9EtfZE/s4vMNHWQBwRnqWJnAgXzSRpOdcBnAOC
 13Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=t39ds4ovkaRIqiswOt6urxMHVoqoBM3CY+g8D0ozaOY=;
 b=A6QLal1xXj7/anabVPSLJ0L5POgWitz+nHYUFFUe0z+nUi66jjm03jVBlbcRV5ONK9
 L15gRnxfcr0VnIK/Fp9GPBaRZcRnA2V7nryr+b6a9dyLMuk2Rry16bnazPj/EMHmkjRA
 7Qj2Wx7ZIZyfx7fdZ2sTwl12Fy4LinEa43diH8P6SJSS0sgHnBhemX0bisHX3KW0NL7i
 phg1gFE/tc0yiJD0jA4t0yt9ysshWoWAVDyufvCiND32QO1zhLPubd7+LcOo5bMKVQaF
 2Vzivfws3YCDGKRx3SVPqBVKk1AymuG5p3s/bxAbneYm7kWaqMPItzIcBHZrJsoZxHR7
 sAeQ==
X-Gm-Message-State: AOAM532CmPnPU9PEr8A7PZG25UAp8aOZHn0+jcPdD3P/eXAMMNwFM+iR
 8qXgXDWwCWLroUGIpLW1zbb6ug==
X-Google-Smtp-Source: ABdhPJz3aKKXFdjvoo9FxgTsIpa4ibO81BEt4mkzW8Fe65k9OLd3xyteqkE/trTPl3CvEUsO3FBLrA==
X-Received: by 2002:a05:6214:1d25:: with SMTP id
 f5mr293323qvd.26.1629925172212; 
 Wed, 25 Aug 2021 13:59:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id f3sm593198qti.65.2021.08.25.13.59.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 13:59:32 -0700 (PDT)
Date: Wed, 25 Aug 2021 15:59:23 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-fs-tester.in] zisofs test looks unsuitable
Message-ID: <20210825155923.567a411d@crass-HP-ZBook-15-G2>
In-Reply-To: <13604360919200184315@scdbackup.webframe.org>
References: <13604360919200184315@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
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
X-List-Received-Date: Wed, 25 Aug 2021 20:59:36 -0000

On Wed, 25 Aug 2021 12:29:48 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
>=20
> the xorriso run for testing zisofs in
>=20
>   tests/util/grub-fs-tester.in
>=20
> looks not like it would cause any zisofs compression in the ISO.
>=20
> Line 1024:
>=20
>       xorriso -compliance rec_mtime -set_filter_r --zisofs -- -zisofs
> default -as mkisofs ... some options ... --
>               -set_filter_r --zisofs -- -zisofs default -add
> /=3D"$MASTER" ;;
>=20
> should probably become
>=20
>       xorriso -compliance rec_mtime \
>               -as mkisofs ... same options as above ... -- \
>               -add /=3D"$MASTER" -- \
>               -zisofs default \
>               -set_filter_r --zisofs / --
>               ;;
>=20
> In the current run, both times when "-set_filter_r --zisofs" is
> executed in xorriso's native command mode, the emerging root
> directory is still empty. So -set_filter_r cannot yet affect the
> files of "$MASTER" which get added only later.
>=20
> Command -zisofs sets parameters for -set_filter_r. So it must be
> executed before any successful -set_filter_r. Only the lack of any
> installed compression filters keeps the existing run from failing with
>   libisofs: FAILURE : Cannot set global zisofs parameters while
> filters exist
>=20
> Further:
> Command -set_filter_r expects one or more paths in the ISO as
> parameters. The empty path list defaults to "/" indeed, but that's
> not a documented feature.
> Command -add has a variable length parameter list and should thus be
> terminated by '--'. In my proposal it has to be terminated because
> more commands follow.
>=20
>=20
> Experiment:
>=20
> Currently the run is essentially like
>=20
>   xorriso -compliance rec_mtime \
>           -as mkisofs -o test.iso --graft-points -- \
>           -add /=3Dtest -- -set_filter_r --zisofs / --
>=20
> My test directory contains
>=20
>   -rw-r--r-- 1 thomas thomas 51200 Aug 25 11:51 zeros
>   -rw-r--r-- 1 thomas thomas     6 Aug 25 09:37 =C3=84=C3=96=C3=9C=C3=9F
>=20
> No zisofs compression gets applied by above run to the files, as can
> be seen by a subsequent run of
>=20
>   xorriso -indev test.iso -find / -exec show_stream --
>=20
> which reports
>=20
>   '/zeros' < image:'/zeros'
>   '/=C3=84=C3=96=C3=9C=C3=9F' < image:'/=C3=84=C3=96=C3=9C=C3=9F'
>=20
> In contrast, my proposed xorriso run causes compression of file
> "zeros", which then causes the xorriso run with -indev to install a
> decompression filter to that file:
>=20
>   '/zeros' < --zisofs-decode:pz:32k < image:'/zeros'
>   '/=C3=84=C3=96=C3=9C=C3=9F' < image:'/=C3=84=C3=96=C3=9C=C3=9F'
>=20
> The small "=C3=84=C3=96=C3=9C=C3=9F" staid uncompressed, because compress=
ion yielded no
> gain in terms of 2048 byte blocks.

If I'm not mistaken, there is currently no test which actually
exercises that code, ie no test runs "grub-fs-tester ziso9660". I think
it could be a good idea to have one though.

However, when attempting to run the test manually, I'm getting a
failure probably related to what you've found.

$ ./grub-fs-tester ziso9660
xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.

Drive current: -outdev
'stdio:/tmp/tmp.82yFdjU5NO/ziso9660_512_512_1_0.img' Media current:
stdio file, overwriteable Media status : is blank
Media summary: 0 sessions, 0 data blocks, 0 data, 4621m free
xorriso : FAILURE : -volid: Text too long (1650 > 32)
xorriso : aborting : -abort_on 'FAILURE' encountered 'FAILURE'

I haven't dug very far, but I'm unsure if GRUB currently is supposed to
support this.

Glenn

