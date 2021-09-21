Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mSiWp-0003q0-Ra
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2021 12:21:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mSiWn-0003pq-HA
 for grub-devel@gnu.org; Tue, 21 Sep 2021 12:21:53 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:43821 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mSiWl-0005Ej-9g
 for grub-devel@gnu.org; Tue, 21 Sep 2021 12:21:53 -0400
Received: from [192.168.178.35] (unknown [88.130.155.181])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5F25D61E5FE33;
 Tue, 21 Sep 2021 18:21:38 +0200 (CEST)
Subject: Re: [PATCH 08/10] grub-shell: Boot PowerPC using PMU instead of CUDA
 for power management
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
References: <20210917230404.1587915-1-development@efficientek.com>
 <20210917230404.1587915-9-development@efficientek.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <cb192697-7c90-c651-b338-73bbc7b96fbb@molgen.mpg.de>
Date: Tue, 21 Sep 2021 18:21:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
In-Reply-To: <20210917230404.1587915-9-development@efficientek.com>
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
X-List-Received-Date: Tue, 21 Sep 2021 16:21:53 -0000

Dear Glenn,


Thank you. I noticed two small typos.

Am 18.09.21 um 01:04 schrieb Glenn Washburn:
> At some point it looks like the defualt machine for qemu-system-ppc started

default

> using CUDA as a backend for power management. This causes the machine to
> throw an exception and not actually power down the VM[1]. Switching to PMU
> allows power downs and reboots to work as expceted.

expected

> [1] https://gitlab.com/qemu-project/qemu/-/issues/624

Thank you for reporting this upstream.

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   tests/util/grub-shell.in | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 93e9f5148..5354d8678 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -84,6 +84,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
>   	serial_null="-serial null"
>   	netbootext=elf
>   	trim=1
> +	qemuopts="-M mac99,via=pmu $qemuopts"
>   	;;
>   
>       sparc64-ieee1275)
> 

Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

