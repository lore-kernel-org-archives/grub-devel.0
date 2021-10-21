Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mddPr-0002JK-Nz
	for mharc-grub-devel@gnu.org; Thu, 21 Oct 2021 15:07:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54654)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mddPp-0002J1-99
 for grub-devel@gnu.org; Thu, 21 Oct 2021 15:07:49 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:39815)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mddPk-0001cz-AW
 for grub-devel@gnu.org; Thu, 21 Oct 2021 15:07:48 -0400
Received: by mail-qt1-x833.google.com with SMTP id i1so1454435qtr.6
 for <grub-devel@gnu.org>; Thu, 21 Oct 2021 12:07:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=cdu3qyqxfyGan8OILXQlZj5GHv60VgU2YBNev2XPh1A=;
 b=j0es3RvL8BuIKIHwHZjKcfX+c4t6ScyTpl1qx2CvGgJ5X1mb5oaufBP3Mb/nOo8JOS
 pb34TWoMZ5gLvRqcvJUWeFa1uXcQK1fr9UGm32feV74okqMWpUvSYo9DO7AJw5BK1se6
 NmrfVUk3ttaGzmRNN3aDEuaAV+4yD/ukz/1QLL+cVqqWJTBBozFtPst9yzobvJmrlO1W
 8U2+SP0MVyhmqpLASqZ6N/Dv6IDyWNVpPROOFUablvPvDhOYJwYp9jI2zAm08Z1stDIv
 3Z+ELwuxYqTJJNocupqeJMqBNG7bwMEU+VpxZRjyCEc/1wFs2I/qXAocrINL8C9Q+Ji0
 jGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=cdu3qyqxfyGan8OILXQlZj5GHv60VgU2YBNev2XPh1A=;
 b=fJicnUZzlw3lwni16/vAFhRlt7cAMhCSv3mGXKkdkzp4zRX1ZgP8aKUdJBmrfA1JW9
 uGeG2+5osAYibmGFkPWYZ4NzdUtR5pIGu8+Rl+Q4RjLLjP82Ck8KQHnUESoRpO8acZy1
 YT1rJuwgwxbvPtLOJggDBY1f3BukjopkmdtrOC8qM+BGM4tJIOa838SoJtiPtthGmKUp
 x5A1hsS30YWBD90gg9lOYoP6CGKjT8kn63nV4b42WiSrdnbxHDwAcyfCxwIlsSqJ+JJR
 BgTPuz0R/VHzhUYjDm5/nSPR4WCHz75MA2ykjTdmshNdToRtgrzudU5IP8Cd4UrDpdYZ
 pv5w==
X-Gm-Message-State: AOAM533QsDpH5VKWLMZoZDRGHwXhLx00EuxYBAkJgdY7PFquSdbMvE3N
 FWFoQCzACX1GuTq8G5VZ/jP9HjssYP+bAg==
X-Google-Smtp-Source: ABdhPJwx0AGCRyy9Pj/EV7hWjgYX7R0FnRp/mrCqN/dRhz1D2lTXJlOwMYXRGtQVd2Le3B+QYB8beQ==
X-Received: by 2002:ac8:59ce:: with SMTP id f14mr7918618qtf.418.1634843262846; 
 Thu, 21 Oct 2021 12:07:42 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id p187sm2881440qkd.101.2021.10.21.12.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Oct 2021 12:07:42 -0700 (PDT)
Date: Thu, 21 Oct 2021 14:07:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] bootstrap: When a commit hash is specified, do a
 shallow fetch if possible
Message-ID: <20211021140730.409faaef@crass-HP-ZBook-15-G2>
In-Reply-To: <20211021174919.895813-1-development@efficientek.com>
References: <20211021174919.895813-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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
X-List-Received-Date: Thu, 21 Oct 2021 19:07:49 -0000

On Thu, 21 Oct 2021 12:49:19 -0500
Glenn Washburn <development@efficientek.com> wrote:

> The gnulib sources are large but more importantly have lots of changes. So
> initial checkout of the repository can take a long time when network or
> cpu resources are limited. The later is especially acute in a non-KVM QEMU
> virtual machine (which can take 40+ minutes compared to <30 seconds with
> this change[1]). The problem is specific to how GRUB uses gnulib, which is
> by pegging the desired checkout to a specific git revision. In this case,

FWIW, the patch I've upstreamed has removed references to GRUB. I don't
think its matters here, because we'd have our own patch regardless and
it doesn't need to be the same as upstream anyway.

> git can not do a shallow clone by using the --depth option because git does
> not know ahead of time how deep the revision is from the tip. So git must
> clone the whole repository.
> 
> However, there is an alternate method that requires support from the git
> server[2], namely by asking for a specific commit on fetch. Refactor to use
> fetch and fallback to fetching the entire repository if fetching by commit
> hash fails.
> 
> Currently the git server hosting the official gnulib git repository does not
> support fetch by commit hash[3]. However, there are mirrors which do support
> this[4], and can be specified by setting the $GNULIB_URL.
> 
> [1] https://savannah.nongnu.org/support/index.php?110553#comment1
> [2] https://stackoverflow.com/a/3489576/2108011
> [3] https://savannah.nongnu.org/support/index.php?110553
> [4] https://github.com/coreutils/gnulib
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  bootstrap | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/bootstrap b/bootstrap
> index 5b08e7e2d..914f911f8 100755
> --- a/bootstrap
> +++ b/bootstrap
> @@ -665,9 +665,21 @@ if $use_gnulib; then
>        shallow=
>        if test -z "$GNULIB_REVISION"; then
>          git clone -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> +        git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
> +          || cleanup_gnulib
> +      else
> +        git fetch -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> +        mkdir -p "$gnulib_path"
> +        git -C "$gnulib_path" init
> +        git -C "$gnulib_path" remote add origin ${GNULIB_URL:-$default_gnulib_url}
> +        # Can not do a shallow fetch if fetch by commit hash fails because we
> +        # do not know how the to go to get to $GNULIB_REVISION, so we must get

Should be "know how deep to go". Daniel, if this is accepted as is,
perhaps you could make this change.

Glenn

> +        # all commits.
> +        git -C "$gnulib_path" fetch $shallow origin "$GNULIB_REVISION" \
> +          || git -C "$gnulib_path" fetch origin \
> +          || cleanup_gnulib
> +        git -C "$gnulib_path" reset --hard FETCH_HEAD
>        fi
> -      git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
> -        || cleanup_gnulib
>  
>        trap - 1 2 13 15
>      fi

