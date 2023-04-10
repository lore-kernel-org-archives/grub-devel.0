Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1plkek-0002SL-5j
	for mharc-grub-devel@gnu.org; Mon, 10 Apr 2023 02:05:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1plkeh-0002LQ-RU
 for grub-devel@gnu.org; Mon, 10 Apr 2023 02:05:31 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1plkef-0002Ba-It
 for grub-devel@gnu.org; Mon, 10 Apr 2023 02:05:31 -0400
Received: by mail-qt1-x835.google.com with SMTP id gb12so3482172qtb.6
 for <grub-devel@gnu.org>; Sun, 09 Apr 2023 23:05:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112; t=1681106728;
 x=1683698728; 
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Va/7QGkAHpUfwk9tJtdTSdUJM562OB/aqbWDUY4p1z8=;
 b=b53exiNRfGFMb7jORb0SjaP/CILeUf/YaEXNMaTXp88120CuL1dCeWOUYtsCSyDTLg
 WbRZW2/nrdpARJlKVIrNmMoSamgxcLS/1aFaH4ZnSRrNwL3vx0pDo2v+XuHsv5rBz4OT
 i3ztk/lP+D/0D6jJEUuWxrW67T6BUiqbRDzghXA/u1gRjwNMTxvrOocUGUp4LEe4sGu5
 v5U2oLJq/fpAZzdwFZjwyUcAGMAX4gsRCCQixyYbKQynxz4d4Xj0ggmTe9pdYuQWMZRw
 QNFkU2LW4PGMdr55hc/XhQej62eGGV5Tb/OC3d9FJCcq97WmEVNOl3QossisRiBu70uc
 1faA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1681106728; x=1683698728;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Va/7QGkAHpUfwk9tJtdTSdUJM562OB/aqbWDUY4p1z8=;
 b=FTTJ4rRKdCZ/r3ZtQy+mB/DS+hFdZGMnr5k5YN8cKrYKyF/er+qE78HX2pqtNlQ1GE
 wYhWdizqYiXFyktKYNRNrvHEigk4M1uUKQDd7bLVdQ0GLVPpGNAtIp37+/3dMhroCO8G
 faJ/rgiMriWwRBwLQ0vBO9sG1cXHUGaYhi/I99Yy+qqpIs/jAbzESC6ic6hhyeT6w68t
 G+HysjH9FF4Jp2IqGJpHm9ZklLh1xlJImoyD0zk48Ync3MmMLVR5cR9Dz78Ta4E2fNU9
 UpV5jlW4KarVkqOnN8uvFDXojx6MmhlzjItApOwYfG+hBcyByoaIyXFx9La1379rLLLc
 JpUg==
X-Gm-Message-State: AAQBX9d5fSHD0E9LBpZ2B2X/2fz9nYQagPFNN3EvLDnw9Vhcwd+rmH0c
 QIkyhWMHKpCyUBiSHFOKKXrq4g==
X-Google-Smtp-Source: AKy350a54C2CmMMPydnmGoUUWOcr27ay6vz4pjMP+QSZrJIkh3n1eJCPc9IVT9GOKKpxf1ZQqpiLiA==
X-Received: by 2002:ac8:5b05:0:b0:3e6:3929:e9bc with SMTP id
 m5-20020ac85b05000000b003e63929e9bcmr16526835qtw.6.1681106728182; 
 Sun, 09 Apr 2023 23:05:28 -0700 (PDT)
Received: from [10.41.0.87] ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 i14-20020ac871ce000000b003e4d5d4d623sm2800001qtp.11.2023.04.09.23.05.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 09 Apr 2023 23:05:27 -0700 (PDT)
Message-ID: <4fd25e4d-753a-68c2-8a21-97402cd9a171@efficientek.com>
Date: Mon, 10 Apr 2023 03:05:24 -0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v14 09/10] tests: Fix timezone inconsistency in
 squashfs_test
Content-Language: en-US
To: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Cc: git@xen0n.name, daniel.kiper@oracle.com, ardb@kernel.org,
 chenhuacai@kernel.org, atishp@rivosinc.com
References: <20230408015024.5552-1-wuxiaotian@loongson.cn>
 <20230408020420.6310-3-wuxiaotian@loongson.cn>
From: Glenn Washburn <development@efficientek.com>
In-Reply-To: <20230408020420.6310-3-wuxiaotian@loongson.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=development@efficientek.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-2.888, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 10 Apr 2023 06:05:32 -0000

This patch is not related to this series, so IMHO I think it would be 
better to send it as a separate patch.

On 4/8/23 02:04, Xiaotian Wu wrote:
> The image timestamp was not returned in UTC, but the following logic
> expected and used UTC.

This looks good to me. I introduced this bug in b314807a0e (tests: When 
checking squashfs fstime, use superblock last modified time) and never 
hit it because all my test systems are in the UTC timezone, so 
"unsquashfs -s" was already outputting in UTC.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> This patch fixes the test failure like described below:
> 
>    unsquashfs -s /tmp/grub-fs-tester.20230407111703613257436.squash4_gzip.9R4/squash4_gzip_512_4096_1_0.img
>    grep '^Creation'
>    awk '{print $6 " " $7 " " $8 " " $9 " " $10; }'
>    FSTIME='Fri Apr 7 11:17:05 2023'
>    date -d 'Fri Apr 7 11:17:05 2023' -u '+%Y-%m-%d %H:%M:%S'
>    FSTIME='2023-04-07 11:17:05'
>    date -d '2023-04-07 11:17:05 UTC -1 second' -u '+%Y-%m-%d %H:%M:%S'
>    FSTIMEM1='2023-04-07 11:17:04'
>    date -d '2023-04-07 11:17:05 UTC -2 second' -u '+%Y-%m-%d %H:%M:%S'
>    FSTIMEM2='2023-04-07 11:17:03'
>    date -d '2023-04-07 11:17:05 UTC -3 second' -u '+%Y-%m-%d %H:%M:%S'
>    FSTIMEM3='2023-04-07 11:17:02'
>    grep -F 'Last modification time 2023-04-07 11:17:05'
>    echo 'Device loop0: Filesystem type squash4 - Last modification time 2023-04-07 03:17:05 Friday - Sector size 512B - Total size 10680KiB'
>    echo 'Device loop0: Filesystem type squash4 - Last modification time 2023-04-07 03:17:05 Friday - Sector size 512B - Total size 10680KiB'
>    grep -F 'Last modification time 2023-04-07 11:17:04'
>    echo 'Device loop0: Filesystem type squash4 - Last modification time 2023-04-07 03:17:05 Friday - Sector size 512B - Total size 10680KiB'
>    grep -F 'Last modification time 2023-04-07 11:17:03'
>    echo 'Device loop0: Filesystem type squash4 - Last modification time 2023-04-07 03:17:05 Friday - Sector size 512B - Total size 10680KiB'
>    grep -F 'Last modification time 2023-04-07 11:17:02'
>    echo FSTIME FAIL



> 
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> ---
>   tests/util/grub-fs-tester.in | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index 064464eb2..64638d2e9 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -1454,7 +1454,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
>   			# Creating the squash image may take more than a few
>   			# seconds. Use the more accurate timestamp from the
>   			# superblock.
> -			FSTIME="$(unsquashfs -s "${FSIMAGEP}0.img" | grep ^Creation | awk '{print $6 " " $7 " " $8 " " $9 " " $10; }')"
> +			FSTIME="$(unsquashfs -UTC -s "${FSIMAGEP}0.img" | grep ^Creation | awk '{print $6 " " $7 " " $8 " " $9 " " $10; }')"
>   			FSTIME="$(date -d "$FSTIME" -u '+%Y-%m-%d %H:%M:%S')";;
>   		    *)
>   			FSTIME="$(TZ=UTC ls --time-style="+%Y-%m-%d_%H:%M:%S" -l -d "${FSIMAGEP}0.img"|awk '{print $6; }'|sed 's,_, ,g')";;


