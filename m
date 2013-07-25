Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V2Mfk-0002DO-Bo
	for mharc-grub-devel@gnu.org; Thu, 25 Jul 2013 10:37:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2Mfg-00028d-Vj
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:37:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2Mff-0004Ru-Rh
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:37:36 -0400
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:41868)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V2Mff-0004Rq-Lj
	for grub-devel@gnu.org; Thu, 25 Jul 2013 10:37:35 -0400
Received: by mail-we0-f175.google.com with SMTP id q58so732781wes.6
	for <grub-devel@gnu.org>; Thu, 25 Jul 2013 07:37:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=jH0dKiJ82I3LtoLIc7wBhyRp2ktyqj+nYsSjHq0zDZg=;
	b=Zlu/EIGBKk0ojkwA/R9OEtezN4Oa9YB6WtiKcTfVsgbuwdJ1Ow0fBFe/HBTqTWZwd9
	tH5c8x3hCXH+xo2HNlJWSdK6UTXJifevrZLixtm99IEt/BxNEQwhLYUfGqGUdvFe5HIi
	k+7stRRC7iH/z80YcAGeCqGc2QgK/mWN6eOWbvLWcZujrG41bNAE8s/hvrORSbVU4TJf
	yNqRdt/snLcbh55cBXbvAPM5nq+/WRv2jUaEbcINm72QvDSIXFKaWfOkkITPR9Ybxy2u
	MCSrUFHZ+4lGnyA+gLIwOKtPMy73c+gZ6IaIiuqrdINElOmliflLIvsoRXcQtYlQmy8o
	qhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=jH0dKiJ82I3LtoLIc7wBhyRp2ktyqj+nYsSjHq0zDZg=;
	b=hi42ozHOGW3vh312SytZtZupRYQCPVENaAJhP8c/KILLEA5ViczTEk/dbm2pa8j4we
	9VnvWA2lb/VXSk8r807Gke01I7tQQMDE/0Q+gDWMhIg/3pWYI8uG2jQ+f5xY4DpvKB0z
	FBOYfjMjsdl2S9EVkx0RzGgvPb1VtpNsdolxxTTZcNjkt7ZdwgCLOl8B6x50hniEgeV0
	XpzPzxCSgWOPxGm93+cb3gbw5zMLmMKa7zQkGEVj+UWhsHzP1lYv5iZzdmQwOikZw1Ei
	uqNiKh70IQzdBBWWz9oVrmz5+S2OBlXdJUY+nJL+pS0Hw/x6VCBZiTP5T51mQK5a5q83
	6sdQ==
X-Received: by 10.180.206.164 with SMTP id lp4mr2421424wic.1.1374763054866;
	Thu, 25 Jul 2013 07:37:34 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id fb2sm4187421wic.4.2013.07.25.07.37.33
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 25 Jul 2013 07:37:34 -0700 (PDT)
Message-ID: <51F1382F.7060007@gmail.com>
Date: Thu, 25 Jul 2013 16:37:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] remove Makefile.libfdt.def from EXTRA_DIST
References: <51EBE459.7070808@gmail.com>
	<1374416106-31741-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1374416106-31741-1-git-send-email-arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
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
X-List-Received-Date: Thu, 25 Jul 2013 14:37:39 -0000

Go ahead.
On 21.07.2013 16:15, Andrey Borzenkov wrote:
> libfdt was removed in phcoder@gmail.com-20130517115847-6gr15337m1ge8zh3
> Makefile.libfdt.def was missed from cleanup.
>
> Also remove libfdt related entries from .bzrignore as suggested by
> Francesco Lavra.
>
> Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
>
> ---
>   .bzrignore               | 2 --
>   conf/Makefile.extra-dist | 1 -
>   2 files changed, 3 deletions(-)
>
> diff --git a/.bzrignore b/.bzrignore
> index d4e3d2d..40c2065 100644
> --- a/.bzrignore
> +++ b/.bzrignore
> @@ -206,8 +206,6 @@ po/*.gmo
>   po/LINGUAS
>   include/grub/gcrypt/gcrypt.h
>   include/grub/gcrypt/g10lib.h
> -grub-core/lib/dtc-grub
> -grub-core/Makefile.libfdt.def
>   po/POTFILES.in
>   po/POTFILES-shell.in
>   grub-glue-efi
> diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> index ac5b90a..a76083b 100644
> --- a/conf/Makefile.extra-dist
> +++ b/conf/Makefile.extra-dist
> @@ -18,7 +18,6 @@ EXTRA_DIST += conf/i386-pc-cygwin-img-ld.sc
>
>   EXTRA_DIST += grub-core/Makefile.core.def
>   EXTRA_DIST += grub-core/Makefile.gcry.def
> -EXTRA_DIST += grub-core/Makefile.libfdt.def
>
>   EXTRA_DIST += grub-core/genmoddep.awk
>   EXTRA_DIST += grub-core/genmod.sh.in
>


