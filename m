Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c5UJ7-0004v2-D6
	for mharc-grub-devel@gnu.org; Sat, 12 Nov 2016 04:09:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5UJ5-0004uP-8n
	for grub-devel@gnu.org; Sat, 12 Nov 2016 04:09:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c5UJ2-0001OZ-3z
	for grub-devel@gnu.org; Sat, 12 Nov 2016 04:09:03 -0500
Received: from mail-lf0-x242.google.com ([2a00:1450:4010:c07::242]:34660)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c5UJ1-0001N7-S9
	for grub-devel@gnu.org; Sat, 12 Nov 2016 04:09:00 -0500
Received: by mail-lf0-x242.google.com with SMTP id o141so2791647lff.1
	for <grub-devel@gnu.org>; Sat, 12 Nov 2016 01:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=OTmEHqTLekg8zgRG5mgQTSKjYjSowzrlLhTGhvpCvLE=;
	b=smuDX8iUMhzDM6FCM9XjWshFwndO7TZJDFUXhbRW5sOklgBPvqupOocPcrcobxZyGi
	jmn87JSh9ZG6oxf/mKtAtzqurTTW3X5o0tf10ZYzPdjunGqsQzQDjJeUe+xKQ5bFaWQV
	sZt8AWq9YLBa1sh3I/0uB0oAH79APIlqIOsgOio2xnB5e0T4iVrrEaT2ZHfsQDsw0frp
	HIEmhszVlnLGfI28iPFWrs5mVNrQbnUg/kZxZ48v0ebWZgqWn9qqgB6QYToMPBgXphNY
	J4duwKb9/fQYROZVeAkxv6bXN0Vr9qHBei8HJThp1p+wQUMadrdF6N14VWKTa7symVD+
	wufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=OTmEHqTLekg8zgRG5mgQTSKjYjSowzrlLhTGhvpCvLE=;
	b=EpJG7E7BdilArfrhzPsKhvrFcceZoBT8dnR12cPrQxVi5LaApaBUfXbX22tR9+BQVu
	XlKcPuCZxDN76fImBTQ5K9EgjJn0FGxu8rHUWjG4683lMpusBz1f+N7K2xhVrQL+oSwm
	BJagT7Bc6qlZ2lV4b9VVmhSalj+6VSkdYfcz60hp6ex7q1ieqseH+LlY1wfaWX4poDvj
	WGRxtSG3ykH1eTTdVBLnzeMuIjgWDPo1eSZtAbxxsPfPPtdxZTtmTHhI+Pf8RASQK0n7
	VZ7XgbJ7a0CrbeZgdoGXLlCO1GGTy2RrhwI3zNAX8U1waVnMtoBCR8zj+LukeLqBzFtK
	7IWA==
X-Gm-Message-State: ABUngvcysuXoto8skPLDXp8an5WyXPzwhCrfDJBHILlSrR5oMLd4CmOQLN8VyeXuwR4wOQ==
X-Received: by 10.25.99.27 with SMTP id x27mr3413328lfb.128.1478941738440;
	Sat, 12 Nov 2016 01:08:58 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	h139sm3025427lfg.18.2016.11.12.01.08.57
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 12 Nov 2016 01:08:57 -0800 (PST)
Subject: Re: [PATCH 1/2] .gitignore: Add grub-core/build-grub-module-verifier
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1478785539-2919-1-git-send-email-joonas.lahtinen@linux.intel.com>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <84b8b5dc-757a-bd9c-6ede-9cffa17757e6@gmail.com>
Date: Sat, 12 Nov 2016 12:08:57 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <1478785539-2919-1-git-send-email-joonas.lahtinen@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::242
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
X-List-Received-Date: Sat, 12 Nov 2016 09:09:04 -0000

10.11.2016 16:45, Joonas Lahtinen пишет:
> Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> ---
>  .gitignore | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/.gitignore b/.gitignore
> index 18ab8e8..32f634c 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -246,3 +246,5 @@ build-aux/test-driver
>  /garbage-gen
>  /garbage-gen.exe
>  /grub-fs-tester
> +grub-core/build-grub-module-verifier
> +
> 
Applied after removing empty line. Thanks!

