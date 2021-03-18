Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lMoME-0007dU-3h
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 04:50:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58256)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lMoMD-0007cm-49
 for grub-devel@gnu.org; Thu, 18 Mar 2021 04:50:17 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:51091 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lMoM9-0005MB-Sx
 for grub-devel@gnu.org; Thu, 18 Mar 2021 04:50:16 -0400
Received: from [192.168.0.3] (ip5f5aea9f.dynamic.kabel-deutschland.de
 [95.90.234.159])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 48F852064AF0B;
 Thu, 18 Mar 2021 09:50:01 +0100 (CET)
Subject: Re: [SECURITY PATCH 029/117] zstd: Initialize seq_t structure fully
To: Daniel Kiper <daniel.kiper@oracle.com>,
 Darren Kenny <darren.kenny@oracle.com>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-29-daniel.kiper@oracle.com>
Cc: Nick Terrell <terrelln@fb.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <2abf6990-ef2a-5563-fa97-6ea2f25d5bfa@molgen.mpg.de>
Date: Thu, 18 Mar 2021 09:50:00 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <20210302180204.23887-29-daniel.kiper@oracle.com>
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
X-List-Received-Date: Thu, 18 Mar 2021 08:50:17 -0000

Dear Darren, dear Daniel,


Am 02.03.21 um 19:00 schrieb Daniel Kiper:
> From: Darren Kenny <darren.kenny@oracle.com>
> 
> While many compilers will initialize this to zero, not all will,

Which ones do not?

> so it is better to be sure that fields not being explicitly set are at known
> values, and there is code that checks this fields value elsewhere in the
> code.
> 
> Fixes: CID 292440

What is the exact error? Is there a code flow, where one element does 
not get set. (The commit message would be incorrect if this is not the 
case.)

Lastly, this is imported from upstream. I created an issue upstream [1].

> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>   grub-core/lib/zstd/zstd_decompress.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/lib/zstd/zstd_decompress.c b/grub-core/lib/zstd/zstd_decompress.c
> index 711b5b6d7..e4b5670c2 100644
> --- a/grub-core/lib/zstd/zstd_decompress.c
> +++ b/grub-core/lib/zstd/zstd_decompress.c
> @@ -1325,7 +1325,7 @@ typedef enum { ZSTD_lo_isRegularOffset, ZSTD_lo_isLongOffset=1 } ZSTD_longOffset
>   FORCE_INLINE_TEMPLATE seq_t
>   ZSTD_decodeSequence(seqState_t* seqState, const ZSTD_longOffset_e longOffsets)
>   {
> -    seq_t seq;
> +    seq_t seq = {0};
>       U32 const llBits = seqState->stateLL.table[seqState->stateLL.state].nbAdditionalBits;
>       U32 const mlBits = seqState->stateML.table[seqState->stateML.state].nbAdditionalBits;
>       U32 const ofBits = seqState->stateOffb.table[seqState->stateOffb.state].nbAdditionalBits;
> 

I once read, that compilers cannot warn you, if you miss setting an 
element if you initialize structures to 0 in the beginning.


Kind regards,

Paul


[1]: https://github.com/facebook/zstd/issues/2545

