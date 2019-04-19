Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHO19-0000W5-4N
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 03:33:03 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50091)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hHO16-0008Pn-BM
	for grub-devel@gnu.org; Fri, 19 Apr 2019 03:33:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1hHNoD-0006YE-3z
	for grub-devel@gnu.org; Fri, 19 Apr 2019 03:19:42 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:36671)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
	id 1hHNoC-0006Xb-Rc
	for grub-devel@gnu.org; Fri, 19 Apr 2019 03:19:41 -0400
Received: by mail-wm1-x341.google.com with SMTP id h18so5481742wml.1
	for <grub-devel@gnu.org>; Fri, 19 Apr 2019 00:19:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=oAOUCrusujI8P6K5HLZektZc6FJLIrhwLvLACX9fFxs=;
	b=USYJwFiCOx3vKYRHL62XRlNhZcFUy68PTz+867+Rgx5c4t7ZKLX57G+LlodP0eu+N7
	uyTMLQKKh1jQ3/1kfm+4KQReqjGYtgu6kfzBdkURGfLqjM5EywcuvqP8F70YstuC4q9u
	frheZRP13upC+3lnbRj+GMntZJF4s9AjcM3/1wDlWJcju8yo8rTaxcuD6jfW+AJu7I98
	PyrdpiROL7yFW69YW4NBfFrP3xdO/3hy1Z0H3YqxSwjUAg+5xIbsDB4oH9vlZkShCC8X
	ioMZJpNPKycYQO6zNID6OpOsmjb5tJcJtGocHjrd8vgpKY7AFeec+Jsse42HoFOBvx9e
	YpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=oAOUCrusujI8P6K5HLZektZc6FJLIrhwLvLACX9fFxs=;
	b=eDSfhJk9t3mWG9nu+aH18teLWF5Tt7bRoeKWxlFmXW5urzRAq53XKBTgvo3+1a035d
	y35Mv5RlMvfJPoTo5NIOwONwyAEFk4BN6ogJXu2ayAYyRPVwQP5fVpw32AFkJDuqVjtg
	/gLuvqGLIQZXozvWN9HvA+Rr2UUDREIr2LNH+XzgJwdLJV5nAesMRSdiA9n8A/uPDH/1
	y0vEVVa4U5h6AZ1mkHPOpViDROFMypBEZCPU+qrC8YgavWEqB3wJOh/WebnT/sADFkXj
	X7Wy6MaGm6lV2GMZh3FscdPpkBl4c9NCWBLqTqso6rWXOiLq2STGf9dTxEluJi/eVQwG
	i3oQ==
X-Gm-Message-State: APjAAAXrxiJ3X1mteHWDtg58jKpXuBfzl9c0S0b/uma8heL6+3pCHZ44
	ndn4Jkj3//Cn9Y+L4PIgtTo=
X-Google-Smtp-Source: APXvYqxX+SqhRois+StZKSshDevz0BbyT5hPmNkQmBmyAbRvAxxvhLW06HIZ+oCkSk+A2Fw32rtAqw==
X-Received: by 2002:a05:600c:2309:: with SMTP id
	9mr1673785wmo.52.1555658378872; 
	Fri, 19 Apr 2019 00:19:38 -0700 (PDT)
Received: from [192.168.1.131] (static.105.207.213.82.ibercom.com.
	[82.213.207.105])
	by smtp.gmail.com with ESMTPSA id q8sm3988898wmq.35.2019.04.19.00.19.36
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 19 Apr 2019 00:19:37 -0700 (PDT)
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, eric.snowberg@oracle.com,
	glaubitz@physik.fu-berlin.de, jesusdf@gmail.com, list@eworm.de,
	phcoder@gmail.com
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
	<8e4ccbe7-4316-914f-a619-c1b0fa1e2957@gmail.com>
	<20190418102958.45f2p3iyaqfnwtao@tomti.i.net-space.pl>
From: adrian15 <adrian15sgd@gmail.com>
Message-ID: <5aef1f5c-0e85-adf7-2004-da143693e71b@gmail.com>
Date: Fri, 19 Apr 2019 09:19:35 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20190418102958.45f2p3iyaqfnwtao@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: es
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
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
X-List-Received-Date: Fri, 19 Apr 2019 07:33:01 -0000

El 18/04/19 a las 12:29, Daniel Kiper escribió:
> On Sat, Apr 13, 2019 at 12:54:53PM +0200, adrian15 wrote:
>> I confirm this patch applied over 2.04rc1 tag enables me to build grub
>> on my system.
>> Thank you very much!
> 
> May I add "Tested-by: adrian15 <adrian15sgd@gmail.com>" to this patch?
> 
> Daniel
No problem.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

