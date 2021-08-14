Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEyJY-0001k1-Mh
	for mharc-grub-devel@gnu.org; Sat, 14 Aug 2021 14:23:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <woutershep@gmail.com>)
 id 1mEyJX-0001jt-O2
 for grub-devel@gnu.org; Sat, 14 Aug 2021 14:23:23 -0400
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c]:39507)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <woutershep@gmail.com>)
 id 1mEyJW-00019P-Hg
 for grub-devel@gnu.org; Sat, 14 Aug 2021 14:23:23 -0400
Received: by mail-lf1-x12c.google.com with SMTP id t9so26287290lfc.6
 for <grub-devel@gnu.org>; Sat, 14 Aug 2021 11:23:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=oCVaHzIJHJTBKi6SUfS1XcFyfyEZ7Dn7MGVi810HQlo=;
 b=dCDHy/cnUDO7vtgcUuJod7eIcIV/axbBbJ1nNXA2KTZT8x/37JwjpnKIYC2KLniEvh
 100uq+bXwvltWJXM1W6ohfOVxrlDRurpvMVj2U0LzMRbcKPoD2j54LuvX+LKeB6X1Ajn
 fBxAEHqU9Lb6pZ3QM+CHIkwMe4KiWnaDy08kbPwzj6Wut2hBGI7vNNj37qc+yajLqq1V
 lJxBkbo2T+/yDY8YkDX6kOb4jA/bzWckQLYOR3fMBGTg/fljHbmUoaJOXxvSfukqn1PG
 2gNbeFD9D3S2TuB7LiQ+iAhPLOXgP9yuXIHprWfgpzjejqHuH61peUPzl8JJ+AiHzSCi
 X52Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=oCVaHzIJHJTBKi6SUfS1XcFyfyEZ7Dn7MGVi810HQlo=;
 b=YJojDxhIzkhmqsjPSstidbhpUAYxjYaou4sVu9RYtOv+BIQLdEgxTiaVKOdl63dh7q
 Zn/DuydAFi1n/52bnoHzac0Rd8gX+7cwWzHv6APfhx+tmY5ZB573qsQ4nfn0WBAPDRqE
 8t3j0qBg50eHMrdJN4TNcHeKV6M1EEpzCIIXE6VQpdqSZ7HAlDc48oanWA6L6obrpMj4
 X4dtDHTvDO2vMQenlsayL3Q3MCkwuyKFudd0kPDNnQOLA0n9IxQJnP/IyQbI62JW8+PQ
 ez8bE2J6mN21qpkwPWbkVjhyTqERXNKK8jxe2K96/KjOqzwnizWf1q1sUWGZSCxRVpuY
 GJ1A==
X-Gm-Message-State: AOAM530h99WfFyrLAw8hKMXjVu8AJko+NOlpIENkcszY+JfRnsveDoM/
 DOicoCJBuM+kI8V0nLFlGcgZVMLCCa3SNyMpkwdr0pUl9w==
X-Google-Smtp-Source: ABdhPJxHDWEaT8SxL7puZd6aXspSl9d917MLQBbNMvtoTe3y7s1pNSlsfG2RjCkJW9Bi19JebbcjW+wrvtHQU1yK7Wg=
X-Received: by 2002:a05:6512:38d1:: with SMTP id
 p17mr5997690lft.242.1628965400166; 
 Sat, 14 Aug 2021 11:23:20 -0700 (PDT)
MIME-Version: 1.0
References: <20210812145613.2474649-1-woutershep@gmail.com>
 <20210813204127.6yc72humcmb7bsvg@tomti.i.net-space.pl>
In-Reply-To: <20210813204127.6yc72humcmb7bsvg@tomti.i.net-space.pl>
From: Wouter van Kesteren <woutershep@gmail.com>
Date: Sat, 14 Aug 2021 20:23:09 +0200
Message-ID: <CAC0jrpM4t=awuMstn9fiuCHpsipquhQKyBJhPaLpCf7eZUVWZQ@mail.gmail.com>
Subject: Re: [PATCH] commands/setpci: honor write mask argument
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=woutershep@gmail.com; helo=mail-lf1-x12c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 14 Aug 2021 18:23:23 -0000

On Fri, Aug 13, 2021 at 10:41 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> May I add "Signed-off-by: Wouter van Kesteren <woutershep@gmail.com>" to
> this patch?
>
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Daniel

Hey Daniel,

Thanks for the reply. You're more than welcome to add those two lines.
That is assuming it means the same here as it does for the kernel.

I couldn't find any CONTRIBUTING document so i wasn't sure what the
proper procedures would be.
If you want to be more formal just let me know and i can resubmit it
in its entirety too.

