Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b6xir-0002w2-6l
	for mharc-grub-devel@gnu.org; Sun, 29 May 2016 06:13:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1b6xio-0002vn-RD
	for grub-devel@gnu.org; Sun, 29 May 2016 06:13:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1b6xim-0005vz-PR
	for grub-devel@gnu.org; Sun, 29 May 2016 06:13:25 -0400
Received: from mail-oi0-x230.google.com ([2607:f8b0:4003:c06::230]:35192)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1b6xim-0005vq-Kq
	for grub-devel@gnu.org; Sun, 29 May 2016 06:13:24 -0400
Received: by mail-oi0-x230.google.com with SMTP id w184so226608543oiw.2
	for <grub-devel@gnu.org>; Sun, 29 May 2016 03:13:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=A+6ozeAP8Bbrwba3xdsVhXjMfOoHqa2AF64sdwV1EBQ=;
	b=b0fGvwVcCY3r51rI+s7zmQNZp/6drn6mIvtE+kb9blVkiWFuL8KZj+VkRZl6ij0GhX
	6+KQm2JMsKjBAZAKaOhRVXetxpGOMOmdGiErGdtwbYV2AnU6dri3wwQ96Gm8w7MlicAv
	lFwh9ozQdPdCnjnrHx8TKKvxC/R+ZBAOKeH/VBF3/eY04HI1UatB21DXW05aLijE7cjE
	FyPnT/mOBRf2qe8kNHPB1rDaSEtP2DkF34QcBwjM/oXkJSnt1Degvsi76Q+9BzbGnJS7
	K/c81h7nrWcZar3V7aS++VlgE9z2HKUanFxZTGFjZszLPyeTLOAKBkKE45mVNfXlj0+F
	OnSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=A+6ozeAP8Bbrwba3xdsVhXjMfOoHqa2AF64sdwV1EBQ=;
	b=EHzRFUVmCNwwXtoPLp5DXIXyn/W+/dlDzZARafC4YzRBeFmYbm0UqdZo1LgEl7lKmy
	bDKZRQYLprZSJJdRCqApkwi75zvT0d8wEdIQqGPqO8Yc77jbUnyKpMvH3z9f7cEb60Ol
	V8eyjZqaw5tR5+Ikjz+5Fya5yx8u1EQ3vvfmf4RUteBFg9rLrEA9+58776T42HWDsZIf
	TyWzN606+WaOCp7JwyWIjhtZx8w0r570rUZdtPaZBHydzj0atLWv38NBRGeH0+1hCoNc
	YVgnNriSokSoWEMe7gL2zixSpwVv8KIBBfU2JktIukinwTI9AY+7uyPew945joCE/P7N
	B9UA==
X-Gm-Message-State: ALyK8tJV7gG0buc90L8oLbw2oDy4K4Q9AELrVTXjOPUxTUdOuQoO5GY3xH1JaAPc9Yo+gjOdk6jRgztO+fUD3g==
MIME-Version: 1.0
X-Received: by 10.157.31.36 with SMTP id x33mr15960743otd.26.1464516804151;
	Sun, 29 May 2016 03:13:24 -0700 (PDT)
Received: by 10.202.190.66 with HTTP; Sun, 29 May 2016 03:13:24 -0700 (PDT)
In-Reply-To: <CAEaD8JN=g8R9FOedrT6U4G3xUomYmVad09RPmX4LAS1Z=GHdVA@mail.gmail.com>
References: <574a17a0.c534620a.9ba76.2890@mx.google.com>
	<CAEaD8JN=g8R9FOedrT6U4G3xUomYmVad09RPmX4LAS1Z=GHdVA@mail.gmail.com>
Date: Sun, 29 May 2016 20:13:24 +1000
Message-ID: <CA+Y=x3no_sGXfoc1qhnb37VvKOcfR0ggxXO13AUF1n97ECSE3w@mail.gmail.com>
Subject: Re: [PATCH 2/2] Add --debug to set -x for a few grub commands
From: Andrew Worsley <amworsley@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::230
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
X-List-Received-Date: Sun, 29 May 2016 10:13:27 -0000

On 29 May 2016 at 16:34, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> What is advantage compared with running scripts with bash -x script name ?
>

For a naive user they may not even realise it is a shell script or
that the running it via bash -x option will give a valuable debug
output. I didn't until I did a bunch of work on it. It is an extremely
simple addition but very helpful to understand is going on and gives
useful debug reports.

I was thinking that we could expand this to have a level with lower
levels printing out settings of key variables and a high level
generating the -x output. But I think at least having this debug
output easily available is an easy but valuable improvement.

Andrew

