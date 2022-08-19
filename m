Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPADr-0001zR-AR
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 18:12:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPADq-0001yq-Bz
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:12:10 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:36457)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPADo-00051u-FM
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:12:10 -0400
Received: by mail-qt1-x836.google.com with SMTP id h21so4352260qta.3
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:12:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=vKO/q42n2k/iWjvs6FQA5Gc2VWp7jcDRjjLyP4PPyyE=;
 b=kR/fUWI+8VABRCEY+S770sHUryiMgBhNtRSmn1gvS6jI9gPp6H8ErkYnDzfbddoRHd
 kn3yhS0HbjYRDOcU9BU1arFgrwXQlL8BHq7hiPt0g4t8rB3N005pskUpUjY7/BXen9MY
 U3dxx8ipGrQ+xIkTmKTqZEvQkPwXuDbrO0AAGhK1udH8D2GeF3iAeSjJQpsftyv7uRTY
 H7qdvGrU8pr2JW0IH1GZ7FYQHbO/BwApGfOa9i5kNftVRw+i6azScwWnjpJe8YdFhHq2
 g4oVO7t5XxGjOoyFIaCa/V6Ghc/4SOYCz6igmRkDQUHXatP/7GltbubZZoMh5paX4O9e
 CpDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=vKO/q42n2k/iWjvs6FQA5Gc2VWp7jcDRjjLyP4PPyyE=;
 b=emJLw5TGVzr24blXTGyzWOWp8g7Fcn+lZ3cldlP0ms1zB73bpxbZzT6fS91qNSgH1V
 zSku1HvHfBD9stmYiw/ElANijwcddcNYmF16PbRszzOmIRoVg8kSOGPuw63n/F/Alxvi
 fB5HcxMwaZuzmNB1nk0BFhZJcZV6ULZqDeowuHHUY27Fmp8PxKIVUcJelRuT4uy3Itpf
 r7xoPUt7N1Czx+M88fqpcFuSOdx63Vqmckb0RNrwMOiM/ezbbD4VM5vT5JR/cyMnHMHb
 qzPMz5Rbfu62mMH7QF3rxtuMZDqiExhNnGehtFG5Rhah1fD/pJrW01hNM/3DaWNuFloP
 2aPA==
X-Gm-Message-State: ACgBeo0OoBzxRcfMp1bbD7IqFfGdF77dijHzL+VNYME7D3PkGWBMkjCV
 hWcCrGZnYWTqQ5PRT3A70FgeJe50uJkRUg==
X-Google-Smtp-Source: AA6agR7WnKAxSVFaLfyTCK2kJ6kTaDoPU20WowrYot7AtP3Gx7zbSd9hpGeI1uRhZxf6Keub6woSYw==
X-Received: by 2002:ac8:5981:0:b0:344:789e:20d6 with SMTP id
 e1-20020ac85981000000b00344789e20d6mr8220056qte.213.1660947126824; 
 Fri, 19 Aug 2022 15:12:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 j20-20020a05620a411400b006b9a24dc9d7sm4535882qko.7.2022.08.19.15.12.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Aug 2022 15:12:06 -0700 (PDT)
Date: Fri, 19 Aug 2022 17:11:56 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-core/kern/corecmd: Quote variable values when
 displayed by the set command
Message-ID: <20220819171156.517b7b85@crass-HP-ZBook-15-G2>
In-Reply-To: <20220819140303.dlsmwwh2ybuqkp6b@tomti.i.net-space.pl>
References: <20220816202253.258771-1-development@efficientek.com>
 <20220819140303.dlsmwwh2ybuqkp6b@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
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
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 19 Aug 2022 22:12:10 -0000

On Fri, 19 Aug 2022 16:03:03 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Aug 16, 2022 at 03:22:53PM -0500, Glenn Washburn wrote:
> > Variable values may contain spaces at the end or newlines. However, when
> > displayed without quotes this is not obvious and can lead to confusion as
> > to the actual contents of variables.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> ... but I have strange feeling I should wait a bit before merging it.
> 
> Anyway, if I do not hear any objections I will take this patch...

So I have noticed that this patch can be improved. There are some
variables whose value is a null pointer, not a pointer to the empty
string. Before this patch, such a variable would be displayed as
'var=(null)', with this patch it gets displayed as 'var="(null)"'. I
think this patch should instead print 'var=""'. Does this sound good
for a v2?

Glenn

> 
> > ---
> >  grub-core/kern/corecmd.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/corecmd.c b/grub-core/kern/corecmd.c
> > index fc54f43f2..ac976e4c6 100644
> > --- a/grub-core/kern/corecmd.c
> > +++ b/grub-core/kern/corecmd.c
> > @@ -40,7 +40,7 @@ grub_core_cmd_set (struct grub_command *cmd __attribute__ ((unused)),
> >      {
> >        struct grub_env_var *env;
> >        FOR_SORTED_ENV (env)
> > -	grub_printf ("%s=%s\n", env->name, grub_env_get (env->name));
> > +	grub_printf ("%s=\"%s\"\n", env->name, grub_env_get (env->name));
> >        return 0;
> >      }
> 
> Daniel

