Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJIq2-0003p2-NT
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 13:06:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46084)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJIq1-0003kA-Gy
 for grub-devel@gnu.org; Thu, 26 Aug 2021 13:06:49 -0400
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e]:45618)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJIpy-0002Ry-Sf
 for grub-devel@gnu.org; Thu, 26 Aug 2021 13:06:49 -0400
Received: by mail-qk1-x72e.google.com with SMTP id a10so4081037qka.12
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 10:06:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version; bh=XmAIWTifwNJCpHXt2w7ESFKUjRDZTo0Hh0seMfHZBNc=;
 b=vBpCrDwxtQsCYewLMGrMkgX/ynFoD46ZB5faW+qqb4WbWPr1FEEosHf5g5XQv1l9ct
 7oVd8wocejyi/uXSsjo+IWqArGYNl50bHFpuWN+47hgQ1Ms6DvKTrH12cp9c7J1AGtGX
 j6JsiM+i/307cVk6cuhYCQWQii+BiTEb1kMpG9lKxV6qWvwsW9E1pPdkr6NbTvO5U0FJ
 5SJ0eJ4YS6zjCDGeIwDMItgEL4zIg6pLfFLu6bZbSoi2+rSLA0Q3i0W1XcMZ+FGwCbMi
 g7B0q50+kJspRm46m+0mZr2gvz8WUnZuZZoIp0hK9LitsOEJduXuR1eja1dQHExi0nXv
 fodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version;
 bh=XmAIWTifwNJCpHXt2w7ESFKUjRDZTo0Hh0seMfHZBNc=;
 b=lOVPa6ydlVYQPzKa2qYhbf/C0cQ82S2rZ5w68ia1Br3u5pIoK4YaYkvWFVa6MSOZWl
 L3OZu3m2Krn1jRH5uWwKx0/h/ZJE4nnbU1JhhktW8jWOd7TGJbW42xnUlWm/5KBLQV7D
 FVPsnVtjZlEZYBa2HLqdlD2shSDKNAl+srRdn7jTzZkk1WQsRrws/fUuAonfWeY6OmvX
 iZWWeTf8n15nQgMPZQgdhH2lDLyIbB9xPF3ONscVQ50vya1uPFiogiFgOzqWtmeObTc0
 YZW9Pt3QZaGqZVslkEd9bq+VSYoPz4cVhawTTQSRnjz7i+eKarKYCX7ax879F2RMcnCy
 V1RQ==
X-Gm-Message-State: AOAM5320Lm6S58iLEddrBxPa75yS4Ct6P9uZ1LhmvyRO1Xeb267TyJ8f
 SsUm6S4Ez2TgDai/UqUm9XaDeg==
X-Google-Smtp-Source: ABdhPJx6daZTnGw/PHaqxVz9ICDe54q7Wy+6riWqeIKB4g86o2qSSa2HB5a4L+OWPD+ZOblT4hpk5w==
X-Received: by 2002:a37:6d7:: with SMTP id 206mr4681881qkg.251.1629997604001; 
 Thu, 26 Aug 2021 10:06:44 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id s69sm2860671qka.102.2021.08.26.10.06.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Aug 2021 10:06:43 -0700 (PDT)
Date: Thu, 26 Aug 2021 12:06:23 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/8] tests: Make sure LANG is set properly for
 iso9660_test
Message-ID: <20210826120623.50131322@crass-HP-ZBook-15-G2>
In-Reply-To: <25689360845655887275@scdbackup.webframe.org>
References: <20210825144909.25959b8a@crass-HP-ZBook-15-G2>
 <25689360845655887275@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/vfmmtS6BMe5z8oLynVkVwEl"
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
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
X-List-Received-Date: Thu, 26 Aug 2021 17:06:49 -0000

--MP_/vfmmtS6BMe5z8oLynVkVwEl
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thu, 26 Aug 2021 08:53:31 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
>=20
> Glenn Washburn wrote:
> >  Despite having an alternative approach, do you have concerns or
> > objections to my patch?
>=20
> Not specifically. I initially only wanted to mention that there is
> a xorriso alternative to setting LANG. Both ways have different
> implications in detail. (LANG is global to the test code. The
> xorriso charset commands would affect only the xorriso run.)
>=20
> But my attempt to reproduce the problem failed and i do not yet know
> why exactly your xorriso run had conversion problems although no
> explicit character set conversion was demanded. So i hoped for an
> enlightening error message.

Nope, no error message, I believe xorriso is working as intended.

Did you verify that running the test with LANG=3D, as I suggested in my
prior email, did indeed fail? I have attached an output log of the
iso9660_test failure. You can see that the file
"=C3=A9=C3=A0=C3=A8=C3=BC=C3=B6=C3=A4=C3=AB=C3=B1=D0=BA=D0=B8=D1=80=D0=B8=
=D0=BB=D0=B8=D1=86=D0=B0=E4=8F=8C=E4=90=93=E4=8F=95=CE=95=CE=BB=CE=BB=CE=B7=
=CE=BD=CE=B9=CE=BA=CE=AC=E4=8F=8C=E4=90=93=E4=8F=95" was converted to
"__________________________________________________________________".


Here is the argv array according to strace:
["xorriso", "--rockridge", "off", "-compliance", "rec_mtime", "-as",
"mkisofs", "-iso-level", "3", "-graft-points", "-J", "-joliet-long",
"-V",
"g;/_\303\251\344\217\214\344\220\223\344\217\225\344\216\233\344\216\276\3=
44\217\264\320\272\320\270\321\202
u", "--modification-date=3D2021082616575500", "-o",
"/media/tmpfs/bootloader/testtmp/tmp.gZvxe3D0aH/joliet_512_512_1_0.img",
"/=3D/media/tmpfs/bootloader/testtmp/tmp.gZvxe3D0aH/master"]

> > So unless I'm
> > mistaken, you are confirming the issue this patch resolves.
>=20
> It happens only if i tell xorriso explicitely that it shall convert to
> UTF-8. In the next step it vanishes when i also tell xorriso to also
> convert from UTF-8.

I missed that in the previous email. The biggest difference I see with
the grub test is that its getting the non-ASCII filename from the file
system and not being passed in as a commandline arg explicitly.

Glenn

--MP_/vfmmtS6BMe5z8oLynVkVwEl
Content-Type: text/x-log
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=iso9660_test.log

Testing joliet filesystem with ./grub-fs-tester
xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.

Drive current: -outdev 'stdio:/media/tmpfs/bootloader/testtmp/tmp.XrGFpM2Kl=
N/joliet_512_512_1_0.img'
Media current: stdio file, overwriteable
Media status : is blank
Media summary: 0 sessions, 0 data blocks, 0 data, 4009m free
xorriso : WARNING : -volid text problematic as automatic mount point name
xorriso : WARNING : -volid text is too long for Joliet (32 > 16)
xorriso : WARNING : -volid text does not comply to ISO 9660 / ECMA 119 rules
Added to ISO image: directory '/'=3D'/media/tmpfs/bootloader/testtmp/tmp.Xr=
GFpM2KlN/master'
xorriso : UPDATE :     221 files added in 1 seconds
xorriso : UPDATE :     221 files added in 1 seconds
ISO image produced: 21557 sectors
Written to medium : 21557 sectors at LBA 0
Writing to 'stdio:/media/tmpfs/bootloader/testtmp/tmp.XrGFpM2KlN/joliet_512=
_512_1_0.img' completed successfully.

Device proc: Filesystem type procfs - Sector size 512B - Total size 0KiB
Device loop0: Filesystem type iso9660 - Label `g;/_____________' - Last mod=
ification time 2021-08-26 16:39:55 Thursday, UUID 2021-08-26-16-39-55-00 - =
Sector size 512B - Total size 43114KiB
Device host: Filesystem type hostfs - Sector size 512B - Total size 0KiB

ILIST FAIL
DIR          20210826163955 ./
DIR          20210826163955 ../
5242879      20210826163955 .!"#%@$%&'()+,-.<=3D>^{_}[]`|~.
DIR          20210826163955 0/
5242879      20210826163955 1.img
5242879      20210826163955 CaSe
5242879      20210826163955 _______________________________________________=
___________________
972398       20210826163955 american-english
5242879      20210826163955 cAsE
5242879      20210826163955 hard
5242879      20210826163955 qwertzuiopasdfghjklyxcvbnm1234567890qwertzuiopa=
sdfghjklyxcvbnm1234567890oiewqfiewioqoiqoiurqruewqoiuwoi
DIR          20210826163955 sdir/
total 31672
drwxrwxr-x 3 crass crass      60 Aug 26 16:39 0
-rw-rw-r-- 2 crass crass 5242879 Aug 26 16:39 1.img
-rw-rw-r-- 1 crass crass 5242879 Aug 26 16:39 CaSe
-rw-r--r-- 1 crass crass  972398 Aug 26 16:39 american-english
-rw-rw-r-- 1 crass crass 5242879 Aug 26 16:39 cAsE
-rw-rw-r-- 2 crass crass 5242879 Aug 26 16:39 hard
-rw-rw-r-- 1 crass crass 5242879 Aug 26 16:39 qwertzuiopasdfghjklyxcvbnm123=
4567890qwertzuiopasdfghjklyxcvbnm1234567890oiewqfiewioqoiqoiurqruewqoiuwoi
drwxrwxr-x 2 crass crass      60 Aug 26 16:39 sdir
-rw-rw-r-- 1 crass crass 5242879 Aug 26 16:39 =C3=A9=C3=A0=C3=A8=C3=BC=C3=
=B6=C3=A4=C3=AB=C3=B1=D0=BA=D0=B8=D1=80=D0=B8=D0=BB=D0=B8=D1=86=D0=B0=E4=8F=
=8C=E4=90=93=E4=8F=95=CE=95=CE=BB=CE=BB=CE=B7=CE=BD=CE=B9=CE=BA=CE=AC=E4=8F=
=8C=E4=90=93=E4=8F=95
FAIL iso9660_test (exit status: 1)

--MP_/vfmmtS6BMe5z8oLynVkVwEl--

