Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kJATY-0007Zj-CH
	for mharc-grub-devel@gnu.org; Fri, 18 Sep 2020 03:06:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59014)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1kJATV-0007Yq-S3
 for grub-devel@gnu.org; Fri, 18 Sep 2020 03:06:29 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:42093 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1kJATT-0001DI-Dy
 for grub-devel@gnu.org; Fri, 18 Sep 2020 03:06:29 -0400
Received: from [192.168.0.2] (ip5f5af6ba.dynamic.kabel-deutschland.de
 [95.90.246.186])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 60A8D20225BF6;
 Fri, 18 Sep 2020 09:06:22 +0200 (CEST)
Subject: Re: [PATCH] tests: F2FS test should use MOUNTDEVICE like other tests.
To: Glenn Washburn <development@efficientek.com>
References: <8e758731-64db-ebe7-eb2b-94376ddf11a8@molgen.mpg.de>
 <20200828233025.2269002-1-development@efficientek.com>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <de91e905-51a0-822a-8d2c-3f15bbc4577d@molgen.mpg.de>
Date: Fri, 18 Sep 2020 09:06:21 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20200828233025.2269002-1-development@efficientek.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/18 02:45:39
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 18 Sep 2020 07:06:30 -0000

Dear Glenn,


Am 29.08.20 um 01:30 schrieb Glenn Washburn:
> LODEVICES is not an array variable and should not be accessed as such. This
> allows the f2fs test to pass as it was failing because a device name had a
> space prepended to the path.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   tests/util/grub-fs-tester.in | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
> index bc14a05ca..bfc425e1f 100644
> --- a/tests/util/grub-fs-tester.in
> +++ b/tests/util/grub-fs-tester.in
> @@ -796,7 +796,7 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
>   		    MOUNTFS=ext2
>   		    "mkfs.ext2" -L "$FSLABEL" -q "${MOUNTDEVICE}"  ;;
>   		xf2fs)
> -		    "mkfs.f2fs" -l "$FSLABEL" -q "${LODEVICES[0]}" ;;
> +		    "mkfs.f2fs" -l "$FSLABEL" -q "${MOUNTDEVICE}" ;;
>   		xnilfs2)
>   		    "mkfs.nilfs2" -L "$FSLABEL" -b $BLKSIZE  -q "${MOUNTDEVICE}" ;;
>   		xext2_old)

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

