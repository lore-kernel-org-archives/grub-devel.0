Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHBf7-0007eQ-51
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2022 16:35:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47980)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHBf3-0007bs-Jm
 for grub-devel@gnu.org; Mon, 07 Feb 2022 16:35:01 -0500
Received: from [2607:f8b0:4864:20::82e] (port=35835
 helo=mail-qt1-x82e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHBf1-0004IK-8q
 for grub-devel@gnu.org; Mon, 07 Feb 2022 16:35:01 -0500
Received: by mail-qt1-x82e.google.com with SMTP id j12so13171339qtr.2
 for <grub-devel@gnu.org>; Mon, 07 Feb 2022 13:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Gkgjeok4uUifcDxwTffvmIxK8YBTgEFmOqsIOl1qHgY=;
 b=wijlhlXIzljw8Mmg1DHnpI912Fifdzpx9Ow1YoeYF/adifhP9bxXd6s0Up5ifPi3Z9
 BuLF47JwuNNyFATQc3ARI9B8V+1Dy1SEiVCEOXVWTqeV9Plk4aJfGEAvnAjeRTrOjBEv
 MhiODB52GgHb2SswzVkPQxW9KPnRcJNHf29T0B6oJrsr3wbwbM8JNR6IDyWp0ZHl4Gwt
 URQrBucqafl7uoWQkT7DAcZpuZxFshbMT4ZI2W98kCu1Yka8e21IL3MYdUCw+4fYOHVx
 hO5mvrhclxUzQ/yo/8urxy7baroM9M5Tj17nmRSObsHT0V54ZbYZdtBVNzxnAFuK+ceS
 gurg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Gkgjeok4uUifcDxwTffvmIxK8YBTgEFmOqsIOl1qHgY=;
 b=RHxXrG6/cn+wL4bGkI/uPBbWKWxeyNdOyEPgQ0fY6leIfOoZB63x/Zc6z/5IAZnxAd
 M0NdDWE1dwCeo7mYKyEK9VdlLhdyyU9Z6G9YwFU38eL5TujagAosm2DBmVjj4j5qhFU7
 3lhYwV7xgVNaT037gElaucDXdRezXl/ZM28+4kVpKxgn05cCraTqsaTuOIeN37XvrZy3
 Q5pxHEkirMrZ66aQnTyLN/j8DXrJn84pOuecAcXYhtHCZ7bcF5Jx5WagbDpto4PM1AAN
 0czB7Pdn3gehQWjATvVftPYjAULeZvSRyoDHPgmwz5lSxHMOY9jJRRgoNO9BCeo4ZCLD
 ngiA==
X-Gm-Message-State: AOAM533/1TK/tOaXYaUWOrHkXQfVoMAddryVVfbBV90jc/6M6Sp+WeUc
 ydYUnzzG8HDFdJh4mqC05hRbANITas4fWg==
X-Google-Smtp-Source: ABdhPJwFFT03Y8rk2fcM/l1erEh66ceEJ4S6g7DDJMOaoAu5/SIkvDOE9JHxFPClJZDhl6hSNhKBVw==
X-Received: by 2002:ac8:5e08:: with SMTP id h8mr1140173qtx.82.1644269698147;
 Mon, 07 Feb 2022 13:34:58 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id t18sm6335406qta.90.2022.02.07.13.34.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Feb 2022 13:34:58 -0800 (PST)
Date: Mon, 7 Feb 2022 15:34:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 5/5] tests: Ensure that loopback devices and zfs
 devices are cleaned up
Message-ID: <20220207153438.4a3a8260@crass-HP-ZBook-15-G2>
In-Reply-To: <20220207183614.rsqzg5olu7gha3ht@tomti.i.net-space.pl>
References: <cover.1644184605.git.development@efficientek.com>
 <8b05a80a1bf14843ae788ebff89c374436274b50.1644184605.git.development@efficientek.com>
 <20220207183614.rsqzg5olu7gha3ht@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 07 Feb 2022 21:35:01 -0000

On Mon, 7 Feb 2022 19:36:14 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Feb 06, 2022 at 04:00:12PM -0600, Glenn Washburn wrote:
> > ZFS file systems are not unmounted using umount, but instead by exporting
> > them. So export the ZFS file system that has the same label as the one that
> > was created during the test, if such one exists. This is required to delete
> > the loopback device that uses the ZFS image file. Otherwise the added code
> > to delete all loopback devices setup during the test run will never be able
> > to finish because the loopback device can not be deleted while in use.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  tests/util/grub-fs-tester.in | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> > index 5c722209d..3bc3006de 100644
> > --- a/tests/util/grub-fs-tester.in
> > +++ b/tests/util/grub-fs-tester.in
> > @@ -14,10 +14,27 @@ tempdir=`mktemp -d "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX"` ||
> >  XORRISOFS_CHARSET="-input-charset UTF-8 -output-charset UTF-8"
> >
> >  MOUNTS=
> > +LODEVICES=
> >  cleanup() {
> > +    if [ -n "$fs" -a -z "${fs##*zfs*}" -a -n "$FSLABEL" ]; then
> > +	zpool list "$FSLABEL" 2>/dev/null &&
> > +	while ! zpool export "$FSLABEL" ; do
> > +	    sleep 1;
> > +	done
> > +    fi
> > +
> >      for i in $MOUNTS; do
> >  	umount "$i" || :
> >      done
> > +
> > +    for lodev in $LODEVICES; do
> > +	local i=600
> 
> Why 600? How did you come up with this number? Do not we have better
> mechanism to break this loop? If not please add a comment here.

600 is just 5 minutes since we're doing a 1 second sleep. I think
that's a pertty conservative number, none the less it is some what
arbitrary. Its meant to allow for unknown reasons why the loop back
device is still being used. Hopefully whatever is using it is trying to
stop use it. I can't remember if this is actually needed or if I put it
in just to allow some leeway. I'd rather wait an extra 5 minutes in
hopes that this will remove the loopback than have the script end with
a loopback device tht hasn't been cleaned up.

An alternative is to just loop forever, but that's not a god option for
automated CI where you'd rather have the test fail and move on than
have the CI system just kill the whole thing when its alotted time has
been exceeded.

I'd like to get a message to the user that the script finished with
some things not cleaned up, but don't see a great way of doing that. I
could write a message to /dev/tty, but there's a good change that will
be get in all the other output. And it wouldn't get saved to a log
file.

I'm opened to suggestions on any part of this. I'll await your response
before sending out an updated series.

> And if we want to be perfect I would do "local i" at the beginning of
> this function in the previous patch. Then we should initialize i before
> this loop.

Sure, I'll do that.

> > +	while losetup -l -O NAME | grep -q "^$lodev\$"; do
> > +	    losetup -d "$lodev" || sleep 1
> > +	    [ "$((i--))" = "0" ] && break
> 
> This is a number not a string. Then: [ $((i--)) -eq 0 ] && break

Sure.

Glenn

