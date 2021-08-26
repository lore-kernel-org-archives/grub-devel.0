Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJNtm-0008KX-Df
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 18:31:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60130)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJNtk-0008D8-4d
 for grub-devel@gnu.org; Thu, 26 Aug 2021 18:31:00 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a]:38588)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJNtg-0007ax-Jn
 for grub-devel@gnu.org; Thu, 26 Aug 2021 18:30:59 -0400
Received: by mail-qk1-x72a.google.com with SMTP id f22so5230365qkm.5
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 15:30:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=J7Ao3PWXIEITpemzAdg/joLlhKBTHx6Gg6Y+USLA43E=;
 b=aSH+0z95wHa/Kgv0/TH4V2ktPxUqxzSi6RPGvHuJlS4nSoN4HVbWdzc+L5cCX4t0RZ
 k8mqG4aEe5IYz2LzsnsBpukRwg0Avn7TuenmJ9lkdwkXFDtVAmxFJP0h2KISjYHbFXIW
 sdXlBdvhrVj9OlWmho8jUKRdVw1UjPa3lY9PJ0QUg1E+ceVnBbQkHhzlpWw+rCTPdisO
 HKPSlVJaWnEUBm8A0xA0/mWBGoWkw2QpdEh5By8wkoIPPbJhXjCthqYweKCdiapubN4B
 QcG4M8PiXfvlVyYI/AnpBshRERoDaZdK75O7nhvwpJdJ+0/j1Azy3aOJluKoRJEQcukz
 mC0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=J7Ao3PWXIEITpemzAdg/joLlhKBTHx6Gg6Y+USLA43E=;
 b=h6/UtkryzrWXfPI5cyPZBopn1H4fP5HxwmOYpOGU7WkWLQTBZzzz1LhqpUbuCzapqU
 0cL67ZXup0539ohg80Fvqx/loe+6/76eH7n9jYkyqe25f+2MmCOo+WB5xxoq1vsEJOFG
 zw2eCDNbNg585STO3WoZrzOuJeSv042c/3MBj65twbXV9BnXtFluDFVj0n72b7iayk6h
 OZPhmKd5ZVhvk0IXwycQ1EWKu9//lgqOzB6n+gsDBhU6iWEjpF+KxcjCDND8UE9IPf5b
 p+mmZzkWGL7AMMcMAulqYQqYGRJZ3e0KPh/GYaGGm15RWTf4atLqQKMBDuDfI6IYwSKx
 KW7g==
X-Gm-Message-State: AOAM532VEqdQWtMllOGU+4m25Za01Li6LJiob+w61+ynu9VzCwMvx7mE
 mKzGPxzMON17PX+f3ntFtZrVPg==
X-Google-Smtp-Source: ABdhPJw6XuZ7VEbfbPMZa1xBb6fJIzudrIQHAnKxsLjT//NeXxZhLtCtcEEhPcYHblFtc265jGg00A==
X-Received: by 2002:a37:a2c6:: with SMTP id l189mr6211225qke.109.1630017055076; 
 Thu, 26 Aug 2021 15:30:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id f12sm2579311qtj.40.2021.08.26.15.30.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Aug 2021 15:30:54 -0700 (PDT)
Date: Thu, 26 Aug 2021 17:30:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/8] tests: Make sure LANG is set properly for
 iso9660_test
Message-ID: <20210826173048.3cdea06b@crass-HP-ZBook-15-G2>
In-Reply-To: <7863361573464381110@scdbackup.webframe.org>
References: <20210826151640.45f9fe81@crass-HP-ZBook-15-G2>
 <7863361573464381110@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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
X-List-Received-Date: Thu, 26 Aug 2021 22:31:00 -0000

On Thu, 26 Aug 2021 23:28:04 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> > If yes, then I should probably remove this patch altogether and put
> > this code elsewhere.
> 
> I think it can be justified to hardcode UTF-8 in grub-fs-tester
> regardless whether higher levels of the test empire or the user have
> own interests in locale settings.
> The code in grub-fs-tester is a good example for the situation that
> the file names on disk might belong to users with differing locales.
> We expect UTF-8 to be the common base of all those nowadays.
> 
> So i'd vote for something like
> 
>   if [ -n "${LANG##*UTF*}" ]; then
>      echo "NOTE: LANG=$LANG appears to not be UTF-8."
>      echo "NOTE: Setting LANG=en_US.UTF-8 to match the test file
> names." export LANG=en_US.UTF-8
>   fi
> 
> at the start of grub-fs-tester.in.

Sounds good to me, please add this to the patch.

> > Would you submit a patch with the changes you've
> > outlined that would fix this issue for when LANG is empty?
> 
> I'd go farer and smack down everything that does not claim to be
> UTF-8.
> 
> Is a git diff enough or has it to be git format-patch from a local
> commit ? Is git send-email necessary ?

I'm not sure that it has to be git format-patch then git send-email,
but that's the desired method. The following commands may help you get
to speed quickly (since its only one patch things are less complicated).

git format-patch -s <git commit hash>

Now you should have a patch file ready for sending. Setting up git
send-email isn't that hard, but I'd refer you to the man page since it
depends on your setup. Daniel might find it acceptable to send that
patch as an attachment since its just a single patch.

Glenn

