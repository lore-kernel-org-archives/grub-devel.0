Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLc0a-0002XU-FG
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2021 21:27:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60070)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLc0Y-0002X2-NW
 for grub-devel@gnu.org; Sun, 14 Mar 2021 21:26:58 -0400
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332]:44056)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLc0W-0005Q0-N4
 for grub-devel@gnu.org; Sun, 14 Mar 2021 21:26:58 -0400
Received: by mail-ot1-x332.google.com with SMTP id p24so6292558ota.11
 for <grub-devel@gnu.org>; Sun, 14 Mar 2021 18:26:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=A0bdjpm1BF7WeG6ZnmUAA3en59I1FfKSJIjLDiUFA14=;
 b=sfvi46CJlo+ijZEPjpflTC7OBa1yWAFP7GO83mmaUscCIjB5ZkKGHOof3prFZm/d7k
 jGYLoCw9LhbuTNvKrXM63s/yqxvs4Mdkw/fzqUD2ePfchSCBAxQImIkeWIIYByYelDvG
 tSURkPF+5IRfpWS4iWkniCuNOReSTO/aabOHjnBYgkpt1muhMMf2iVeZhlO7Qzytm803
 lz8Vmq0zYYKGlKkQVsw4MbcBX0jNB/9ymtLpcixpU3VJKiHeE+BS+5p/o2pND5Z1JcBs
 2LGYuNruS8KCpEYNr4RCYuIJb7PT7ecDfhkh2ZmEj0ErVKbp9FHeDLA69MOcXEBDs48o
 IlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=A0bdjpm1BF7WeG6ZnmUAA3en59I1FfKSJIjLDiUFA14=;
 b=ai/BdcRn+Z+4nUzbgihMHCXblIPQGGmbXjMFThq3t9/nRt57KLAJP5A2GLKducAgrG
 D757zX0ZljG6kRxgD8SB+R2bAUyJAfS6/Dp2ynK2Ov7+r+qm7zxY184GL/bSSYjXtA4j
 d9CO3QjoFpLWAfWS3uFQeEt18Ny201/orbf42tOHJDXG+I59AMk/LoPoXIhlmk1AGoWF
 XnbRj3G8Cl/1XIP/wEMKrM43caxSWQ8mS1SDU+KLR1o/xCLpvs2hh+8jh5MY1phyX9Sz
 AFG9lbBV0UPAXNUROY1bwoxgi96XQ0lkS+ePXg0tWjkXveueLbyTyX2RiEbY/a+f3Dku
 ySNQ==
X-Gm-Message-State: AOAM532Hc1cOk30osd8rZpaJOEFe33O6qxFQxnlVKEeGcVxcQD+TPquX
 Vr0qKCFg+mzxB5KEIlnNY+gEmw==
X-Google-Smtp-Source: ABdhPJyXdzFzy6y946k+HUC57/ZcsZ/bNh7Ym1eD9J0fpFnDY8sl8cy27pct8vcsTWkJMF4Ko2Az5w==
X-Received: by 2002:a05:6830:17d0:: with SMTP id
 p16mr11986660ota.127.1615771615204; 
 Sun, 14 Mar 2021 18:26:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:50f4:438b:7680:95a3])
 by smtp.gmail.com with ESMTPSA id e82sm6470952oob.37.2021.03.14.18.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Mar 2021 18:26:55 -0700 (PDT)
Date: Sun, 14 Mar 2021 20:26:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH] grub-mkpasswd-pbkdf2: Simplify the main function
 implementation
Message-ID: <20210314202648.167be00f@crass-HP-ZBook-15-G2>
In-Reply-To: <48c2f315-c124-123f-4350-16e6e068e545@linux.alibaba.com>
References: <20201118065842.32049-1-tianjia.zhang@linux.alibaba.com>
 <48c2f315-c124-123f-4350-16e6e068e545@linux.alibaba.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::332;
 envelope-from=development@efficientek.com; helo=mail-ot1-x332.google.com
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
X-List-Received-Date: Mon, 15 Mar 2021 01:26:59 -0000

On Sun, 14 Mar 2021 19:09:36 +0800
Tianjia Zhang <tianjia.zhang@linux.alibaba.com> wrote:

> ping.
> 
> Thanks,
> Tianjia
> 
> On 11/18/20 2:58 PM, Tianjia Zhang wrote:
> > Allocate memory if needed, while saving the corresponding release
> > operation, reducing the amount of code and code complexity.
> > 
> > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> > ---
> >   util/grub-mkpasswd-pbkdf2.c | 20 +++++---------------
> >   1 file changed, 5 insertions(+), 15 deletions(-)
> > 
> > diff --git a/util/grub-mkpasswd-pbkdf2.c
> > b/util/grub-mkpasswd-pbkdf2.c index 5805f3c10..cd7943df6 100644
> > --- a/util/grub-mkpasswd-pbkdf2.c
> > +++ b/util/grub-mkpasswd-pbkdf2.c
> > @@ -132,35 +132,25 @@ main (int argc, char *argv[])
> >         fprintf (stderr, "%s", _("Error in parsing command line
> > arguments\n")); exit(1);
> >       }
> > -
> > -  buf = xmalloc (arguments.buflen);
> > -  salt = xmalloc (arguments.saltlen);
> >     
> >     printf ("%s", _("Enter password: "));
> >     if (!grub_password_get (pass1, GRUB_AUTH_MAX_PASSLEN))
> > -    {
> > -      free (buf);
> > -      free (salt);
> > -      grub_util_error ("%s", _("failure to read password"));
> > -    }
> > +    grub_util_error ("%s", _("failure to read password"));
> >     printf ("%s", _("Reenter password: "));
> >     if (!grub_password_get (pass2, GRUB_AUTH_MAX_PASSLEN))
> > -    {
> > -      free (buf);
> > -      free (salt);
> > -      grub_util_error ("%s", _("failure to read password"));
> > -    }
> > +    grub_util_error ("%s", _("failure to read password"));
> >   
> >     if (strcmp (pass1, pass2) != 0)
> >       {
> >         memset (pass1, 0, sizeof (pass1));
> >         memset (pass2, 0, sizeof (pass2));
> > -      free (buf);
> > -      free (salt);
> >         grub_util_error ("%s", _("passwords don't match"));
> >       }
> >     memset (pass2, 0, sizeof (pass2));
> >   
> > +  buf = xmalloc (arguments.buflen);
> > +  salt = xmalloc (arguments.saltlen);
> > +
> >     if (grub_get_random (salt, arguments.saltlen))
> >       {
> >         memset (pass1, 0, sizeof (pass1));
> > 

LGTM. I wonder if there's some conventions as with local variable
declaration, where we try to have memory allocation near the beginning
of the function as a kind of "declaration" that this should be freed
before leaving the function.

  Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

