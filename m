Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjWeG-0008Me-9z
	for mharc-grub-devel@gnu.org; Fri, 05 Jul 2019 18:25:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56876)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <fedora.dm0@gmail.com>) id 1hjWeD-0008FL-CM
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:25:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <fedora.dm0@gmail.com>) id 1hjWeC-0002x3-Aj
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:25:41 -0400
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:34559)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <fedora.dm0@gmail.com>)
 id 1hjWeC-0002va-4F
 for grub-devel@gnu.org; Fri, 05 Jul 2019 18:25:40 -0400
Received: by mail-wm1-x344.google.com with SMTP id w9so8450516wmd.1
 for <grub-devel@gnu.org>; Fri, 05 Jul 2019 15:25:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=wsPPOL2PGt4CcRYERlzY6srYNVfIdOZcyJN2deRXR0Q=;
 b=Uj1U2GQy8/2Wq3BQs9qakqP7sT3hXLqfjCUQkFJEvssQKvzHD7vreXoyH4J5Wbp+1+
 Js8y/IunZN+rn4X5SM6Q4rb5aSIOuUgGPFOzqq5dosN5t2/ilXHnAweDX4Gb17MK3diH
 HOcz3U05VZ+csuWiGJF1CsHTZ1UrrVLiAex8Agl5RQqCaEr2YdShoRvbeYCIROXEBNXD
 Lh+JXVWKLvwUfQOcII9HSGKciyTlix+iy96CpU4M0Gnv9A07+muisR+2tP9WS4Pnqnwj
 jzXz/w/Ciz0OwpaXYuXSkh6xBilMAHPMNN4PUGhG8+jbVaOLmA3V5VmtWUFnkBn9vAOr
 YYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=wsPPOL2PGt4CcRYERlzY6srYNVfIdOZcyJN2deRXR0Q=;
 b=i+w2n3L0dtwpRmIGtDvqSHWT3F8h/hSaSCXrnSV573QZ9jglQ1fI9D1o8U9oBboa/h
 +ertMPR2LVH+wKhtj50crBpLufCMwDhv2oXUiZZ/lOkKK5ymGFN62O2s76zODd9pKqYQ
 uz3E4eemMPBq3gxOgFofVx93RWWBaNpBmLtyd2d2zXviV4RSXPRT8OY/rPnm2e4c0Hoh
 q7AXqlSH2Thmka0jVLKidLZMdRPmvCCE5mzXyzNYaZNRCi99ztdO1JqRPnLE+RrebETn
 SgjaGEspzUBRDtXZNO0QQzms+vgYsXV8Xk+9gnH33v9HmaptODNgXTFqRWGxpjk0J6z9
 Bj4Q==
X-Gm-Message-State: APjAAAW1+xt6nmiIEDH1jYS8ko0OsZ2S9lFON72W45/+CKxn9oHcgfnz
 4sv+BDLxyKrqeUcnWfahVg74QBrqpKSjBVSQazwMxp+M
X-Google-Smtp-Source: APXvYqz/GcHG1TGwY7YrtkvMR2uCi+tUSDo2XJZLukTSdpnMyPHZ7j+5vvZZf1TwBuSt4AO2+TbAlBX9RQUObTQYSHE=
X-Received: by 2002:a1c:b457:: with SMTP id d84mr5150378wmf.153.1562365538982; 
 Fri, 05 Jul 2019 15:25:38 -0700 (PDT)
MIME-Version: 1.0
References: <87bly8r9fs.fsf@gmail.com>
 <20190705220333.glk3mm3hr6yzr5xx@tomti.i.net-space.pl>
In-Reply-To: <20190705220333.glk3mm3hr6yzr5xx@tomti.i.net-space.pl>
From: David Michael <fedora.dm0@gmail.com>
Date: Fri, 5 Jul 2019 18:25:27 -0400
Message-ID: <CAEvUa7nR5sL=CHTnBfL70m0AdivSiNa776VbKcASkjc=o-KJHQ@mail.gmail.com>
Subject: Re: [PATCH] generic/blocklist: Fix flag name
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::344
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
X-List-Received-Date: Fri, 05 Jul 2019 22:25:42 -0000

On Fri, Jul 5, 2019 at 6:03 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Jul 05, 2019 at 07:45:59AM -0400, David Michael wrote:
> > Signed-off-by: David Michael <fedora.dm0@gmail.com>
> > ---
> >
> > Hi,
> >
> > I tried to test the new release and hit this build failure:
> >
> > In file included from ../grub-core/osdep/blocklist.c:6:0:
> > ../grub-core/osdep/generic/blocklist.c: In function =E2=80=98grub_insta=
ll_get_blocklist=E2=80=99:
> > ../grub-core/osdep/generic/blocklist.c:62:67: error: =E2=80=98FILE_TYPE=
_NO_DECOMPRESS=E2=80=99 undeclared (first use in this function); did you me=
an =E2=80=98GRUB_FILE_TYPE_NO_DECOMPRESS=E2=80=99?
> >        file =3D grub_file_open (core_path_dev, GRUB_FILE_TYPE_NONE | FI=
LE_TYPE_NO_DECOMPRESS);
> >                                                                    ^~~~=
~~~~~~~~~~~~~~~~~~~
> >                                                                    GRUB=
_FILE_TYPE_NO_DECOMPRESS
> > ../grub-core/osdep/generic/blocklist.c:62:67: note: each undeclared ide=
ntifier is reported only once for each function it appears in
> >
> > It seems to be fixed by this change.  Can it be applied for the next re=
lease?
>
> Hmmm... How come? Several people at least build tested GRUB before
> release and this did not surface. Could you tell us which options you
> use with configure script? Anyway, patch LGTM but I want to know why the
> breakage did not appeared earlier.

It looks like it's because I built it for Hurd, and the error is only
present in the non-Linux/Windows version of that file.  The top-level
osdep/blocklist.c file is just the following:

#ifdef __linux__
#include "linux/blocklist.c"
#elif defined (__MINGW32__) || defined (__CYGWIN__)
#include "windows/blocklist.c"
#else
#include "generic/blocklist.c"
#endif

So I think the release is okay for the common platforms.

Thanks.

David

