Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXdpX-0001U1-M7
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2022 02:53:51 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48060)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nXdpW-0001Tt-HQ
 for grub-devel@gnu.org; Fri, 25 Mar 2022 02:53:50 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:57749 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nXdpS-0006vY-9a
 for grub-devel@gnu.org; Fri, 25 Mar 2022 02:53:50 -0400
Received: from [192.168.0.3] (ip5f5aef76.dynamic.kabel-deutschland.de
 [95.90.239.118])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id C899A61E64846;
 Fri, 25 Mar 2022 07:53:29 +0100 (CET)
Message-ID: <c726a498-b64f-da5c-86d9-68c17c76cf00@molgen.mpg.de>
Date: Fri, 25 Mar 2022 07:53:29 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.7.0
Subject: Re: [PATCH] configure: Fix default -O2 being added when CFLAGS not set
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
References: <20220324223116.3222258-1-development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220324223116.3222258-1-development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 25 Mar 2022 06:53:50 -0000

Dear Glenn,


Thank you for your tireless awesome work on GRUB.

Am 24.03.22 um 23:31 schrieb Glenn Washburn:
> Autoconf will set a default CFLAGS of "-g -O2" if CFLAGS is not set. CFLAGS
> was defaulted to "" early in configure to prevent this. Apparently something
> changed in autoconf and now AC_USE_SYSTEM_EXTENSIONS, which is before the
> default setting of CFLAGS, will pull in this check. Move the default
> setting of CFLAGS to before this so that if will see CFLAGS as set and not
> give it a default.

Could you please mention the Autoconf version you use? I guess, it’d be 
great to know, when this behavior started, so to make sure, that the 
last X years all the tests were done like this, and reverting the 
behavior would actually break things (though shouldn’t).

With Debian sid/unstable and GNU Autoconf 2.71 I can reproduce your 
behavior:

     $ grep '^CFLAGS=' config.log
     CFLAGS='-g -O2'

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   configure.ac | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/configure.ac b/configure.ac
> index 3ffbc7c57b..c1e50c9d75 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -36,12 +36,12 @@ dnl description of the relationships between them.
>   
>   AC_INIT([GRUB],[2.11],[bug-grub@gnu.org])
>   
> -AC_USE_SYSTEM_EXTENSIONS
> -AC_CONFIG_AUX_DIR([build-aux])
> -
>   # We don't want -g -O2 by default in CFLAGS
>   : ${CFLAGS=""}
>   
> +AC_USE_SYSTEM_EXTENSIONS
> +AC_CONFIG_AUX_DIR([build-aux])
> +
>   # Checks for build, host and target systems.
>   AC_CANONICAL_BUILD
>   AC_CANONICAL_HOST

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>

     $ git am … && ./autogen.sh && ./configure --with-platform=coreboot
     $ grep '^CFLAGS=' config.log
     CFLAGS=''


Kind regards,

Paul

