Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAci7-0002OR-3I
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2022 14:03:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAci2-0002NC-0a
 for grub-devel@gnu.org; Thu, 20 Jan 2022 14:02:58 -0500
Received: from [2607:f8b0:4864:20::434] (port=46616
 helo=mail-pf1-x434.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAchz-0000vd-LC
 for grub-devel@gnu.org; Thu, 20 Jan 2022 14:02:57 -0500
Received: by mail-pf1-x434.google.com with SMTP id x16so2936801pfu.13
 for <grub-devel@gnu.org>; Thu, 20 Jan 2022 11:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=F3r2EwfzvaN6uMGjkVWpgKdihvyfL2Kx15GQitYiuIw=;
 b=TGdZGigYRW8PAgXcqpMo5VoI1KEdQL1gOl9yBXWUpqHqHrES3BocS1Dldhr1N3k+CG
 sCB4wtJkuZBI+QrG4C4IG+XScLvRZO4Mu0U2P46hMTmXvpxAGryGv9F4L9vqwXF6NF+6
 qx/ZkHc2Qrc0ON5UamKuhDhojrQVpoYHkxQ3WCe+8FwzsIRAv03ZtZC3XHqvNNbcZigr
 Rxj7qJdRrN1d8UQytkV4nxRIsmyDncM+9/BLCaROcpRAvAXNFnX1gY7LS6MZlmlOvxEp
 oAXZcTL4Q+C52Tjo5a/7hDJGnt7XIYPVL37bYX1Mk1lJOBPs0XxF++1KZKXfdgseolQJ
 TcXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=F3r2EwfzvaN6uMGjkVWpgKdihvyfL2Kx15GQitYiuIw=;
 b=4OzsmGwL2FxUxzUckU6rh8LzSpR1hXxTWnxtUPw7dOy/aJ2u2TcuzUe9kIdtvUuQeL
 hp5CfOfgj3j8AvzFX2cmbDbYYz+sKi27CWm8FBXeZqL2qp9UkXOTAfYruXjioU64b/Dy
 HF5AImEjpM8hizdYb/qaiAUTY596Ge/4paj8Iia2beuIeansrk/NfbtFi6rvOYt/9p8N
 Tq9mzYQGLHnuVCNXRC0vTjo7bffIxNsc4ydvAYOK5pRQFgbwUkLcEo54jqIxmKilM8Er
 rLusxvyNyLwQGDemT8/qdWqePQALWA32ZUk1RaNT0bNyg7NAaoEQTQH7Bf+7gaGmbP+i
 WT8A==
X-Gm-Message-State: AOAM530vjY1+vvWo1jffsdYlJWg+zIe61Y9I6TnT+nFGjHH2XlzlQApo
 4mAMMfNoo2iTMF0AMf3Uj0+HHlg5+3pGFg==
X-Google-Smtp-Source: ABdhPJzb1KdC1E79oubj2LGu1ZW3mUd3xuFMQ/Gw8MdF4hR5ZWmD6v9eacgxxRRQrVCeQ5PUG2K27A==
X-Received: by 2002:a63:b34c:: with SMTP id x12mr114849pgt.541.1642705369934; 
 Thu, 20 Jan 2022 11:02:49 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id e18sm4197760pfv.43.2022.01.20.11.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Jan 2022 11:02:49 -0800 (PST)
Date: Thu, 20 Jan 2022 13:00:31 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] mkconfig: use distro sorts when available
Message-ID: <20220120130031.4c0d62f5@crass-HP-ZBook-15-G2>
In-Reply-To: <20220120164523.8841-3-rharwood@redhat.com>
References: <20220120164523.8841-1-rharwood@redhat.com>
 <20220120164523.8841-3-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::434
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=development@efficientek.com; helo=mail-pf1-x434.google.com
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
X-List-Received-Date: Thu, 20 Jan 2022 19:02:59 -0000

On Thu, 20 Jan 2022 11:45:23 -0500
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
> index 23d41475f..cc0ab790e 100644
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
> +    if command -v rpmdev-vercmp >/dev/null; then
> +      SORT=sort_rpm
> +    elif command -v dpkg >/dev/null; then
> +      SORT=sort_dpkg

Sorry if I was not clear, my previous comment was suggesting to add
the above clauses below the existing clauses. So it would look like:

    if [ -f /etc/debian_version ] && command -v dpkg >/dev/nul; then
      SORT=sort_dpkg
    elif [ -f /etc/redhat-release ] && command -v rpmdev-vercmp >/dev/null; then
      SORT=sort_rpm
    elif command -v rpmdev-vercmp >/dev/null; then
      SORT=sort_rpm
    elif command -v dpkg >/dev/null; then
      SORT=sort_dpkg

The idea is if /etc/debian_version exists, you definitely want to use
dpkg, and likewise if /etc/redhat-release exists, you definitely want
to use rpmdev-vercmp. As a fallback, if either dpkg or rpmdev-vercmp
exists, use them as they are preferable to the crude sort method. And
as a last resort fallback to the sort methods. 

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

Glenn


