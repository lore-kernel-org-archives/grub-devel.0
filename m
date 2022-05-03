Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nloCo-0000o8-8f
	for mharc-grub-devel@gnu.org; Tue, 03 May 2022 04:48:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nloCi-0000lg-VW
 for grub-devel@gnu.org; Tue, 03 May 2022 04:48:21 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:42371 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nloCZ-00052o-IP
 for grub-devel@gnu.org; Tue, 03 May 2022 04:48:13 -0400
Received: from [192.168.0.2] (ip5f5aed95.dynamic.kabel-deutschland.de
 [95.90.237.149])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id CD13661EA1935;
 Tue,  3 May 2022 10:47:58 +0200 (CEST)
Message-ID: <49a4713d-8101-7bac-bdc8-79146d0072f2@molgen.mpg.de>
Date: Tue, 3 May 2022 10:47:58 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH] grub-mkconfig linux: Fix quadratic algorithm for sorting
 menu items
Content-Language: en-US
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
References: <20220502141454.706429-1-mathieu.desnoyers@efficios.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220502141454.706429-1-mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Tue, 03 May 2022 08:48:21 -0000

Dear Mathieu,


Am 02.05.22 um 16:14 schrieb Mathieu Desnoyers:
> The current implementation of the 10_linux script implements its menu
> items sorting in bash with a quadratic algorithm, calling "sed", "sort",
> head, and grep to compare versions between individual lines, which is
> annoyingly slow for kernel developers who can easily end up with 50-100
> kernels in /boot.
> 
> As an example, on a Intel(R) Core(TM) i7-8650U CPU @ 1.90GHz, running:
> 
>    /usr/sbin/grub-mkconfig > /dev/null
> 
> With 44 kernels in /boot, this command takes 10-15 seconds to complete.
> After this fix, the same command runs in 5 seconds.
> 
> With 116 kernels in /boot, this command takes 40 seconds to complete.
> After this fix, the same command runs in 8 seconds.
> 
> For reference, the quadratic algorithm here is:
> 
> while [ "x$list" != "x" ] ; do      <--- outer loop
>    linux=`version_find_latest $list`
>      version_find_latest()
>        for i in "$@" ; do            <--- inner loop
>          version_test_gt()
>            fork+exec sed
>              version_test_numeric()
>                version_sort
>                  fork+exec sort
>                fork+exec head -n 1
>                fork+exec grep
>    list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
>      tr
>      fgrep
>      tr
> 
> So all commands executed under version_test_gt() are executed
> O(n^2) times where n is the number of kernel images in /boot.
> 
> I notice that the same quadratic sorting is done for other supported
> OSes, so I suspect similar gains can be obtained there, but I limit the
> scope of this patch to Linux because this is the platform on which I can
> test.

Wow, thank you very much. Can you add a paragraph describing the new 
algorithm, and what runtime it has O(n)?


Kind regards,

Paul


> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> ---
>   util/grub-mkconfig_lib.in | 18 ++++++++++++++++++
>   util/grub.d/10_linux.in   | 12 ++++++++----
>   2 files changed, 26 insertions(+), 4 deletions(-)
> 
> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 301d1ac22..f1a09f4c9 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -218,6 +218,24 @@ version_sort ()
>      esac
>   }
>   
> +version_reverse_sort ()
> +{
> +  case $version_reverse_sort_sort_has_v in
> +    yes)
> +      LC_ALL=C sort -r -V;;
> +    no)
> +      LC_ALL=C sort -r -n;;
> +    *)
> +      if sort -r -V </dev/null > /dev/null 2>&1; then
> +        version_reverse_sort_sort_has_v=yes
> +        LC_ALL=C sort -r -V
> +      else
> +        version_reverse_sort_sort_has_v=no
> +        LC_ALL=C sort -r -n
> +      fi;;
> +   esac
> +}
> +
>   version_test_numeric ()
>   {
>     version_test_numeric_a="$1"
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index ca068038e..23d4bb741 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -195,9 +195,15 @@ title_correction_code=
>   # yet, so it's empty. In a submenu it will be equal to '\t' (one tab).
>   submenu_indentation=""
>   
> +# Perform a reverse version sort on the entire list.
> +# Temporarily replace the '.old' suffix by ' 1' and append ' 2' for all
> +# other files to order the '.old' files after their non-old counterpart
> +# in reverse-sorted order.
> +
> +reverse_sorted_list=$(echo $list | tr ' ' '\n' | sed -e 's/$/ 2/' | sed -e 's/.old 2/ 1/' | version_reverse_sort | sed 's/ 1$/.old/' | sed 's/ 2$//')
> +
>   is_top_level=true
> -while [ "x$list" != "x" ] ; do
> -  linux=`version_find_latest $list`
> +for linux in $reverse_sorted_list; do
>     gettext_printf "Found linux image: %s\n" "$linux" >&2
>     basename=`basename $linux`
>     dirname=`dirname $linux`
> @@ -293,8 +299,6 @@ while [ "x$list" != "x" ] ; do
>       linux_entry "${OS}" "${version}" recovery \
>                   "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}"
>     fi
> -
> -  list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
>   done
>   
>   # If at least one kernel was found, then we need to

