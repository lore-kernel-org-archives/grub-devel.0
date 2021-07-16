Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m4QcY-0006hO-SR
	for mharc-grub-devel@gnu.org; Fri, 16 Jul 2021 12:23:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46942)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1m4QcX-0006hE-31
 for grub-devel@gnu.org; Fri, 16 Jul 2021 12:23:25 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:50850)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1m4QcV-0000HI-6E
 for grub-devel@gnu.org; Fri, 16 Jul 2021 12:23:24 -0400
Received: from mail-il1-f198.google.com (mail-il1-f198.google.com
 [209.85.166.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPS id 3B08A40610
 for <grub-devel@gnu.org>; Fri, 16 Jul 2021 16:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1626452599;
 bh=K6kJrYgc9JnFHiA6A56rIhUnmQtychzvcnYGT+ys6Tw=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=ODE2J1AoAK5LWEUPivsTl7bS6XTCRiTXRYeEZHJo5fW0/rLzKo0cj3j7cRVxPwhsM
 kOjte6rjIZduHcJb1TwHlRfzk2ysEupiz2OADnUPunvoruBJbvIkkUFKBtENGVjayz
 e2p66FU/eAxB+u55j/IQ1ef0g5P5Ufp/W+GCCsRosbtn6ImYJ4ZrjOQxYx7MjNstq9
 iNSBgB/pUtn04xE8j0piP/DpTmlFGY2pToCuNJeS4y2t1WeVZdga5UeUIxvydnR8UM
 3feAmwB5hzwPNg5mnsrPTuh5Fv6Py+C+CEzFv0ammjiC3pAtsXmhfXsv4mYyPSHZRK
 acwIDNQsylN5Q==
Received: by mail-il1-f198.google.com with SMTP id
 c7-20020a92b7470000b0290205c6edd752so5664911ilm.14
 for <grub-devel@gnu.org>; Fri, 16 Jul 2021 09:23:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=K6kJrYgc9JnFHiA6A56rIhUnmQtychzvcnYGT+ys6Tw=;
 b=hrdH5u6XLj7FlwbFuyhRAhbU7LBFMAHSPAV/Z6RlWxktae6ARGXYuJyj1gMMAKq2dr
 xcbA5l17CSPDn+Z+xoIPHbiLXZGJxeSnWZd+To64LpfnELiwdiqv7CMVSOcOXeGPXX77
 zVMXxZSzE5W6hfaRAQH+cwxZVI9GtFs/wvn3NfV6bhos6r8hoVcz3lID53bo3nlNd/Nq
 nzDzeMAbSNAnkD0yc0MLv+A461xtJmJSUtZfJn0Unhts5qrxpLVxfwGor96RZBRwQTpK
 oz/a2KxbiboPagXEQ1HrbflLuRehzCvWKMk4UMou7PB2jmr9qiDgZu0ifH5QZnPaxcAC
 RwZg==
X-Gm-Message-State: AOAM5313QNNpRa1bmc/MtJAVCzvdRFk0NLtCnmmZkJPQcfVUi2GcIJqU
 TXqA8PZr7R4ODiyBC+FnzvgFYnPPLYohbQYKTXgrLCkAwwc+DfUalImP1Dd4Pn0jStFLkiy+J7C
 tLpNe2e1aI8mIFnbw+6s9hJiD6svWOomTUXKKmWh6BEw0
X-Received: by 2002:a05:6602:1492:: with SMTP id
 a18mr8151816iow.200.1626452598097; 
 Fri, 16 Jul 2021 09:23:18 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJyGSZ9Dg2LDGxgaV3xOGPk88Z7oPP5BYS0wdDKCEq0Ye20N6jmVDMh6LweOKqPEhFjz4itV+Z+9sp9YpsmurTA=
X-Received: by 2002:a05:6602:1492:: with SMTP id
 a18mr8151800iow.200.1626452597896; 
 Fri, 16 Jul 2021 09:23:17 -0700 (PDT)
MIME-Version: 1.0
References: <20210613131151.16607-1-marius@gnu.org>
 <20210707135150.fhb2oxfzcwijkzw6@tomti.i.net-space.pl>
In-Reply-To: <20210707135150.fhb2oxfzcwijkzw6@tomti.i.net-space.pl>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 16 Jul 2021 17:22:42 +0100
Message-ID: <CADWks+axjRg0BpKpXyuVmr9s-bFmNohxPjd3jSQtLgeGMepDtg@mail.gmail.com>
Subject: Re: [PATCH] Adjust deprecated QEMU device name.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 16 Jul 2021 16:23:25 -0000

On Wed, Jul 7, 2021 at 2:52 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Sun, Jun 13, 2021 at 03:11:51PM +0200, Marius Bakke wrote:
> > The 'ide-drive' device was removed in QEMU 6.0.
>
> Could you add your Signed-off-by?
>
> > * tests/ahci_test.in (outfile): s/ide-drive/ide-hd/
>
> Please drop this.
>
> > ---
> >  tests/ahci_test.in | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > index 7df560462..d844fe680 100644
> > --- a/tests/ahci_test.in
> > +++ b/tests/ahci_test.in
> > @@ -41,7 +41,7 @@ echo "hello" > "$outfile"
> >
> >  tar cf "$imgfile" "$outfile"
> >
> > -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-drive,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> > +if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
>
> Is it possible to check QEMU version here and use correct variant then?
>

ide-hd has been available for more than 10 years now in qemu, thus
there shouldn't be any need for backwards compatible names.

-- 
Regards,

Dimitri.

