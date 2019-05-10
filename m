Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP42V-0004qN-KK
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 07:50:11 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41871)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hP42T-0004pJ-QF
	for grub-devel@gnu.org; Fri, 10 May 2019 07:50:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hP42R-0004Gi-UR
	for grub-devel@gnu.org; Fri, 10 May 2019 07:50:09 -0400
Received: from mail-it1-x143.google.com ([2607:f8b0:4864:20::143]:53738)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jacob.kroon@gmail.com>)
	id 1hP42R-0004GE-Q8
	for grub-devel@gnu.org; Fri, 10 May 2019 07:50:07 -0400
Received: by mail-it1-x143.google.com with SMTP id m141so7499874ita.3
	for <grub-devel@gnu.org>; Fri, 10 May 2019 04:50:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=AzhnjOjlHQM2IdSS9nnu597utcc8noZ2xmin7A8cPb8=;
	b=MOD/bpylv5S7aEkRttGDD3q1zGRb6fgJoVDmVNnIJ7957NeIEP0UJJjtWgPr10NiZA
	/eKjxKliGGgL8R1wOv6KxWyWmrO4fo4IfNPJHwZJQLNe1i3I3/De7mA70r/pVN3HSWql
	VA9LzKNH/cVG7igFU5NzQD546WcoOcrcKX5ixeyUL/7invIVDGdxFA7xRAbshaCZGG/x
	hJ68LUWoVhq/e9BDz4a2h0L8rBFz8rkwkAfW2eQ2jMIW8uNF1PXSFLIBL9z1qxAsT0iw
	lsTe8wmFd7d8la5H1Fa+Ws1IlLT71wxWVieyHkPEm+sS10MTKXRXRkPk0oSGPK2EkYKf
	9IBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=AzhnjOjlHQM2IdSS9nnu597utcc8noZ2xmin7A8cPb8=;
	b=cgfmeETPKM30v4h1z+Qb19IvhhnenGIdvcam2MNC641zlXLWF4laHZflOIwqQMIsA+
	nrOMBqnOgpnVHu6EruOIxt7NZgKp0Q4BR+YawfK3ucbWDZIeWMNzUcydfMraXkfbNpbF
	Mm4L9FhrjYWfjiCdWumYe6/2Uvbz5KFRMob/mOBeGhFHay45QGWEEkHoIFSTgkrqv3an
	7jTf5RLF8vDhtawOw7gCA7b4zKszh4eSAglCDSyk3mM2M1dqWBRjEIpU32zSF+D7wG1s
	+m8YT6f1NfjscWE5/jbg79KF+lzuOqt8Qa9NtEuTzUwk4jDI0Sn0Pphj+cMPexa21bm2
	A7pA==
X-Gm-Message-State: APjAAAVAtNEzNhWRQBFUX2kH5d/EZcD5qHfq7ohSa6otq3bpj/1lZp9E
	hfWt4Q8JxlYSHuaiY0k8ix6CLsHaU6hMEq29ji3izg==
X-Google-Smtp-Source: APXvYqxDp91ZgY8sNBe8WovAZkEshyXNy9qzWLu3MYu37+M/c9FkAZ4bQAQPk4HPpEp3Bbm5rYJfHW5GmFZq2vg5wF0=
X-Received: by 2002:a02:a083:: with SMTP id g3mr7525994jah.44.1557489006429;
	Fri, 10 May 2019 04:50:06 -0700 (PDT)
MIME-Version: 1.0
References: <20190508065140.27635-1-jacob.kroon@gmail.com>
	<20190510103258.4fxls7xn5rvnemxt@tomti.i.net-space.pl>
In-Reply-To: <20190510103258.4fxls7xn5rvnemxt@tomti.i.net-space.pl>
From: Jacob Kroon <jacob.kroon@gmail.com>
Date: Fri, 10 May 2019 13:49:55 +0200
Message-ID: <CAPbeDC=0Lspw08H6YR6qxgLJKe84H73p0krgwfDSakt=GVDNFQ@mail.gmail.com>
Subject: Re: [PATCH v2] probe: Support probing for GPT partition uuid with -q
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::143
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
X-List-Received-Date: Fri, 10 May 2019 11:50:10 -0000

On Fri, May 10, 2019 at 12:33 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Wed, May 08, 2019 at 08:51:40AM +0200, Jacob Kroon wrote:
> > Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> > ---
> >  grub-core/commands/probe.c | 32 ++++++++++++++++++++++++++++++++
> >  1 file changed, 32 insertions(+)
>
> Could you explain in the commit message why this patch is needed?
>

Will do, I think I also need to fix endianess handling, so I'll send a v3.

/Jacob

