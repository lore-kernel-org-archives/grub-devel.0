Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcx6x-0003oO-ER
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 17:57:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55838)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcx6v-0003oD-BG
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:57:29 -0400
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:39677)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcx6p-0004iG-1v
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:57:28 -0400
Received: by mail-qk1-x733.google.com with SMTP id 77so1387115qkh.6
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 14:57:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=NRT09clhthGY7yHCM1qVmAC/mpceOcVQPX0Fg3Wx3J8=;
 b=GyZoenbpiCFAvB86RYN2Zv45TY98TETEf8RznxndGpgB+XYE/3GGtb35yApNc0z5vM
 yytPHMAIExYvrnaz9hwlQRVgSht7bES1VK7b2RaHjyFrwsdHnU43aLQUaJc3gbn7/yti
 ZO0wUDHQ7ZKw77PhhV/715f6XeqMZ8jFVOoKzKLqRT+Jg5IpfPYIZMrslpbTYocVqbbL
 dmH48b3HYGAyZAqaIiWToeC2r41/LLKUc1Is60GkFhX5bxfiZf1C4r3VSqzO6Ih8cS26
 26Jvny39jxvQ9Tt0Ychatsm0D0DxrHr3SkMTrvBoJI0wT10YV8Lc2YsOMiR+VgBT8H+Q
 pDew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=NRT09clhthGY7yHCM1qVmAC/mpceOcVQPX0Fg3Wx3J8=;
 b=VGkA6ITEAGDSep6LjwXTcO3lN7b7x6Njq7Glea5AERsHG0zyCtP28GpNxWB/dDp74M
 qob9RfWmvZPtk58E0YSvog+WF/uFamYnmUpPKWkYX6Z/QGAFv/P02J/6tof8SUjL89C1
 Cv2HcpyXroP1Z9+nHsd9LOWkXBYgs8sPjCZJGhordfwwYLqenEQ+k1eNYvq9/ZKlTBuH
 fajlyJP52Nl8hJJiI1yumTUhruiNaw4AOPKbiP3n6pgB8IWMiXp3PGGE1MPHZ+tdoIvp
 Em4IcHjpaML0jH72Xe7Ymacfox2P3ldZl1xV91vaLeoWsZO2NGs3mQwM4ZUoCD/CA7cV
 XtgQ==
X-Gm-Message-State: AOAM5329RmOqlnPLiRfsfp0b9PrPW3TYWDq52hEqgdBNqTzd5MOAdVZS
 T75lHlXE13sKNQXUA/FcAwX7Dg==
X-Google-Smtp-Source: ABdhPJw85Chib0MZQh+Ez1uZ7ECuVc00p557TwrlvSJggJEL/trX+QEyYryGJjX0el7+YmPy+K7mwA==
X-Received: by 2002:a05:620a:46aa:: with SMTP id
 bq42mr2221309qkb.291.1634680641682; 
 Tue, 19 Oct 2021 14:57:21 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id d6sm153096qkj.11.2021.10.19.14.57.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 14:57:21 -0700 (PDT)
Date: Tue, 19 Oct 2021 16:57:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <20211019165709.2ac6511d@crass-HP-ZBook-15-G2>
In-Reply-To: <jlglf2o67tg.fsf@redhat.com>
References: <20211011184843.137930-1-rharwood@redhat.com>
 <20211011184843.137930-3-rharwood@redhat.com>
 <20211012012916.2ebf5e6f@crass-HP-ZBook-15-G2>
 <jlg1r4nzg72.fsf@redhat.com>
 <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
 <jlgczo6f1oq.fsf@redhat.com>
 <20211015222557.4a578efe@crass-HP-ZBook-15-G2>
 <jlglf2o67tg.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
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
X-List-Received-Date: Tue, 19 Oct 2021 21:57:29 -0000

On Tue, 19 Oct 2021 17:08:59 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > I don't think we need to agree (that is for you to agree that the issue
> > I'm describing is something to be concerned about). However, like I
> > said, I think we can both be satisfied by not leaving out the file:line
> > and to prepend "\n" to "add-symbol-file" so that it will start on a new
> > line. So I'll ask again. Is my proposal an acceptable modification for
> > the need that you have?
> 
> No, this is what I was trying to explain.  There's one add-symbol-file
> line per module.  If there's no file:line, you get something like this:
> 
>     add-symbol-file ...
>     add-symbol-file ...
>     add-symbol-file ...
> 
> This can be directly pasted into gdb.

Thank you for clarifying that for me. Technically the patch prints a
multiline debug message, so you don't get one line per module. However,
I see that doesn't matter for your use case because the line
continuation makes it appear as one line in gdb.

> 
> Your proposal results in something like:
> 
>     dl.c:694:
>     add-symbol-file ...
>     dl.c:694:
>     add-symbol-file ...
>     dl.c:694:
>     add-symbol-file ...
> 
> You can't easily copy-paste that into gdb.  It needs to be processed to
> remove the file:line stuff.

Ok, I see now why removing the prefix is important for you. And my
objection still stands. At worst just copy into a file and run grep -v
or sed. There have been alternatives proposed on this thread which may
be preferable.

Glenn

