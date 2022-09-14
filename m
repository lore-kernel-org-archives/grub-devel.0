Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oYXcz-0002wx-TG
	for mharc-grub-devel@gnu.org; Wed, 14 Sep 2022 15:00:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49070)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oYXcq-0002vG-NW
 for grub-devel@gnu.org; Wed, 14 Sep 2022 15:00:50 -0400
Received: from smtp31.i.mail.ru ([94.100.177.91]:33658)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oYXcn-0001wR-6g
 for grub-devel@gnu.org; Wed, 14 Sep 2022 15:00:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; 
 h=In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Content-Type:From:Subject:Content-Type:Content-Transfer-Encoding:To:Cc;
 bh=ZK8FHUVKDhTDYDMuSnznAWUnTV5n6xMhf47maQzb0Qs=; 
 t=1663182041;x=1663272041; 
 b=2tWZCr7kgVNHWOn3YHkeg+fvhTZD+0GzuhClWXLGgc3sHzGmDSkAVWJS1ASNkSGH541T47aKIV2ASne9WBzQWifwOd3XMMDg1nswOMfusfdcLK8ma1nSq17WkdEu/lqR3GiDJWkClRODXBN784MWpSoD6uxHb8NfS9FT0+FBxwFFWTORaMMFE5SKvd0GnvxxhqSz4T+/npmBNQaa9S6ymsT2uewDZEJit0IGJAg+WJC3XShkxH/JfJ67KyA16lFJ3MsCcDeRPzE/Ufqwh2OVJzo4pdmE9cZjGT5F/3mHRBriRk7s85RBSUjd23AtvWinAv1ARWPEyvitULBlUtZYjA==;
Received: by smtp31.i.mail.ru with esmtpa (envelope-from <jim945@mail.ru>)
 id 1oYXci-0000mM-0o; Wed, 14 Sep 2022 22:00:36 +0300
Content-Type: multipart/alternative;
 boundary="------------aH48DIXOtPRPCuTzrbxSRHIR"
Message-ID: <62adcdcf-c0b6-88de-b0ab-88f3ebb2b4b1@mail.ru>
Date: Wed, 14 Sep 2022 22:00:35 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [PATCH v2 1/1] mm: Better handling of adding new regions
To: Zhang Boyang <zhangboyang.id@gmail.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>
References: <20220912174952.3046-1-zhangboyang.id@gmail.com>
 <20220912174952.3046-2-zhangboyang.id@gmail.com>
Content-Language: en-US
From: jim945 <jim945@mail.ru>
In-Reply-To: <20220912174952.3046-2-zhangboyang.id@gmail.com>
Authentication-Results: smtp31.i.mail.ru; auth=pass smtp.auth=jim945@mail.ru
 smtp.mailfrom=jim945@mail.ru
X-Mailru-Src: smtp
X-4EC0790: 10
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9EBD81B01C038F8F3A3096113935BA91ECD9FC59502FFD1A1182A05F53808504081A23F2DF24EC73A57C12F1C39A07F89C7B4C6ACF2A2F77CCB3DE3AB61A21EAD
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE741C078103BC1EE25EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637889C00975665ABF68638F802B75D45FF36EB9D2243A4F8B5A6FCA7DBDB1FC311F39EFFDF887939037866D6147AF826D813971AD440DB09DE6E21AEF79746743A6F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE703ECDEEEF9F1DA999FA2833FD35BB23D9E625A9149C048EE9ECD01F8117BC8BEA471835C12D1D9774AD6D5ED66289B52BA9C0B312567BB23117882F44604297287769387670735201E561CDFBCA1751F6FD1C55BDD38FC3FD2E47CDBA5A96583BA9C0B312567BB2376E601842F6C81A19E625A9149C048EE902A1BE408319B29500AC0B2F9B62304D8FC6C240DEA7642DBF02ECDB25306B2B78CF848AE20165D0A6AB1C7CE11FEE364E7220B7C5505929735652A29929C6CC4224003CC836476E2F48590F00D11D6E2021AF6380DFAD1A18204E546F3947CB11811A4A51E3B096D1867E19FE1407959CC434672EE6371089D37D7C0E48F6C8AA50765F7900637765F0F6CCFF7A90D731C566533BA786AA5CC5B56E945C8DA
X-C1DE0DAB: 9604B64F49C60606AD91A466A1DEF99B296C473AB1E142185AC9E3593CE4B31AB1881A6453793CE9274300E5CE05BD4401A9E91200F654B013EF01FB607CB688C2E8B87D96DAF08B2675DD504B97884900984C754962A8979C2B6934AE262D3EE7EAB7254005DCED8DA55E71E02F9FC08E8E86DC7131B365E7726E8460B7C23C
X-C8649E89: 4E36BF7865823D7055A7F0CF078B5EC49A30900B95165D34987A0E8D235BB534D9DC02FC1593036CFE655DDB6DB19F08B7797AFB228CA849553D3CB9AC8DF09C1D7E09C32AA3244C0760ED576DCDAC581D712075E394BCE4C3B3ADDA61883BB5729B2BEF169E0186
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu530nj6fImhcD4MUrOEAnl0W826KZ9Q+tr5ycPtXkTV4k65bRjmOUUP8cvGozZ33TWg5HZplvhhXbhDGzqmQDTd6OAevLeAnq3Ra9uf7zvY2zzsIhlcp/Y7m53TZgf2aB4JOg4gkr2biojnfsvVopF4B/FdnlovQ6jHw==
X-Mailru-Sender: 7BC8351D16B0B010C7009B3D0DF1E70CC87E80EBEA436439C06B79763608D5C5CDB82BB1A2D1504CF45C9783F315B45EFB559BB5D741EB96451854136082E9E778274A4A9E9E44FD67EA787935ED9F1B
X-Mras: Ok
Received-SPF: pass client-ip=94.100.177.91; envelope-from=jim945@mail.ru;
 helo=smtp31.i.mail.ru
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-1.583, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 14 Sep 2022 19:00:52 -0000

This is a multi-part message in MIME format.
--------------aH48DIXOtPRPCuTzrbxSRHIR
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


12.09.2022 20:49, Zhang Boyang пишет:
> The code of dynamically adding new regions has two problems. First, it
> always invalidate disk caches, which decreases performance severely.
> Second, it request exactly "size" bytes for new region, ignoring region
> management overheads.
>
> This patch makes adding new regions more priority than disk cache
> invalidating. This patch also use "size + align + GRUB_MM_HEAP_GROW" as
> the size of new region. GRUB_MM_HEAP_GROW is set to 1MiB. This value can
> address the region overheads, and it can also improve the performance of
> small allocations when default heap is full.
>
> Fixes: 887f98f0db43 (mm: Allow dynamically requesting additional memory regions)
>
> Signed-off-by: Zhang Boyang<zhangboyang.id@gmail.com>
> ---
>   grub-core/kern/mm.c | 27 +++++++++++++++------------
>   include/grub/mm.h   |  2 ++
>   2 files changed, 17 insertions(+), 12 deletions(-)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 75f6eacbe..0836b9538 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -410,18 +410,21 @@ grub_memalign (grub_size_t align, grub_size_t size)
>   {
>     grub_mm_region_t r;
>     grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
> +  grub_size_t grow;
>     int count = 0;
>   
>     if (!grub_mm_base)
>       goto fail;
>   
> -  if (size > ~(grub_size_t) align)
> +  if (size > ~(grub_size_t) align ||
> +      (size + align) > ~(grub_size_t) GRUB_MM_HEAP_GROW)
>       goto fail;
>   
>     /* We currently assume at least a 32-bit grub_size_t,
> -     so limiting allocations to <adress space size> - 1MiB
> +     so limiting heap growth to <adress space size> - 1MiB
>        in name of sanity is beneficial. */
> -  if ((size + align) > ~(grub_size_t) 0x100000)
> +  grow = size + align + GRUB_MM_HEAP_GROW;
> +  if (grow > ~(grub_size_t) 0x100000)
>       goto fail;
>   
>     align = (align >> GRUB_MM_ALIGN_LOG2);
> @@ -443,22 +446,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
>     switch (count)
>       {
>       case 0:
> -      /* Invalidate disk caches.  */
> -      grub_disk_cache_invalidate_all ();
> -      count++;
> -      goto again;
> -
> -    case 1:
>         /* Request additional pages, contiguous */
>         count++;
>   
>         if (grub_mm_add_region_fn != NULL &&
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
>   	goto again;
>   
>         /* fallthrough  */
>   
> -    case 2:
> +    case 1:
>         /* Request additional pages, anything at all */
>         count++;
>   
> @@ -468,12 +465,18 @@ grub_memalign (grub_size_t align, grub_size_t size)
>              * Try again even if this fails, in case it was able to partially
>              * satisfy the request
>              */
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_NONE);
>             goto again;
>           }
>   
>         /* fallthrough */
>   
> +    case 2:
> +      /* Invalidate disk caches.  */
> +      grub_disk_cache_invalidate_all ();
> +      count++;
> +      goto again;
> +
>       default:
>         break;
>       }
> diff --git a/include/grub/mm.h b/include/grub/mm.h
> index f3bf87fa0..463096cd8 100644
> --- a/include/grub/mm.h
> +++ b/include/grub/mm.h
> @@ -29,6 +29,8 @@
>   # define NULL	((void *) 0)
>   #endif
>   
> +#define GRUB_MM_HEAP_GROW 0x100000
> +
>   #define GRUB_MM_ADD_REGION_NONE        0
>   #define GRUB_MM_ADD_REGION_CONSECUTIVE (1 << 0)
>   


In my case it works great.

--------------aH48DIXOtPRPCuTzrbxSRHIR
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">12.09.2022 20:49, Zhang Boyang пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20220912174952.3046-2-zhangboyang.id@gmail.com">
      <pre class="moz-quote-pre" wrap="">The code of dynamically adding new regions has two problems. First, it
always invalidate disk caches, which decreases performance severely.
Second, it request exactly "size" bytes for new region, ignoring region
management overheads.

This patch makes adding new regions more priority than disk cache
invalidating. This patch also use "size + align + GRUB_MM_HEAP_GROW" as
the size of new region. GRUB_MM_HEAP_GROW is set to 1MiB. This value can
address the region overheads, and it can also improve the performance of
small allocations when default heap is full.

Fixes: 887f98f0db43 (mm: Allow dynamically requesting additional memory regions)

Signed-off-by: Zhang Boyang <a class="moz-txt-link-rfc2396E" href="mailto:zhangboyang.id@gmail.com">&lt;zhangboyang.id@gmail.com&gt;</a>
---
 grub-core/kern/mm.c | 27 +++++++++++++++------------
 include/grub/mm.h   |  2 ++
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index 75f6eacbe..0836b9538 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -410,18 +410,21 @@ grub_memalign (grub_size_t align, grub_size_t size)
 {
   grub_mm_region_t r;
   grub_size_t n = ((size + GRUB_MM_ALIGN - 1) &gt;&gt; GRUB_MM_ALIGN_LOG2) + 1;
+  grub_size_t grow;
   int count = 0;
 
   if (!grub_mm_base)
     goto fail;
 
-  if (size &gt; ~(grub_size_t) align)
+  if (size &gt; ~(grub_size_t) align ||
+      (size + align) &gt; ~(grub_size_t) GRUB_MM_HEAP_GROW)
     goto fail;
 
   /* We currently assume at least a 32-bit grub_size_t,
-     so limiting allocations to &lt;adress space size&gt; - 1MiB
+     so limiting heap growth to &lt;adress space size&gt; - 1MiB
      in name of sanity is beneficial. */
-  if ((size + align) &gt; ~(grub_size_t) 0x100000)
+  grow = size + align + GRUB_MM_HEAP_GROW;
+  if (grow &gt; ~(grub_size_t) 0x100000)
     goto fail;
 
   align = (align &gt;&gt; GRUB_MM_ALIGN_LOG2);
@@ -443,22 +446,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
   switch (count)
     {
     case 0:
-      /* Invalidate disk caches.  */
-      grub_disk_cache_invalidate_all ();
-      count++;
-      goto again;
-
-    case 1:
       /* Request additional pages, contiguous */
       count++;
 
       if (grub_mm_add_region_fn != NULL &amp;&amp;
-          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
+          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
 	goto again;
 
       /* fallthrough  */
 
-    case 2:
+    case 1:
       /* Request additional pages, anything at all */
       count++;
 
@@ -468,12 +465,18 @@ grub_memalign (grub_size_t align, grub_size_t size)
            * Try again even if this fails, in case it was able to partially
            * satisfy the request
            */
-          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
+          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_NONE);
           goto again;
         }
 
       /* fallthrough */
 
+    case 2:
+      /* Invalidate disk caches.  */
+      grub_disk_cache_invalidate_all ();
+      count++;
+      goto again;
+
     default:
       break;
     }
diff --git a/include/grub/mm.h b/include/grub/mm.h
index f3bf87fa0..463096cd8 100644
--- a/include/grub/mm.h
+++ b/include/grub/mm.h
@@ -29,6 +29,8 @@
 # define NULL	((void *) 0)
 #endif
 
+#define GRUB_MM_HEAP_GROW 0x100000
+
 #define GRUB_MM_ADD_REGION_NONE        0
 #define GRUB_MM_ADD_REGION_CONSECUTIVE (1 &lt;&lt; 0)
 
</pre>
    </blockquote>
    <p><br>
    </p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="0"
          data-number-of-phrases="1"><span class="Q4iAWc">In my case it
            works great.</span></span></span></p>
  </body>
</html>

--------------aH48DIXOtPRPCuTzrbxSRHIR--

