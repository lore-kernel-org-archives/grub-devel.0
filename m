Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYVRN-0008Bt-N8
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 11:36:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mYVRL-0008Bc-5X
 for grub-devel@gnu.org; Thu, 07 Oct 2021 11:36:11 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32]:44827)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mYVRH-0003MB-3Z
 for grub-devel@gnu.org; Thu, 07 Oct 2021 11:36:10 -0400
Received: by mail-qv1-xf32.google.com with SMTP id 11so4385550qvd.11
 for <grub-devel@gnu.org>; Thu, 07 Oct 2021 08:36:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=a8E7DOwtWhQTlpiRGRrbWmwExogVKFiVCeRW+y0uNdM=;
 b=HFpafF/BPliny457F3941Zvj4gZW04NDPoD6d3OWzxiFfNNZxfAOnCEvpNa1VuseV5
 TVyOUDu1fIM5P+5rjFuPrmJ+TzT5/kc8OFO1rGJEvoIoD57E2jhnTPvXzl9qyhlDxRk1
 fjkeJcuNyLFyfVv8LnAVf5VK2p37w0mFb4+jKrpfwLs6I6gWpJK9AEj1M3rys05uOjxp
 VIQBWm6HhuNOjqoZNI6RgN64xEyb221EO/gLkFACFav/8VIaILmggzGcNcv7h2LnSxZG
 7rTabJZqul6522Am8e9Uhktkeeqlw6uT52u1D81m35+EhWRqwufrEnudRnIu/sopEuHO
 Odyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=a8E7DOwtWhQTlpiRGRrbWmwExogVKFiVCeRW+y0uNdM=;
 b=OO9a1gWQlGcQLu05FVOYhjLoc62RwavYY4ZK9jZxByziWtQZy8bu2OKHq9NAIurAF8
 kVDx5VIrcxHbc6SUvIO6JcbSOpSgwo27y1cBhyh/sPHVbczQ0EAfYcqGVEUqJxraIUeJ
 0I4Eo6837UkgMwDdtH7V56HIp0s3PuNJaG31liG0ctZRxFxGRrNW9s+VZkhpNs5do4sh
 JYsgZ9ryT0srA68cKDWKX156MdzjQ/mDoBvozovfCwMXS8KJgO/ONPnxqBI38Ny4zTFe
 YTZI7ofpOHNKfKrantI03LFtuQn4XpLwFDnC/KAOe0MPeBzNLDRPYS4hk/scBVy0liJe
 D9+Q==
X-Gm-Message-State: AOAM5306DnazfEv6pkeA/68GGY2u4+ngfReuYnMeM5SqfqRAseo2fvhP
 jmncYYYmoqCSu9j+gfLnLUyOpU8x8dr99w==
X-Google-Smtp-Source: ABdhPJzhbnGxyEuzmklvPqd5bLb90HARV5f45B6bUnaXiC7AVLWujiv0EXcScv9SKNNqZHZeyAJfSg==
X-Received: by 2002:ad4:4b6c:: with SMTP id m12mr4714179qvx.46.1633620965317; 
 Thu, 07 Oct 2021 08:36:05 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 101sm955049qta.17.2021.10.07.08.36.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 07 Oct 2021 08:36:05 -0700 (PDT)
Date: Thu, 7 Oct 2021 10:35:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 4/8] tests: Fail immediately when grub-shell fails
 and do not occlude the error code
Message-ID: <20211007103558.6eb0ce3f@crass-HP-ZBook-15-G2>
In-Reply-To: <20211007123716.owgasswltnage6hr@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <562d74a49a2beb7c68e1a9e4cf96fb9c9873defc.1629874373.git.development@efficientek.com>
 <20211006135724.eauduywkvwfuuyxq@tomti.i.net-space.pl>
 <20211006150557.61ece94a@crass-HP-ZBook-15-G2>
 <20211007123716.owgasswltnage6hr@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 07 Oct 2021 15:36:11 -0000

On Thu, 7 Oct 2021 14:37:16 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Oct 06, 2021 at 03:05:57PM -0500, Glenn Washburn wrote:
> > On Wed, 6 Oct 2021 15:57:24 +0200
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Wed, Aug 25, 2021 at 02:03:58AM -0500, Glenn Washburn wrote:
> > > > If grub-shell fails, that means that whatever was being tested was not
> > > > actually tested. So fail immediately. Sometimes grub-shell is not the last
> > > > command in a pipeline of several commands, and in this case the failed error
> > > > code can be hidden by a later failing command or hidden when 'set -e' is not
> > > > set and there are subsequent successful commands. When the test script fails
> > > > because of a failure in grub-shell, then test script should exit with the
> > > > failed exit code of grub-shell.
> > > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  tests/ahci_test.in             | 6 +++++-
> > > >  tests/cdboot_test.in           | 3 ++-
> > > >  tests/core_compress_test.in    | 6 ++++--
> > > >  tests/ehci_test.in             | 6 +++++-
> > > >  tests/fddboot_test.in          | 3 ++-
> > > >  tests/grub_cmd_date.in         | 3 ++-
> > > >  tests/grub_cmd_test.in         | 1 +
> > > >  tests/grub_script_blockarg.in  | 2 +-
> > > >  tests/grub_script_expansion.in | 3 ++-
> > > >  tests/gzcompress_test.in       | 3 ++-
> > > >  tests/hddboot_test.in          | 3 ++-
> > > >  tests/lzocompress_test.in      | 3 ++-
> > > >  tests/netboot_test.in          | 3 ++-
> > > >  tests/ohci_test.in             | 6 +++++-
> > > >  tests/partmap_test.in          | 4 ++--
> > > >  tests/pata_test.in             | 3 ++-
> > > >  tests/test_sha512sum.in        | 1 +
> > > >  tests/uhci_test.in             | 6 +++++-
> > > >  tests/xzcompress_test.in       | 3 ++-
> > > >  19 files changed, 49 insertions(+), 19 deletions(-)
> > > >
> > > > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > > > index d844fe680..30dc9d31a 100644
> > > > --- a/tests/ahci_test.in
> > > > +++ b/tests/ahci_test.in
> > > > @@ -41,7 +41,11 @@ echo "hello" > "$outfile"
> > > >
> > > >  tar cf "$imgfile" "$outfile"
> > > >
> > > > -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> > > > +echo "nativedisk; source '(ahci0)/$outfile';" |
> > > > +    "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none
> > > > +				-device ahci,id=ahci
> > > > +				-device ide-hd,drive=disk,bus=ahci.0" >$outfile
> > > > +if [ "$(cat "$outfile" | tail -n 1)" != "Hello World" ]; then
> > >
> > > This change is in line with the commit message...
> > >
> > > >     rm "$imgfile"
> > > >     rm "$outfile"
> > > >     exit 1
> > > > diff --git a/tests/cdboot_test.in b/tests/cdboot_test.in
> > > > index 75acdfedb..7229f79fb 100644
> > > > --- a/tests/cdboot_test.in
> > > > +++ b/tests/cdboot_test.in
> > > > @@ -34,6 +34,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
> > > >  	exit 0;;
> > > >  esac
> > > >
> > > > -if [ "$(echo hello | "${grubshell}" --boot=cd)" != "Hello World" ]; then
> > > > +v=`echo hello | "${grubshell}" --boot=cd`
> > > > +if [ "$v" != "Hello World" ]; then
> > >
> > > ... but this one is not. The grub-shell call is last one here. Hmmm...
> > > Am I missing something?
> >
> > This is the case where the error code is hidden, so 'set -e' doesn't
> > fail as it should.
> >
> > Note how this will not cause the script to error:
> >
> > $ bash -e -c 'if [ "$(echo XXX | ( cat; false ))" == "XXX" ]; then echo
> > `echo $$`; fi'
> >
> > But this will, which is what we want.
> >
> > $ bash -e -c 'v=`echo XXX | ( cat; false )`; if [ "$v" == "XXX" ]; then
> > echo `echo $$`; fi'
> 
> OK, AIUI error code is occluded by '['/test. Right?

Yes, although its not the fault of test. I believe it would be the case
for any "simple command" which uses subshells and one of the subshells
is returning an error exit code. For simple commands, only the exit
code of the primary command is checked for an error code.

For example:

  bash -e -c 'echo "$(echo XXX | ( cat; false ))"; echo ret=$?'

and

  bash -e -c 'cat <<<"$(echo XXX | ( cat; false ))"; echo ret=$?'

> 
> > So yes, this case, where error code is occluded with 'set -e', is not
> > described in the commit message. Should I update the commit message?
> 
> I think this patch should be split into two because these issues are two
> different things.
> 
> Daniel

Ok, I'll split it up.

Glenn

