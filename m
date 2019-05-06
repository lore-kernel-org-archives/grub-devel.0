Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hNhY8-0004Oz-1e
	for mharc-grub-devel@gnu.org; Mon, 06 May 2019 13:37:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNhY5-0004MO-89
	for grub-devel@gnu.org; Mon, 06 May 2019 13:37:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hNhY4-00034t-2f
	for grub-devel@gnu.org; Mon, 06 May 2019 13:37:09 -0400
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:39141)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hNhY3-00034K-By
	for grub-devel@gnu.org; Mon, 06 May 2019 13:37:07 -0400
Received: by mail-it1-x141.google.com with SMTP id t200so21205853itf.4
	for <grub-devel@gnu.org>; Mon, 06 May 2019 10:37:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=NU3FDjw/kN8dX0MjBXmB0KCqPp4v6Frr/GbMDs5HI88=;
	b=MtNMlB8n1Via7CxQBAihd3J02K4pfbA797Kkn0iWU7uN+so4Sz1R3ICznTy5gWNmm+
	0jg61JI21PoPBeRkKjg0FDiiWQrsXYrZsPdXjWD6nsl6vf7mco9GnbB+d64mqVN541Kn
	kw2L9bt0ua5ndlYFTLK6aPc9ZYRMGomojvbiMsa4b2ZJxDJHM15JfUWPOYsvKFE7ugQ8
	WptunjYmm/G3uVWXUSrpGEVZRYRDM9ZKiKE1LC6ZpKGhek+iGvJinHTY6yf1w8VSc0/Z
	/4hGnjIgbQGY/Wl9fBHtLqiDFIhAN9Np5ER8SypfX1TTPrFD5fMk287RFrmcOO2oorsj
	LW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=NU3FDjw/kN8dX0MjBXmB0KCqPp4v6Frr/GbMDs5HI88=;
	b=CjkVSiQ26o0XuvgzwXaWbEN0eofklIjibLoRBAb0NUvNsjvu5J+4J45fCvGMatA1s8
	zjtxyBll0rsScmMhWECRUoH6fhheNjZVQXmzpKz97g+/dzdkAUm7Oai01uhlJIvK84x9
	WuQXSW1/i0kERP9gTqlhRMipD+W73IkdHqVPDYOyksAone+D71h+gtvhrjtuvIUPikQI
	PKfLhFyRrEKvlk/QhDGr8SPv9LWXGLUk9NStRFvMaeolK6ReBYXxhg9F8tMYhYXtUiKi
	/bLUQsO23KVbUmIhb3ZiyYb8iDObB6iq8ukFqwhjZWWZ2TYiQjArcCiEmF/5HA9rRGr7
	/8cw==
X-Gm-Message-State: APjAAAU/WCE6U0BhWW24uzUeEauQDSiTKuLVkGAPwvK/Ncsv5GnxR8yJ
	LZP/ZiGuDDSX1rncdVdNYvLU650C55L9IHiiR/AOL4Mu
X-Google-Smtp-Source: APXvYqwailyfoCT7DKxlu1EwIhjuvoljo40ZT/pBA8ZuIPZCteS1E1ANRgLETN+3quTq7FNwJBjry2FL8Q7b13TZdH8=
X-Received: by 2002:a24:4614:: with SMTP id j20mr17453394itb.72.1557164225972; 
	Mon, 06 May 2019 10:37:05 -0700 (PDT)
MIME-Version: 1.0
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<465e92bc-d6d8-e716-2dc6-9107ac7b5349@gmail.com>
In-Reply-To: <465e92bc-d6d8-e716-2dc6-9107ac7b5349@gmail.com>
From: Neil MacLeod <neil@nmacleod.com>
Date: Mon, 6 May 2019 18:36:51 +0100
Message-ID: <CAFbqK8n_5RtXTXua=Lt03HaPEfHq6PHex4vdWHzOLYg2_nWmCg@mail.gmail.com>
Subject: Re: gcc9.1 and f2fs
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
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
X-List-Received-Date: Mon, 06 May 2019 17:37:10 -0000

Hi Bruce

I'll give that a try in an hour or two once my build machine is not
busy with another job, but presumably this is just for a test as it
doesn't seem like a long term fix? Similar errors have all been fixed
in code but for some reason this f2fs failure remains.

Thanks
Neil

On Mon, 6 May 2019 at 18:32, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
>
> On 5/6/19 12:15 PM, Neil MacLeod wrote:
> > With the latest grub HEAD (620857c4dccb8f0548cdb855f6b2f46ebea3919e)
> > I'm getting the following compilation error with gcc-9.1:
> >
> > /home/ubuntu/projects/LibreELEC.tv/build.LibreELEC-Generic.x86_64-9.1-devel/toolchain/bin/x86_64-libreelec-linux-gnu-gcc
> > -DHAVE_CONFIG_H -I.  -Wall -W -DGRUB_UTIL=1 -D_FILE_OFFSET_BITS=64
> > -I./include -DGRUB_FILE=\"grub-core/fs/xfs.c\" -I. -I. -I. -I.
> > -I./include -I./include -I./grub-core/lib/libgcrypt-grub/src/
> > -I./grub-core/lib/minilzo -I./grub-core/lib/xzembed
> > -I./grub-core/lib/zstd -DMINILZO_HAVE_CONFIG_H -D_FILE_OFFSET_BITS=64
> > -fno-builtin-gettext -Wall -W -Wshadow -Wpointer-arith -Wundef
> > -Wchar-subscripts -Wcomment -Wdeprecated-declarations
> > -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal
> > -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit
> > -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces
> > -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type
> > -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs/error
> > -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
> > -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings
> > -Wnested-externs -Wstrict-prototypes -Wcast-align  -Wextra
> > -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast
> > -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
> > -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
> > -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
> > -Wmissing-prototypes -Wmissing-declarations -Wformat=2 -Werror
> > -fno-builtin -Wno-undef
> > -I/home/ubuntu/projects/LibreELEC.tv/build.LibreELEC-Generic.x86_64-9.1-devel/toolchain/x86_64-libreelec-linux-gnu/sysroot/usr/include
> > -fomit-frame-pointer -D_FILE_OFFSET_BITS=64 -MT
> > grub-core/fs/libgrubmods_a-xfs.o -MD -MP -MF
> > grub-core/fs/.deps-util/libgrubmods_a-xfs.Tpo -c -o
> > grub-core/fs/libgrubmods_a-xfs.o `test -f 'grub-core/fs/xfs.c' || echo
> > './'`grub-core/fs/xfs.c
> > grub-core/fs/f2fs.c: In function 'grub_f2fs_label':
> > grub-core/fs/f2fs.c:1248:60: error: taking address of packed member of
> > 'struct grub_f2fs_superblock' may result in an unaligned pointer value
> > [-Werror=address-of-packed-member]
> >   1248 |     *label = (char *) grub_f2fs_utf16_to_utf8
> > (data->sblock.volume_name);
> >        |                                                ~~~~~~~~~~~~^~~~~~~~~~~~
> > cc1: all warnings being treated as errors
> > make[3]: *** [Makefile:6943: grub-core/fs/libgrubmods_a-f2fs.o] Error 1
> > make[3]: *** Waiting for unfinished jobs....
> >
> > Does anyone have a patch?
> >
> > Full build log: http://ix.io/1Iet
>
> Try building with ./configure ... --disable-werror
>
>    -- Bruce
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

