Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZzh7-0004eS-Ts
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 14:06:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33412)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mZzh6-0004ZX-Fp
 for grub-devel@gnu.org; Mon, 11 Oct 2021 14:06:36 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:45050)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mZzgy-0004bF-5b
 for grub-devel@gnu.org; Mon, 11 Oct 2021 14:06:29 -0400
Received: by mail-qk1-x732.google.com with SMTP id bi9so3303947qkb.11
 for <grub-devel@gnu.org>; Mon, 11 Oct 2021 11:06:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=DjxJzSQN/+POD9/bPt4eJnIFE8pMzVl5TGghXV7btRQ=;
 b=q1Jrsf+0P/GLdyKz6j1NJytoWhZUnrfURfjpEj3tgk4WWQUgZHhB9uW3zwKjI3u4Vq
 mtgNgYwdAyeFLEzDhv5ELc3sgHDcP7cbg+tKrZSu/06SyDkY1K9smgz3f+KEqINTJCLN
 yuFT7ph2ISxhFNiWYYAecXZq2+nislnE4k+NtcB/VFn6lrWc9wcggvTP+t0ZSHUUoebs
 AH/eGYb7Tc5k//llyUjtVFPmiWB/vKS2BSOfaLoQh5lZbi9kq1XGsdLijTukZpw3sD6W
 rVCgwojl5G4IdVgjOAkAnTphgEfWiKRC2GLZlz8vjdQLV8HXsR07qbzGBh2tNLIQfQA5
 DIWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=DjxJzSQN/+POD9/bPt4eJnIFE8pMzVl5TGghXV7btRQ=;
 b=Ye6fI64hgjq3UKg+OxW2wZkzIRzswsp/RP6QEBsnqXkS8bVhBCaaMQNOtmN7/Sws0t
 AxSOqtDZEpMbu+qah1a078gVGyIxtOOU59l73BpLsfRHHAN6SdZ9xNLiwkPXp8YUDpIn
 t/G3TzbiFj9nbP7iLIMFPBrSurgE3CbsiMIpqfw51n1iqlg+l4jVOtnISynmu8+Anfov
 NULa95M72758ZszbHHG3tYFaEolYa63zSkE1pGYDQiDE+LHXabNwfMAQcXc1qEWkkTTU
 aVlOqmh8upTF9QHLsHsnH6N7sPFH/6uyalTAsGZ0wU6wbk+3yajayG98NTGQYgcJfI/1
 EqHw==
X-Gm-Message-State: AOAM5323L9MyShAu+7SxIQ07me0TtXuErhhZ72Sb9tyiO67DRFYsla3Z
 duZ3Wi6EhowCMsNwHju9nezeqyYn516Jnw==
X-Google-Smtp-Source: ABdhPJyD6HnpEvuwpvi2xvmsmVm/sv3DPAotz6eAQMq1B7o4CXbIbnv8ekXIrDXdo1d0IV8R3OuCVQ==
X-Received: by 2002:a37:9f02:: with SMTP id i2mr16075001qke.305.1633975585015; 
 Mon, 11 Oct 2021 11:06:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id y23sm4888722qtv.58.2021.10.11.11.06.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Oct 2021 11:06:24 -0700 (PDT)
Date: Mon, 11 Oct 2021 13:06:17 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/4] tests: Do not occlude subshell error codes
Message-ID: <20211011130617.5f0368db@crass-HP-ZBook-15-G2>
In-Reply-To: <20211011142046.dgf4bh5mz3znanrk@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-3-development@efficientek.com>
 <20211011142046.dgf4bh5mz3znanrk@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Mon, 11 Oct 2021 18:06:36 -0000

On Mon, 11 Oct 2021 16:20:46 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Oct 07, 2021 at 03:33:25PM -0500, Glenn Washburn wrote:
> > When a subshell's output is used as input to a "simple command", its return
> > code is not checked. These subshells contain an execution of the grub-shell
> > script which does the work of the actual test. If grub-shell returns an

This "grub-shell" should be "subshell"

> > error code, the test should fail. So refactor to not have the subshell which
> > contains grub-shell be direct input into a simple command (usually the test

This "grub-shell" is correct, as far as I can tell.

> > command). Mostly this is accomplished by having the output first go to a
> > shell variable, and then using the shell variable in the simple command.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  tests/ahci_test.in          | 7 ++++++-
> >  tests/cdboot_test.in        | 3 ++-
> >  tests/core_compress_test.in | 6 ++++--
> >  tests/ehci_test.in          | 7 ++++++-
> >  tests/fddboot_test.in       | 3 ++-
> >  tests/gzcompress_test.in    | 3 ++-
> >  tests/hddboot_test.in       | 3 ++-
> >  tests/lzocompress_test.in   | 3 ++-
> >  tests/netboot_test.in       | 3 ++-
> >  tests/ohci_test.in          | 7 ++++++-
> >  tests/pata_test.in          | 3 ++-
> >  tests/uhci_test.in          | 7 ++++++-
> >  tests/xzcompress_test.in    | 3 ++-
> >  13 files changed, 44 insertions(+), 14 deletions(-)
> >
> > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > index 9b1d85df4..1e4e3e443 100644
> > --- a/tests/ahci_test.in
> > +++ b/tests/ahci_test.in
> > @@ -41,7 +41,12 @@ echo "hello" > "$outfile"
> >
> >  tar cf "$imgfile" "$outfile"
> >
> > -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> > +v=$(echo "nativedisk; source '(ahci0)/$outfile';" |
> > +    "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none
> > +				-device ahci,id=ahci
> > +				-device ide-hd,drive=disk,bus=ahci.0" |
> > +    tail -n 1)
> 
> The first change partially contradicts what you said in the commit
> message. I had to take a look at the patch #3 to understand why you did
> not drop "tail -n 1". I think the commit message should be clarified in
> a such way which does not require referring to another patch to
> understand this one.

Yep, mix up. Please see correction above to see if it removes the
contradiction you're seeing. The intent was not to refer to a further
patch.

> > +if [ "$v" != "Hello World" ]; then
> >     rm "$imgfile"
> >     rm "$outfile"
> >     exit 1
> > diff --git a/tests/cdboot_test.in b/tests/cdboot_test.in
> > index 75acdfedb..7229f79fb 100644
> > --- a/tests/cdboot_test.in
> > +++ b/tests/cdboot_test.in
> > @@ -34,6 +34,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
> >  	exit 0;;
> >  esac
> >
> > -if [ "$(echo hello | "${grubshell}" --boot=cd)" != "Hello World" ]; then
> > +v=`echo hello | "${grubshell}" --boot=cd`
> 
> I would prefer if you are more consistent and use "$(...)" instead of "`...`".
> The former looks more common in these scripts.

Yep, I agree and prefer in general the former style. Not sure, why I
changed style there. I see its done in a few places. Want me to just
resend this patch or the whole series?

Glenn


