Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nDXfY-0005Sx-J4
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2022 15:16:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nDXfK-0005KA-Cj
 for grub-devel@gnu.org; Fri, 28 Jan 2022 15:16:23 -0500
Received: from [2607:f8b0:4864:20::b2e] (port=45961
 helo=mail-yb1-xb2e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nDXfC-0007hF-Im
 for grub-devel@gnu.org; Fri, 28 Jan 2022 15:16:08 -0500
Received: by mail-yb1-xb2e.google.com with SMTP id h14so21741943ybe.12
 for <grub-devel@gnu.org>; Fri, 28 Jan 2022 12:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=jVvuY+Jzt8pGFMoVnmOYI2QkdZO+a0eyNDWjvcjviSQ=;
 b=z24IJR2PAnFRr0IjNd9SzpeQIjpENZmnDT8KzGXmGo7FMBjcKtakqD5E81VrGuE9SR
 jfB6QfjXZ6Tr/p+LCGeB+jC8atpDz32hjl7hweA3AldTI8Fmsb2WmUuZInVeCIssmGwY
 3Low0+iJae3vVkBuagFRrWyQ3CTO5tz2A4scG9M3EgaokcRprmMfMi4vJWEsMo/Jm/qq
 dhtWk2znVkfvFE5d363Fmn9opTB+Y2v93EmSxlh1A7+PulHhFs3GoR6dc/fwo3GZHDQZ
 Tle4ea2oYPe18WA9sxSWYLUwEFeYMCc9AO8wERd2d9XPf9SdySnpnTXR50AQuVke/CVq
 2mFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=jVvuY+Jzt8pGFMoVnmOYI2QkdZO+a0eyNDWjvcjviSQ=;
 b=L5Qq/r7G9MjRhrDibSfNImZh6e+AKXsXi2aB/6uK6WehRWy8I9Ph1AeLMZMVlLRAfY
 S4y8G5/SNlS0KIz6lixbw5L/WLf58q/Dgxa5kfUp1FeJ+DM7sA3d44WLDl+TIP61NJmp
 6JCYU6vF8zWd9lW5Fj6jI1/2LI7FNnqt9gLKG4vw7XUV3quGzQvqR3wPfZTBERJ2A2uU
 EFgbVTRqWOUa2gn77Q8rznHTgmhUyVBEk4QIcIubm4gJ0z/0qszziQAt6CwZ7/kb/wZG
 ehlu/6sMb8siZS6U1aVEWUQbI29lec0zG6JxO9ibvf4oGbuQu0NHsXtYLwy//sY81InY
 b1Ow==
X-Gm-Message-State: AOAM530XABiK5AHbvwe6l4Nbwp9JltuFbH6I7LiebEH6GrMWZO2jNJuO
 CuzDfKBkAFSCA7tR6C6k7Trn4xXLmNeOHa2giGrXPqdWtizIsg==
X-Google-Smtp-Source: ABdhPJx5DrZyU9Mq1tPnYBTZyWQA6lJkQyyJBpKCbl82Emrpe/AJnC7+JOEUa6InpF1ecPntFzoAFVtYsvZ4k1G4ghk=
X-Received: by 2002:a25:7cc6:: with SMTP id
 x189mr13912721ybc.642.1643400965073; 
 Fri, 28 Jan 2022 12:16:05 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
In-Reply-To: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Fri, 28 Jan 2022 13:15:49 -0700
Message-ID: <CAJCQCtQtCSWjGgVG6Y7fahWWpvZ=6mQOo29OODBhc0kUyZBgDA@mail.gmail.com>
Subject: Re: search by partition type guid supported?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b2e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2e;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb2e.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 28 Jan 2022 20:16:24 -0000

Forgot to mention, I do see GRUB knows about "BIOS boot" partition
type guid, when it comes to the grub-install command. But I'm not sure
if GRUB as a concept of doing a search by arbitrary partition type
codes.

Thanks,

Chris Murphy

