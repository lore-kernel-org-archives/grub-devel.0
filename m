Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZOsF-0003iU-4V
	for mharc-grub-devel@gnu.org; Thu, 14 May 2020 21:10:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jZOsD-0003iB-PA
 for grub-devel@gnu.org; Thu, 14 May 2020 21:10:49 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a]:45301)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1jZOsC-0002Yn-MT
 for grub-devel@gnu.org; Thu, 14 May 2020 21:10:49 -0400
Received: by mail-pg1-x52a.google.com with SMTP id r22so189110pga.12
 for <grub-devel@gnu.org>; Thu, 14 May 2020 18:10:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:subject:date:message-id:mime-version;
 bh=bzgi/WjkAyWAl9w1GM1NkxuDklUF9/yRXL4y96Lsg0Y=;
 b=Wi+eCv/G6uLuA9e1cMpfSVlXqorYe5SMTq1Tc32O9zdpFc0MhQX8S8FhY6s0h6fZ/k
 /4RinCPBcE3TjL41XPnl+awWVNxwTMRPvqcjyxOu2O+Bre6/g8c0udJcImzG1Vzb08Ye
 k2FXCKqPLpNqIupMnrOolGuT4NIFmjZJcw7a8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version;
 bh=bzgi/WjkAyWAl9w1GM1NkxuDklUF9/yRXL4y96Lsg0Y=;
 b=g5jG5ZrDfCF/cgOoDI8QB86OIUf6Rno6GuAQ5tnpoTzOGKDLwU7k1ZGsOKSPY8cyj7
 PaJ/0wewOeLjBAEEDdwHj0h1mT4Gacpts/m99smLAd7F9KGZcbzjSFmHgtWOxDrvPsWJ
 8NyV8jgswDHpEx2JkhIoNYLyJd5zQYu+3XaPFcNv60xCWJpEejfJHposwAw4yGlV2Ijq
 eH63g1yo5WvIq1eCTUDst4Ei24V8gKfuSwb5Jr+vcjglkwVFgS/Zu5QZ7WULRjWZTY7z
 OXh49YSZ/OWwT0D/91i1XYfGGtE7Fi7EOdzPI338qxShlvbId7BbCrthOSgnNjGKY3VF
 +F0w==
X-Gm-Message-State: AOAM533Axiv+pK57DRYt//46uBXhTituuICwKU1SZhSVgZGrz1sHsUmB
 2Y+WQzxrW+zf02A0D5fMvdEZhXFfFgBXEg==
X-Google-Smtp-Source: ABdhPJycUyR1UKUW23uZ/EN0IE0Xm/RQ7TcylGbG+7ZUB4iX02AIXQbDFZFxowCkI+5AUeSD2rxIpA==
X-Received: by 2002:a63:6e8a:: with SMTP id j132mr689916pgc.301.1589505046031; 
 Thu, 14 May 2020 18:10:46 -0700 (PDT)
Received: from localhost
 (2001-44b8-111e-5c00-44b9-3a8c-24cb-2345.static.ipv6.internode.on.net.
 [2001:44b8:111e:5c00:44b9:3a8c:24cb:2345])
 by smtp.gmail.com with ESMTPSA id 128sm360726pfd.114.2020.05.14.18.10.44
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 May 2020 18:10:45 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Subject: make check / grub_func_test issues
Date: Fri, 15 May 2020 11:10:41 +1000
Message-ID: <871rnmroj2.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52a.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 15 May 2020 01:10:50 -0000

Hi all,

I'm having some trouble with the grub tests run by `make check`.

In particular, grub_func_test is failing for me in every configuration I
try. I've tried various combinations of:

 - master, grub-2.04 and grub-2.02 tags, as well as the grub-2.04
   tarball.

 - configuring for platform emu and platform i386-pc

 - on a Ubuntu 19.10 host and in a 16.04 docker container

I keep having failures with the cmdline_cat test and the gfxmenu tests
within grub_func_test - the video checksums don't match. The images all
look OK to me, so I'm not quite sure what the problem is, and we don't
ship known-good images for me to compare against.

Is this supposed to work? If so are there any tricks to getting it to
work?

Regards,
Daniel


