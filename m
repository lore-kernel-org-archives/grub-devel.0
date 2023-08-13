Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB065EB64DD
	for <grub-devel@archiver.kernel.org>; Sun, 13 Aug 2023 10:53:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qV8iw-0000bY-7i; Sun, 13 Aug 2023 06:53:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy@digitalsignalperson.com>)
 id 1qV8iu-0000aK-2F
 for grub-devel@gnu.org; Sun, 13 Aug 2023 06:53:28 -0400
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andy@digitalsignalperson.com>)
 id 1qV8ir-00033e-MP
 for grub-devel@gnu.org; Sun, 13 Aug 2023 06:53:27 -0400
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-1bdc510e981so8671815ad.2
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 03:53:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=digitalsignalperson.com; s=google; t=1691924003; x=1692528803;
 h=subject:from:to:content-language:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=F3J5iWq/u9IhLu+Rn6ywpBhXiXGYmSKbWtJv1XlxO1c=;
 b=oXtwlU45OkTzelyH4d/V/KSm+n3bNyc9qMOwxpuEh3ZmeIP5Oo858slKPrtYr8bBei
 g5l0Nxevq9mY6omcD0gqEfLBq9MDgN14yPN+0peY5kYyio3ch4eD8spYh7cT4haTLXFY
 LngouP41/Eyej7BWfMCQ25c8bAUl+fFOtK1Vx7L5HbIhwfFdh8F1yJIzlkKLode/Y5r3
 Iz3fcXF0iTD97B9kwlY35egbPR7VWA1iyzMBlWgBDhWy8HZJsJwRj0eheU9bTqdEtfSS
 nnSRubA0Zgjp/Sks7uGTMwGsB37KZo7XcCt64JWkaLl2xSssf2HfgS2SnGWqrZvMujqh
 cFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691924003; x=1692528803;
 h=subject:from:to:content-language:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=F3J5iWq/u9IhLu+Rn6ywpBhXiXGYmSKbWtJv1XlxO1c=;
 b=DUHgteVEzijnjK4qyzLXng6FG0bpLUT3jLnbmP/2LmvjKSIHQasOXh93jxyJbN6DQf
 Ab0aoSzm4bhCstMqbMPjg3ndWheoqSjhnf0OirVBgYSnWNC0tYlhtlionpq7KpatwoXv
 642KRvnbq2QB9M7KWmeG95qFVERmqse3E9WIPwoboTbtYM14UzLr8WYWWzbDHbpyyAQp
 UNwA3/vFOjpIeAXNWSd85UTfq42KP8Ypa42fbHYhTU+mU5y3MOsPgDLVNPCcuP4O8IAv
 yGYHqeA5xGZdmP8ZzeKokUD5ZWUrfS1o+jVNOLqggL87SueuBRfEi7QS5jLllPFLn1Fo
 QJaA==
X-Gm-Message-State: AOJu0YzLX9G7StVxI/eDKc8V1sHDUiSaII/6pJ7xM9sYqguyx+wA/vRl
 r5FquSD85WHzB6nc1PbbRDV4zZxPrrTZxcQHG9A=
X-Google-Smtp-Source: AGHT+IGqmhdSKSvoPrfgQBvr8YBB7mU2/HRwl/rTtVd19ZGIEkScovOq29XkMT7PgJHpRgE7mAJpng==
X-Received: by 2002:a17:902:ea08:b0:1b9:e8a5:3699 with SMTP id
 s8-20020a170902ea0800b001b9e8a53699mr5987087plg.21.1691924002099; 
 Sun, 13 Aug 2023 03:53:22 -0700 (PDT)
Received: from [192.168.0.14] ([172.103.227.43])
 by smtp.gmail.com with ESMTPSA id
 ja21-20020a170902efd500b001b89536974bsm2530143plb.202.2023.08.13.03.53.21
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Aug 2023 03:53:21 -0700 (PDT)
Message-ID: <fa708103-38f8-6e87-c632-a3ea9a467b7f@digitalsignalperson.com>
Date: Sun, 13 Aug 2023 03:53:20 -0700
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: digitalsignalperson <andy@digitalsignalperson.com>
Subject: ZFS feature check too strict? Booting from a single pool alongside
 encrypted datasets works if we ignore check_mos_features
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=andy@digitalsignalperson.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6566903315977844294=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============6566903315977844294==
Content-Type: multipart/alternative;
 boundary="------------horEi0AhGLveWKH6JuCoiqNr"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------horEi0AhGLveWKH6JuCoiqNr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

I've found that grub can boot from a single pool without explicitly 
disabling any ZFS features (as long as unimplemented features aren't 
active). Furthermore, disabling check_mos_features allows for booting 
from a pool where encrypted datasets may be present, but where grub only 
needs to read from unencrypted datasets. I'm wondering if a change can 
be made to relax these restrictions around ZFS feature checking. This 
would simplify many use cases and reduce the need to use multiple pools 
with grub.

Here's an example (zfs 2.1.12) where grub has no problem booting with 
kernels and initramfs from rpool/sys/BOOT/default as shown below:

zpool create -f \
     -o ashift=12 \
     -O acltype=posixacl \
     -O canmount=off \
     -O compression=lz4 \
     -O normalization=formD \
     -O relatime=on \
     -O atime=off \
     -O xattr=sa \
     -o autotrim=on \
     -O mountpoint=none \
     -o cachefile=none \
     -R ${ALTROOT} \
     ${RPOOLNAME} ${RPOOLDEV}

zfs create -o canmount=off -o mountpoint=none ${RPOOLNAME}/sys
zfs create -o canmount=noauto -o mountpoint=/ ${RPOOLNAME}/sys/ROOT/default
zfs create -o canmount=off -o mountpoint=none ${RPOOLNAME}/sys/BOOT
zfs create -o mountpoint=/boot ${RPOOLNAME}/sys/BOOT/default

I didn't think this was possible since all the ZFS-on-root guides follow 
the pattern of creating a bpool and rpool, where bpool will only enable 
specific features compatible with grub.

Let's change the dataset config so we encrypt everything except BOOT:

echo "12345678" | zfs create -o canmount=off -o mountpoint=none -o 
encryption=on -o keylocation=prompt -o keyformat=passphrase ${RPOOLNAME}/sys
zfs create -o canmount=off -o mountpoint=none ${RPOOLNAME}/sys/ROOT
zfs create -o canmount=noauto -o mountpoint=/ ${RPOOLNAME}/sys/ROOT/default
zfs create -o canmount=off -o mountpoint=none -o encryption=off 
${RPOOLNAME}/sys/BOOT
zfs create -o canmount=noauto -o mountpoint=/boot 
${RPOOLNAME}/sys/BOOT/default

Now grub will not be able to boot anything, regardless of the grub.cfg 
only referencing things in sys/BOOT and not the encrypted datasets. If I 
remember right it will print "unknown filesystem" when trying to load 
anything or do anything like an "ls (hd0,gpt4)" on the pool's 
filesystem. Also note grub-mkconfig will no longer include the `insmod 
zfs` and `set root=` parts, but adding them back manually or using the 
F2 console and looking at `set debug=zfs` will further confirm being stuck.

But a small patch fixes this. By ignoring check_mos_features() in 
zfs_mount(), grub-mkconfig creates a proper grub.cfg again, and I can 
successfully boot from this unencrypted rpool/sys/BOOT/default, 
meanwhile rpool/sys is the encryption root with rpool/sys/ROOT/default 
and anything else encrypted.

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 0e195db97..c08b367bd 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -3705,10 +3705,11 @@ zfs_mount (grub_device_t dev)
   if (ub->ub_version >= SPA_VERSION_FEATURES &&
       check_mos_features(&osp->os_meta_dnode, ub_endian, data) != 0)
     {
-      grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
-      grub_free (osp);
-      zfs_unmount (data);
-      return NULL;
+      grub_dprintf ("zfs", "Ignoring unsupported features\n");
+      // grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
+      // grub_free (osp);
+      // zfs_unmount (data);
+      // return NULL;
     }

   /* Got the MOS. Save it at the memory addr MOS. */


Could such a change be accepted? Removing the check entirely seem to 
have no risk since everything is read-only. And as shown here, 
prematurely erroring out is wrong because grub could do all the reads it 
needed to without running into any of the unimplemented features. And 
other more specific errors are thrown otherwise if grub still fails.

Trying to understand in more detail the ZFS features required for 
reading data, I looked at what features were *disabled* on a bpool 
created with recommended settings for grub:

  feature@multi_vdev_crash_dump
  feature@large_dnode
  feature@sha512
  feature@skein
  feature@edonr
  feature@encryption
  feature@device_removal
  feature@obsolete_counts
  feature@bookmark_v2
  feature@redaction_bookmarks
  feature@redacted_datasets
  feature@bookmark_written
  feature@log_spacemap
  feature@livelist
  feature@device_rebuild
  feature@zstd_compress
  feature@draid

Narrowing these, I asked ChatGPT which of these are required for reading 
data:

- feature@large_dnode: Enables support for larger dnodes, which improves 
space efficiency and read performance. Required for reading data stored 
with large dnodes.
- feature@sha512: Provides support for SHA-512 hash algorithms, which 
are used for data integrity checks during reads and writes.
- feature@skein: Provides support for Skein hash algorithms, which are 
used for data integrity checks during reads and writes.
- feature@edonr: Provides support for Edon-R hash algorithms, which are 
used for data integrity checks during reads and writes.
- feature@encryption: Enables encryption features for data at rest. 
Required to read encrypted data.
- feature@log_spacemap: Optimizes the handling of log spacemaps, which 
can improve metadata read performance.

Out of these, the only read-related feature I think I'd ever run into is 
encryption, and as shown above we can just point grub to read from a 
non-encrypted dataset and it's happy.

I was also curious about the presence of grub-core/fs/zfs/zfscrypt.c and 
grub's zfs code having calls to this in various places to seemingly be 
able to load a key and decrypt data. It has history back to 2011, but I 
couldn't figure out how it works or if it's dead at this point.  Hacking 
around a bit beyond ignoring the check_mos_features, if I try to read 
from an encrypted dataset the first error I think comes up is 
"compression algorithm inherit not supported". I also tried using zfskey 
and insmod zfscrypt, but didn't get past "no key for txg " amongst other 
errors.

-andy

--------------horEi0AhGLveWKH6JuCoiqNr
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hi, </p>
    <p>I've found that grub can boot from a single pool without
      explicitly disabling any ZFS features (as long as unimplemented
      features aren't active). Furthermore, disabling check_mos_features
      allows for booting from a pool where encrypted datasets may be
      present, but where grub only needs to read from unencrypted
      datasets. I'm wondering if a change can be made to relax these
      restrictions around ZFS feature checking. This would simplify many
      use cases and reduce the need to use multiple pools with grub.<br>
    </p>
    Here's an example (zfs 2.1.12) where grub has no problem booting
    with kernels and initramfs from rpool/sys/BOOT/default as shown
    below:<br>
    <p>zpool create -f \<br>
          -o ashift=12 \<br>
          -O acltype=posixacl \<br>
          -O canmount=off \<br>
          -O compression=lz4 \<br>
          -O normalization=formD \<br>
          -O relatime=on \<br>
          -O atime=off \<br>
          -O xattr=sa \<br>
          -o autotrim=on \<br>
          -O mountpoint=none \<br>
          -o cachefile=none \<br>
          -R ${ALTROOT} \<br>
          ${RPOOLNAME} ${RPOOLDEV}<br>
    </p>
    <p>zfs create -o canmount=off -o mountpoint=none ${RPOOLNAME}/sys<br>
      zfs create -o canmount=noauto -o mountpoint=/
      ${RPOOLNAME}/sys/ROOT/default<br>
      zfs create -o canmount=off -o mountpoint=none
      ${RPOOLNAME}/sys/BOOT<br>
      zfs create -o mountpoint=/boot ${RPOOLNAME}/sys/BOOT/default<br>
      <br>
      I didn't think this was possible since all the ZFS-on-root guides
      follow the pattern of creating a bpool and rpool, where bpool will
      only enable specific features compatible with grub. <br>
    </p>
    <p>Let's change the dataset config so we encrypt everything except
      BOOT:</p>
    <p>echo "12345678" | zfs create -o canmount=off -o mountpoint=none
      -o encryption=on -o keylocation=prompt -o keyformat=passphrase
      ${RPOOLNAME}/sys<br>
      zfs create -o canmount=off -o mountpoint=none
      ${RPOOLNAME}/sys/ROOT<br>
      zfs create -o canmount=noauto -o mountpoint=/
      ${RPOOLNAME}/sys/ROOT/default<br>
      zfs create -o canmount=off -o mountpoint=none -o encryption=off
      ${RPOOLNAME}/sys/BOOT<br>
      zfs create -o canmount=noauto -o mountpoint=/boot
      ${RPOOLNAME}/sys/BOOT/default<br>
    </p>
    <p>Now grub will not be able to boot anything, regardless of the
      grub.cfg only referencing things in sys/BOOT and not the encrypted
      datasets. If I remember right it will print "unknown filesystem"
      when trying to load anything or do anything like an "ls
      (hd0,gpt4)" on the pool's filesystem. Also note grub-mkconfig will
      no longer include the `insmod zfs` and `set root=` parts, but
      adding them back manually or using the F2 console and looking at
      `set debug=zfs` will further confirm being stuck.<br>
    </p>
    <p>But a small patch fixes this. By ignoring check_mos_features() in
      zfs_mount(), grub-mkconfig creates a proper grub.cfg again, and I
      can successfully boot from this unencrypted
      rpool/sys/BOOT/default, meanwhile rpool/sys is the encryption root
      with rpool/sys/ROOT/default and anything else encrypted.<br>
    </p>
    <p><span style="font-family:monospace"><span
          style="color:#000000;background-color:#ffffff;">diff --git
          a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
        </span><br>
        index 0e195db97..c08b367bd 100644
        <br>
        --- a/grub-core/fs/zfs/zfs.c
        <br>
        +++ b/grub-core/fs/zfs/zfs.c
        <br>
        @@ -3705,10 +3705,11 @@ zfs_mount (grub_device_t dev)
        <br>
          if (ub-&gt;ub_version &gt;= SPA_VERSION_FEATURES &amp;&amp;
        <br>
              check_mos_features(&amp;osp-&gt;os_meta_dnode, ub_endian,
        data) != 0)
        <br>
            {
        <br>
        -      grub_error (GRUB_ERR_BAD_FS, "Unsupported features in
        pool");
        <br>
        -      grub_free (osp);
        <br>
        -      zfs_unmount (data);
        <br>
        -      return NULL;
        <br>
        +      grub_dprintf ("zfs", "Ignoring unsupported features\n");
        <br>
        +      // grub_error (GRUB_ERR_BAD_FS, "Unsupported features in
        pool");
        <br>
        +      // grub_free (osp);
        <br>
        +      // zfs_unmount (data);
        <br>
        +      // return NULL;
        <br>
            }
        <br>
         <br>
          /* Got the MOS. Save it at the memory addr MOS. */<br>
      </span></p>
    <p><br>
    </p>
    <p>Could such a change be accepted? Removing the check entirely seem
      to have no risk since everything is read-only. And as shown here,
      prematurely erroring out is wrong because grub could do all the
      reads it needed to without running into any of the unimplemented
      features. And other more specific errors are thrown otherwise if
      grub still fails.<br>
    </p>
    <p>Trying to understand in more detail the ZFS features required for
      reading data, I looked at what features were *disabled* on a bpool
      created with recommended settings for grub:</p>
    <p> feature@multi_vdev_crash_dump<br>
       feature@large_dnode<br>
       feature@sha512<br>
       feature@skein<br>
       feature@edonr<br>
       feature@encryption<br>
       feature@device_removal<br>
       feature@obsolete_counts<br>
       feature@bookmark_v2<br>
       feature@redaction_bookmarks<br>
       feature@redacted_datasets<br>
       feature@bookmark_written<br>
       feature@log_spacemap<br>
       feature@livelist<br>
       feature@device_rebuild<br>
       feature@zstd_compress<br>
       feature@draid</p>
    <p>Narrowing these, I asked ChatGPT which of these are required for
      reading data:<br>
    </p>
    <p>- feature@large_dnode: Enables support for larger dnodes, which
      improves space efficiency and read performance. Required for
      reading data stored with large dnodes.<br>
      - feature@sha512: Provides support for SHA-512 hash algorithms,
      which are used for data integrity checks during reads and writes.<br>
      - feature@skein: Provides support for Skein hash algorithms, which
      are used for data integrity checks during reads and writes.<br>
      - feature@edonr: Provides support for Edon-R hash algorithms,
      which are used for data integrity checks during reads and writes.<br>
      - feature@encryption: Enables encryption features for data at
      rest. Required to read encrypted data.<br>
      - feature@log_spacemap: Optimizes the handling of log spacemaps,
      which can improve metadata read performance.<br>
    </p>
    <p>Out of these, the only read-related feature I think I'd ever run
      into is encryption, and as shown above we can just point grub to
      read from a non-encrypted dataset and it's happy. <br>
    </p>
    <p>I was also curious about the presence of
      grub-core/fs/zfs/zfscrypt.c and grub's zfs code having calls to
      this in various places to seemingly be able to load a key and
      decrypt data. It has history back to 2011, but I couldn't figure
      out how it works or if it's dead at this point.  Hacking around a
      bit beyond ignoring the check_mos_features, if I try to read from
      an encrypted dataset the first error I think comes up is
      "compression algorithm inherit not supported". I also tried using
      zfskey and insmod zfscrypt, but didn't get past "no key for txg "
      amongst other errors.<br>
    </p>
    <p>-andy<br>
    </p>
    <p></p>
  </body>
</html>

--------------horEi0AhGLveWKH6JuCoiqNr--


--===============6566903315977844294==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6566903315977844294==--

