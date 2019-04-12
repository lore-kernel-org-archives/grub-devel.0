Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hEpma-0006Bw-RY
	for mharc-grub-devel@gnu.org; Fri, 12 Apr 2019 02:35:28 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hEpmY-00069e-5b
	for grub-devel@gnu.org; Fri, 12 Apr 2019 02:35:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hEpmW-0001YX-T0
	for grub-devel@gnu.org; Fri, 12 Apr 2019 02:35:26 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432]:46310)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1hEpmW-0001XV-Dj
	for grub-devel@gnu.org; Fri, 12 Apr 2019 02:35:24 -0400
Received: by mail-wr1-x432.google.com with SMTP id t17so10348756wrw.13
	for <grub-devel@gnu.org>; Thu, 11 Apr 2019 23:35:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=n7V295KtVWs51TKprfJkfUSBqncg0/rMctbVoOr3oPA=;
	b=P1YL8NOd1pRQQ4oM2ybxtjI3vi9YX1YqEVwlWVEol2TRDmDpnKHhzIs/VRKqUqY19c
	WPNuq8VcVSH97YSgAcNdMcnkPRd4A0pTQNzGs1ydUHId3vYCPBUnZbazLywCfCsjpNe9
	dp1B0X7+3Ge7nFDjxAYudQy5hgiE3Xw39kVTpUP6k03edrbqPuJA5K8ww71cwWfv3KBQ
	Mdmd5A9t9fx8tS2UsEs7rqzkm7MHtQsA9nZvHVFTmyjT2jU6/w0/X7F6DklMSoh35z4U
	Hnea/REywZgWvuxp/FVpskNV5V5sb3cpIrX4LfEBeNCV+m0pN7LUxuyz7v0jIYniopOO
	+zOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=n7V295KtVWs51TKprfJkfUSBqncg0/rMctbVoOr3oPA=;
	b=PyAFkIRssXUZxcDOkkVO8hsKfmB/M1GO/EHlCCctmLgFNUjfW7NNQXK5nF3i1rNKqZ
	NxC5iIHBMtATE2gTweIM3740vAPS4gWKsYk+4tbFuASvxPk7kMOtEvCCXkGRgYKRxhvd
	Zacl41gsYCQd86BxGj6NicUsd0PdVxmcvPXfsZzM0E0zLLWwP4tQNF1qGAttnBPZ2WIl
	UT58mmB7ovPCpz0JnMyOALrCWZTO65XTmsu1m0M1fYVLTz5SxH0AYIJ2c95/O9goX8dS
	tJg4UPZpRwwwe2wCt88dePIIozRrtZbzAeFSfmSqfhkvbxYhB8PRHqml/wnhUSdGC0iN
	r9LA==
X-Gm-Message-State: APjAAAVDoEDvaMIoMeK6FqltNKZ0r+OKihW+kYecU46ApDPUkGfE2Q+b
	mgbXN8q5PMCCLle8PIrkk2s=
X-Google-Smtp-Source: APXvYqz2hNHX5lX/ife9mVqQW3Y2s3Jam5ftbF8ZcKcffHkAfHn5CcbjqSJZtbd4X0oHfmTOlmQ56Q==
X-Received: by 2002:adf:f050:: with SMTP id t16mr29629460wro.198.1555050919383;
	Thu, 11 Apr 2019 23:35:19 -0700 (PDT)
Received: from [192.168.1.131] ([82.213.221.79])
	by smtp.gmail.com with ESMTPSA id
	61sm133435795wre.50.2019.04.11.23.35.17
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 11 Apr 2019 23:35:18 -0700 (PDT)
Subject: Re: GRUB 2.04 RC01 does not build on Debian Jessie
To: Christian Hesse <list@eworm.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	=?UTF-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>
References: <c2d1d15d-8dc4-9e74-bbce-367a95d6f7a8@gmail.com>
	<20190412075216.3ec0577e@leda>
From: adrian15 <adrian15sgd@gmail.com>
Message-ID: <a384459a-eeee-beef-64d7-b8418abd73cc@gmail.com>
Date: Fri, 12 Apr 2019 08:35:16 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20190412075216.3ec0577e@leda>
Content-Type: text/plain; charset=windows-1252
Content-Language: es
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::432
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
X-List-Received-Date: Fri, 12 Apr 2019 06:35:27 -0000

El 12/04/19 a las 07:52, Christian Hesse escribió:
> adrian15 <adrian15sgd@gmail.com> on Fri, 2019/04/12 07:37:
>>  --target="i386-pe" \
> 
> No idea if it make a difference, but I guess this should read "i386-pc"?
I am building like this since 2017 and I had no problem.
Is i386-pe no longer an accepted target when using 2.04rc1 ?

Here you can find the different target and platforms that I try to
build:
https://github.com/supergrub/supergrub/blob/grub2.04/grub-build-003-build-all#L83
.

I only reported here the "i386-pe target + pc platform" combination just
to keep things simple.

Everyone of my other target/platform combinations fail at the 'make'
stage too.


adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

