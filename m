Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAM7M-00041j-1f
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2022 20:20:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAM7K-00041Z-D5
 for grub-devel@gnu.org; Wed, 19 Jan 2022 20:19:58 -0500
Received: from [2607:f8b0:4864:20::102e] (port=40904
 helo=mail-pj1-x102e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nAM7I-00083T-8w
 for grub-devel@gnu.org; Wed, 19 Jan 2022 20:19:58 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 br22-20020a17090b0f1600b001b50eaa9e8bso2260132pjb.5
 for <grub-devel@gnu.org>; Wed, 19 Jan 2022 17:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PFV+xS/pSYEg7+Zg4o+XrPjJlj10E2jzskc7qmIRzNk=;
 b=1sQGu9toofWPCjv61QDYPpY1vHGOUcsajK7+qTIQi7JGKm/t+hGJ2MymzVwyMRq+bj
 hxxQOtzUoKMEpfDKLveu2xYDRrzk6WwVBFJbabqxU7xHtIBvd2tEwF3dcdJC9cEBeY5t
 wDI/ImMOpz21esymjdXCx40mdXB3OoP7CpnL3dIBxZwEu1rrc6aWBKDyX/k6mt/KM2P4
 CWFra3NzcS7pFpt/GXhR2cOv6ojWnaQChDSIjks8EGHW9MHVEfW6fbMyW2X+uFPKrNOq
 NVhR9N1gZRoyLTObLsPNw2vZ3PLjkRadXyFDTKEmCoiY+d/tBRwo3lfioXRsl7HZIVb8
 cvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PFV+xS/pSYEg7+Zg4o+XrPjJlj10E2jzskc7qmIRzNk=;
 b=5kvWvVEbi0ynoptzfg8zkyU2bgIlnaxbsERY7tkqn44PrJ+KZtOrnG+xU0dVUtpxi0
 mhCXkmXbuXn2sBbvwFUYEE+PV5F879R+2G3vGWLGKl9OSald+RLkuV3O0WlMLRtzevRi
 +kNuEKkhU8jTysWGiGMIHIPPm3xS6ZZRndZSTQLLKPZoNl/5hwicV7HT5VY0tr1P8i17
 L4wd+AKcV9ZG934sUPp2O3cj+ZLRWhXXiykCK9kEHqTEh5XqkEYFFal6xnGVQ/E8jIk3
 kQFFJlC3Nyd1qoj6xvlwUha1fh8DjwdqV7atgzMKx2Uq1L+fG9I9Gqwb3nk4v3fJj40S
 ia/g==
X-Gm-Message-State: AOAM531npyXZZG6oQDfQyoG/A8W9tNcXzYHSmRIzx7sBHW5pZLBCdmyO
 3k+IcwzQuBHnBYBknfY/qS7o8g==
X-Google-Smtp-Source: ABdhPJy16Uh45NSzX0kB6OV1BFJcJU0xLzMKtWiZBqVnaGkVChDOU8QUF3AbM05/CnqLefG/85D3rw==
X-Received: by 2002:a17:90b:1804:: with SMTP id
 lw4mr7668279pjb.73.1642641594649; 
 Wed, 19 Jan 2022 17:19:54 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id q9sm814423pfk.137.2022.01.19.17.19.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jan 2022 17:19:54 -0800 (PST)
Date: Wed, 19 Jan 2022 19:17:22 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] mkconfig: use distro sorts when available
Message-ID: <20220119191722.79abd48f@crass-HP-ZBook-15-G2>
In-Reply-To: <20220119213357.17919-1-rharwood@redhat.com>
References: <20220118155701.3e0ed255@crass-HP-ZBook-15-G2>
 <20220119213357.17919-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::102e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102e.google.com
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
X-List-Received-Date: Thu, 20 Jan 2022 01:19:58 -0000

Hi Robbie,

Looks like I sent my first response a tad too soon.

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

I think we should be checking for binary presence using "comamnd -v
dpkg >/dev/null". This way dpkg only needs to be in PATH, not some
specific directory. This construct works in bash, sh, and dash. Same for
the rpmdev-vercmp.

> +      SORT=sort_dpkg
> +    elif [ -f /etc/redhat-release -a -f /usr/bin/rpmdev-vercmp ]; then
> +      SORT=sort_rpm

I was thinking about this some more and I'm thinking there might be
distros out there that have dpkg or rpmdev-vercmp (Slack or SuSE?) but
not the etc files. Perhaps we should add two more elif clauses.


    elif command -v rpmdev-vercmp >/dev/null; then
      SORT=sort_rpm
    elif command -v dpkg >/dev/null; then
      SORT=sort_dpkg

I suggest checking for rpmdev-vercmp first because its less commonly
installed and it seems more likely to me that an RPM based distro
(where you want to prefer using rpmdev-vercmp) has dpkg installed than
a DEB distro having rpmdev-vercmp installed.

Glenn

