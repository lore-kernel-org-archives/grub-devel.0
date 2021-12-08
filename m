Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muko4-0004Pk-Vj
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2021 19:27:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34140)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muko4-0004PT-1i
 for grub-devel@gnu.org; Tue, 07 Dec 2021 19:27:36 -0500
Received: from [2607:f8b0:4864:20::734] (port=47033
 helo=mail-qk1-x734.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muko2-0000BG-B6
 for grub-devel@gnu.org; Tue, 07 Dec 2021 19:27:35 -0500
Received: by mail-qk1-x734.google.com with SMTP id a11so537609qkh.13
 for <grub-devel@gnu.org>; Tue, 07 Dec 2021 16:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=w3h9A9LKWMsI2gemT+/+epgwVvTUq0tbAQZ1xgXdbks=;
 b=zYoOK4WlAez/tB7iShThPI95jutXgTCEYczO/LypQOjp6aSeiYkDJjDVGvuZu9w6Gg
 5G9l8P+PxMU3LtyBgOraHcKZAWKlvbpOMR9q5zAPujMHhC2S1raWy2dTzMsUPLo1Y7gR
 tLRBcKrIWyfRQdjClkc7uU93gkWuomiFw0D+DxpGgkaUbmWAVy9C8a10tr4e3qA4QM2a
 qlOKKO7Nu5ksdQqpMf3SAWn46BzCifOrNtXYqlj65gz+bqxHpKkctnoQ3WIpgAseK3fJ
 mwfs18n6WUZ4qAJ/5yUSPOsgb3SM0sOfA+jeJvxuVeyapBRaB7sZmFBn7FvTCKZ4SPLp
 6hoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=w3h9A9LKWMsI2gemT+/+epgwVvTUq0tbAQZ1xgXdbks=;
 b=j9BeITO0admWY0VFlxA/CWotLf0sM43rc5NEMWp5OUu1QLOluRpEaOLwWSP/MLoTK0
 r68IIFlMPuYowAZCysl0On3b/RXWMASQAM04ytZd8q9JqdYQmeskpzr6EXEIqShQimQD
 0Ty4+DVaR0cAff47AvsJqq9gXVUvZl7Vq4rjqdQE3JrxlEBJGmGwtlXIrG00EpylTrz5
 N15JMUyavtN1ExhRaC8HEObz5yLOX4MH8wfzDdnoifanoj+EwP6eXIZJ0KuJ2hdL+Qhp
 D5di0JkO4aNBqc5ykrG9HdNTuuJDQe/jTJqPnDf2BEy0Kf3LlF48UDnTOyERRJf073rr
 Rlqw==
X-Gm-Message-State: AOAM530UOUB95Rt7d03aobcf7LzxRFS5K8v7DDP6gygOLT8UibyLQIzL
 KkAHxKYaSFxFZwWsMn4r0HfO+A==
X-Google-Smtp-Source: ABdhPJw75maa31Y2zMC9ESEug7IBMn3QeInYlgE+UxZ2PWbF7ZniStKmABA5MIXxrDvtiqTFEH0DVA==
X-Received: by 2002:a05:620a:22c3:: with SMTP id
 o3mr3052469qki.748.1638923253069; 
 Tue, 07 Dec 2021 16:27:33 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 2sm590822qkr.126.2021.12.07.16.27.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 07 Dec 2021 16:27:32 -0800 (PST)
Date: Tue, 7 Dec 2021 18:27:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v2] misc: Allow selective disabling of debug facility names
Message-ID: <20211207182726.44c98d6b@crass-HP-ZBook-15-G2>
In-Reply-To: <f7d1da23-b141-c9ae-a92d-ea5e44cc9518@gmx.de>
References: <20211206170312.811318-1-development@efficientek.com>
 <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
 <20211207031742.17bd0474@crass-HP-ZBook-15-G2>
 <22537d2d-ce09-2d01-400a-1f86f1debfac@gmx.de>
 <20211207155940.4a9627ea@crass-HP-ZBook-15-G2>
 <f7d1da23-b141-c9ae-a92d-ea5e44cc9518@gmx.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::734
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 08 Dec 2021 00:27:36 -0000

On Tue, 7 Dec 2021 23:07:32 +0100
Michael Schierl <schierlm@gmx.de> wrote:

> 
> Hello Glenn,
> 
> 
> Am 07.12.2021 um 22:59 schrieb Glenn Washburn:
> > Yes, but I didn't want to assume that "all" is the first item in the
> > list.
> 
> More important, "all" does not have to be present at all.
> 
> DEBUG=fat,btrfs,-fat
> 
> should be perfectly legal (and it is).

Agreed.

> > I decided that it doesn't make as much sense to have the position of
> > "all" matter, and effectively be a macro for all conditionals, because
> > at that point why append ",all,...", just set debug to "all,..."
> > erasing the previous contents.
> 
> That is a fair point. Same applies to "-all" (just erase everything in
> the string before it).
> 
> Instead of
> 
> DEBUG=btrfs,all,fat,-all,ext2
> 
> probably the user just wanted to enter
> 
> DEBUG=ext2

Yep.

> > I'm open to suggestions on what the preferred way to handle this might
> > be. We could say that "all" must appear at the beginning, but that
> > seems unnecessary and overly restrictive. What's less clear to me is
> > what situation I might want to put have "all" not at the beginning of
> > the string. I'm thinking there might be one, which is why I'm leaving
> > that as an option, but maybe I'm wrong.
> 
> I cannot think of any sensible one that would not confuse the user, like
> your example with
> 
> DEBUG=-btrfs,all,-fat
> 
> But I don't think we have to put too much effort in it, especially since
> the code should also work in case "all" is not present at all.

The other thing is that the original code allows "all" to be any item
in the string. So not allowing that would break backward-compatibility
(maybe not a big deal though). And I also agree that it can be
confusing. Maybe Daniel has an opinion.

Glenn

