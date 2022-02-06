Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGpd0-00029y-7E
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 17:03:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59584)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpbg-0000EY-5G
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:02:13 -0500
Received: from [2607:f8b0:4864:20::f2e] (port=46975
 helo=mail-qv1-xf2e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGpbd-0000mr-QK
 for grub-devel@gnu.org; Sun, 06 Feb 2022 17:02:03 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id n6so1756564qvk.13
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 14:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=5vVn0rVtRB48ly6SE2/pVRoJy1kmOP9Vz9T9VhyXVW4=;
 b=pX6TU694zJWQU2p0Faezrh/OmnBGpPYOFgd6LCeHFY5874XuulcQPzMr+kA1xAJiTp
 lBvlA/61wZqP+IRmgq3nC0zjaSxS0v/BhnWwRIj0IAOh20x5/lBKfTQdynHVcPgmmOVc
 o72MCUCw42poR0RdWdcZZ3f67T5uOfQeBA/J46Jxu0CeeZfUtqZNUkrLPPwNXMfU+Vvm
 fTWX9F/GH2nxg+cGw2sZMy9+iTwRT1jNRijPa1qBrWYMGzlVsKJS6igmTArU0BzrSc80
 X0p8q7b9N/uK4ZbfiCWhUXCKS8C5o/8baaV/Y07meXyMfZQx+WrnQolUcZOB/GCW/Up2
 bkEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=5vVn0rVtRB48ly6SE2/pVRoJy1kmOP9Vz9T9VhyXVW4=;
 b=Hs75AXIXD74jxdQyIybOf4a+F7B8tMFLZWnzmABQR6nxTDz7IdzaYe5p/PTSV2/Skc
 x9sJ/Gul9AfSK3Y5d/IULm1UbwbMe9x6okjMkrZfbtVmcLP5IrznlLk+w2JVNC/4Kl02
 pOFwZo2onLj1a/+bN/QllqjdRgrfit2bPZFuIiwCd3CSTv2iAiOZYQeqjfPzxB+cfkax
 IsjcGLJMANM08wcDBTqRwBDF2pdrbbfjzM+3Whw8gURuInvufAYZ1wcQCDdQNHyfAP63
 K5m1xis7t0efHYRw0rInBat1viemAnTJOoKw2LSBD/EoSXlBdtqG1vpspqsHPiZe3N/6
 qv8A==
X-Gm-Message-State: AOAM530wj4lbg2mDWUycrAJf042j93L2Z68Yu+hURGgQ38pMImgp//Xj
 1y1Fguv8yVeHJIQZdZsT+/WmkA==
X-Google-Smtp-Source: ABdhPJyUSvcHwKsOZ+lK6HrBeu6LY0DqgfK06MIL8GY5bTfkWqH/UohrfPbG4u5sCNPBZtGyGUImrQ==
X-Received: by 2002:ad4:4ea1:: with SMTP id ed1mr8764295qvb.107.1644184901405; 
 Sun, 06 Feb 2022 14:01:41 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id v17sm4696992qtx.97.2022.02.06.14.01.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 14:01:41 -0800 (PST)
Date: Sun, 6 Feb 2022 16:01:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH 0/5] Various test fixes and improvements
Message-ID: <20220206160126.37c4c9dc@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1644134385.git.development@efficientek.com>
References: <cover.1644134385.git.development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 06 Feb 2022 22:02:15 -0000

Please ignore this patch series.

Glenn

On Sun,  6 Feb 2022 02:02:39 -0600
Glenn Washburn <development@efficientek.com> wrote:

> Updated with Daniel's suggestions.
> 
> Glenn
> 
> Glenn Washburn (5):
>   tests: Do not remove image file on error in pata_test
>   tests: Skip pata_test on i386-efi
>   tests: Remove $((BASE#NUM)) bashism in grub-fs-tester
>   tests: Ensure that mountpoints are unmounted before exiting
>   tests: Ensure that loopback devices and zfs devices are cleaned up
> 
>  tests/pata_test.in           |  4 ++-
>  tests/util/grub-fs-tester.in | 56 ++++++++++++++++++++++++++++++------
>  2 files changed, 51 insertions(+), 9 deletions(-)
> 
> Range-diff:
> 1:  24b2a4bfd = 1:  313168dd7 tests: Do not remove image file on error in pata_test
> 2:  a64ebe41a = 2:  53df676e7 tests: Skip pata_test on i386-efi
> 3:  d2248490b = 3:  401b227cb tests: Remove $((BASE#NUM)) bashism in grub-fs-tester
> 4:  410461b20 ! 4:  264f914b1 tests: Ensure that mountpoints are unmounted before exiting
>     @@ tests/util/grub-fs-tester.in: tempdir=`mktemp -d "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX
>       XORRISOFS_CHARSET="-input-charset UTF-8 -output-charset UTF-8"
>       
>      +MOUNTS=
>     -+umount_all() {
>     -+    for MOUNT in $MOUNTS; do
>     -+	umount "$MOUNT" &&
>     -+	MOUNTS="$(echo ${MOUNTS} | sed "s|$MOUNT||g;")"
>     ++cleanup() {
>     ++    for i in $MOUNTS; do
>     ++	umount "$i" || :
>      +    done
>      +}
>      +trap umount_all EXIT INT
> 5:  61bd6959b ! 5:  eb4a20b84 tests: Ensure that loopback devices and zfs devices are cleaned up
>     @@ tests/util/grub-fs-tester.in: tempdir=`mktemp -d "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX
>       XORRISOFS_CHARSET="-input-charset UTF-8 -output-charset UTF-8"
>       
>       MOUNTS=
>     --umount_all() {
>      +LODEVICES=
>     -+cleanup() {
>     + cleanup() {
>      +    if [ -n "$fs" -a -z "${fs##*zfs*}" -a -n "$FSLABEL" ]; then
>      +	zpool list "$FSLABEL" 2>/dev/null &&
>      +	while ! zpool export "$FSLABEL" ; do
>     @@ tests/util/grub-fs-tester.in: tempdir=`mktemp -d "${TMPDIR:-/tmp}/tmp.XXXXXXXXXX
>      +	done
>      +    fi
>      +
>     -     for MOUNT in $MOUNTS; do
>     - 	umount "$MOUNT" &&
>     - 	MOUNTS="$(echo ${MOUNTS} | sed "s|$MOUNT||g;")"
>     +     for i in $MOUNTS; do
>     + 	umount "$i" || :
>           done
>      +
>      +    for lodev in $LODEVICES; do

