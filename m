Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d5SB2-0002Kd-9s
	for mharc-grub-devel@gnu.org; Tue, 02 May 2017 03:24:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43322)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d5SAz-0002KQ-UU
	for grub-devel@gnu.org; Tue, 02 May 2017 03:24:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d5SAy-0000xd-QU
	for grub-devel@gnu.org; Tue, 02 May 2017 03:24:49 -0400
Received: from mail-it0-x231.google.com ([2607:f8b0:4001:c0b::231]:38156)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d5SAy-0000xL-LQ
	for grub-devel@gnu.org; Tue, 02 May 2017 03:24:48 -0400
Received: by mail-it0-x231.google.com with SMTP id e65so4352905ita.1
	for <grub-devel@gnu.org>; Tue, 02 May 2017 00:24:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=BQHql1xFGBZ8j2RNWmKwyyBS6f+dCGdt7nR5llV00xI=;
	b=VVGSpZ0ubnlgK9GxP3TPqlCWfiPIRmzpHgt5YagYFqmJSitBRd6w4ACOFEMcWQfvPk
	i4PQ4mzIEwj2wr+BAZb6fh6ABZLDuvvht/nkMomTpxXlfyVoeDDrcDl4QiA73rHoLuVJ
	XvRqGNllA6JbXogplPKLqrFmMt0fRH6W1QmhM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=BQHql1xFGBZ8j2RNWmKwyyBS6f+dCGdt7nR5llV00xI=;
	b=atAy8zgoSOp1+NAaAPRGgIYUvVN8QRqE7E6ffjP0W77NMLdK1nkvnMn0QCfwK9leW6
	FrFzJtYxzaeoLLLlPr/T5cYkomOKuRhh9/y+/jEuwUm/mJF2lG+Cc09Hv6j6PJP2Ucrb
	S7FXXxSJrvn8bEwt8QgqqtPDwEsu7UTyhwVj5EE1jiytZJOJoczB84tms5NO4+SwC2uF
	AHts9fjWeci7KwRQpLUCvgTY4/GIQ1gTofYGlOosSbChffPIg1lV1mAqnBbU1pPrVXbD
	7X5ha2QWVhuQTvfPuKzO13dLdgaQjogXx9Y62XRgc6r2/n5QCkLknIDlTrUIpFjB4D89
	qHkw==
X-Gm-Message-State: AN3rC/4RQD2JS3162znrpGJj6KUcsxyh0/O3nNtvvaEHk8p687kIkDyC
	8hzuNtvl8BMnA4lkal0juqALT4kZmONi
X-Received: by 10.36.87.84 with SMTP id u81mr9384636ita.40.1493709887831; Tue,
	02 May 2017 00:24:47 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.142.137 with HTTP; Tue, 2 May 2017 00:24:47 -0700 (PDT)
In-Reply-To: <20170502070627.11389-1-fu.wei@linaro.org>
References: <20170502070627.11389-1-fu.wei@linaro.org>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 2 May 2017 15:24:47 +0800
Message-ID: <CADyBb7vNAsid2CAirvegshec3O4b2m1ED-k64CaVZe=mbe4WHA@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] arm64, xen: add xen_boot support into grup-mkconfig
To: dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>,
	arvidjaar@gmail.com, Vladimir Serbinenko <phcoder@gmail.com>
Cc: Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Julien Grall <julien.grall@arm.com>, 
	xen-devel@lists.xensource.com, Jon Masters <jcm@redhat.com>, 
	Leif Lindholm <leif.lindholm@linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>, 
	Fu Wei <fu.wei@linaro.org>, ian.campbell@docker.com
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::231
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
X-List-Received-Date: Tue, 02 May 2017 07:24:51 -0000

Sorry for the typo

On 2 May 2017 at 15:06,  <fu.wei@linaro.org> wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patchset add xen_boot support into grup-mkconfig for
                                                                   ^
grub2-mkconfig
Also in the subject.

> generating xen boot entrances automatically
>
> Also update the docs/grub.texi for new xen_boot commands.
>
> ChangeLog:
> v7: http://lists.gnu.org/archive/html/grub-devel/2017-05/
>     Delete patch 0001(v6) which is wrong.
>     Improve the commit message of 0002(v6).
>     Use "machine" variable instead of "feature_xen_boot" mechanism to
>     determine which xen boot commands we should use.
>     Update the introduction of xen_module commands in docs/grub.texi,
>     emphasize xen_hypervisor and xen_module are only for AArch64.
>
> v6: http://lists.gnu.org/archive/html/grub-devel/2016-07/msg00034.html
>     Fix Coding style of util/grub.d/20_linux_xen.in, use soft tab.
>
> v5: http://lists.gnu.org/archive/html/grub-devel/2016-07/msg00008.html
>     Update the introduction of xen_module commands in docs/grub.texi,
>     according to the suggestion from Julien Grall
>
> v4: http://lists.gnu.org/archive/html/grub-devel/2016-05/
>     according to the XSM loading mechanism of Xen(upstreamed),
>     update the introduction of xen_module commands in docs/grub.texi
>
> v3: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00314.html
>     reorder the patches
>     update the introduction of xen_module commands in docs/grub.texi
>
> v2: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00282.html
>     add "--nounzip" option support in xen_module
>     use "feature_xen_boot" instead of "grub_xen_boot"
>     update the introduction of xen boot commands in docs/grub.texi
>
> v1 :first upstream patchset:
>     http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00264.html
> Fu Wei (3):
>   arm64: add "--nounzip" option support in xen_module command
>   * util/grub.d/20_linux_xen.in: Add xen_boot command support for
>     aarch64
>   arm64: update the introduction of xen boot commands in docs/grub.texi
>
>  docs/grub.texi                    | 38 +++++++++++++-------------------------
>  grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
>  util/grub.d/20_linux_xen.in       | 13 ++++++++++---
>  3 files changed, 40 insertions(+), 28 deletions(-)
>
> --
> 2.9.3
>



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

