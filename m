Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mv1gq-0007CG-GD
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 13:29:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mv1go-0007Bz-KK
 for grub-devel@gnu.org; Wed, 08 Dec 2021 13:29:14 -0500
Received: from [2607:f8b0:4864:20::234] (port=41526
 helo=mail-oi1-x234.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mv1gm-0001dr-Pq
 for grub-devel@gnu.org; Wed, 08 Dec 2021 13:29:14 -0500
Received: by mail-oi1-x234.google.com with SMTP id u74so5232534oie.8
 for <grub-devel@gnu.org>; Wed, 08 Dec 2021 10:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FlgNoYKweFeaAdbno6O2XzkknQ5ACRLqlwImRrqlTb8=;
 b=Tfki4AiJLWUwEiucLdnHKpo272bv4tv0Ix0OhcJ7ctaO1O3KYD7UGjNcB4zhDTyFLY
 BTTGhP8J5JugbjMOY6QW+D9JT2DslgPBN421/I0KoFj6IONHf3DjMVdlS9tsDwEtG2Yh
 Pxv5CPgwIS2o9FaIzgnJwRPxxRD8k7Jq75dOCd5wy959rRZxpOMjnWhMI0InLBQVlOUs
 RxKaiDprJPA0F85wBOuF5JEg3J3kqVU6cqXg937JBBSxj+giIolqO6uzdVkaUD+SKNWK
 14jYcLTmHd72vAg2semLTeS7rWIaH68+ZVNIVSQn6RJczSFydmGz3CneepkZrizqAw9n
 nUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FlgNoYKweFeaAdbno6O2XzkknQ5ACRLqlwImRrqlTb8=;
 b=5cvQLEJxiPWBIUlzOzDj22UBpcxOurlVQ8WUQGkY5xY/hZzR9KunHY3Sn1Z9TQMMNp
 mUBZFnH6dxGBBozDAuDeO0i3v2fbZVXHJUfS3I2eJu19RTCEcgNsUZyHQvFn0zEvfNEy
 7f9gLwLkj5XGkKniHRCbZ7tW2ofG9qxaqSS0AW6wr4FI7yBBK7W66WHzsu9WKqYW3xEF
 owhACZeJMD7hA9tHxFOXGddBt0gce1c5VpmvKyesxALv1TaPR41PNtFdcxFut50/D98S
 LLcMjXjZiDxEPP8YWwUfzeSQpDTy1SB3nHEt42uheqAF0TcUkbJkgnt4B0z9+B1NdXX2
 XVbA==
X-Gm-Message-State: AOAM531k1slB8QovDKEJRf367A825UDJ/vRR3xI6ZtSQmB6KfoceoKqZ
 cFysMICpl/oDUrQVwrsoZOiaQA==
X-Google-Smtp-Source: ABdhPJzbojdOBkpdgrgJ3cGI8JTQuzXrfbOuSBzs4OLv+xKiZI/401cghYPZJlRToZUSCGLMsYjsjw==
X-Received: by 2002:aca:30c5:: with SMTP id w188mr1025027oiw.35.1638988144439; 
 Wed, 08 Dec 2021 10:29:04 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id l27sm601929ota.26.2021.12.08.10.29.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 08 Dec 2021 10:29:04 -0800 (PST)
Date: Wed, 8 Dec 2021 12:28:56 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v4 3/7] cryptodisk: Improve error messaging in
 cryptomount invocations
Message-ID: <20211208122856.1753835c@crass-HP-ZBook-15-G2>
In-Reply-To: <20211208164132.5aqr5luj7dfnc3t6@tomti.i.net-space.pl>
References: <cover.1638601099.git.development@efficientek.com>
 <675aaf68ca80060b9f644ca8f638431d1eb63756.1638601099.git.development@efficientek.com>
 <20211208164132.5aqr5luj7dfnc3t6@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::234
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::234;
 envelope-from=development@efficientek.com; helo=mail-oi1-x234.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Dec 2021 18:29:14 -0000

On Wed, 8 Dec 2021 17:41:32 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sat, Dec 04, 2021 at 01:15:46AM -0600, Glenn Washburn wrote:
> > Update such that "cryptomount -u UUID" will not print two error messages
> > when an invalid passphrase is given and the most relevant error message
> > will be displayed.
> >
> > Improve error message which is displayed when a UUID is specified, but no
> > cryptodisk backends find a disk with that UUID.
> >
> > Also, make cryptomount return failure when no cryptodisk modules are loaded,
> > which allows an error to be displayed notifying the user that they'll want
> > to load a backend module to make cryptomount useful.
> 
> Is it possible to split this patch into 3 separate patches?

I think the first and last hunks will be difficult to untangle, which
is part of what I expect you're asking for. The commit message has
three sections, which can be broken in to three patches easily, but two
of the patches would be fairly trivial (one is the second hunk and the
other is changing an error string to be more descriptive. Can you
clarify that I've understood you correctly and if not, give more detail
in what you're looking for?

Glenn

