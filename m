Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHKvQ-0007P8-8t
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 01:24:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38372)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lHKvN-0007On-4f
 for grub-devel@gnu.org; Wed, 03 Mar 2021 01:23:57 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:38609 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lHKvK-0002te-6H
 for grub-devel@gnu.org; Wed, 03 Mar 2021 01:23:56 -0500
Received: from [192.168.0.2] (ip5f5aecd2.dynamic.kabel-deutschland.de
 [95.90.236.210])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 97FA320645D7A;
 Wed,  3 Mar 2021 07:23:40 +0100 (CET)
Subject: Re: [PATCH] disk/pata: Suppress error message "no device connected"
To: Glenn Washburn <development@efficientek.com>
References: <20210301193628.295929-1-development@efficientek.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Message-ID: <b46f5a28-027a-b80a-9d71-6bf314a59355@molgen.mpg.de>
Date: Wed, 3 Mar 2021 07:23:40 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <20210301193628.295929-1-development@efficientek.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 03 Mar 2021 06:23:57 -0000

Dear Glenn,


Am 01.03.21 um 20:36 schrieb Glenn Washburn:
> This error message comes from the grub_print_error in
> grub_pata_device_initialize, which does not pass on the error, and is
> raised in check_device. The function check_device needs to return this as
> an error because check_device is also used in grub_pata_open, which does
> pass on this error to indicate that the device can not be used.
> 
> This is actually not an error when displayed by grub_pata_device_initialize
> because it just indicates that there are no pata devices seen. This may be
> confusing to end users who do not have pata devices yet are loading the
> pata module (perhaps implicitly via nativedisk). This also causes unnessary
> output which may need to be accounted for in functional testing.
> 
> Instead print to the debug log when check_device raises this "error" and pop
> the error from the error stack. If there is another error on the stack then
> print the error stack as those should be real errors.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   grub-core/disk/pata.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/grub-core/disk/pata.c b/grub-core/disk/pata.c
> index 23eef2be1..b15aeaa13 100644
> --- a/grub-core/disk/pata.c
> +++ b/grub-core/disk/pata.c
> @@ -331,6 +331,12 @@ grub_pata_device_initialize (int port, int device, int addr)
>     *devp = dev;
>   
>     err = check_device (dev);
> +  if (err == GRUB_ERR_UNKNOWN_DEVICE)
> +    {
> +      grub_dprintf ("pata", "%s\n", grub_errmsg);
> +      grub_error_pop();
> +    }
> +

(The indentation looks wrong in Mozilla Thunderbird, but applying the 
patch, everything is fine. The non-changed lines are indented by two 
spaces too much.)

>     if (err)
>       grub_print_error ();


Acked-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

