Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpbe7-0002u8-Vm
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2020 13:35:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36942)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpbe5-0002qs-1T
 for grub-devel@gnu.org; Wed, 16 Dec 2020 13:35:30 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835]:35617)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpbe3-0001wh-2X
 for grub-devel@gnu.org; Wed, 16 Dec 2020 13:35:28 -0500
Received: by mail-qt1-x835.google.com with SMTP id b9so18061130qtr.2
 for <grub-devel@gnu.org>; Wed, 16 Dec 2020 10:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=4hH6vKleDRB/QPqj9qFmMGZsm42kJmbDfwmfwENjD6M=;
 b=us6H4TWFK6CRtZdPkrHee8JdOgLwjMICMs2SydI3VPWDzkUdOQsXBO0oJtUfHhKpAA
 H5waaBZuuLbC/yvPLP38I+MX+2M6rOPXlQhOwio9Kqta+GJwZo1W3Q2oXxh6y4GufuYp
 lWhY+6wnK1+S7nxVyDarYf/mEj7pUl5JaeKtHnodqi1+r94+dltk9sGtUPM9tpq+rk2O
 UdKFvb7HEB5OiTxd9yGcO/GbNFp0+1ILcORA3xNE0aOfmku3G8H1GmzeIkNnrTtdUaNS
 C7Tg00EfncJ58bqlprvNz35C9xYQTy91UaqTL9bD3f/JaUfveIbDts7IH7LHN8JVubLE
 sVFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=4hH6vKleDRB/QPqj9qFmMGZsm42kJmbDfwmfwENjD6M=;
 b=HvRmtgEzgBUftxQW7ub47P5tsipcoFJQToen0SdxEFEWYdr0mR793wyog0zQ85tFQX
 DNKx/XtcsKtPNDWMfM+jalQrugxAAcHPcla7neipmRfcwakRb9wXgFEYjI19RyhLk69p
 Q0Ng6ESaMk3MjyuQ+9Q/i23iitOzBjWui17G4bkJJzRnnZPI8GO+xvtwYBCS4FdEwxnw
 t3xYaxG6G8PVcOWAq9YENtSDmP19ubJbP/BWFk3Eb2c0O27N+VUd3MLmwn2ZfchE586F
 /MM4vdw/PmahaBLzdAOWLIsPz9ACzWd4tpkfISo0AXdv/4+Fen7VfUJrTA5z7zreJKAo
 8VvA==
X-Gm-Message-State: AOAM533QVCLdV8nCZrmOZkGnI1K61K/06pwkBJCVcAWcTbaMpssqPeTg
 LZtBtgSO1lNgtT1B/HtYaEW74w==
X-Google-Smtp-Source: ABdhPJwhfYHqTQISQyo/iwHqCdD+xHlS9zcGv6R0Mz+jfYWM7sxXNRlzrVVPtBDZ1OHoeLxJ6VZIyQ==
X-Received: by 2002:ac8:1386:: with SMTP id h6mr44114540qtj.95.1608143725756; 
 Wed, 16 Dec 2020 10:35:25 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id v4sm1450799qth.16.2020.12.16.10.35.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2020 10:35:25 -0800 (PST)
Date: Wed, 16 Dec 2020 12:35:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: v7 for detached headers and key files
Message-ID: <20201216123513.1a60315d@crass-HP-ZBook-15-G2>
In-Reply-To: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
References: <20201210091459.11154-1-GNUtoo@cyberdimension.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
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
X-List-Received-Date: Wed, 16 Dec 2020 18:35:31 -0000

On Thu, 10 Dec 2020 10:14:53 +0100
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

> Hi,
> 
> I've addressed the issues found in the last round.
> 
> Like the last time I also tested it on real hardware.
> 
> I'm also sorry for the delay.

Great, thanks for the update. Since Grub is currently in a feature
freeze until the release, this won't get accepted until after. It'll
probably be less work for you to wait until after the release, then
rebase and fix any issues that might have arisen from now til then.
Though, at this point, probably not much will need to change in a
rebase.  Regardlesss, I doubt anyone will even look at them until then.
This is a feature that I really want in Grub because my testing patches
rely on this infrastructure, so I don't want it to get forgotten about
either.

Also, when updating a patch series, its nice to use the "--cover-letter"
and "--range-diff" options to git format-patch to show quickly what has
changed since the last patch series version.

Glenn


