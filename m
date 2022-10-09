Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohSRS-0001y2-Ls
	for mharc-grub-devel@gnu.org; Sun, 09 Oct 2022 05:17:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45956)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1ohSRM-0001td-4f
 for grub-devel@gnu.org; Sun, 09 Oct 2022 05:17:45 -0400
Received: from smtp35.i.mail.ru ([94.100.177.95]:57690)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1ohSRH-0007dC-Ik
 for grub-devel@gnu.org; Sun, 09 Oct 2022 05:17:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; 
 h=In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Content-Type:From:Subject:Content-Type:Content-Transfer-Encoding:To:Cc;
 bh=Pu46az+0n8kNqgnUzXFwuogztohQ5SLnRh+bkFOoO4I=; 
 t=1665307059;x=1665397059; 
 b=h2lYfPLUn+XTpyGym2PjL6GirKam1x5wFPbBUU2mys6ZoRty5v71g3tk+1oiOfqrb+Ta/63IFa2Ig3s7mvTnsHRmjyxKvujAZAm5oR9Kg53fiGEF9xFv+hExcwvNdSxH3RL4sg88I8LoAftpGgW7fBPToHmahxLXv7SzVifrb39nz78+PixAaI9PAN2SrWZuXyjHmbn3aUlFY0xcfo91ZNE0sAZazZgo9Z5jOt+vUFYFOs7EL1nmtCBOoMkgZjmRZrLif2W3RPAawGcbzv5eYw7wuIHs6W9ApUpE8mObbm3hiK37Smsh4ovtxtHoxgP8kq8qMsF+ayLZTel2eY/utQ==;
Received: by smtp35.i.mail.ru with esmtpa (envelope-from <jim945@mail.ru>)
 id 1ohSRC-0002Fe-OR
 for grub-devel@gnu.org; Sun, 09 Oct 2022 12:17:35 +0300
Content-Type: multipart/alternative;
 boundary="------------Lvo0Ok8oshljmgZKMhb0VYul"
Message-ID: <35c3d7e4-e356-24a6-c9c5-b738d107d9f7@mail.ru>
Date: Sun, 9 Oct 2022 12:17:34 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.3.2
Subject: Re: [PATCH v2 1/1] mm: Better handling of adding new regions
Content-Language: en-US
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
References: <20220912174952.3046-1-zhangboyang.id@gmail.com>
 <20220912174952.3046-2-zhangboyang.id@gmail.com> <YzBewfBr7OlfTGfU@ncase>
 <20221006130728.ln5c2pkxnnprqeyd@tomti.i.net-space.pl>
From: jim945 <jim945@mail.ru>
In-Reply-To: <20221006130728.ln5c2pkxnnprqeyd@tomti.i.net-space.pl>
Authentication-Results: smtp35.i.mail.ru; auth=pass smtp.auth=jim945@mail.ru
 smtp.mailfrom=jim945@mail.ru
X-Mailru-Src: smtp
X-4EC0790: 10
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9F0D6B4A195F95273D5EF436E5BC1C1DD6B98E5F6CD42F282182A05F538085040C291876F2B7B0FF6B78B6A9742B8202A68AFEAD8AA2E64CFC5A007036669C178
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7D6C738B43260D4C7EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F790063771C846A5973DEE7E8638F802B75D45FF36EB9D2243A4F8B5A6FCA7DBDB1FC311F39EFFDF887939037866D6147AF826D8B3E16D0D68B2E95D438CCF98385D41796F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE7A3E989B1926288338941B15DA834481FA18204E546F3947C188B2BFCDC338A02F6B57BC7E64490618DEB871D839B7333395957E7521B51C2DFABB839C843B9C08941B15DA834481F8AA50765F79006370BDD70ABAC747F53389733CBF5DBD5E9B5C8C57E37DE458BD9DD9810294C998ED8FC6C240DEA76428AA50765F7900637DF429750D82F0E5BD81D268191BDAD3DBD4B6F7A4D31EC0BEA7A3FFF5B025636D81D268191BDAD3D78DA827A17800CE737442DA2E59D4932CD04E86FAF290E2DB606B96278B59C421DD303D21008E29813377AFFFEAFD269176DF2183F8FC7C0D75EB778CE7D8A0C68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A392ACC50219273B5BD878999F024A8B2D6543847C11F186F3C59DAA53EE0834AAEE
X-C8649E89: 4E36BF7865823D7055A7F0CF078B5EC49A30900B95165D34BF5454112BD5BFD722D22FE681026C679BC831111E2A5CA83BE838C2FDFA0C518417AFB48AF9C1FD1D7E09C32AA3244CA7E521077E936D890DF35BBC1924CFEFA95CA90A1D8AC5653EB3F6AD6EA9203E
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu530nj6fImhcD4MUrOEAnl0W826KZ9Q+tr5ycPtXkTV4k65bRjmOUUP8cvGozZ33TWg5HZplvhhXbhDGzqmQDTd6OAevLeAnq3Ra9uf7zvY2zzsIhlcp/Y7m53TZgf2aB4JOg4gkr2biojU+oPJTKB2EznI5UD2t8+fA==
X-Mailru-Sender: 00097D31F91C944BCDD2B7642F5DCAF2828495F1459CEA91939D08916008D9AF713B82D3B60704E9D4DCF7DF7BF12E811458020726E2BC9F511FF2930B279AAA84285AF20BA446005FEEDEB644C299C0ED14614B50AE0675
X-Mras: Ok
Received-SPF: pass client-ip=94.100.177.95; envelope-from=jim945@mail.ru;
 helo=smtp35.i.mail.ru
X-Spam_score_int: -60
X-Spam_score: -6.1
X-Spam_bar: ------
X-Spam_report: (-6.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-3.588, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 09 Oct 2022 09:17:46 -0000

This is a multi-part message in MIME format.
--------------Lvo0Ok8oshljmgZKMhb0VYul
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


06.10.2022 16:07, Daniel Kiper пишет:
> On Sun, Sep 25, 2022 at 03:59:50PM +0200, Patrick Steinhardt wrote:
>> On Tue, Sep 13, 2022 at 01:49:52AM +0800, Zhang Boyang wrote:
>>> The code of dynamically adding new regions has two problems. First, it
>>> always invalidate disk caches, which decreases performance severely.
>>> Second, it request exactly "size" bytes for new region, ignoring region
>>> management overheads.
>>>
>>> This patch makes adding new regions more priority than disk cache
>>> invalidating. This patch also use "size + align + GRUB_MM_HEAP_GROW" as
>>> the size of new region. GRUB_MM_HEAP_GROW is set to 1MiB. This value can
>>> address the region overheads, and it can also improve the performance of
>>> small allocations when default heap is full.
>>>
>>> Fixes: 887f98f0db43 (mm: Allow dynamically requesting additional memory regions)
>> It might be sensible to split this up into two patches, one to change
>> when we drop caches and one to round requested sizes more intelligently.
> Yes, I agree with Patrick.
>
>>> Signed-off-by: Zhang Boyang<zhangboyang.id@gmail.com>
>>> ---
>>>   grub-core/kern/mm.c | 27 +++++++++++++++------------
>>>   include/grub/mm.h   |  2 ++
>>>   2 files changed, 17 insertions(+), 12 deletions(-)
>>>
>>> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
>>> index 75f6eacbe..0836b9538 100644
>>> --- a/grub-core/kern/mm.c
>>> +++ b/grub-core/kern/mm.c
>>> @@ -410,18 +410,21 @@ grub_memalign (grub_size_t align, grub_size_t size)
>>>   {
>>>     grub_mm_region_t r;
>>>     grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
>>> +  grub_size_t grow;
>>>     int count = 0;
>>>
>>>     if (!grub_mm_base)
>>>       goto fail;
>>>
>>> -  if (size > ~(grub_size_t) align)
>>> +  if (size > ~(grub_size_t) align ||
>>> +      (size + align) > ~(grub_size_t) GRUB_MM_HEAP_GROW)
>>>       goto fail;
>>>
>>>     /* We currently assume at least a 32-bit grub_size_t,
>>> -     so limiting allocations to <adress space size> - 1MiB
>>> +     so limiting heap growth to <adress space size> - 1MiB
>>>        in name of sanity is beneficial. */
>>> -  if ((size + align) > ~(grub_size_t) 0x100000)
>>> +  grow = size + align + GRUB_MM_HEAP_GROW;
>>> +  if (grow > ~(grub_size_t) 0x100000)
>>>       goto fail;
>> I wonder whether we want to be a bit more intelligent. It feels like the
>> wrong thing to do to always add 1MB to the request regardless of the
>> requested size. It is probably sensible for small requests, but when you
>> request hundreds of megabytes adding a single megabyte feels rather
>> worthless to me.
>>
>> Maybe we could use some kind of buckets instead, e.g.:
>>
>>      - Up to 256kB: allocate 1MB.
>>      - Up to 2048kB: allocate 8MB.
>>      - Up to 16MB: allocate 64MB.
>>
>> I just make up these numbers, but they should help demonstrate what I
>> mean.
> Adding more than 1 MiB may lead to situation when we are not able to
> boot machine which still has e.g. 64 MiB essentially free but allocated
> for GRUB heap. So, I would stick with 1 MiB even if it is not very
> efficient for larger sizes. Additionally, assuming large memory
> allocations follow large allocations is not always (often?) true.
> Though I would improve algorithm a bit:
>
> grow = ALIGN_UP (size + GRUB_MM_HEAP_GROW, GRUB_MM_HEAP_GROW);
>
> And more importantly this calculations should happen in switch below.
>
>>>     align = (align >> GRUB_MM_ALIGN_LOG2);
>>> @@ -443,22 +446,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
>>>     switch (count)
>>>       {
>>>       case 0:
>>> -      /* Invalidate disk caches.  */
>>> -      grub_disk_cache_invalidate_all ();
>>> -      count++;
>>> -      goto again;
>>> -
>>> -    case 1:
>> It feels sensible to reverse the order here so that we end up trying to
>> satisfy allocations by requesting new pages first. So only when we get
>> into the situation where we really cannot satisfy the request we try to
>> reclaim memory as a last-effort strategy.
> Yes, I agree.
>
> Daniel

/* Invalidate disk caches. */ in case 0 causes a long loading time.

Script to assemble grab.efi and prefix in SFS. For testing this.

Does not appear in qemu.

The TEST_GRUB directory will contain files that need to be copied to the 
flash drive.



pwd="$PWD"
workdir=`dirname "$(readlink -e "$0")"`
tmp=$(mktemp -d /tmp/grub-memdisk-XXXXXXXXX)

modules="/lib/grub/x86_64-efi"

if [ -d "${tmp}" ] ; then rm -rf "${tmp}" ; fi
mkdir -p "${tmp}"/settings
cat << EOF >> "${tmp}"/settings/config.cfg
set root=memdisk
normal /boot/grub/memdisk.cfg
EOF

cat << EOF >> "${tmp}"/settings/memdisk.cfg
search -s -f /gp.loop
loopback memdiskgp /gp.loop
set prefix=(memdiskgp)/boot/grub
set root=memdiskgp
configfile /boot/grub/grub.cfg
EOF

cat << EOF >> "${tmp}"/settings/grub.cfg
menuentry "===TEST===" {
echo "===TEST==="
sleep 1
}
EOF

# Make memdisk 1
mkdir -p "${tmp}"/memdisk
mkdir -p "${tmp}"/memdisk/boot/grub
cp "${tmp}"/settings/memdisk.cfg "${tmp}"/memdisk/boot/grub/memdisk.cfg

cd "$tmp"/memdisk
find ./boot | cpio -o -H newc > "${tmp}"/memdisk.loop #2> /dev/null
cd "$pwd"
rm -r "${tmp}"/memdisk
# Make memdisk 1

# Make memdisk 2
mkdir "${tmp}"/prefix_img

mkdir -p "${tmp}"/prefix_img/boot/grub/x86_64-efi
echo "Copying x86_64-efi modules"
cp "${modules}"/*.mod "${tmp}"/prefix_img/boot/grub/x86_64-efi/
cp "${modules}"/*.lst "${tmp}"/prefix_img/boot/grub/x86_64-efi/
cp "${tmp}"/settings/grub.cfg "${tmp}"/prefix_img/boot/grub/grub.cfg
echo "Generate gp.loop"
mksquashfs "$tmp"/prefix_img/ "${tmp}"/gp.loop -all-root &> /dev/null
# Make memdisk 2

echo "Generate grubx64.efi"
builtin_pl="cpio exfat ext2 fat gzio iso9660 loopback lzopio newc normal 
ntfs part_gpt part_msdos probe read search tar test configfile echo xzio 
squash4 sfs memdisk"

grub-mkimage -d "${modules}" -m "${tmp}"/memdisk.loop -p "/boot/grub" -c 
"${tmp}"/settings/config.cfg -o "${tmp}"/grubx64.efi -O x86_64-efi 
$builtin_pl

echo "Copying files in ${workdir}/TEST_GRUB"
mkdir -p "${workdir}"/TEST_GRUB/EFI/BOOT
cp "${tmp}"/grubx64.efi "${workdir}"/TEST_GRUB/EFI/BOOT/BOOTX64.EFI
cp "${tmp}"/gp.loop "${workdir}"/TEST_GRUB/gp.loop

rm -rf "${tmp}"

--------------Lvo0Ok8oshljmgZKMhb0VYul
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">06.10.2022 16:07, Daniel Kiper пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20221006130728.ln5c2pkxnnprqeyd@tomti.i.net-space.pl">
      <pre class="moz-quote-pre" wrap="">On Sun, Sep 25, 2022 at 03:59:50PM +0200, Patrick Steinhardt wrote:
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">On Tue, Sep 13, 2022 at 01:49:52AM +0800, Zhang Boyang wrote:
</pre>
        <blockquote type="cite">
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
</pre>
        </blockquote>
        <pre class="moz-quote-pre" wrap="">
It might be sensible to split this up into two patches, one to change
when we drop caches and one to round requested sizes more intelligently.
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Yes, I agree with Patrick.

</pre>
      <blockquote type="cite">
        <blockquote type="cite">
          <pre class="moz-quote-pre" wrap="">Signed-off-by: Zhang Boyang <a class="moz-txt-link-rfc2396E" href="mailto:zhangboyang.id@gmail.com">&lt;zhangboyang.id@gmail.com&gt;</a>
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
</pre>
        </blockquote>
        <pre class="moz-quote-pre" wrap="">
I wonder whether we want to be a bit more intelligent. It feels like the
wrong thing to do to always add 1MB to the request regardless of the
requested size. It is probably sensible for small requests, but when you
request hundreds of megabytes adding a single megabyte feels rather
worthless to me.

Maybe we could use some kind of buckets instead, e.g.:

    - Up to 256kB: allocate 1MB.
    - Up to 2048kB: allocate 8MB.
    - Up to 16MB: allocate 64MB.

I just make up these numbers, but they should help demonstrate what I
mean.
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Adding more than 1 MiB may lead to situation when we are not able to
boot machine which still has e.g. 64 MiB essentially free but allocated
for GRUB heap. So, I would stick with 1 MiB even if it is not very
efficient for larger sizes. Additionally, assuming large memory
allocations follow large allocations is not always (often?) true.
Though I would improve algorithm a bit:

grow = ALIGN_UP (size + GRUB_MM_HEAP_GROW, GRUB_MM_HEAP_GROW);

And more importantly this calculations should happen in switch below.

</pre>
      <blockquote type="cite">
        <blockquote type="cite">
          <pre class="moz-quote-pre" wrap="">   align = (align &gt;&gt; GRUB_MM_ALIGN_LOG2);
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
</pre>
        </blockquote>
        <pre class="moz-quote-pre" wrap="">
It feels sensible to reverse the order here so that we end up trying to
satisfy allocations by requesting new pages first. So only when we get
into the situation where we really cannot satisfy the request we try to
reclaim memory as a last-effort strategy.
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Yes, I agree.

Daniel
</pre>
    </blockquote>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc">/* Invalidate disk caches.</span></span> <span
          class="JLqJ4b ChMk0b"><span class="Q4iAWc">*/ in case 0 causes
            a long loading time.</span></span><span class="JLqJ4b"><span
            class="Q4iAWc"> <br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b"><span
            class="Q4iAWc"> </span></span><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc">Script to assemble grab.efi and prefix in
            SFS.</span></span> <span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc">For testing this.</span></span><span
          class="JLqJ4b"><span class="Q4iAWc"><br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc">Does not appear in qemu.</span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc">The TEST_GRUB directory will contain files
            that need to be copied to the flash drive.</span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc"><br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"><span
            class="Q4iAWc"><br>
            pwd="$PWD"<br>
            workdir=`dirname "$(readlink -e "$0")"`<br>
            tmp=$(mktemp -d /tmp/grub-memdisk-XXXXXXXXX)<br>
            <br>
            modules="/lib/grub/x86_64-efi"<br>
            <br>
            if [ -d "${tmp}" ] ; then rm -rf "${tmp}" ; fi<br>
            mkdir -p "${tmp}"/settings<br>
            cat &lt;&lt; EOF &gt;&gt; "${tmp}"/settings/config.cfg<br>
            set root=memdisk<br>
            normal /boot/grub/memdisk.cfg<br>
            EOF<br>
            <br>
            cat &lt;&lt; EOF &gt;&gt; "${tmp}"/settings/memdisk.cfg<br>
            search -s -f /gp.loop<br>
            loopback memdiskgp /gp.loop<br>
            set prefix=(memdiskgp)/boot/grub<br>
            set root=memdiskgp<br>
            configfile /boot/grub/grub.cfg<br>
            EOF<br>
            <br>
            cat &lt;&lt; EOF &gt;&gt; "${tmp}"/settings/grub.cfg<br>
            menuentry "===TEST===" {<br>
            echo "===TEST==="<br>
            sleep 1<br>
            }<br>
            EOF<br>
            <br>
            # Make memdisk 1<br>
            mkdir -p "${tmp}"/memdisk<br>
            mkdir -p "${tmp}"/memdisk/boot/grub<br>
            cp "${tmp}"/settings/memdisk.cfg
            "${tmp}"/memdisk/boot/grub/memdisk.cfg<br>
            <br>
            cd "$tmp"/memdisk<br>
            find ./boot | cpio -o -H newc &gt; "${tmp}"/memdisk.loop
            #2&gt; /dev/null<br>
            cd "$pwd"<br>
            rm -r "${tmp}"/memdisk<br>
            # Make memdisk 1<br>
            <br>
            # Make memdisk 2<br>
            mkdir "${tmp}"/prefix_img<br>
            <br>
            mkdir -p "${tmp}"/prefix_img/boot/grub/x86_64-efi<br>
            echo "Copying x86_64-efi modules"<br>
            cp "${modules}"/*.mod
            "${tmp}"/prefix_img/boot/grub/x86_64-efi/<br>
            cp "${modules}"/*.lst
            "${tmp}"/prefix_img/boot/grub/x86_64-efi/<br>
            cp "${tmp}"/settings/grub.cfg
            "${tmp}"/prefix_img/boot/grub/grub.cfg<br>
            echo "Generate gp.loop"<br>
            mksquashfs "$tmp"/prefix_img/ "${tmp}"/gp.loop -all-root
            &amp;&gt; /dev/null<br>
            # Make memdisk 2<br>
            <br>
            echo "Generate grubx64.efi"<br>
            builtin_pl="cpio exfat ext2 fat gzio iso9660 loopback lzopio
            newc normal ntfs part_gpt part_msdos probe read search tar
            test configfile echo xzio squash4 sfs memdisk"<br>
            <br>
            grub-mkimage -d "${modules}" -m "${tmp}"/memdisk.loop -p
            "/boot/grub" -c "${tmp}"/settings/config.cfg -o
            "${tmp}"/grubx64.efi -O x86_64-efi $builtin_pl<br>
            <br>
            echo "Copying files in ${workdir}/TEST_GRUB"<br>
            mkdir -p "${workdir}"/TEST_GRUB/EFI/BOOT<br>
            cp "${tmp}"/grubx64.efi
            "${workdir}"/TEST_GRUB/EFI/BOOT/BOOTX64.EFI<br>
            cp "${tmp}"/gp.loop "${workdir}"/TEST_GRUB/gp.loop<br>
            <br>
            rm -rf "${tmp}"<br>
          </span></span></span><span class="VIiyi" lang="en"><span
          class="JLqJ4b ChMk0b"><span class="Q4iAWc"></span></span></span></p>
  </body>
</html>

--------------Lvo0Ok8oshljmgZKMhb0VYul--

