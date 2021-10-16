Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mbaL5-00054U-EM
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2021 23:26:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56968)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mbaL3-00054M-Jr
 for grub-devel@gnu.org; Fri, 15 Oct 2021 23:26:25 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:41967)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mbaL1-0004V6-Er
 for grub-devel@gnu.org; Fri, 15 Oct 2021 23:26:25 -0400
Received: by mail-qk1-x734.google.com with SMTP id r15so10307446qkp.8
 for <grub-devel@gnu.org>; Fri, 15 Oct 2021 20:26:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=n5t4CXPqm657bgI5KBjcCrIY9cgAvPYcVYhx+/ClxK8=;
 b=2PsZfySYso4J0lemJBw2+zS13qjCf+fFlp2KJ5o3hc5WzEVOq4eERv7I0VkLMAs3eC
 P+EM5A4hwpGyjfY94s8hgs083fPbqf9jaPsfwsNa7b0MnddP6yzCBXunPIrxbAPxgjjS
 5kf5OddLEEceUJXf74BnGYQwLYB9/qhmXVIU0YtVrNaR8ZnrWV9NwL757tt5LxcMgJKh
 8dh8HqUx7yLOfU2A9avudsqzG2XFJsTzLDw1C+jwXBRhtgX+DHa/dRp3LRNRueGQz75w
 grEdg/XWekUAeFvNQt37GTX+K7Dx2WPGrQbpCaR6QAvIl8ZzxHHLat1uEheoBG+rsVZj
 C8sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=n5t4CXPqm657bgI5KBjcCrIY9cgAvPYcVYhx+/ClxK8=;
 b=o7hAl1PHypWMJlMLwOw58y9vpYOh0Cwgt67/PzoIImT0mGeGbNrzQk6NtMEbXtsdWj
 yRKj7b5MKNThf09kVa+rfFlPYF8J0TZgmeFNeqxsx0k8rdNJPPOvqb4tkDKbjpoM+PlI
 pLa/7j4sBWUMDK6mFvClvCAwz/Sn8lIp/O4stxQiCPTi5WRuLZLva6QVTpMK6QhLlIOH
 VpRENCfomaI2mdA4ECoLvYPIVrGfjsvBrBAJ3o7RKMke2xBf5B6pXhReI3Wj7uOoxOFw
 XvhPr23NPszHHw1f0WlnLGSRP/A4Wlzoewk3l5QfpYMPQ84SDeQHCkvnL3y0K5BIKypt
 7tZA==
X-Gm-Message-State: AOAM532YFaR+bhZ6GQTwn/GLLodILc55nEL+Ck9TmRfLQwr8h8cLo9ge
 ilOEuJDZ3ddc2wHqxlu6FNf5EQ==
X-Google-Smtp-Source: ABdhPJydbnx4ZvEDBXpAhOLhYn+cHFzebDsLV2gybW1zNvwM5u2Fi4DOE+f4laUNNSdJEoBgZ8GOBw==
X-Received: by 2002:a37:2f46:: with SMTP id v67mr13029036qkh.474.1634354780878; 
 Fri, 15 Oct 2021 20:26:20 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id c13sm3534937qtw.49.2021.10.15.20.26.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 15 Oct 2021 20:26:20 -0700 (PDT)
Date: Fri, 15 Oct 2021 22:25:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <20211015222557.4a578efe@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgczo6f1oq.fsf@redhat.com>
References: <20211011184843.137930-1-rharwood@redhat.com>
 <20211011184843.137930-3-rharwood@redhat.com>
 <20211012012916.2ebf5e6f@crass-HP-ZBook-15-G2>
 <jlg1r4nzg72.fsf@redhat.com>
 <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
 <jlgczo6f1oq.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Sat, 16 Oct 2021 03:26:26 -0000

On Fri, 15 Oct 2021 16:55:17 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > Robbie Harwood <rharwood@redhat.com> wrote:
> >> Glenn Washburn <development@efficientek.com> writes:
> >> 
> >>> I don't agree with suppressing file:line for debug output. I have
> >>> some changes in the pipeline which will allow selectively disabling
> >>> conditions when also using "debug=all". Suppressing file:line makes
> >>> it harder to figure out where the debug output is coming from to
> >>> find the condition to disable it.
> >> 
> >> Grep for add-symbol-file or /usr/lib/debug etc. will get there.
> >
> > I'm not following. Are you suggesting grepping for "add-symbol-file"
> > in the source? If so, I don't find that an acceptable answer to the
> > sysadmin trying to figure out hwo to disable that log message.
> 
> I don't understand your target audience - they have access to the
> source, but can't search it?  Do I have that right?

No, my target audience is a sysadmin trying to debug why grub is
failing in some way. They might not even be a programmer. But they can
read documentation and make intuitive guesses, but they likely don't
know how to use gdb. Say they are trying to debug an issue, but they
don't know exactly where things are going wrong, but it is reproducible.
This is on a system where all they have is a keyboard and a monitor.
So when the output scrolls off the top of the screen its gone.

They turn on debug=all because they don't know in what conditional(s)
would give them useful debug information. This will spew a lot of debug
messages to the screen, including the messages output by this patch.
The sysadmin may not see anything of value in the output, but will see
lots of messages of no apparent value. It would be nice to using this
output to be able to selectively disable it at runtime.

I forgot to mention that I have another patch that adds the conditional
used to the message to file:line:conditional is prepended. That
combined with a patch that allows selective disabling of debug log
message by conditional, allows the user to iteratively pare down debug
log messages so that the ones of value have a greater likelihood of
being on the limited screen realestate. This would look like, for
example:

  set debug=all,-gdb,-disk,-lexer,-alloc

Now the patch as is does not show the file:line prefix, and wouldn't
show the conditional after my patch. So the user has no way of knowing
what conditional should be used to disable the gdb output. And may
actually be confused because all debug messages are currently prefixed
the file:line, even multiline messages. So the user may thing that the
gdb message is a multiline message that comes from the debug log
message that preceeded it, leading them to disable potentially the
wrong conditional.

So, no, I think it should remain the standard that log messages enabled
via the debug variable always have a file:line prefix.

On the otherhand, since you're able to copy paste, I'm guessing you're
on a serial line or VM and not on in the situation I'm describing. In
which case, without the proposed "\n" modification, having the file:line
prefix is an extremely minor inconvenience (you'll have to find the
start of the add-symbol-file, which won't be at the beginning of the
line). And you can copy-paste, you likely can search that output
anyway. The person in the scenario I describe doesn't have that luxury.

Why do I care? I've been that guy trying to figure out a boot issue
with too much noise in the debug log messages pushing the messages I
needed to see off the screen (and the source wasn't readily available).
And no pager is not always an option if you have hundreds of pages of
log messages to scroll through, it takes forever.

> If so, it seems unlikely that we're going to agree.

I don't think we need to agree (that is for you to agree that the issue
I'm describing is something to be concerned about). However, like I
said, I think we can both be satisfied by not leaving out the file:line
and to prepend "\n" to "add-symbol-file" so that it will start on a new
line. So I'll ask again. Is my proposal an acceptable modification for
the need that you have?

> Be well,
> --Robbie

Cheers,
Glenn

