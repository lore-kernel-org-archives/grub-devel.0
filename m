Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDqBI-0005wN-Ii
	for mharc-grub-devel@gnu.org; Tue, 09 Apr 2019 08:48:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48511)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1hDqBG-0005wE-Dk
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:48:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1hDqBF-00029A-8v
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:48:50 -0400
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d]:46313)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruce.dubbs@gmail.com>)
	id 1hDqBE-00028M-TI
	for grub-devel@gnu.org; Tue, 09 Apr 2019 08:48:49 -0400
Received: by mail-ot1-x32d.google.com with SMTP id s24so10217472otk.13
	for <grub-devel@gnu.org>; Tue, 09 Apr 2019 05:48:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language:content-transfer-encoding;
	bh=GJwuTy0oxoka+0lsP+Gh+p8iN8TBEcteEFs+XWyvBmU=;
	b=Am5/UgaQbpnyp3aqRrhqOot9vaLd3TXPVBQYYQHT+5q4XcH5FfF0obgK3YWAEldGOJ
	PUxp45AuIvmwPKXUHwm0YSaMRg8lwfRlk8cQjkp6czNJZwWyltJ6q0UW7RE7f++i3Sgu
	yVVXrNuhWjVKrTsU8/lfv3/htyVQMbomPi9vrYElZWWgvlyyoT9+2vGQOnJyadox+pYY
	mo/3wDgEg3IlYMjaeRKedu9U5wm54u5ZDecijKyjnnVIiLI9QNIKBemPfpx0mIf58Fil
	0UVpfGz+M5NgE8MKKCZEwZuewXf922+O0QmVG7+w9tozLU+1PGjSxVVkECbLWxRcAfRV
	CsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=GJwuTy0oxoka+0lsP+Gh+p8iN8TBEcteEFs+XWyvBmU=;
	b=FAW6li1aIQFljtZUn+i2x4sgXg6aWTA30uo1q0chtD284Vr9MFYcu1boPdQt/BhgiY
	15/mz3SSiqF2YKrUxSUUHT/Kji+XzrAkEKcX5SXlJ6vFDOVk4ea/pYG9nOo3678Md4tq
	CQ+QlqZazktun7m2XQp07aPWB2d0u0qNIoIFKS3BCcqeZ/UA6U1SNk5ZcrTD2lFO0Bcy
	3PQzIyqbbbqyLQXxypAMsHLiSL+aaSzWIWGRjHiE8j5W/6fQK1VnHtmjNNqImWR95KSF
	6nrBDdB+Y1ZAUhav+i/36BeK4OzqUntGhFRvGp6kq+fdcUfqviPhrZiNCLPi1xNhP3ja
	uUhQ==
X-Gm-Message-State: APjAAAU2BWcQMnmuHeO8acsNUrQIYTPpnQlybvmIJrT+8H3LfdXkW67m
	gdDEh9R+0j0heRgwyL9KZbS+YoUr
X-Google-Smtp-Source: APXvYqyeCBLO6sIjxPq1aMysk5veA9KwqeBchLsI/Qi8sD/tGx3FMIOToLLDFU/XvLLKXzcr6CEDOg==
X-Received: by 2002:a9d:7551:: with SMTP id b17mr22824432otl.172.1554814127361;
	Tue, 09 Apr 2019 05:48:47 -0700 (PDT)
Received: from [192.168.0.84] (cpe-70-123-227-116.satx.res.rr.com.
	[70.123.227.116]) by smtp.gmail.com with ESMTPSA id
	q82sm12956246oif.28.2019.04.09.05.48.46 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 09 Apr 2019 05:48:46 -0700 (PDT)
Subject: Re: GRUB 2.04 RC01 released
To: grub-devel@gnu.org
References: <CAEaD8JOgaGCKDe3aO78G=ENCGMXX6X6q6WMpjzY55CPrX1vqTA@mail.gmail.com>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Message-ID: <919df80a-c49d-b82a-fdfb-6e962462e237@gmail.com>
Date: Tue, 9 Apr 2019 07:48:45 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOgaGCKDe3aO78G=ENCGMXX6X6q6WMpjzY55CPrX1vqTA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::32d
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
X-List-Received-Date: Tue, 09 Apr 2019 12:48:51 -0000

On 4/9/19 5:53 AM, Vladimir 'phcoder' Serbinenko wrote:
> Hello all. GRUB maintainers team is proud to announce 2.04~rc1 that we
> have just released.
> 
> We’re not aware of any of the release-critical bugs but we’re sure
> that there are some so we need your help finding them.

> The tarball is available at
> 
> http://alpha.gnu.org/gnu/grub/grub-2.04~rc1.tar.xz

The -rc1 package builds and works fine in an LFS environment.  Please 
note that our environment is quite limited:

GRUB2 will be compiled with following components:
Platform: i386-pc
With devmapper support: No (need libdevmapper header)
With memory debugging: No
With disk cache statistics: No
With boot time statistics: No
efiemu runtime: No (explicitly disabled)
grub-mkfont: No (need freetype2 library)
grub-mount: No (need FUSE library)
starfield theme: No (No build-time grub-mkfont)
With libzfs support: No (need zfs library)
Build-time grub-mkfont: No (need freetype2 library)
Without unifont (no build-time grub-mkfont)
With liblzma from -llzma (support for XZ-compressed mips images)

I note two warnings using gcc8 if you want to address them:

grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_setkey':
grub-core/lib/libgcrypt-grub/cipher/rijndael.c:229:9: warning: suggest 
braces around empty body in an 'if' statement [-Wempty-body]
          ;
          ^
grub-core/lib/libgcrypt-grub/cipher/rijndael.c:352:21: warning: 
comparison of integer expressions of different signedness: 'int' and 
'unsigned int' [-Wsign-compare]
        for (i = 0; i < keylen; i++)


I have one question.  When do you expect to release the stable grub-2.04 
version of GRUB?

   -- Bruce Dubbs
      linuxfromscratch.org

