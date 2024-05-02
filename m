Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21746C4345F
	for <grub-devel@archiver.kernel.org>; Thu,  2 May 2024 06:42:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2Q8h-0003w6-TS; Thu, 02 May 2024 02:41:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s2Q8e-0003vG-2N
 for grub-devel@gnu.org; Thu, 02 May 2024 02:41:52 -0400
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s2Q8a-000577-BO
 for grub-devel@gnu.org; Thu, 02 May 2024 02:41:51 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id DF8A710063D7D;
 Thu,  2 May 2024 14:41:25 +0800 (CST)
Received: from [192.168.25.134] (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id B7C8F37C98F;
 Thu,  2 May 2024 14:41:21 +0800 (CST)
Message-ID: <2c8a11c7-a9f9-4d4b-9e41-cfd7288841d8@sjtu.edu.cn>
Date: Thu, 2 May 2024 14:41:21 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/2] fs/erofs: Add support for EROFS
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
 <e2155e0d-74a0-409b-93bb-1773995fa89e@sjtu.edu.cn>
 <CAEaD8JPCvOgcp_4eJd8ET4vV-mNW1MkAsXdi2dNXo=7X1c2+9g@mail.gmail.com>
Content-Language: en-US
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: Gao Xiang <hsiangkao@linux.alibaba.com>, zhaoyifan@sjtu.edu.cn
In-Reply-To: <CAEaD8JPCvOgcp_4eJd8ET4vV-mNW1MkAsXdi2dNXo=7X1c2+9g@mail.gmail.com>
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============7353739599620388192=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============7353739599620388192==
Content-Type: multipart/alternative;
 boundary="------------LFDJhKEnMDtOgPW034zWvy4T"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------LFDJhKEnMDtOgPW034zWvy4T
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 4/29/24 10:15 PM, Vladimir 'phcoder' Serbinenko wrote:
> Generally looks good. Few comments. I have missed part of discussion, 
> so point me to relevant parts of it if I miss something that's already 
> been discussed
>
> Le mer. 24 avr. 2024, 14:31, Yifan Zhao <zhaoyifan@sjtu.edu.cn> a 
> écrit : De qq,
>
>     + struct grub_erofs_super *sb = &node->data->sb;
>     +
>     +  return (grub_le_to_cpu32 (sb->meta_blkaddr) << sb->log2_blksz)
>     + (node->ino << EROFS_ISLOTBITS);
>
> Here you have an overflow. You shift 32-bit value and so it's shifted 
> as 32-bit and only then it's implicitly cast to 64-bit. You need an 
> explicit cast before shift but after bytesesp for meta_blkaddr.
Fixed. Thanks for caching it.
>
>     +}
>     +
>     +static grub_err_t
>     +erofs_read_inode (struct grub_erofs_data *data,
>     grub_fshelp_node_t node)
>     +{
>     +  struct grub_erofs_inode_compact *dic;
>     +  grub_err_t err;
>     +  grub_uint16_t i_format;
>     +  grub_uint64_t addr = erofs_iloc (node);
>     +
>     +  dic = (struct grub_erofs_inode_compact *) &node->inode;
>
> Why not use union member here?
Will introduce a union struct holding 
grub_erofs_inode_{compact,extended}. The same below.
>
>
>     +static grub_uint64_t
>     +erofs_inode_file_size (grub_fshelp_node_t node)
>     +{
>     +  struct grub_erofs_inode_compact *dic = (struct
>     grub_erofs_inode_compact *) &node->inode;
>
> Ditto
>
>
>
>     + grub_uint32_t blocksz = erofs_blocksz (node->data);
>     +
>     +  file_size = erofs_inode_file_size (node);
>     +  nblocks = (file_size + blocksz - 1) >> node->data->sb.log2_blksz;
>     +  lastblk = nblocks - tailendpacking;
>     +
>     +  map->m_flags = EROFS_MAP_MAPPED;
>     +
>     +  if (map->m_la < (lastblk * blocksz))
>
> Is this multiplication checked somewhere?
Introduce safe arithmetic for `nblocks` and explain why checking is 
unnecessary here in the comment.
>
>     +   {
>     +      if (grub_mul (grub_le_to_cpu32
>     (node->inode.i_u.raw_blkaddr), blocksz, &map->m_pa) ||
>
> Missing cast to 64-bit.
Fixed by making `blocksz` 64-bit.
>
>     +        grub_add (map->m_pa, map->m_la, &map->m_pa))
>     +       return GRUB_ERR_OUT_OF_RANGE;
>
> It looks like you miss a grub_error
Fixed. The same below.
>
>     +     if (grub_sub (lastblk * blocksz, map->m_la, &map->m_plen))
>
> Ditto
>
>     +      return GRUB_ERR_OUT_OF_RANGE;
>
> Ditto. I stop reviewing this particular construct
>
>     +   }
>     +  else if (tailendpacking)
>     +    {
>     +      if (grub_add (erofs_iloc (node), erofs_inode_size (node),
>     &map->m_pa) ||
>     +         grub_add (map->m_pa, erofs_inode_xattr_ibody_size
>     (node), &map->m_pa) ||
>     +         grub_add (map->m_pa, map->m_la % blocksz, &map->m_pa))
>     +       return GRUB_ERR_OUT_OF_RANGE;
>     +      if (grub_sub (file_size, map->m_la, &map->m_plen))
>     +       return GRUB_ERR_OUT_OF_RANGE;
>     +
>     +      if (((map->m_pa % blocksz) + map->m_plen) > blocksz)
>
> Addition not checked. If there is a reason it can't overflow even if 
> FS is maliciously corrupted, please add it in the comment
Add comment explaining it cannot overflow.
>
>
>
>     +  pos = ALIGN_UP (pos, unit);
>
> Potential overflow if pos is only slightly under it's limit.
Fixed by using safe arithmetic.
>
>     + if (grub_add (pos, chunknr * unit, &pos))
>
> Does this multiplication need verification?
Here it cannot overflow. Add comment explaining it.
>
>     +
>     +  if (chunk_format & EROFS_CHUNK_FORMAT_INDEXES)
>     +    {
>     +      struct grub_erofs_inode_chunk_index idx;
>     +      grub_uint32_t blkaddr;
>
> I recommend making it 64-bit to avoid casts
Fixed. The overflow below cannot happen now.
>
>     +      {
>     +         map->m_pa = blkaddr << node->data->sb.log2_blksz;
>
> Overflow again.
>
>     +      {
>     +         map->m_pa = blkaddr << node->data->sb.log2_blksz;
>
> Overflow
>
>     +
>     +      eend = grub_min (offset + size, map.m_la + map.m_llen);
>
> Where is it checked that m_la+m_llen don't overflow? It can be checked 
> when you read in the  map it should be trimmed or error-out
Fixed with safe arithmetic. It will now error-out if overflow happens.
>
>     + file_size = erofs_inode_file_size (dir);
>     +  buf = grub_malloc (blocksz);
>     +  if (!buf)
>     +    {
>     +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
>
>
> No need for grub_error: malloc already does it.
Fix it. The same below.
>
>     +        else
>     +           de_namelen = grub_le_to_cpu16 (de[1].nameoff) - nameoff;
>
>
>  This needs a check that it's not negative
Fixed.
>
>     +
>
>     + err = grub_disk_read (disk, EROFS_SUPER_OFFSET >>
>     GRUB_DISK_SECTOR_BITS, 0,
>     +                       sizeof (sb), &sb);
>     +  if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
>     +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
>
> OUT_OF_RANGE is already treated the same asBAD_FS in context of 
> opening a file
Fixed by removing this error code conversion.
>
>
>     +  if (!data)
>     +    {
>     +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
>
> Ditto
>
>     +static grub_ssize_t
>     +grub_erofs_read (grub_file_t file, char *buf, grub_size_t len)
>     +{
>     +  struct grub_erofs_data *data = ""> +  struct grub_fshelp_node
>     *inode = &data->inode;
>     +  grub_off_t off = file->offset;
>     +  grub_uint64_t ret = 0, file_size;
>     +  grub_err_t err;
>     +
>     +  if (!inode->inode_loaded)
>     +    {
>     +      err = erofs_read_inode (data, inode);
>     +      if (err != GRUB_ERR_NONE)
>     +       {
>     +         grub_error (GRUB_ERR_IO, "cannot read @ inode %"
>     PRIuGRUB_UINT64_T, inode->ino);
>
> Any reason to transform error? This could be something else than I/O 
> error. Why not just propagate it?
Fixed by propagate underlying error.
>
>     +
>     +  err = erofs_read_raw_data (inode, (grub_uint8_t *) buf, len,
>     off, &ret);
>     +  if (err != GRUB_ERR_NONE)
>     +    {
>     +      grub_error (GRUB_ERR_IO, "cannot read file @ inode %"
>     PRIuGRUB_UINT64_T, inode->ino);
>
> Again, I propose to just propagate underlying error.
Ditto.
>
>
>     +grub_size_t
>     +grub_strnlen (const char *s, grub_size_t n)
>
> Already said in a different email

Handled in patch v9 already.


Thanks,

Yifan Zhao


--------------LFDJhKEnMDtOgPW034zWvy4T
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <div class="moz-cite-prefix">On 4/29/24 10:15 PM, Vladimir 'phcoder'
      Serbinenko wrote:<br>
    </div>
    <blockquote type="cite">
      <div
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Generally
        looks good. Few comments. I have missed part of discussion, so
        point me to relevant parts of it if I miss something that's
        already been discussed<br>
        <br>
        <div class="gmail_quote">
          <div dir="ltr" class="gmail_attr">Le mer. 24 avr. 2024, 14:31,
            Yifan Zhao &lt;<a rel="nofollow"
              href="mailto:zhaoyifan@sjtu.edu.cn" target="_blank"
              class="moz-txt-link-freetext">zhaoyifan@sjtu.edu.cn</a>&gt;
            a écrit : De qq,</div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            struct grub_erofs_super *sb = &amp;node-&gt;data-&gt;sb;<br>
            +<br>
            +  return (grub_le_to_cpu32 (sb-&gt;meta_blkaddr) &lt;&lt;
            sb-&gt;log2_blksz) + (node-&gt;ino &lt;&lt;
            EROFS_ISLOTBITS);<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Here
        you have an overflow. You shift 32-bit value and so it's shifted
        as 32-bit and only then it's implicitly cast to 64-bit. You need
        an explicit cast before shift but after bytesesp for
        meta_blkaddr.</div>
    </blockquote>
    Fixed. Thanks for caching it.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+}<br>
            +<br>
            +static grub_err_t<br>
            +erofs_read_inode (struct grub_erofs_data *data,
            grub_fshelp_node_t node)<br>
            +{<br>
            +  struct grub_erofs_inode_compact *dic;<br>
            +  grub_err_t err;<br>
            +  grub_uint16_t i_format;<br>
            +  grub_uint64_t addr = erofs_iloc (node);<br>
            +<br>
            +  dic = (struct grub_erofs_inode_compact *)
            &amp;node-&gt;inode;<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Why
        not use union member here? <br>
      </div>
    </blockquote>
    Will introduce a union struct holding
    grub_erofs_inode_{compact,extended}. The same below.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
            +static grub_uint64_t<br>
            +erofs_inode_file_size (grub_fshelp_node_t node)<br>
            +{<br>
            +  struct grub_erofs_inode_compact *dic = (struct
            grub_erofs_inode_compact *) &amp;node-&gt;inode;<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Ditto</div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            grub_uint32_t blocksz = erofs_blocksz (node-&gt;data);<br>
            +<br>
            +  file_size = erofs_inode_file_size (node);<br>
            +  nblocks = (file_size + blocksz - 1) &gt;&gt;
            node-&gt;data-&gt;sb.log2_blksz;<br>
            +  lastblk = nblocks - tailendpacking;<br>
            +<br>
            +  map-&gt;m_flags = EROFS_MAP_MAPPED;<br>
            +<br>
            +  if (map-&gt;m_la &lt; (lastblk * blocksz))<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Is
        this multiplication checked somewhere? <br>
      </div>
    </blockquote>
    Introduce safe arithmetic for `nblocks` and explain why checking is
    unnecessary here in the comment.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
              {<br>
            +      if (grub_mul (grub_le_to_cpu32
            (node-&gt;inode.i_u.raw_blkaddr), blocksz,
            &amp;map-&gt;m_pa) ||<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Missing
        cast to 64-bit.</div>
    </blockquote>
    Fixed by making `blocksz` 64-bit.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                   grub_add (map-&gt;m_pa, map-&gt;m_la,
            &amp;map-&gt;m_pa))<br>
            +       return GRUB_ERR_OUT_OF_RANGE;<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">It
        looks like you miss a grub_error</div>
    </blockquote>
    Fixed. The same below.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                if (grub_sub (lastblk * blocksz, map-&gt;m_la,
            &amp;map-&gt;m_plen))<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Ditto</div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                 return GRUB_ERR_OUT_OF_RANGE;<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Ditto.
        I stop reviewing this particular construct</div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
              }<br>
            +  else if (tailendpacking)<br>
            +    {<br>
            +      if (grub_add (erofs_iloc (node), erofs_inode_size
            (node), &amp;map-&gt;m_pa) ||<br>
            +         grub_add (map-&gt;m_pa,
            erofs_inode_xattr_ibody_size (node), &amp;map-&gt;m_pa) ||<br>
            +         grub_add (map-&gt;m_pa, map-&gt;m_la % blocksz,
            &amp;map-&gt;m_pa))<br>
            +       return GRUB_ERR_OUT_OF_RANGE;<br>
            +      if (grub_sub (file_size, map-&gt;m_la,
            &amp;map-&gt;m_plen))<br>
            +       return GRUB_ERR_OUT_OF_RANGE;<br>
            +<br>
            +      if (((map-&gt;m_pa % blocksz) + map-&gt;m_plen) &gt;
            blocksz)<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Addition
        not checked. If there is a reason it can't overflow even if FS
        is maliciously corrupted, please add it in the comment</div>
    </blockquote>
    Add comment explaining it cannot overflow.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
            <br>
            +  pos = ALIGN_UP (pos, unit);<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Potential
        overflow if pos is only slightly under it's limit.</div>
    </blockquote>
    Fixed by using safe arithmetic.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;"><br>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            if (grub_add (pos, chunknr * unit, &amp;pos))<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">Does
        this multiplication need verification?</div>
    </blockquote>
    Here it cannot overflow. Add comment explaining it.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+<br>
            +  if (chunk_format &amp; EROFS_CHUNK_FORMAT_INDEXES)<br>
            +    {<br>
            +      struct grub_erofs_inode_chunk_index idx;<br>
            +      grub_uint32_t blkaddr;<br>
          </blockquote>
        </div>
      </div>
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">I
        recommend making it 64-bit to avoid casts</div>
    </blockquote>
    Fixed. The overflow below cannot happen now.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                 {<br>
            +         map-&gt;m_pa = blkaddr &lt;&lt;
            node-&gt;data-&gt;sb.log2_blksz;<br>
          </blockquote>
          <div>Overflow again. <br>
          </div>
        </div>
      </div>
    </blockquote>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                 {<br>
            +         map-&gt;m_pa = blkaddr &lt;&lt;
            node-&gt;data-&gt;sb.log2_blksz;<br>
          </blockquote>
          <div>Overflow </div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+<br>
            +      eend = grub_min (offset + size, map.m_la +
            map.m_llen);<br>
          </blockquote>
          <div>Where is it checked that m_la+m_llen don't overflow? It
            can be checked when you read in the  map it should be
            trimmed or error-out</div>
        </div>
      </div>
    </blockquote>
    Fixed with safe arithmetic. It will now error-out if overflow
    happens.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            file_size = erofs_inode_file_size (dir);<br>
            +  buf = grub_malloc (blocksz);<br>
            +  if (!buf)<br>
            +    {<br>
            +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");<br>
          </blockquote>
          <div><br>
          </div>
          <div>No need for grub_error: malloc already does it.</div>
        </div>
      </div>
    </blockquote>
    Fix it. The same below.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
                   else<br>
            +           de_namelen = grub_le_to_cpu16 (de[1].nameoff) -
            nameoff;<br>
          </blockquote>
          <div><br>
          </div>
          <div> This needs a check that it's not negative</div>
        </div>
      </div>
    </blockquote>
    Fixed.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+<br>
          </blockquote>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            err = grub_disk_read (disk, EROFS_SUPER_OFFSET &gt;&gt;
            GRUB_DISK_SECTOR_BITS, 0,<br>
            +                       sizeof (sb), &amp;sb);<br>
            +  if (grub_errno == GRUB_ERR_OUT_OF_RANGE)<br>
            +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs
            filesystem");<br>
          </blockquote>
          <div>OUT_OF_RANGE is already treated the same asBAD_FS in
            context of opening a file</div>
        </div>
      </div>
    </blockquote>
    Fixed by removing this error code conversion.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
            +  if (!data)<br>
            +    {<br>
            +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");<br>
          </blockquote>
          <div>Ditto</div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+static
            grub_ssize_t<br>
            +grub_erofs_read (grub_file_t file, char *buf, grub_size_t
            len)<br>
            +{<br>
            +  struct grub_erofs_data *data = ""&gt; +  struct
            grub_fshelp_node *inode = &amp;data-&gt;inode;<br>
            +  grub_off_t off = file-&gt;offset;<br>
            +  grub_uint64_t ret = 0, file_size;<br>
            +  grub_err_t err;<br>
            +<br>
            +  if (!inode-&gt;inode_loaded)<br>
            +    {<br>
            +      err = erofs_read_inode (data, inode);<br>
            +      if (err != GRUB_ERR_NONE)<br>
            +       {<br>
            +         grub_error (GRUB_ERR_IO, "cannot read @ inode %"
            PRIuGRUB_UINT64_T, inode-&gt;ino);<br>
          </blockquote>
          <div>Any reason to transform error? This could be something
            else than I/O error. Why not just propagate it?</div>
        </div>
      </div>
    </blockquote>
    Fixed by propagate underlying error.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <div> </div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+<br>
            +  err = erofs_read_raw_data (inode, (grub_uint8_t *) buf,
            len, off, &amp;ret);<br>
            +  if (err != GRUB_ERR_NONE)<br>
            +    {<br>
            +      grub_error (GRUB_ERR_IO, "cannot read file @ inode %"
            PRIuGRUB_UINT64_T, inode-&gt;ino);<br>
          </blockquote>
          <div>Again, I propose to just propagate underlying error.</div>
        </div>
      </div>
    </blockquote>
    Ditto.<br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Times New Roman&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <div> </div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
            +grub_size_t<br>
            +grub_strnlen (const char *s, grub_size_t n)<br>
          </blockquote>
          <div>Already said in a different email</div>
        </div>
      </div>
    </blockquote>
    <p>Handled in patch v9 already.</p>
    <p><br>
    </p>
    <p>Thanks,</p>
    <p>Yifan Zhao<br>
    </p>
    <br>
  </body>
</html>

--------------LFDJhKEnMDtOgPW034zWvy4T--


--===============7353739599620388192==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7353739599620388192==--

