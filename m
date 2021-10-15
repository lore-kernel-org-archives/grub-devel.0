Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mbTlM-0002L2-5P
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2021 16:25:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33182)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mbTlK-0002Ku-TQ
 for grub-devel@gnu.org; Fri, 15 Oct 2021 16:25:06 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:39763)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mbTlI-0008NQ-9B
 for grub-devel@gnu.org; Fri, 15 Oct 2021 16:25:06 -0400
Received: by mail-qt1-x836.google.com with SMTP id i1so9891869qtr.6
 for <grub-devel@gnu.org>; Fri, 15 Oct 2021 13:25:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Pvjw14svn0duApKyD77fTGA/73IyGNwYpVFQcwis9mw=;
 b=c1MrMktnhOErA8CunKzbYMNlKjt86lJXbR/F0OMVixUJKJpltAmkE9zkLY09cFcMOb
 t9Zi5xmsExS7ZZL6Myn6wopbypFwNCFvKX+VX6mNVhAfNXRZQn944ejyaGwARLNOlGKa
 QUpaDKleibmw3PzflfaRwxenkg4SlZR6mU6JmE1caTVPU0u6BOa4HgeXrpuOG/sPdYt1
 F7cx5HsIUDaHNLCGfLG8ELoMbSZJYRQdvxhL25B7XG4sTJfXtltHUp27976Zrl+03cUx
 lUdSyvlkG0r3OJJ6/9iR9e6yLH4WL/5Qxv7nRSGqF6GbELAnJImndU985epVzk/rqlXj
 irdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Pvjw14svn0duApKyD77fTGA/73IyGNwYpVFQcwis9mw=;
 b=y3lbYLJPJMueflv6CIhSL1CKgFHi1psJnYoTepOjXbqv/cyAPZq3UEtMMPXxW4s9bC
 5kWSmVBmpcOmQ9fyZA39JaDYfoMPzpz7OgtwrrUy7QdlQxzmmr0KMUJIqDMPTbK5yXQU
 zxxyzL6s/8J9yJlgQm9KLt6l3cfQL0OzpFTu+SBSeRpRmuk4LLTpYp4+pSODZFw+ncbq
 Uo6E9W9wvmkJSudX3ptN4TtzgQCt+h09I33RbNlo2DrqH6UKOD9Wu19mQXuG6Gakc9XG
 /9wCgVBsyPhGv7Zph1jhM0uCxJZu55cLvFjR4cBR/fF9cGsb7WNO5ZLEczHNt48+eVkW
 okqQ==
X-Gm-Message-State: AOAM530Pij8wA+5n+lao05s9ztfFHhEilEXRMb2p1T+/WuywmDJVcmz4
 P15Nad3J24GyjKyrBmFkmNCySw==
X-Google-Smtp-Source: ABdhPJxbPEEHNrI+fFbUFlFpTFYofQtSx0sIZV/s2IkJIZLzU+EgSK2gtYNEynDmFcll43N3YGPG0A==
X-Received: by 2002:a05:622a:34b:: with SMTP id
 r11mr14905966qtw.49.1634329502929; 
 Fri, 15 Oct 2021 13:25:02 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 125sm3080802qkf.95.2021.10.15.13.25.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 15 Oct 2021 13:25:02 -0700 (PDT)
Date: Fri, 15 Oct 2021 15:24:55 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
In-Reply-To: <jlg1r4nzg72.fsf@redhat.com>
References: <20211011184843.137930-1-rharwood@redhat.com>
 <20211011184843.137930-3-rharwood@redhat.com>
 <20211012012916.2ebf5e6f@crass-HP-ZBook-15-G2>
 <jlg1r4nzg72.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
X-List-Received-Date: Fri, 15 Oct 2021 20:25:07 -0000

On Thu, 14 Oct 2021 13:09:21 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > I don't agree with suppressing file:line for debug output. I have some
> > changes in the pipeline which will allow selectively disabling
> > conditions when also using "debug=all". Suppressing file:line makes it
> > harder to figure out where the debug output is coming from to find the
> > condition to disable it.
> 
> Grep for add-symbol-file or /usr/lib/debug etc. will get there.

I'm not following. Are you suggesting grepping for "add-symbol-file" in
the source? If so, I don't find that an acceptable answer to the
sysadmin trying to figure out hwo to disable that log message.

> > I think solution that we both might find agree able is to prepend "\n"
> > to your format string. That way "add-symbol-file" will still start on
> > a new-line, which seems to be what you're after.
> 
> During a boot with this enabled, you don't get just one line - you get
> one for each module (plus the initial one for kernel.exec).  So if
> nothing intersperses, you can do `set confirm off`, then copy/paste the
> block.

Yes I understood this is per module, and I'm also confused here as to
why this is your response because it doesn't address what its supposedly
responding to. You're just talking about how to use the functionality
that this patch provides. With the change that I suggest the actions in
your response would be the same.

> Be well,
> --Robbie

Glenn

