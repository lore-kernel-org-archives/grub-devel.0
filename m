Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJGsb-00085r-6d
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2023 13:10:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJGsY-00085a-Fg
 for grub-devel@gnu.org; Tue, 11 Jul 2023 13:10:22 -0400
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJGsS-0003ml-Gy
 for grub-devel@gnu.org; Tue, 11 Jul 2023 13:10:21 -0400
Received: by mail-vs1-xe34.google.com with SMTP id
 ada2fe7eead31-440d1ba5662so1575072137.2
 for <grub-devel@gnu.org>; Tue, 11 Jul 2023 10:10:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689095415;
 x=1691687415; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=qP6QvhcGT+y3bDhTYs2fQHBelzwyirGpLvSuLkKUWKY=;
 b=iaDYDI9d/SEu4At82qO2J6K+UbE4Vu05rkm+EkTWoCp1W6Kneado/svy1MH2aWDh35
 w5QFrZcdALeG3dFRlpZL87LiMIPG+a5HK+b/CN9jcIKN/qxyfxCFBrj2uRisDvX0UJgR
 dZoJa3xEF7ApdCcqttCKXY3KIrDZI/d4RZyr9a+EzIbdeEtqQPN586XhBsvZSu3eukZA
 ef2bkvlhRV0KLAzucfzl9ITrV15iVPhK6vvw4FNVBmH5W+nyvBTzwSsaYSlVKOtY2Iba
 CgtMP14HHLBBlo6lIHNRVUtvtmdTNOKNJLQGnVx3/PxsT2zNHAqE6ZaEcX7AIEvAgbcY
 G0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689095415; x=1691687415;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qP6QvhcGT+y3bDhTYs2fQHBelzwyirGpLvSuLkKUWKY=;
 b=GKUglVzgKe24q+mmkr0J5KCWpdah4vr63RLh48RHnHf5Zb/krd+eORDAMa0OdU3xMA
 SUuB5LgxDiWpeQUtdKlt76dr4mkkeBiAn440VQpoYlEXZiGz5GS7h0/qPoqkcJ+PfaSi
 r6Ss9oaubzoqSqLZagYl3zgKK30RIas5EGVplohV+7WfAojNtobY5L9m8ZPmqEHFNC4R
 eKF68Y++78Tlqpo8AO/YJeLw8xrN/Rf0b2bYr7nxHkisr+gz9TEmOH+7rvh1l+x19gAR
 UDQMNqtgeJQdbzx/K52FuH9z2eowElezky5iW1JVeJ/aqqwfvMkHmjBY8esc+sSjcoUX
 18vg==
X-Gm-Message-State: ABy/qLa/VTg7XtLoQUbGWT7vwEMjcVmq7K8FiyyoIw5XdAXStPEvx1zy
 liGrQ6kP1xVU8OOXfIL3a1AeCA5mKndYRBm+IBw=
X-Google-Smtp-Source: APBJJlGrxRzYR/3CJ4yhSQSkkrLLquskkyofM2cLk9A7d9Zmu3yUm7apEyE25MlUmv5ReYFJNRtN+Q==
X-Received: by 2002:a05:6102:3030:b0:443:85fa:32dc with SMTP id
 v16-20020a056102303000b0044385fa32dcmr5203508vsa.7.1689095415194; 
 Tue, 11 Jul 2023 10:10:15 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 q2-20020ab04a02000000b004089cee1d28sm271401uae.1.2023.07.11.10.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 11 Jul 2023 10:10:14 -0700 (PDT)
Date: Tue, 11 Jul 2023 12:10:08 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3] docs: Add missing assumption
Message-ID: <20230711121008.387d5846@crass-HP-ZBook-15-G2>
In-Reply-To: <ZKzN4mrRY6wcr9IM@dj3ntoo>
References: <20230710171448.1450168-1-development@efficientek.com>
 <ZKzN4mrRY6wcr9IM@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe34.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 11 Jul 2023 17:10:22 -0000

On Mon, 10 Jul 2023 22:34:58 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> On Mon, Jul 10, 2023 at 12:14:48 -0500, Glenn Washburn wrote:
> > Also reword a prior sentence to be more clear.
> > 
> > Fixes: 5a3d2b4742df (docs: Add debugging chapter to development documentation)
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > v3: Fix rebase merge error (scripts -> script)
> > v2: rebase
> > ---
> >  docs/grub-dev.texi | 7 ++++---
> >  1 file changed, 4 insertions(+), 3 deletions(-)
> > 
> > diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> > index 0834ca562ad6..f7c944dc9e20 100644
> > --- a/docs/grub-dev.texi
> > +++ b/docs/grub-dev.texi
> > @@ -660,10 +660,11 @@ GDB is started from the @file{grub-core} directory in the GRUB2 build
> >  directory. GRUB2 developers have made this more simple by including a GDB
> >  script which does much of the setup. This file is at @file{grub-core/gdb_grub}
> >  in the build directory and is also installed via @command{make install}.
> > -If not building GRUB, the distribution may have a package which installs
> > +When using a pre-built GRUB, the distribution may have a package which installs
> >  this GDB script along with debug symbol binaries, such as Debian's
> > -@samp{grub-pc-dbg} package. The GDB script is intended to be used
> > -like so, assuming:
> > +@samp{grub-pc-dbg} package. The GDB script is intended to by used
> 
> Aw man, it seems to have picked up the original "by" which was changed
> to "be". Looking back at v2 it was there as well, but I only commented
> on the "script/scripts" portion. My bad on that.
> 
> Thanks for putting up with all these tiny changes. I've made sure to
> read over it multiple times. The next one should be the final one.

Thanks for the sharp eye. I should have caught that also, but wasn't
looking.

Glenn

> 
> - Oskari
> 
> > +like so, assuming that @samp{/path/to/script} is the path to the directory
> > +containing the gdb_grub script and debug symbol files:
> >  
> >  @example
> >  cd $(dirname /path/to/script/gdb_grub)
> > -- 
> > 2.34.1
> > 

