Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQELW-0001MQ-RS
	for mharc-grub-devel@gnu.org; Mon, 22 Aug 2022 16:48:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39788)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oQELS-0001KS-ER
 for grub-devel@gnu.org; Mon, 22 Aug 2022 16:48:26 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730]:41922)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oQELP-00074U-EQ
 for grub-devel@gnu.org; Mon, 22 Aug 2022 16:48:26 -0400
Received: by mail-qk1-x730.google.com with SMTP id w18so8851869qki.8
 for <grub-devel@gnu.org>; Mon, 22 Aug 2022 13:48:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=fRyDIU/GZPPrKrnq/+HLJ6qhX2M7DrFcO/DwOh2beYY=;
 b=x3Q1iZN56w73TzCxTlCWQ7GywZ/Vs8GEC0cHn/PWVEu0UUxnUZTYmt+DMNzY4Nu/JA
 /aFaJfRutRTuZmWa0sHjifWht6wew6bvYAFDMgSN0YfeVe4cDgp3EAGeXW7lWnNqaPe1
 ARevjTGVffG0EdA6+mQzkEG1wNWWrpCdW2IrnIUTxBDKitDCz+sBTp6SUHjVnwq0onxj
 peO3QvkVWlGxwjv7prA6g6XL4W0zWaPNwgDiMbJotpDTINhDxvxdDw0mG79virA66aFd
 oK5W/mJVUcesBL8AmazZRKSgYMZyvIXhfT3taJFH2d1zxURHg39C8/LJ7z3lnOGSnW2W
 /d7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=fRyDIU/GZPPrKrnq/+HLJ6qhX2M7DrFcO/DwOh2beYY=;
 b=YzbBttY9sXbYL4rYJKoQ8waDqoOBCXBRIv4ujLQpn5wzbhACWJtrDVkRr5elPUTPzO
 cFBRow8D5OHBbs5dScecipcolRMOrA5bx5DRPOccaVEVJ68VUr62luF86bUflWxprFV8
 rW/VGmzg8J5Dv31i1tnej2+wUoq6LtWTU/yPYO802Z73Htb3UvztWjPEXXGvaqFbjTtD
 6KcV+3PKhpyxTMgzxiPL2D0Vg3zdIL21E/sgXNkqXlLB8bkQS3DY7nABtwossfonjFyA
 ruvdsg2PCcsXAbR4tohyum5VJsFjlNE52+bbaORDEwc/IWeA4IvujGEt5DU31v5hX5Xw
 I+Xg==
X-Gm-Message-State: ACgBeo28nKil9DLxLLVoA8Vea5gGn4uO2aYhyjF0ek9WiZjbHv1xQMNC
 hTp3ZQBReFiOYs5n3st5l3yDnXbrIi41iQ==
X-Google-Smtp-Source: AA6agR6nHF9/k63ZaeGuh+iLMxRk8eqmN+S4mdTrP81oJA2pTrsmuRGm1QuzAqa/AwS/Al1TEPGtXA==
X-Received: by 2002:a37:bb04:0:b0:6b8:f051:924b with SMTP id
 l4-20020a37bb04000000b006b8f051924bmr13695666qkf.32.1661201300240; 
 Mon, 22 Aug 2022 13:48:20 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 cf17-20020a05622a401100b0034358bfc3c8sm9584211qtb.67.2022.08.22.13.48.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 22 Aug 2022 13:48:19 -0700 (PDT)
Date: Mon, 22 Aug 2022 15:48:16 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-core/kern/corecmd: Quote variable values when
 displayed by the set command
Message-ID: <20220822154816.72200b70@crass-HP-ZBook-15-G2>
In-Reply-To: <20220819230735.6ys2fdnaagvrwgsw@tomti.i.net-space.pl>
References: <20220819223824.421556-1-development@efficientek.com>
 <20220819230735.6ys2fdnaagvrwgsw@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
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
X-List-Received-Date: Mon, 22 Aug 2022 20:48:28 -0000

On Sat, 20 Aug 2022 01:07:35 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Aug 19, 2022 at 05:38:24PM -0500, Glenn Washburn wrote:
> > Variable values may contain spaces at the end or newlines. However, when
> > displayed without quotes this is not obvious and can lead to confusion as
> > to the actual contents of variables. Also for some variables grub_env_get()
> > returns a NULL pointer instead of a pointer to an empty string and
> > previously would be printed as 'var=(null)'. Now such variables will be
> > displayed as 'var=""'.
> 
> Better but...
> 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/kern/corecmd.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/corecmd.c b/grub-core/kern/corecmd.c
> > index fc54f43f2..10b595d6b 100644
> > --- a/grub-core/kern/corecmd.c
> > +++ b/grub-core/kern/corecmd.c
> > @@ -40,7 +40,10 @@ grub_core_cmd_set (struct grub_command *cmd __attribute__ ((unused)),
> >      {
> >        struct grub_env_var *env;
> >        FOR_SORTED_ENV (env)
> > -	grub_printf ("%s=%s\n", env->name, grub_env_get (env->name));
> > +	{
> > +	  val = grub_env_get (env->name);
> > +	  grub_printf ("%s=\"%s\"\n", env->name, val ? val : "");
> 
> Maybe I am overzealous but what will happen if value contains "$"
> character, e.g. "$var", and somebody wants copy-pasta this value with
> "" around?  I think '' instead of "" would be better here. IIRC '' works
> in GRUB shell like it works in regular shell.

Sure, single quotes seem good.

> 
> Additionally, what if the value contains '"' characters? Should we
> escape them?

Yes, this would be ideal. I don't really want to be the one to implement
this though. The use case that I care about it seeing when variables
have whitespace at the end of the value. This is more for debugging
GRUB script that is _not_ created with the intention of making the
output of set trick the user. Also I don't have grub script in
variables (though this could be reasonable with someone using exec), so
its not an issue for me.

> 
> And a nit... I prefer s/val ?/(val != NULL) ?/.

Yep, of course.

Glenn

