Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maMyL-0005Gf-L4
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 14:57:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46258)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maMyJ-0005Co-Bb
 for grub-devel@gnu.org; Tue, 12 Oct 2021 14:57:55 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:42586)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maMyH-0007UB-4M
 for grub-devel@gnu.org; Tue, 12 Oct 2021 14:57:55 -0400
Received: by mail-qt1-x830.google.com with SMTP id z24so303222qtv.9
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 11:57:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=msok4zlXlEYqC6LzMo5kP26j4YY4qg2ihUmvZndY0rU=;
 b=0uZJUsHjhuAvMMjfK5tQOcRzU7e8vR4/aJoOf/vhNVE7Nyk7Gyke4P/I5kUmoMQnaJ
 voLLJ7UrJjWfdwBf9p1bzdtBMHfrHbox2QNjG5z/3tlz90HZKL07G9noZeo1sq2/Bnxj
 foL/C46868c6pVuPb5tt++s7rZjm9kZvJA2FrRAIspSFg/hB7rcajDlHBSBUFPuzXJBB
 6LTSXxZeucGRjySdx84iLPOhnQlaPk4EmtZBU5oQQ4/o6Z/p0yIXumQFLMmAw7F85Cag
 IGYQxR6W6xeS3u90AzaFoYWtFZzuTQHx2b4fv9jMC9+OAVXJr2KprtbObMmQ2ZfkYDAY
 B9og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=msok4zlXlEYqC6LzMo5kP26j4YY4qg2ihUmvZndY0rU=;
 b=j2nm2q7vupJJIpKEG0qS15BIDgQs+ZqNVVvqNJZPT23BFPTtsKVmTgdrGVGW9Uvhp9
 9KFbGXsfUlR7FWkTsrmZhbvnVDXZAorBDrbXAwyMer35zr2g5ii7Mm81wiBLYbzDfZyL
 uP3hkZ7OXBlnOjYgVLVHNyM4OQgRPLv3s+wk+C3cbeYqkUuBVAPllbJYH80yz/FVwhmo
 T/Arm+ySJt4BlgiSryqbflB1Y5ctxMMvCbdjGwx4aIhsm0IzSIBde4EXZhJGUB1lI7ky
 cPjSyCbOJOQRHm7ZzwMklqmoAdTrXRLsCnYm+VzHixtwIEVLxeYAN08OQABcG4ZIOAQf
 MNng==
X-Gm-Message-State: AOAM533Y1eIOED2QW7r0sbfy90yNaWcGULxcvr0vzdSId8gK4Lg8p8hc
 XEiEWyvwq6oLBxftLGV6fhh+LcMeVf8Auw==
X-Google-Smtp-Source: ABdhPJzg3xQFv4W0UhU7o7KSBd0lIrVLVcoiFyCA86sBU+N/3bAOrIKEgoA6ig7GCicuKJcBg+r30w==
X-Received: by 2002:ac8:15a:: with SMTP id f26mr24376163qtg.317.1634065070577; 
 Tue, 12 Oct 2021 11:57:50 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id c7sm4620857qke.78.2021.10.12.11.57.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 11:57:50 -0700 (PDT)
Date: Tue, 12 Oct 2021 13:57:43 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: Re: [PATCH 02/19] grub-shell: pseries: don't pass fw_opt to qemu
Message-ID: <20211012135743.735beda6@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-3-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-3-dja@axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Tue, 12 Oct 2021 18:57:55 -0000

On Tue, 12 Oct 2021 18:29:51 +1100
Daniel Axtens <dja@axtens.net> wrote:

> At some point this started to break the test - qemu just rejects the
> command line. Just don't pass it in, it's seabios specific.
> 
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  tests/util/grub-shell.in | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 33590baeb13c..92c0b6f320c3 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -376,7 +376,11 @@ if test -z "$debug"; then
>    # workaround unfortunately causes qemu to issue a warning 'externally
>    # provided fw_cfg item names should be prefixed with "opt/"', but there
>    # doesn't seem to be a better option.
> -  qemuopts="${qemuopts} -fw_cfg name=etc/sercon-port,string=0"
> +  #
> +  # Don't do this on pseries, it breaks recent qemus.
> +  if [ $pseries == n ]; then
> +    qemuopts="${qemuopts} -fw_cfg name=etc/sercon-port,string=0"

I've confirmed that this is an issue on Qemu 5.2 from Debian 11 and
that this patch works as advertised. The better solution would only be
added on targets using SeaBIOS. This would only be i386, right? There
is an HPPA port, but I don't think we support that architecture.

> +  fi
>  fi
>  
>  if [ x$boot != xnet ] && [ x$boot != xemu ]; then

Tested-by: Glenn Washburn <development@efficientek.com>

Glenn

