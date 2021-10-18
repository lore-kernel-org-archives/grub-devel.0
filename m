Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcZGg-000212-Qx
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2021 16:29:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34736)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcZGf-00020o-5z
 for grub-devel@gnu.org; Mon, 18 Oct 2021 16:29:57 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a]:44844)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcZGd-00057k-0g
 for grub-devel@gnu.org; Mon, 18 Oct 2021 16:29:56 -0400
Received: by mail-qt1-x82a.google.com with SMTP id c28so16397154qtv.11
 for <grub-devel@gnu.org>; Mon, 18 Oct 2021 13:29:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/UqNBa3XmleAU8yNWuE4oEU0ONXFa0iCc9HOZ9R3YEA=;
 b=N7mJlBUUauodb2V5gm+Oov//mg8BgiCBQW2PY3Z389NP0O6ENHdzoRTZLEJwoMSwJx
 O0zDeOKlVJJUOpuWsbXZrn8kLXNUO2K1YQk/SnRjGjz8CCuUF4uLk7ogyhKC6Qcm7ebS
 2KhK5oHzwhktUMlv6VBrD+8e/BtJLw9iXvfvOp0rOkFwVj3L+Z5P2E2bWJOKJ9FRwA6P
 ITxeDWQkguBPI4Z8qh3iBf0y+UiDtrVgAnF22hYNca87P8yiFwrbhYm8YjdyNV9ZCFsi
 wiBVVNvEAfG5S2eUEOBkDRKign7bmyV1wHZXe79rta5gyiQCEwxWiJfs5wyUru7buYoG
 htxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/UqNBa3XmleAU8yNWuE4oEU0ONXFa0iCc9HOZ9R3YEA=;
 b=JrYusF/5/TbIrL1z+XAoT60q3yOqhxUxAiQbQG/bZdjEcrr/7KcyDXQ5i1023kXHJJ
 qEHll1/pkL+nWc/2lte3j7evNSF7iKkxwVnukPgxL0Ky+nNI6ADUUcKjMR9D6W632mql
 zR2NiPyu+ACYrGZpWesoJmOXrKAHhM2kpDqaV5d7YmG90orC35igoPmHePQFr02JMW80
 UxC/TVqf/zRI3P4P5PR6A/1TdIIJFSDYA7H97lwotbBVsLE3dSEIKj/Jmtu75ZSLj9jt
 L6H4kvipQ1udg2k+n63nNBnscY7EX7fhjKOutDjUQ6Od5dHg8c6S0YacHJvQL8zbK8x9
 l34g==
X-Gm-Message-State: AOAM532G8pHLRQj1cdN9hyMB9988mqRdnmJWaPDP6A78zebrBfM56SNT
 3iAfmTTAfVXwNUSQGZtxyjJg5w==
X-Google-Smtp-Source: ABdhPJyX7H5N8bC5fqcJM0v8VAb1sqqVSQX+iWC04IeNNSNKULVyGl6Xcydqozlhcff1ld0vsXPwmw==
X-Received: by 2002:a05:622a:1cf:: with SMTP id
 t15mr13865756qtw.177.1634588993404; 
 Mon, 18 Oct 2021 13:29:53 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id h125sm7007446qkc.29.2021.10.18.13.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 18 Oct 2021 13:29:53 -0700 (PDT)
Date: Mon, 18 Oct 2021 15:29:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: grub-devel@gnu.org, rharwood@redhat.com
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <20211018152932.116034f5@crass-HP-ZBook-15-G2>
In-Reply-To: <4843ae84-c53c-cc25-0f51-5f8c98580c30@gmx.de>
References: <4843ae84-c53c-cc25-0f51-5f8c98580c30@gmx.de>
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
X-List-Received-Date: Mon, 18 Oct 2021 20:29:57 -0000

On Sat, 16 Oct 2021 19:48:45 +0200
Michael Schierl <schierlm@gmx.de> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> > Robbie Harwood <rharwood@redhat.com> wrote:
> >
> > They turn on debug=all because they don't know in what conditional(s)
> > would give them useful debug information. This will spew a lot of debug
> > messages to the screen, including the messages output by this patch.
> 
> BTDT.
> 
> > message by conditional, allows the user to iteratively pare down debug
> > log messages so that the ones of value have a greater likelihood of
> > being on the limited screen realestate. This would look like, for
> > example:
> >
> >   set debug=all,-gdb,-disk,-lexer,-alloc
> 
> I would second that.

Great, I'm not the only one. I'll see about submitting that patch
sooner than later then.

> > Now the patch as is does not show the file:line prefix, and wouldn't
> > show the conditional after my patch. So the user has no way of knowing
> > what conditional should be used to disable the gdb output.
> 
> In fact, is there even a sensible scenario where having these messages
> included when debug=all is set? I generally use debug=all to get some
> first idea about which driver/device may be causing the boot failure,
> and module load addresses will never help with that.
> 
> Maybe do not trigger this message on debug=all, or use a completely
> different environment variable?

I can't say I'm a fan of another special variable, but I'd also be fine
with that route. Another route might be a (proc) file, eg. "/gsyms",
which outputs add-symbol-file lines for all loaded modules. This could
be put in its own module, eg. gdb-syms, which would address the
increasing the core image size concern below.

> 
> I am also unaware how exactly to debug grub in gdb on various platforms,
> do you need special build flags for it? If yes, this functionality could
> be limited to that build flags. Especially since if I did not miss
> anything, this patch only provides value for efi platform (in an obscure
> edge case, from my point of view), yet increases core image size for all
> platforms.
> 
> > On the otherhand, since you're able to copy paste, I'm guessing you're
> > on a serial line or VM and not on in the situation I'm describing. In
> > which case, without the proposed "\n" modification, having the file:line
> > prefix is an extremely minor inconvenience (you'll have to find the
> > start of the add-symbol-file, which won't be at the beginning of the
> > line). And you can copy-paste, you likely can search that output
> > anyway.
> 
> I presume that typical GRUB loads will load dozens of modules, resulting
> in dozens of debug outputs, which may often end up on adjacent lines. In
> case of a line prefix, you would need to use sed (or some block editor
> features) to get rid of the prefixes. In case of a newline after the
> debug message, one would need to use grep (or remove every second line
> from the output).

If I understand this correctly, you're thinking I'm talking about
*appending* a new line to the debug message. I'm talking about
*prepending*. So we're on the same page, the entire message is
formatted currently as "file:line:<debug message>".

I'm not sure I understand the last sentence, the debug message as
proposed in the patch is already a multi-line message.

> > Why do I care? I've been that guy trying to figure out a boot issue
> > with too much noise in the debug log messages pushing the messages I
> > needed to see off the screen (and the source wasn't readily available).
> > And no pager is not always an option if you have hundreds of pages of
> > log messages to scroll through, it takes forever.
> 
> As I have been in the same situation before, too, I second that. I would
> also like a feature so that debug messages (or all output) get spewn
> into a file (overwriting existing bytes similar to how grub_env works,
> acting like a ring buffer on the file). So you could boot some recovery
> envionment to create a sufficiently large file, set debug=all, let debug
> logs write into that file, and then analyze them after another reboot
> into said environment. Or when GRUB is booted from a USB key, the file
> can be created/analyzed on another machine.

Interesting idea. Also, I had thought of having an in memory ring-buffer
for playing back debug log on a live grub.

> 
> This may not help if nothing boots on that machine, but in my experience
> there is either some non-Linux operating system already installed on
> that machine that fails to boot Linux from GRUB, or at least a recovery
> environment from another OS can be booted.
> 
> > I don't think we need to agree (that is for you to agree that the issue
> > I'm describing is something to be concerned about). However, like I
> > said, I think we can both be satisfied by not leaving out the file:line
> > and to prepend "\n" to "add-symbol-file" so that it will start on a new
> > line. So I'll ask again. Is my proposal an acceptable modification for
> > the need that you have?
> 
> Another way (if possible, I don't know GRUB internals enough) would be
> to provide a module similar to lsmod that shows this output for all
> loaded modules. Users could load it if they want to use gdb and invoke
> it during their debug session. Then copy&paste the output in one single
> block.

That's another idea, a "get-gdb-symbol-file" command.

Glenn

