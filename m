Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nltoI-0007Rh-M1
	for mharc-grub-devel@gnu.org; Tue, 03 May 2022 10:47:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nltoF-0007Nh-Kb
 for grub-devel@gnu.org; Tue, 03 May 2022 10:47:27 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:45499 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nltoD-0005aH-Gj
 for grub-devel@gnu.org; Tue, 03 May 2022 10:47:27 -0400
Received: from [192.168.0.7] (ip5f5aed95.dynamic.kabel-deutschland.de
 [95.90.237.149])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 8006761EA192A;
 Tue,  3 May 2022 16:47:18 +0200 (CEST)
Message-ID: <23bd090e-653d-6f58-7f39-042b59531f57@molgen.mpg.de>
Date: Tue, 3 May 2022 16:47:17 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH] grub-mkconfig linux: Fix quadratic algorithm for sorting
 menu items
Content-Language: en-US
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
References: <20220502141454.706429-1-mathieu.desnoyers@efficios.com>
 <49a4713d-8101-7bac-bdc8-79146d0072f2@molgen.mpg.de>
 <285878595.44472.1651588937097.JavaMail.zimbra@efficios.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <285878595.44472.1651588937097.JavaMail.zimbra@efficios.com>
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
X-List-Received-Date: Tue, 03 May 2022 14:47:27 -0000

Dear Mathieu,


Am 03.05.22 um 16:42 schrieb Mathieu Desnoyers:
> ----- On May 3, 2022, at 4:47 AM, Paul Menzel pmenzel@molgen.mpg.de wrote:

>> Am 02.05.22 um 16:14 schrieb Mathieu Desnoyers:
>>> The current implementation of the 10_linux script implements its menu
>>> items sorting in bash with a quadratic algorithm, calling "sed", "sort",
>>> head, and grep to compare versions between individual lines, which is
>>> annoyingly slow for kernel developers who can easily end up with 50-100
>>> kernels in /boot.
>>>
>>> As an example, on a Intel(R) Core(TM) i7-8650U CPU @ 1.90GHz, running:
>>>
>>>     /usr/sbin/grub-mkconfig > /dev/null
>>>
>>> With 44 kernels in /boot, this command takes 10-15 seconds to complete.
>>> After this fix, the same command runs in 5 seconds.
>>>
>>> With 116 kernels in /boot, this command takes 40 seconds to complete.
>>> After this fix, the same command runs in 8 seconds.
>>>
>>> For reference, the quadratic algorithm here is:
>>>
>>> while [ "x$list" != "x" ] ; do      <--- outer loop
>>>     linux=`version_find_latest $list`
>>>       version_find_latest()
>>>         for i in "$@" ; do            <--- inner loop
>>>           version_test_gt()
>>>             fork+exec sed
>>>               version_test_numeric()
>>>                 version_sort
>>>                   fork+exec sort
>>>                 fork+exec head -n 1
>>>                 fork+exec grep
>>>     list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
>>>       tr
>>>       fgrep
>>>       tr
>>>
>>> So all commands executed under version_test_gt() are executed
>>> O(n^2) times where n is the number of kernel images in /boot.
>>>
>>> I notice that the same quadratic sorting is done for other supported
>>> OSes, so I suspect similar gains can be obtained there, but I limit the
>>> scope of this patch to Linux because this is the platform on which I can
>>> test.
>>
>> Wow, thank you very much. Can you add a paragraph describing the new
>> algorithm, and what runtime it has O(n)?
> 
> How does the following paragraph sound ?
> 
> ^^^^^^^^
> Here is the improved algorithm proposed:
> 
> - Prepare a list with all the relevant information for ordering by a single
>    sort(1) execution. This is done by renaming ".old" suffixes by " 1" and
>    by suffixing all other files with " 2", thus making sure the ".old" entries
>    will follow the non-old entries in reverse-sorted-order.
> - Call version_reverse_sort on the list (sort -r -V): A single execution of
>    sort(1) will reverse-sort the list in O(n*log(n)) with a merge sort.
> - Replace the " 1" suffixes by ".old", and remove the " 2" suffixes.
> - Iterate on the reverse-sorted list to output each menu entry item.
> 
> Therefore, the algorithm proposed has O(n*log(n)) complexity compared to
> the prior O(n^2) complexity. Moreover, the constant time required for each
> list entry is much less because sorting is done within a single execution
> of sort(1) rather than requiring O(n^2) executions of sed(1), sort(1),
> head(1), and grep(1) in sub-shells.
> ^^^^^^^^^

Sounds perfect. Thank you.

> Please let me know if you want me to re-send an updated patch or if you want
> to add the text to the current patch's commit message as it is committed.

As the maintainers are pretty busy, I guess it’s better you send a v2.

[…]


Kind regards,

Paul

