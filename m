Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIPah-0005Qv-Ci
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 02:07:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45024)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIPad-0005Qk-UD
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:07:16 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:46895 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mIPaV-0001rf-QF
 for grub-devel@gnu.org; Tue, 24 Aug 2021 02:07:15 -0400
Received: from [192.168.0.7] (ip5f5aeda5.dynamic.kabel-deutschland.de
 [95.90.237.165])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 175D561E64784;
 Tue, 24 Aug 2021 08:07:04 +0200 (CEST)
Subject: Re: [PATCH v2] configure: Check -falign-jumps=1 -falign-functions=1
 beside -falign-loops=1
To: =?UTF-8?B?RsSBbmctcnXDrCBTw7JuZw==?= <maskray@google.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20210824055309.3528861-1-maskray@google.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <c4e408ca-4f98-f349-ec1a-97204f94ea2a@molgen.mpg.de>
Date: Tue, 24 Aug 2021 08:07:03 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <20210824055309.3528861-1-maskray@google.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -61
X-Spam_score: -6.2
X-Spam_bar: ------
X-Spam_report: (-6.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-2.023,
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
X-List-Received-Date: Tue, 24 Aug 2021 06:07:17 -0000

Dear Fāng-ruì,


Am 24.08.21 um 07:53 schrieb Fangrui Song via Grub-devel:
> Clang does not support -falign-jumps and only recently gained support
> for -falign-loops. Test all the alignment options to avoid passing
> unrecognized options to Clang:
> 
>      clang-14: error: optimization flag '-falign-jumps=1' is not supported [-Werror,-Wignored-optimization-argument]
> 
> When compiled with older Clang, the alignment options are not added, so
> just avoid the complexity for each option.
> 
> While here, remove checks for the obsoleted -malign-* forms.
> GCC has supported the preferred -falign-* forms since 3.2.

Thank you for the cleanup. Could you put this in a separate commit 
please (and maybe order it first)?

> Signed-off-by: Fangrui Song <maskray@google.com>
> ---
>   configure.ac | 14 +++-----------
>   1 file changed, 3 insertions(+), 11 deletions(-)

[…]


Kind regards,

Paul

