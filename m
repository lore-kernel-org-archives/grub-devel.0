Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nALVv-0002lS-0h
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2022 19:41:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:36146)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nALUj-0002gO-Lm
 for grub-devel@gnu.org; Wed, 19 Jan 2022 19:40:06 -0500
Received: from [2607:f8b0:4864:20::632] (port=41674
 helo=mail-pl1-x632.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nALUc-00049p-EO
 for grub-devel@gnu.org; Wed, 19 Jan 2022 19:40:01 -0500
Received: by mail-pl1-x632.google.com with SMTP id e8so3767186plh.8
 for <grub-devel@gnu.org>; Wed, 19 Jan 2022 16:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=z11RwMB31BdurFlze/q0f77NttA9aINs5NTOjQT+gkE=;
 b=MOf/N3jIpjJeQQ3rX+0uP2Yqo6y3vw6f7AlRATYA8TbPu+1GRhiReiU2wZnQrEJ0kU
 b6i+4UFRZbCJNN9XFMTqidNIhy0XLnPd6PV3dprlhk+8v+OuoCL6hqDuAnBoHi2FQRhH
 MPh+oTiMo3N827ycNw24BDheO6KOEaA2OoauB4gXT0V446bp8xMCJjfIpGCjPv2Ze1T7
 dAEdL5p6V3ghx89tRotw7ckQ/Glh78be0aChnyFalhlbAxc6B5DEyVKxdVe0mVMpQ9bb
 Gx8UAFA8bBnmyr+BepqpxSftf7Lk0N5tmuSmxBkWgqQ/Byzzo8tKv9wQjW2r6bVm76Lr
 rjGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=z11RwMB31BdurFlze/q0f77NttA9aINs5NTOjQT+gkE=;
 b=5LlHkbQNy8DGJKljkvFbXvSe+RR2wLkSTz3WcjOb2O4bQ4ChKkJ6Vn6TMVHV06QQj1
 DGGv47D4k3Rd9JKtUI6gereENJWYSKXxMiHtVu9HhXaO9WZgkibtb4S1P6eoypoz8kG3
 SFD1TO9oO1Q3Lfm3ksjffJjrPI4YRY+Zw97DjezU7+ukWUYZVf7xCr7TMm0BmkrzYjC0
 D+PbcRqHt0RrfpoxD9wubEPVSqt1kihyZIHPrQn5FFdxKoybnop8wATbiu5bJlASZRNq
 bzubuaN1tmyvEYC5qDpESfrZJgSpFMZY0cLudlrGmqbtwXIAdbj7gjNSWwe8SRJkmdf1
 unsg==
X-Gm-Message-State: AOAM531TiOUDetwTGjBcWX/UaboqgK3MTPH7FoRXqf24t8IRstsr0Mif
 Cqir5/lD45TOaLA4OqdWc/gu+A==
X-Google-Smtp-Source: ABdhPJySLUro6Z+wyYg5y8Sue31sWdgIHX5NT8020nbvZzQSrwnWSQTF7Kv24pcph53NflzbOXDSlQ==
X-Received: by 2002:a17:90b:3e8e:: with SMTP id
 rj14mr7527263pjb.179.1642639146590; 
 Wed, 19 Jan 2022 16:39:06 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id w12sm676413pgj.40.2022.01.19.16.39.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jan 2022 16:39:06 -0800 (PST)
Date: Wed, 19 Jan 2022 18:36:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] mkconfig: use distro sorts when available
Message-ID: <20220119183638.3b37ee86@crass-HP-ZBook-15-G2>
In-Reply-To: <20220119213357.17919-1-rharwood@redhat.com>
References: <20220118155701.3e0ed255@crass-HP-ZBook-15-G2>
 <20220119213357.17919-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::632
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=development@efficientek.com; helo=mail-pl1-x632.google.com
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
X-List-Received-Date: Thu, 20 Jan 2022 00:40:06 -0000

On Wed, 19 Jan 2022 16:33:57 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> For Debian-likes and Fedora-likes, use the distribution's sorting tools
> to determine the latest package before falling back to sort(1).  While
> Fedora's rpmdev-vercmp(1) is likely unavailable, Debian's is built into
> dpkg itself, and hence likely present.
> 
> Refactor to remove unused code and make it easy to add other package
> managers as needed.
> 
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  util/grub-mkconfig_lib.in | 90 +++++++++++++++++++++------------------
>  1 file changed, 49 insertions(+), 41 deletions(-)
> 
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 23d41475f..6b0d0327b 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -200,62 +200,70 @@ grub_file_is_not_garbage ()
>    return 0
>  }
>  
> -version_sort ()
> +# A $SORT function returns 0 if $1 is newer than $2, and 1 otherwise.  Other
> +# package managers can be plugged in here as needed with their own functions.
> +sort_dpkg ()
>  {
> -  case $version_sort_sort_has_v in
> -    yes)
> -      LC_ALL=C sort -V;;
> -    no)
> -      LC_ALL=C sort -n;;
> -    *)
> -      if sort -V </dev/null > /dev/null 2>&1; then
> -        version_sort_sort_has_v=yes
> -	LC_ALL=C sort -V
> -      else
> -        version_sort_sort_has_v=no
> -        LC_ALL=C sort -n
> -      fi;;
> -   esac
> +  left="`echo "$1" | sed -e "s/^[^0-9]*//"`"
> +  right="`echo "$2" | sed -e "s/^[^0-9]*//"`"
> +  dpkg --compare-versions "$left" gt "$right"
>  }
>  
> -version_test_numeric ()
> +sort_rpm ()
>  {
> -  version_test_numeric_a="$1"
> -  version_test_numeric_cmp="$2"
> -  version_test_numeric_b="$3"
> -  if [ "$version_test_numeric_a" = "$version_test_numeric_b" ] ; then
> -    case "$version_test_numeric_cmp" in
> -      ge|eq|le) return 0 ;;
> -      gt|lt) return 1 ;;
> -    esac
> -  fi
> -  if [ "$version_test_numeric_cmp" = "lt" ] ; then
> -    version_test_numeric_c="$version_test_numeric_a"
> -    version_test_numeric_a="$version_test_numeric_b"
> -    version_test_numeric_b="$version_test_numeric_c"
> -  fi
> -  if (echo "$version_test_numeric_a" ; echo "$version_test_numeric_b") | version_sort | head -n 1 | grep -qx "$version_test_numeric_b" ; then
> -    return 0
> -  else
> -    return 1
> +  left="`echo "$1" | sed -e "s/^[^0-9]*//"`"
> +  right="`echo "$2" | sed -e "s/^[^0-9]*//"`"
> +  rpmdev-vercmp "$left" "$right" >/dev/null
> +  if [ $? -eq 12 ]; then
> +    return 0;
>    fi
> +  return 1;
> +}
> +
> +sort_V ()
> +{
> +  left="`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> +  right="`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> +  printf "$left\n$right\n" | LC_ALL=C sort -V | head -n1 | grep -qx "$right"
> +}
> +
> +sort_n ()
> +{
> +  left="`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> +  right="`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> +  printf "$left\n$right\n" | LC_ALL=C sort -n | head -n1 | grep -qx "$right"
>  }
>  
>  version_test_gt ()
>  {
> -  version_test_gt_a="`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> -  version_test_gt_b="`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> -  version_test_gt_cmp=gt
> +  version_test_gt_a="$1"
> +  version_test_gt_b="$2"
> +
>    if [ "x$version_test_gt_b" = "x" ] ; then
>      return 0
>    fi
>    case "$version_test_gt_a:$version_test_gt_b" in
>      *.old:*.old) ;;
> -    *.old:*) version_test_gt_a="`echo "$version_test_gt_a" | sed -e 's/\.old$//'`" ; version_test_gt_cmp=gt ;;
> -    *:*.old) version_test_gt_b="`echo "$version_test_gt_b" | sed -e 's/\.old$//'`" ; version_test_gt_cmp=ge ;;
> +    *.old:*) version_test_gt_a="`echo "$version_test_gt_a" | sed -e 's/\.old$//'`" ;;
> +    *:*.old) version_test_gt_b="`echo "$version_test_gt_b" | sed -e 's/\.old$//'`" ;;
>    esac
> -  version_test_numeric "$version_test_gt_a" "$version_test_gt_cmp" "$version_test_gt_b"
> -  return "$?"
> +
> +  if [ "$version_test_gt_a" = "$version_test_gt_b" ]; then
> +    return 1;
> +  fi
> +
> +  if [ x"$SORT" = x ]; then
> +    if [ -f /etc/debian_version -a -f /usr/bin/dpkg ]; then
> +      SORT=sort_dpkg
> +    elif [ -f /etc/redhat-release -a -f /usr/bin/rpmdev-vercmp ]; then
> +      SORT=sort_rpm
> +    elif sort -V </dev/null > /dev/null 2>&1; then
> +      SORT=sort_V
> +    else
> +      SORT=sort_n
> +    fi
> +  fi
> +  $SORT "$version_test_gt_a" "$version_test_gt_b"
>  }
>  
>  version_find_latest ()

I like that this makes the previous implementation simpler too. Thanks
Robbie, LGTM.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

