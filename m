Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvbVA-0000a4-6H
	for mharc-grub-devel@gnu.org; Fri, 10 Dec 2021 03:43:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44488)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvbUv-0000Ui-AK
 for grub-devel@gnu.org; Fri, 10 Dec 2021 03:43:25 -0500
Received: from [2607:f8b0:4864:20::82b] (port=45632
 helo=mail-qt1-x82b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvbUt-0003D4-FA
 for grub-devel@gnu.org; Fri, 10 Dec 2021 03:43:21 -0500
Received: by mail-qt1-x82b.google.com with SMTP id p19so7738763qtw.12
 for <grub-devel@gnu.org>; Fri, 10 Dec 2021 00:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ilW9wmezm9Q0gGFzrL+T58PRRKjl8RWym9mFoz+rGdE=;
 b=rooChw4xt7oV6/pMLMpioRN3eHsMzzZOlHbG3m7wfAQ5rG6EQOC6oLy1GQhbKBiFT2
 fgVVHM4X1XKFmmUVARkzEivLxRjaT/zrR6+FFDIfKWtZLKm6a5t/A6em4U7INLdi+9b2
 tAPXXmnPOlrz4R3Okb7Re7ENVLVWXk4ZL0U+MvFlCk3n8FZdRGitg8RQrO7g4u/a5sCN
 SYze8QyZgPhoUYwNwQufIUyNv+/DSlUn1xTCMdvetqcD7VD7hB8a/S24vWRW4unLZjAp
 5kIcuXDT/2OmNNodlj5lnMM6RthDaTksIXcuSLjWd3iqAxzWJdDw+dbBmbeEL2f9GCZm
 0ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ilW9wmezm9Q0gGFzrL+T58PRRKjl8RWym9mFoz+rGdE=;
 b=0lAcw7k/xvsQ8zuJex+askYqQff2oC7v/0TcpDer1yS+6GpmOzb9KrsG3rRJV1ab2d
 amqhkCURAQ9Fjil6y2VbTiM+44IwvD+ariAzBCZRhkkdk6E7LfjE+g1U7hcQvCB9wBiI
 psgg4eO08pBhryw44qIh3vCcp5DHeiwA/74E5Ys+3PiURy2Qoxu1SksnvrQBEGIRCMO3
 eBpthyI6I1MOI7KDShpRdW3t2shmNpHHc0Jp0BrISIIH0bnhQsgkO1zQsvLiFO7AWCHp
 ArzAmk6koWMaN39tKtu51DCFxWconEr1U9ERc5J3VJhWEbp6KQBm+4MUuknfWxqnGfeT
 0fsQ==
X-Gm-Message-State: AOAM530RoHeJOnXeT5g4RY6R6sgL117oYpNkbCODUnC5nr2awvxZ0o4b
 1vsiWOk2uNriZj0262SQIBH0cXkDbHnK6A==
X-Google-Smtp-Source: ABdhPJxJqTQzJAVe32ZeCOFF3qLK0ixI3oAWVGRTq+UBDICEur5iUdmKkcuivFCM0ySKSNCtTFDXow==
X-Received: by 2002:ac8:5f0a:: with SMTP id x10mr26373072qta.607.1639125798312; 
 Fri, 10 Dec 2021 00:43:18 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id e7sm1674432qtx.72.2021.12.10.00.43.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 10 Dec 2021 00:43:18 -0800 (PST)
Date: Fri, 10 Dec 2021 02:43:12 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] tests: Refactor building xorriso command for iso9660 tests
Message-ID: <20211210024312.2e81085c@crass-HP-ZBook-15-G2>
In-Reply-To: <15442353715111753079@scdbackup.webframe.org>
References: <20211208064051.980395-1-development@efficientek.com>
 <15442353715111753079@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 10 Dec 2021 08:43:25 -0000

On Wed, 08 Dec 2021 09:11:07 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> i think this change is beneficial for the maintainability of the test.
> 
> But this sequence looks a bit confusing, albeit it is ok on the second
> glimpse:
> 
> +                   XORRISO_ARGS="-as mkisofs $XORRISOFS_CHARSET -graft-points"
> +
> +                   if [ -z "${fs##*rockridge*}" ]; then
> +                       XORRISO_ARGS="-rockridge on $XORRISO_ARGS"
> +                   else
> +                       XORRISO_ARGS="-rockridge off $XORRISO_ARGS"
> +                   fi
> +
> +                   if [ -z "${fs##*1999*}" ]; then
> +                       XORRISO_ARGS="$XORRISO_ARGS -iso-level 4"
> +                   else
> +                       XORRISO_ARGS="$XORRISO_ARGS -iso-level 3"
> +                   fi
> 
> It is essential here, but not really obvious, that the native command
> -rockridge "on"|"off" must be _prepended_ to XORRISO_ARGS whereas the
> mkisofs emulation options must be _appended_ to the variable content.
> 
> If not, then the xorriso run would fail:
> 
>   $ xorriso -as mkisofs -rockridge on
>   ...
>   xorriso : FAILURE : -as mkisofs: Unrecognized option '-rockridge'
>   xorriso : aborting : -abort_on 'FAILURE' encountered 'FAILURE'
> 
>   $ xorriso -iso-level 4 -as mkisofs
>   ...
>   xorriso : FAILURE : Not a known command:  '-iso-level'
> 
>   xorriso : FAILURE : Not a known command:  '4'
> 
>   xorriso : aborting : -abort_on 'FAILURE' encountered 'FAILURE'
>   $
> 
> It would be more intuitive to build XORRISO_ARGS in the sequence that
> will be seen by xorriso.
> 
> So consider to pull -compliance "rec_mtime" into XORRISO_ARGS too, and
> to set the native commands before the -as "mkisofs" command.
> Like:
> 
>                    XORRISO_ARGS="-compliance rec_mtime"
> 
>                    if [ -z "${fs##*rockridge*}" ]; then
>                        XORRISO_ARGS="$XORRISO_ARGS -rockridge on"
>                    else
>                        XORRISO_ARGS="$XORRISO_ARGS -rockridge off"
>                    fi
> 
>                    XORRISO_ARGS="$XORRISO_ARGS -as mkisofs $XORRISOFS_CHARSET -graft-points"
> 
>                    if [ -z "${fs##*1999*}" ]; then
>                        XORRISO_ARGS="$XORRISO_ARGS -iso-level 4"
>                    else
>                        XORRISO_ARGS="$XORRISO_ARGS -iso-level 3"
>                    fi
> 
>                    if [ -z "${fs##*joliet*}" ]; then
>                        XORRISO_ARGS="$XORRISO_ARGS -J -joliet-long"
>                    fi
> 
>                    xorriso $XORRISO_ARGS -V "$FSLABEL" --modification-date=$(echo ${FSUUID} | sed 's/-//g;') -o "${FSIMAGEP}0.img" /="$MASTER" ;;
> 
> 
> Have a nice day :)
> 
> Thomas
> 

Thanks for the suggestion Thomas. I've updated the patch to add this.

Glenn

