Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcjD1-00041a-KX
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 03:06:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50982)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcjD0-00041S-4W
 for grub-devel@gnu.org; Tue, 19 Oct 2021 03:06:50 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f]:38838)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcjCx-0003Y2-Lr
 for grub-devel@gnu.org; Tue, 19 Oct 2021 03:06:49 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id e13so6341828qvf.5
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 00:06:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=j4GvLdCVDRL67/bG6BTsoEtHmnCR5IofhwswXOH8Qp4=;
 b=SJ8mOO4DQYscxqGEbbc24eqeYYdI7GLWCT0hhvawNzqUuYrf2o1TFVWZXujc91dGKE
 0WW8Q14JXwpJsH8KdL2dMSUrK3mnsO9FImLoE2T0zLljswghzPt8mhp37K2pITAU9G9n
 PO3hAt6EpYlvFOKAfz/NrHZ8dDqljm/PSa2Q5UR60RgugyY8CxTFkw4r1KQyl5V52bTu
 qyRCpknJzqS6dQmckp28cvnCoGzUnReuwl3/ZH+od17y7AWHRzmlRcVpZB9sfdpmU4Zp
 +lreYjJ5Tx/koxTUv9zi/ID9Ercv0zkVn5HVXuDCRea2SgKfolIKGaUFptfSUYydNY6q
 kKRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=j4GvLdCVDRL67/bG6BTsoEtHmnCR5IofhwswXOH8Qp4=;
 b=puLfXEvJE30ecsQdqnq680y1FGZiUQDNxlaqV8P3mdPv0M1Bdd1X9zVvPlBfGsJImh
 Ec1tlOZaKr+fDkQHhsAy7+nFq6EzqeQiDB8+OBZ2TUp/plTJyjQiaolLG+awluxsjX4i
 8M/uQNv41ZuhWVEKIhnYdY7C2V/x8a+DjEVTOhvm95HrW3niBngVYR3Te+AC7a/yIt8q
 L3i0q1ibUHe5j0RxDXnEhuqvr3a3VVQjL6Fe1fN63ysni10YwqfjDwfS1MJzFCpc9qGx
 pxFBUQV/rI55MDTXeSlnP5JPeQVKZHnPO1KU81Tq8tAXY6rsx0p5xf8ANjr9uY8SmW1s
 LfLg==
X-Gm-Message-State: AOAM533yNBRLd+dTGt9eBYEEnvUYKgFNCdawwAKPzOsTHKk6mBELOtHH
 iqj1Kspir1dfIlI2nDFjAsuy3A==
X-Google-Smtp-Source: ABdhPJxwWn2m4/LDMgmKYDe+dIR0KLK2pJP3i1tpMFTv2aV7NxG96j+meyj2oTwhaCUWB3GuIDTLLQ==
X-Received: by 2002:a05:6214:252a:: with SMTP id
 gg10mr30321836qvb.37.1634627206437; 
 Tue, 19 Oct 2021 00:06:46 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id f77sm7518309qke.133.2021.10.19.00.06.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 00:06:46 -0700 (PDT)
Date: Tue, 19 Oct 2021 02:06:15 -0500
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: grub-devel@gnu.org, rharwood@redhat.com
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <20211019020615.7f60156a@crass-HP-ZBook-15-G2>
In-Reply-To: <76e8c7c9-973e-167c-1d34-c867122f96f5@gmx.de>
References: <4843ae84-c53c-cc25-0f51-5f8c98580c30@gmx.de>
 <20211018152932.116034f5@crass-HP-ZBook-15-G2>
 <76e8c7c9-973e-167c-1d34-c867122f96f5@gmx.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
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
X-List-Received-Date: Tue, 19 Oct 2021 07:06:50 -0000

On Mon, 18 Oct 2021 23:04:59 +0200
Michael Schierl <schierlm@gmx.de> wrote:

> 
> Hello,
> 
> 
> Am 18.10.2021 um 22:29 schrieb Glenn Washburn:
> 
> > I can't say I'm a fan of another special variable, but I'd also be fine
> > with that route. Another route might be a (proc) file, eg. "/gsyms",
> > which outputs add-symbol-file lines for all loaded modules. This could
> > be put in its own module, eg. gdb-syms, which would address the
> > increasing the core image size concern below.
> 
> To be honest I was not even aware that (proc) was a thing in Grub. In
> fact, procfs is not loaded in any grub I have here, and loading it does
> not make any files appear in it either (if I can trust the ls command).

Its not much of a thing, though I have patches to make it more of a
thing. Afaik, the only thing that currently uses (proc) is cryptodisk
with luks.

> 
> > If I understand this correctly, you're thinking I'm talking about
> > *appending* a new line to the debug message. I'm talking about
> > *prepending*. So we're on the same page, the entire message is
> > formatted currently as "file:line:<debug message>".
> >
> > I'm not sure I understand the last sentence, the debug message as
> > proposed in the patch is already a multi-line message.
> 
> Ok, then rather "every fourth line" instead of "every second line"?
> 
> I have to admit I did not actually apply and test the patch. From the
> patch content, when not using qdprintf, it looked to me that the output
> would be similar to
> 
> kern/efi/init.c:2222 add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
>   40005678 -s .data 40009876
> kern/dl.c:1111 add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
>   10005678 -s .data 10009876
> kern/dl.c:1111 add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
>   20005678 -s .data 20009876
> kern/dl.c:1111 add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
>   30005678 -s .data 30009876
> kern/dl.c:1111 add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
>   30005678 -s .data 30009876
> 
> 
> And with prepending a newline, it would look like this:
> 
> kern/efi/init.c.c:2222
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
>   40005678 -s .data 40009876
> kern/dl.c:1111
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
>   10005678 -s .data 10009876
> kern/dl.c:1111
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
>   20005678 -s .data 20009876
> kern/dl.c:1111
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
>   30005678 -s .data 30009876
> kern/dl.c:1111
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
>   30005678 -s .data 30009876
> 
> 
> And what you need to copy into gdb would be
> 
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
>   40005678 -s .data 40009876
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
>   10005678 -s .data 10009876
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
>   20005678 -s .data 20009876
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
>   30005678 -s .data 30009876
> add-symbol-file \\
> /usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
>   30005678 -s .data 30009876
> 
> If that assumption is wrong, I am sorry for misinterpreting the patch
> and stealing your time.

I think we're on the same page now. I haven't tested the patch either,
but the above is my understanding as well (except that just one '\' is
output and the numbers are in '0x' prefixed hexidecimal). And I think I
understand now that you were giving helpful advice on the differences
in to extract the desired output of what I was proposing versus the
patch as is.

> > Interesting idea. Also, I had thought of having an in memory ring-buffer
> > for playing back debug log on a live grub.
> 
> The interesting question is how to play it back as in my experience,
> GRUB usually locks up when I need this. So there is no real way to
> return to the shell so you could play it back again. (On the other hand,
> this would require to synchronously write the logs to disk and not
> buffer them, or you would miss the last few). But probably there are
> other cases where you actually could return to the prompt.

Yes, I've had issues where the issue was due to required modules not
being loaded due to misconfiguration, but it wasn't obvious because the
debug output would flash by and then go back to the menu. So still had
a working grub. But, yes, I think your proposal satisfies more cases
and harder to debug ones, but both have their place (some setups don't
have writable disks at boot).

Glenn

