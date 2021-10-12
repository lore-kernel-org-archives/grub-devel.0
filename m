Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maLJd-00026U-Jx
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 13:11:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maLJV-00026D-Nz
 for grub-devel@gnu.org; Tue, 12 Oct 2021 13:11:43 -0400
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d]:42827)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maLJT-0007SQ-N6
 for grub-devel@gnu.org; Tue, 12 Oct 2021 13:11:41 -0400
Received: by mail-qk1-x72d.google.com with SMTP id y10so3388213qkp.9
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 10:11:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=INkbC9oZ1I0VGTWnkBQvJoVnt/6iV3tLZ+U7G/E1haM=;
 b=nEnzFWFf0lG3/Es9OM66AJ4T3WtR9/x7bjy3VuAU+EYBJnIpSDbCvldDiWFvVJdFLH
 FySmxDJbAcU99kqEyc6Cg1oUlefmra5q7R7jOKkBl4zxuzfx78A+AS3JD87obn9K6lGm
 dLhqbStSFMPvaNGnmaA9bmuGpvRjXcJ2SNAbuu7f6Fidghj5YL0FtVKwl4Hi6u0Rz4jQ
 1yuzJcbDV3AyseHPFpdXRQz7wWXddtnScKDC+2MQGLwisxfFNkbU6eYFwzcbFinaCbnd
 SZ76U2KN7Bil5HQl0UU24Hc5A6jq5VNSD0kX+MZ5FSjy7SXREiY2sG6E599ZeHKNgHCr
 oRbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=INkbC9oZ1I0VGTWnkBQvJoVnt/6iV3tLZ+U7G/E1haM=;
 b=UQrndbRrnVBd/YTfwro88fM4WEfkxCeGLd0fSCC+0lrjv7EQa0t2Kd7roNVsqhUOE3
 Z9ZXL7kuN3+9fqMGBOR8+MAt50ZlD0KFJHMuG68jEYkkKg1mD1XChJPOAphE8WGNUOEJ
 yjY8Sb6LcK+8aRHWnEgVTjMlggsNKovJxN464tSI0hOZas+wY3ub1NmEyQ4Ou8L3WqIX
 Y9EAt2tCEoiSFpVjJRpiMBlcKF9Hf9zgS8+tOI7gxVn/XiSmqK0y4uR3AqjL+Mxli1Tc
 cd04TTJaw/CJGz29tbnzAhIvWeKY9lXhnHuuh6hZQ7VVYX3PhTIIXP1LVSBYfEVxAd7l
 Iqmw==
X-Gm-Message-State: AOAM532S2HSKTcIFKil9WLIZgxXSrUTqsFrdL5+F5f6Re7rhCc3PsD2V
 bZxa7/nUPAlRRPsYc11lsVXBhQ==
X-Google-Smtp-Source: ABdhPJw568ipQ5+MhoCMfuRiFNyYW0Qz/uUrp+JjYKehdRkbedebqqovPzDvEpiIkjN6Jfflm4MOoA==
X-Received: by 2002:a37:2717:: with SMTP id n23mr19555681qkn.149.1634058698362; 
 Tue, 12 Oct 2021 10:11:38 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id e13sm859812qkm.81.2021.10.12.10.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 10:11:38 -0700 (PDT)
Date: Tue, 12 Oct 2021 12:11:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im,
 dkiper@net-space.pl
Subject: Re: [PATCH 01/19] grub-shell: Boot PowerPC using PMU instead of
 CUDA for power management
Message-ID: <20211012121130.5623e064@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-2-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-2-dja@axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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
X-List-Received-Date: Tue, 12 Oct 2021 17:11:45 -0000

On Tue, 12 Oct 2021 18:29:50 +1100
Daniel Axtens <dja@axtens.net> wrote:

> From: Glenn Washburn <development@efficientek.com>
> 
> A recent refactoring of CUDA command code has exposed a bug in OpenBIOS[1]
> which was causing system powerdown and system reset to fail, thus causing
> the Qemu instance to hang. This in turn caused the grub-shell command to
> timeout causing it to return an error code when the test actually completed
> successfully.
> 
> Since it could be a while before the patch fixing this issue in OpenBIOS
> filters down to the average distro, switch to PMU to allow powerdowns and
> reboots to work as expected.
> 
> [1] https://gitlab.com/qemu-project/qemu/-/issues/624
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> [dja: unbreak pseries]
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  tests/util/grub-shell.in | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 93e9f5148408..33590baeb13c 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -84,6 +84,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>  	serial_null="-serial null"
>  	netbootext=elf
>  	trim=1
> +	qemuopts="-M mac99,via=pmu $qemuopts"
>  	;;
>  
>      sparc64-ieee1275)
> @@ -231,7 +232,7 @@ for option in "$@"; do
>  	qemu=qemu-system-ppc64
>  	serial_port=ieee1275/hvterm
>  	serial_null=
> -	qemuopts="$qemuopts -M pseries -no-reboot"
> +	qemuopts="$(echo $qemuopts | sed -E 's/-M [^ ]+//') -M pseries -no-reboot"

LGTM.

Glenn

>  	trim=1
>  	pseries=y
>  	    ;;

