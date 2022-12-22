Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8Ekn-0000M9-LZ
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2022 01:08:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p8Ekk-0000Lx-P0
 for grub-devel@gnu.org; Thu, 22 Dec 2022 01:08:26 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p8Eki-0001nO-5M
 for grub-devel@gnu.org; Thu, 22 Dec 2022 01:08:26 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 hd14-20020a17090b458e00b0021909875bccso4941007pjb.1
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 22:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=GkceS8aDB95kJ0ripf8274PMh+hYQKLdpsl5ZyMF7R4=;
 b=eJTJe7zhkIM0QM8UjW6hik5cX+IHwu59h4Kcy9sRR2N/EzTvzwqzB7LSNlKaJS+7ls
 b1r5fJRJzYiLvb25xQa0usGnmLXX3PfP6O1QDisNifs3jdgOkqrCzTgS5a6Sdqfct6b8
 L9SP1rfa4ITMF2gIDljupDNwYFcupqeJyzpQp+cLTy2h1EOQJLA0YpHaEghxq91lXXiw
 5NLFuBjClY+5dqImiKOu63+2C2lke7bfA69MOMy8COUNO8C2tJ5NAraUeDA+lu8J50Fe
 v2LvyNpAsW2gLu9Zpd+Su+NmNbcjA+TlRwj6kaHrvA60VGzaC62dWqnJ/vRWINDcMPPW
 wIHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GkceS8aDB95kJ0ripf8274PMh+hYQKLdpsl5ZyMF7R4=;
 b=qMsOSUCX2Cb5uY40XykMZ6HPV5TjHNqLF8xV6PX/3Kqfw9Ir8lo8K5i0boZvxaKr4W
 A43kmTy6czIXYsSGn7FXI5Y5rSshBa/PD1LHuY9ssZU1tOZT4CX5tHYNt9cHEZAyCV3X
 lgaMnyPbpm/eJcq+HYtp8+blw18uS8oHaGX3wK/z+Ybz9oZYDr8MkVV5iXSrH1lhsaBy
 BRpAJQWWeN5+V9ybKgZE7h9Gvoxn4gDArGgXjVNmuCCuyY4iubXdRzKiDtTu3iMZVh4N
 XkwupJYZC2JSIMpuN5Z9wbO6eBj0W8yKwjqDtreN9ty4qjCgn1BqEUuEIZFTT2h8SNi+
 uK6Q==
X-Gm-Message-State: AFqh2kpa0Zsb11waGWw2UCQaE53TZFf2EZcohQ5vors0IyoijdrSfphj
 BIGVNxvgpI8+tU4pw8QOeCpbFg==
X-Google-Smtp-Source: AMrXdXulh7GKyXCRMbReklmfF6G1D0wLFEvUszsyPFTV921sS038bJ+M+HIMal+trVtnAw4CsTtNaQ==
X-Received: by 2002:a17:90b:23ce:b0:212:ef19:1e0 with SMTP id
 md14-20020a17090b23ce00b00212ef1901e0mr5108120pjb.1.1671689301657; 
 Wed, 21 Dec 2022 22:08:21 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 e35-20020a631e23000000b004784cdc196dsm10769386pge.24.2022.12.21.22.08.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Dec 2022 22:08:21 -0800 (PST)
Date: Thu, 22 Dec 2022 00:08:17 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Jeremy Szu <jeremy.szu@canonical.com>, grub-devel@gnu.org
Subject: Re: [PATCH v4 12/15] gdb: Allow running user-defined commands at
 GRUB start
Message-ID: <20221222000743.6ff74ebf@crass-HP-ZBook-15-G2>
In-Reply-To: <20221221121916.231c241b@crass-HP-ZBook-15-G2>
References: <20221216052938.224564-1-development@efficientek.com>
 <20221216052938.224564-13-development@efficientek.com>
 <20221221152740.wgd36zj4yn5aufiz@tomti.i.net-space.pl>
 <20221221121916.231c241b@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1029.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 22 Dec 2022 06:08:27 -0000

On Wed, 21 Dec 2022 12:19:16 -0600
Glenn Washburn <development@efficientek.com> wrote:

> On Wed, 21 Dec 2022 16:27:40 +0100
> Daniel Kiper <dkiper@net-space.pl> wrote:
> 
> > On Thu, Dec 15, 2022 at 11:29:35PM -0600, Glenn Washburn wrote:
> > > A new command, run_on_start, is created which handles some
> > > complexities of the EFI platform when breaking on GRUB start. If
> > > GRUB start is hooked, run "onstart" command if it is defned.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  grub-core/gdb_grub.in | 38 ++++++++++++++++++++++++++++++++++++++
> > >  1 file changed, 38 insertions(+)
> > >
> > > diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
> > > index 8ae6344edf..3b3cea1a4d 100644
> > > --- a/grub-core/gdb_grub.in
> > > +++ b/grub-core/gdb_grub.in
> > > @@ -36,6 +36,8 @@ end
> > >  define dynamic_load_symbols
> > >  	dynamic_load_kernel_exec_symbols $arg0
> > >
> > > +	run_on_start
> > > +
> > >  	# We may have been very late to loading the kernel.exec
> > > symbols and # and modules may already be loaded. So load symbols
> > > for any already # loaded.
> > > @@ -134,6 +136,41 @@ document runtime_load_module
> > >  	Load module symbols at runtime as they are loaded.
> > >  end
> > >
> > > +define run_on_start
> > > +	# TODO: Add check to see if _start symbol is defined, if
> > > not, then
> > > +	# the symbols have not yet been loaded and this command
> > > will not work.
> > > +	watch *_start
> > > +	set $break_efi_start_bpnum = $bpnum
> > > +	commands
> > > +		silent
> > > +		delete $break_efi_start_bpnum
> > > +		break _start
> > 
> > s/break/hbreak/?
> 
> A regular break works here for me. I want to avoid hbreak at all
> costs, which is why I had a previous convoluted method using break
> (which I thought worked, and then found it didn't quite). My
> understanding is that the number of hardware breakpoints are limited
> and commonly its around 4. Specifically, my understanding is that on
> x86-64 the number is exactly 4, so I would prefer the user have
> usable as many as possible.
> 
> Really, I'd like to figure out why sometimes break works and why
> sometimes not, and then figure out a way to make it work for these
> scripts. I recently had the idea that maybe the UEFI firmware sets up
> the pages where it loads the .text section of the GRUB UEFI binary to
> readonly in the page table structure. But I went through the structure
> when %eip is at _start and the R/W bit is set on the pages I checked.
> Even if the pages were set to readonly, I suspect the qemu gdb stub
> allows writing to that memory anyway.
> 
> So I'm at a loss as to what could be preventing break from working.
> I'd love to hear some ideas if anyone has some.

Okay so its been a while since I was deep in this and I forgot some
stuff I already knew (and which I should incorporate into the
documentation patch). The reason that software break doesn't always
work, is that when its not working its because the breakpoint is being
set before the GRUB EFI app is loaded into memory. So happens is that
GDB sets a breakpoint (ie a 0xcc instruction where the symbol points
to), but it then gets over-written by the UEFI firmware as its loads
the GRUB EFI app. So the app loading effectively will clear all
software breakpoints. This doesn't affect the hardware breakpoints
because they are in CPU debug registers which are not affected by the
firmware loading the EFI app.

The reason that the above worked, and was written that way in the first
place, is that when the watch commands run the memory at _start has just
been modified. This happens when the UEFI firmware is loading the GRUB
EFI app. Then we can use software break without worrying about it being
cleared.

Revisiting this has given me some ideas for improving the patch series.

Glenn

> 
> > > +		commands
> > > +			silent
> > > +			delete $break_efi_start_bpnum
> > > +			set $onstart_name = "onstart"
> > > +			is_user_command $onstart_name
> > > +			if $ret
> > > +				onstart
> > > +			end
> > > +			continue
> > > +		end
> > > +		set $break_efi_start_bpnum = $bpnum
> > > +		continue
> > > +	end
> > > +end
> > > +document run_on_start
> > > +	On some targets, such as x86_64-efi, even if you know
> > > where the
> > > +	firmware will load the grub image, you can not simply set
> > > a break
> > 
> > Nit, s/grub/GRUB/...
> > 
> > > +	point before the image is loaded because loading the
> > > image
> > > +	overwrites the break point in memory. So setup a hardware
> > > watch
> > > +	point, which does not have that problem, and if that gets
> > > triggered,
> > > +	then reset the break point. If a user-defined command
> > > named
> > > +	"onstart" exists it will be run after the start is hit.
> > > +	NOTE: This assumes symbols have already been correctly
> > > loaded for
> > > +	the EFI application.
> > > +end
> > > +
> > >  ###
> > >
> > >  set confirm off
> > > @@ -151,6 +188,7 @@ if ! $runonce
> > >  		exec-file kernel.exec
> > >  	else
> > >  		file kernel.exec
> > > +		run_on_start
> > >  		runtime_load_module
> > >  	end
> > 
> > Daniel

