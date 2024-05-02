Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A72E0C4345F
	for <grub-devel@archiver.kernel.org>; Thu,  2 May 2024 06:50:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2QGX-0006ii-US; Thu, 02 May 2024 02:50:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s2QGV-0006i3-9n
 for grub-devel@gnu.org; Thu, 02 May 2024 02:49:59 -0400
Received: from [202.120.2.232] (helo=smtp232.sjtu.edu.cn)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s2QGR-0006zT-3t
 for grub-devel@gnu.org; Thu, 02 May 2024 02:49:59 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id 26A621009C322;
 Thu,  2 May 2024 14:49:36 +0800 (CST)
Received: from [192.168.25.134] (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id A955E37C987;
 Thu,  2 May 2024 14:49:32 +0800 (CST)
Message-ID: <64d5a5e9-7423-43ab-850e-86167d93b33f@sjtu.edu.cn>
Date: Thu, 2 May 2024 14:49:32 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/2] Introduce EROFS support
To: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <56689f82-be73-43cb-b1bb-68fea1b54715@linux.alibaba.com>
 <95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net>
Content-Language: en-US
Cc: zhaoyifan@sjtu.edu.cn, Gao Xiang <hsiangkao@linux.alibaba.com>
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
In-Reply-To: <95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net>
X-Host-Lookup-Failed: Reverse DNS lookup failed for 202.120.2.232 (deferred)
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_SORBS_WEB=1.5, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2407274937218868281=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============2407274937218868281==
Content-Type: multipart/alternative;
 boundary="------------qm05pERapkhuARXdyBepsNK4"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------qm05pERapkhuARXdyBepsNK4
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 5/1/24 9:22 PM, Daniel Axtens wrote:
> Hi,
>
>>
>> Could you help have another look at this latest version?
>> Is it ready for merging (Yifan has been working on for almost one year
>> in his leisure time) so that kernel/initrd can be loaded then..
>> Any comment would be much helpful.
>>
>
> I am doing this in my leisure time too - I appreciate your patience 
> and sorry it’s taking a while!
>
> Thanks for the new version. I can confirm that I no longer see the 
> ASAN issues I identified on v9.
Your testing effort is very important for this patchset. Thank you for 
your contribution!
>
> I had one other “maybe” finding. There’s a potentially very large 
> allocation in the symlink code:
>
> +  if (grub_add (erofs_inode_file_size (node), 1, &sz))
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_RANGE, N_ ("overflow is detected"));
> +      return NULL;
> +    }
> +
> +  symlink = grub_malloc (sz);
> +  if (!symlink)
> +    return NULL;
>
> I don’t know if this is actually wrong or if the filesystem spec 
> permits the size here to be very large. At any rate if the memory 
> allocation cannot be satisfied the grub allocator will return NULL 
> which you catch correctly. I’m not sure if this needs any change, but 
> I wanted to bring it to your attention anyway just in case.

I believe your suggestion is reasonable. Currently, we are relying on 
the failure of malloc to catch overly large (potentially malicious) 
symlink sizes, which is not an elegant solution.

In the next version, we will introduce a maximum PATH_LEN (such as 
4096), and will produce an error when the symlink is too long.

>
> I found no crash issues in the fuzzers not running ASAN. In total, 
> there were over 14 billion executions of a basic fuzz harness over 
> about 7 days. I’m rerunning the fuzzers with the new build but I don’t 
> expect anything will pop up.
>
> Congratulations, as far as I can tell, your filesystem implementation 
> is one of the most safe against arbitrary input in all of grub.

Thank you once again for your time and contribution!


Kind regards,

Yifan Zhao

>
> For this series:
> Tested-by: Daniel Axtens <dja@axtens.net> # fuzz testing only
>
> Kind regards,
> Daniel
>
>> Thanks,
>> Gao Xiang
>>
>>> Yifan Zhao (2):
>>>   fs/erofs: Add support for EROFS
>>>   fs/erofs: Add tests for EROFS in grub-fs-tester
>>>  .gitignore                   |   1 +
>>>  INSTALL                      |   8 +-
>>>  Makefile.util.def            |   7 +
>>>  docs/grub.texi               |   3 +-
>>>  grub-core/Makefile.core.def  |   5 +
>>>  grub-core/fs/erofs.c         | 984 +++++++++++++++++++++++++++++++++++
>>>  grub-core/kern/misc.c        |  14 +
>>>  include/grub/misc.h          |   1 +
>>>  tests/erofs_test.in          |  20 +
>>>  tests/util/grub-fs-tester.in |  32 +-
>>>  10 files changed, 1063 insertions(+), 12 deletions(-)
>>>  create mode 100644 grub-core/fs/erofs.c
>>>  create mode 100644 tests/erofs_test.in
>>> Interdiff against v7:
>>> diff --git a/grub-core/fs/erofs.c b/grub-core/fs/erofs.c
>>> index 5b89b7924..13f92e71a 100644
>>> --- a/grub-core/fs/erofs.c
>>> +++ b/grub-core/fs/erofs.c
>>> @@ -101,6 +101,7 @@ struct grub_erofs_inode_chunk_info
>>>    #define EROFS_NULL_ADDR1
>>>  #define EROFS_NAME_LEN255
>>> +#define EROFS_MIN_LOG2_BLOCK_SIZE9
>>>  #define EROFS_MAX_LOG2_BLOCK_SIZE16
>>>    struct grub_erofs_inode_chunk_index
>>> @@ -558,7 +559,7 @@ erofs_iterate_dir (grub_fshelp_node_t dir, 
>>> grub_fshelp_iterate_dir_hook_t hook,
>>> goto not_found;
>>>          nameoff = grub_le_to_cpu16 (de->nameoff);
>>> -      if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff > 
>>> maxsize)
>>> +      if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >= 
>>> maxsize)
>>> {
>>>  grub_error (GRUB_ERR_BAD_FS,
>>>      "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,
>>> @@ -587,11 +588,12 @@ erofs_iterate_dir (grub_fshelp_node_t dir, 
>>> grub_fshelp_iterate_dir_hook_t hook,
>>>  fdiro->inode_loaded = false;
>>>  nameoff = grub_le_to_cpu16 (de->nameoff);
>>> - if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff > maxsize)
>>> + if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >= maxsize)
>>>    {
>>>      grub_error (GRUB_ERR_BAD_FS,
>>>  "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,
>>>  nameoff, dir->ino);
>>> +     grub_free (fdiro);
>>>      goto not_found;
>>>    }
>>>  @@ -607,6 +609,7 @@ erofs_iterate_dir (grub_fshelp_node_t dir, 
>>> grub_fshelp_iterate_dir_hook_t hook,
>>>  "invalid de_namelen %" PRIuGRUB_SIZE
>>>  " @ inode %" PRIuGRUB_UINT64_T,
>>>  de_namelen, dir->ino);
>>> +     grub_free (fdiro);
>>>      goto not_found;
>>>    }
>>>  @@ -700,6 +703,7 @@ erofs_mount (grub_disk_t disk, bool read_root)
>>>    if (err != GRUB_ERR_NONE)
>>>      return NULL;
>>>    if (sb.magic != grub_cpu_to_le32_compile_time (EROFS_MAGIC) ||
>>> +      grub_le_to_cpu32 (sb.log2_blksz) < EROFS_MIN_LOG2_BLOCK_SIZE ||
>>>        grub_le_to_cpu32 (sb.log2_blksz) > EROFS_MAX_LOG2_BLOCK_SIZE)
>>>      {
>>>        grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
>>> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>>> index ecb27fa5a..67240d64d 100644
>>> --- a/grub-core/kern/misc.c
>>> +++ b/grub-core/kern/misc.c
>>> @@ -602,7 +602,7 @@ grub_strnlen (const char *s, grub_size_t n)
>>>    if (n == 0)
>>>      return 0;
>>>  -  while (*p && n--)
>>> +  while (n-- && *p)
>>>      p++;
>>>      return p - s;
>
--------------qm05pERapkhuARXdyBepsNK4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 5/1/24 9:22 PM, Daniel Axtens wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net">
      <meta http-equiv="content-type" content="text/html; charset=UTF-8">
      Hi,
      <div><br>
      </div>
      <div>
        <div>
          <blockquote type="cite">
            <div>
              <div><br>
                Could you help have another look at this latest version?<br>
                Is it ready for merging (Yifan has been working on for
                almost one year<br>
                in his leisure time) so that kernel/initrd can be loaded
                then..<br>
                Any comment would be much helpful.<br>
                <br>
              </div>
            </div>
          </blockquote>
          <div><br>
          </div>
          <div>I am doing this in my leisure time too - I appreciate
            your patience and sorry it’s taking a while!</div>
          <div><br>
          </div>
          <div>Thanks for the new version. I can confirm that I no
            longer see the ASAN issues I identified on v9.</div>
        </div>
      </div>
    </blockquote>
    Your testing effort is very important for this patchset. Thank you
    for your contribution!<br>
    <blockquote type="cite"
      cite="mid:95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net">
      <div>
        <div>
          <div><br>
          </div>
          <div>I had one other “maybe” finding. There’s a potentially
            very large allocation in the symlink code:</div>
          <div><br>
          </div>
          <div>
            <div>+  if (grub_add (erofs_inode_file_size (node), 1,
              &amp;sz))</div>
            <div>+    {</div>
            <div>+      grub_error (GRUB_ERR_OUT_OF_RANGE, N_ ("overflow
              is detected"));</div>
            <div>+      return NULL;</div>
            <div>+    }</div>
            <div>+</div>
            <div>+  symlink = grub_malloc (sz);</div>
            <div>+  if (!symlink)</div>
            <div>+    return NULL;</div>
          </div>
          <div><br>
          </div>
          <div>I don’t know if this is actually wrong or if the
            filesystem spec permits the size here to be very large. At
            any rate if the memory allocation cannot be satisfied the
            grub allocator will return NULL which you catch correctly.
            I’m not sure if this needs any change, but I wanted to bring
            it to your attention anyway just in case.</div>
        </div>
      </div>
    </blockquote>
    <p>I believe your suggestion is reasonable. Currently, we are
      relying on the failure of malloc to catch overly large
      (potentially malicious) symlink sizes, which is not an elegant
      solution.</p>
    <p>In the next version, we will introduce a maximum PATH_LEN (such
      as 4096), and will produce an error when the symlink is too long.<br>
    </p>
    <blockquote type="cite"
      cite="mid:95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net">
      <div>
        <div>
          <div><br>
          </div>
          <div>I found no crash issues in the fuzzers not running ASAN.
            In total, there were over 14 billion executions of a basic
            fuzz harness over about 7 days. I’m rerunning the fuzzers
            with the new build but I don’t expect anything will pop up.</div>
          <div><br>
          </div>
          <div>Congratulations, as far as I can tell, your filesystem
            implementation is one of the most safe against arbitrary
            input in all of grub.</div>
        </div>
      </div>
    </blockquote>
    <p>Thank you once again for your time and contribution!</p>
    <p><br>
    </p>
    <p>Kind regards,<br>
    </p>
    <p>Yifan Zhao</p>
    <blockquote type="cite"
      cite="mid:95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net">
      <div>
        <div>
          <div><br>
          </div>
          <div>For this series:</div>
          <div>Tested-by: Daniel Axtens &lt;<a
              href="mailto:dja@axtens.net" moz-do-not-send="true"
              class="moz-txt-link-freetext">dja@axtens.net</a>&gt; #
            fuzz testing only</div>
          <div><br>
          </div>
          <div>Kind regards,</div>
          <div>Daniel</div>
          <br>
          <blockquote type="cite">
            <div>
              <div>Thanks,<br>
                Gao Xiang<br>
                <br>
                <blockquote type="cite">Yifan Zhao (2):<br>
                    fs/erofs: Add support for EROFS<br>
                    fs/erofs: Add tests for EROFS in grub-fs-tester<br>
                   .gitignore                   |   1 +<br>
                   INSTALL                      |   8 +-<br>
                   Makefile.util.def            |   7 +<br>
                   docs/grub.texi               |   3 +-<br>
                   grub-core/Makefile.core.def  |   5 +<br>
                   grub-core/fs/erofs.c         | 984
                  +++++++++++++++++++++++++++++++++++<br>
                   grub-core/kern/misc.c        |  14 +<br>
                   include/grub/misc.h          |   1 +<br>
                   tests/erofs_test.in          |  20 +<br>
                   tests/util/grub-fs-tester.in |  32 +-<br>
                   10 files changed, 1063 insertions(+), 12 deletions(-)<br>
                   create mode 100644 grub-core/fs/erofs.c<br>
                   create mode 100644 tests/erofs_test.in<br>
                  Interdiff against v7:<br>
                  diff --git a/grub-core/fs/erofs.c
                  b/grub-core/fs/erofs.c<br>
                  index 5b89b7924..13f92e71a 100644<br>
                  --- a/grub-core/fs/erofs.c<br>
                  +++ b/grub-core/fs/erofs.c<br>
                  @@ -101,6 +101,7 @@ struct grub_erofs_inode_chunk_info<br>
                     #define EROFS_NULL_ADDR<span class="Apple-tab-span"
                  style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>1<br>
                   #define EROFS_NAME_LEN<span class="Apple-tab-span"
                  style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>255<br>
                  +#define EROFS_MIN_LOG2_BLOCK_SIZE<span
                  class="Apple-tab-span" style="white-space:pre">	</span>9<br>
                   #define EROFS_MAX_LOG2_BLOCK_SIZE<span
                  class="Apple-tab-span" style="white-space:pre">	</span>16<br>
                     struct grub_erofs_inode_chunk_index<br>
                  @@ -558,7 +559,7 @@ erofs_iterate_dir
                  (grub_fshelp_node_t dir,
                  grub_fshelp_iterate_dir_hook_t hook,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>goto
                  not_found;<br>
                           nameoff = grub_le_to_cpu16 (de-&gt;nameoff);<br>
                  -      if (nameoff &lt; sizeof (struct
                  grub_erofs_dirent) || nameoff &gt; maxsize)<br>
                  +      if (nameoff &lt; sizeof (struct
                  grub_erofs_dirent) || nameoff &gt;= maxsize)<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>{<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                   grub_error (GRUB_ERR_BAD_FS,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                       "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,<br>
                  @@ -587,11 +588,12 @@ erofs_iterate_dir
                  (grub_fshelp_node_t dir,
                  grub_fshelp_iterate_dir_hook_t hook,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                   fdiro-&gt;inode_loaded = false;<br>
                     <span class="Apple-tab-span"
                  style="white-space:pre">	</span>  nameoff =
                  grub_le_to_cpu16 (de-&gt;nameoff);<br>
                  -<span class="Apple-tab-span" style="white-space:pre">	</span>
                   if (nameoff &lt; sizeof (struct grub_erofs_dirent) ||
                  nameoff &gt; maxsize)<br>
                  +<span class="Apple-tab-span" style="white-space:pre">	</span>
                   if (nameoff &lt; sizeof (struct grub_erofs_dirent) ||
                  nameoff &gt;= maxsize)<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                     {<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                       grub_error (GRUB_ERR_BAD_FS,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                   "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                   nameoff, dir-&gt;ino);<br>
                  +<span class="Apple-tab-span" style="white-space:pre">	</span>
                       grub_free (fdiro);<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                       goto not_found;<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                     }<br>
                   @@ -607,6 +609,7 @@ erofs_iterate_dir
                  (grub_fshelp_node_t dir,
                  grub_fshelp_iterate_dir_hook_t hook,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                   "invalid de_namelen %" PRIuGRUB_SIZE<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                   " @ inode %" PRIuGRUB_UINT64_T,<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span><span
                  class="Apple-tab-span" style="white-space:pre">	</span>
                   de_namelen, dir-&gt;ino);<br>
                  +<span class="Apple-tab-span" style="white-space:pre">	</span>
                       grub_free (fdiro);<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                       goto not_found;<br>
                   <span class="Apple-tab-span" style="white-space:pre">	</span>
                     }<br>
                   @@ -700,6 +703,7 @@ erofs_mount (grub_disk_t disk,
                  bool read_root)<br>
                     if (err != GRUB_ERR_NONE)<br>
                       return NULL;<br>
                     if (sb.magic != grub_cpu_to_le32_compile_time
                  (EROFS_MAGIC) ||<br>
                  +      grub_le_to_cpu32 (sb.log2_blksz) &lt;
                  EROFS_MIN_LOG2_BLOCK_SIZE ||<br>
                         grub_le_to_cpu32 (sb.log2_blksz) &gt;
                  EROFS_MAX_LOG2_BLOCK_SIZE)<br>
                       {<br>
                         grub_error (GRUB_ERR_BAD_FS, "not a valid erofs
                  filesystem");<br>
                  diff --git a/grub-core/kern/misc.c
                  b/grub-core/kern/misc.c<br>
                  index ecb27fa5a..67240d64d 100644<br>
                  --- a/grub-core/kern/misc.c<br>
                  +++ b/grub-core/kern/misc.c<br>
                  @@ -602,7 +602,7 @@ grub_strnlen (const char *s,
                  grub_size_t n)<br>
                     if (n == 0)<br>
                       return 0;<br>
                   -  while (*p &amp;&amp; n--)<br>
                  +  while (n-- &amp;&amp; *p)<br>
                       p++;<br>
                       return p - s;<br>
                </blockquote>
              </div>
            </div>
          </blockquote>
        </div>
        <br>
      </div>
    </blockquote>
  </body>
</html>

--------------qm05pERapkhuARXdyBepsNK4--


--===============2407274937218868281==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2407274937218868281==--

