Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maSJc-0005pz-Ns
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36540)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJa-0005pP-Fu
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:14 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:41617)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJW-0000GL-Ku
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:14 -0400
Received: by mail-qt1-x82a.google.com with SMTP id t2so1081067qtx.8
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 17:40:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=TVDTvb1GbFInhgsI/7N3cAhNTL/VRui9NHqPLN0ZG0A=;
 b=F0TIHJqmGoE7/AKDsG5eI9/a9CL7QFVWmZWOsKvIpmFbDM0n0AjVtro6uCZGe0LY+l
 AOUrGrlMNawPqR1NYxAEkXtwaUFIcTmhqmYwijGzilkwqbtK+X70dJbTo3BxN5YsuC5T
 4Ig5I+pme9xpAW31tGzG366Mv9bnYaYbT3G9+3gVosKLZfuIGURSyc2eoJVwU0beznYI
 UVe1Kuh6sQVVzlLgYPKwyJ5aA0rmEp1MlBgZEZQ/Vwj/+lHqdqaCi4g9QkqB+gYDoWuv
 XllBVSHc38fYH40fOj4k850oeAjOa7S4FI4+2NzTDllopHHFCWqSj5HAR8e6rY363n67
 6JBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=TVDTvb1GbFInhgsI/7N3cAhNTL/VRui9NHqPLN0ZG0A=;
 b=Hch8vDpjxijz1zlIM/aH6TbqfT3vo5HQlR0sKuMPPge+1y/Oli4dGeVWZUt4S4NE6W
 VpcJ/iC3irgwcK3qB5oLI5c5uBg24bBn3Auj15BiNmLhNkcXhUyUuKwwWc506uwUDjso
 NtB7KFSv3/r8BHCdRi18tGuFoa0k8Q5+vjGkEFMknyK8kQ7nWL/DgWPSPQfC4xnKiEci
 oMQ8GLCEhv9RaEsVIen/DeqUzhRYBM1JpnYQVM4oFaP7J+jfw+npEeIZ5r8EwzHazPDi
 OZ+qj0pqS9VeFLn1J4aGeuvwUa3o5lF9pYCOh1LC978gDMbQlkD3A4NLIvDeB2PbpvnE
 hjTA==
X-Gm-Message-State: AOAM5329YjV6rxIkC8IbEOLy8/wLpY+9nWPHc1anb9EEUN5kRwCPIy2o
 u0cXSKR4RYTI3G/7DlKDOlwcUg==
X-Google-Smtp-Source: ABdhPJwpI9s7XbzmCsZ3TaRGCAfRkdqt8gLRotHzGPJGcHVbyeXBYQ2zUjnIlY9W4JQuSl/FlSmqyA==
X-Received: by 2002:a05:622a:1a8c:: with SMTP id
 s12mr15903591qtc.303.1634085609040; 
 Tue, 12 Oct 2021 17:40:09 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id u129sm6501927qkd.127.2021.10.12.17.40.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 17:40:08 -0700 (PDT)
Date: Tue, 12 Oct 2021 19:39:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/4] tests: Do not occlude subshell error codes
Message-ID: <20211012193957.33376748@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012194045.amuqfv57rivuyrbq@tomti.i.net-space.pl>
References: <20211007203327.159098-1-development@efficientek.com>
 <20211007203327.159098-3-development@efficientek.com>
 <20211011142046.dgf4bh5mz3znanrk@tomti.i.net-space.pl>
 <20211011130617.5f0368db@crass-HP-ZBook-15-G2>
 <20211012194045.amuqfv57rivuyrbq@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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
X-List-Received-Date: Wed, 13 Oct 2021 00:40:14 -0000

On Tue, 12 Oct 2021 21:40:45 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Mon, Oct 11, 2021 at 01:06:17PM -0500, Glenn Washburn wrote:
> > On Mon, 11 Oct 2021 16:20:46 +0200
> > Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > > On Thu, Oct 07, 2021 at 03:33:25PM -0500, Glenn Washburn wrote:
> > > > When a subshell's output is used as input to a "simple command", its return
> 
> I think you should move "(usually the test command)" from below here
> and/or add definition of "simple command".

I didn't state it, but "simple command" is defined in the man page for
dash and bash.

> 
> > > > code is not checked. These subshells contain an execution of the grub-shell
> > > > script which does the work of the actual test. If grub-shell returns an
> >
> > This "grub-shell" should be "subshell"
> >
> > > > error code, the test should fail. So refactor to not have the subshell which
> > > > contains grub-shell be direct input into a simple command (usually the test
> >
> > This "grub-shell" is correct, as far as I can tell.
> >
> > > > command). Mostly this is accomplished by having the output first go to a
> > > > shell variable, and then using the shell variable in the simple command.
> > > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  tests/ahci_test.in          | 7 ++++++-
> > > >  tests/cdboot_test.in        | 3 ++-
> > > >  tests/core_compress_test.in | 6 ++++--
> > > >  tests/ehci_test.in          | 7 ++++++-
> > > >  tests/fddboot_test.in       | 3 ++-
> > > >  tests/gzcompress_test.in    | 3 ++-
> > > >  tests/hddboot_test.in       | 3 ++-
> > > >  tests/lzocompress_test.in   | 3 ++-
> > > >  tests/netboot_test.in       | 3 ++-
> > > >  tests/ohci_test.in          | 7 ++++++-
> > > >  tests/pata_test.in          | 3 ++-
> > > >  tests/uhci_test.in          | 7 ++++++-
> > > >  tests/xzcompress_test.in    | 3 ++-
> > > >  13 files changed, 44 insertions(+), 14 deletions(-)
> > > >
> > > > diff --git a/tests/ahci_test.in b/tests/ahci_test.in
> > > > index 9b1d85df4..1e4e3e443 100644
> > > > --- a/tests/ahci_test.in
> > > > +++ b/tests/ahci_test.in
> > > > @@ -41,7 +41,12 @@ echo "hello" > "$outfile"
> > > >
> > > >  tar cf "$imgfile" "$outfile"
> > > >
> > > > -if [ "$(echo "nativedisk; source '(ahci0)/$outfile';" | "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none -device ahci,id=ahci -device ide-hd,drive=disk,bus=ahci.0 " | tail -n 1)" != "Hello World" ]; then
> > > > +v=$(echo "nativedisk; source '(ahci0)/$outfile';" |
> > > > +    "${grubshell}" --qemu-opts="-drive id=disk,file=$imgfile,if=none
> > > > +				-device ahci,id=ahci
> > > > +				-device ide-hd,drive=disk,bus=ahci.0" |
> > > > +    tail -n 1)
> > >
> > > The first change partially contradicts what you said in the commit
> > > message. I had to take a look at the patch #3 to understand why you did
> > > not drop "tail -n 1". I think the commit message should be clarified in
> > > a such way which does not require referring to another patch to
> > > understand this one.
> >
> > Yep, mix up. Please see correction above to see if it removes the
> > contradiction you're seeing. The intent was not to refer to a further
> > patch.
> 
> I think it improves situation a bit. If you could think how to reword
> this commit message in general that (probably) would be better.

Yes, I agree. Now I'm seeing I was being more generic than I needed to
be and wasn't quite correct.

> 
> > > > +if [ "$v" != "Hello World" ]; then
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
> > >
> > > I would prefer if you are more consistent and use "$(...)" instead of "`...`".
> > > The former looks more common in these scripts.
> >
> > Yep, I agree and prefer in general the former style. Not sure, why I
> > changed style there. I see its done in a few places. Want me to just
> > resend this patch or the whole series?

Now I see this change from $(...) to `...` was unintentional and due to
starting from an older commit.

> 
> I think it would be easier for me if you could merge v3 with v2 patch
> series and repost as one batch.

Ok, I'll do that.

Glenn


