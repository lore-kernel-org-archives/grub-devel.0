Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CEE15C04A6A
	for <grub-devel@archiver.kernel.org>; Sun, 13 Aug 2023 15:43:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVDF2-0006T6-VW; Sun, 13 Aug 2023 11:42:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVDF0-0006RM-UR
 for grub-devel@gnu.org; Sun, 13 Aug 2023 11:42:54 -0400
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVDEy-00016F-G1
 for grub-devel@gnu.org; Sun, 13 Aug 2023 11:42:54 -0400
Received: by mail-vk1-xa32.google.com with SMTP id
 71dfb90a1353d-4872f5cfffdso931284e0c.2
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 08:42:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691941371; x=1692546171;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Wooqk5QVC7Q43YNVQn/7vSAMmOFPhiUFTLfLqX74JR0=;
 b=TZ5tDFc/PJFbPy+xMhjb05cna4QiWgKU46oUsHkq2bpcjbdtSPWHm9UEdGH+bzMQF5
 RXi4AwlUBc3Sz2a5lchg2oExNorhs2Ffqo88sb2vmGYZfVgKHVLv9XHBRR6jxBSzkErN
 RoLJ8f3GRgM7kvHSSRrO6NRNFNFRtmIK6P+QmzGQlKTPGY/pvPWBfWQ9M2ylBCp/RamE
 maAGcj2YvY2c+18ntQeVizwMNkM0XKtBLrj6qstsm4sU/O0T2IG1hFhTsUbPYW4JlgLF
 PAhVvQ7aDWQYwAAA6dy7u4KWi+8iJ7xHKXW6ciFyjKfbtftdQXM3dbySLsy4FHAqTJDW
 1NVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691941371; x=1692546171;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Wooqk5QVC7Q43YNVQn/7vSAMmOFPhiUFTLfLqX74JR0=;
 b=bH1+U/qqM8geut2PRf6zbfHRiEVa6jdiWagzHHdiwVcM3+7Is8EWVgKvzy5o+g29JO
 TW4BArnACxgZqjBbhtSZEtAsdyox3jIGryeSyWLhRFYj2Xgs27YEGk+MBOHTv7SzJUkl
 TC3wP7dDARWzV3JeXBHquBFZwM412e2cQg/a1la7ylAwLouG1S6esyZ8NNlvdxgDIwbW
 HWT8YWtmyxU/rlye+vMyLtG6Ip0mjPJHHoSI0wTRI3bJBQRtgsjeYM/DldM7/yfUYEcR
 FwjT13dYCwvIeuMaVeaPCWSjKVovpdxVUyffZt7QsSGF33whH13skYfOlK9bGxNo5IeI
 wMZg==
X-Gm-Message-State: AOJu0YznKu3NVO56hfld2eC8nbEFDYkgOBiYi8jrFItwcQgbuo9FmBAE
 7dpli+wlRzNHaZ1rJgcF92kdULv4iErMhZ0ThFN5XPk1PmA=
X-Google-Smtp-Source: AGHT+IEBbjBcDdIsgWNBol0thaxpWXyZ4FHfFPHGPjyrD6k2Kz5BcUwUSv2hGncNvY6H74Zjv+xsgbX0gKMVYsRvx/s=
X-Received: by 2002:a1f:c190:0:b0:487:192c:ebbe with SMTP id
 r138-20020a1fc190000000b00487192cebbemr6292281vkf.10.1691941370562; Sun, 13
 Aug 2023 08:42:50 -0700 (PDT)
MIME-Version: 1.0
References: <fa708103-38f8-6e87-c632-a3ea9a467b7f@digitalsignalperson.com>
In-Reply-To: <fa708103-38f8-6e87-c632-a3ea9a467b7f@digitalsignalperson.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 13 Aug 2023 17:42:39 +0200
Message-ID: <CAEaD8JNC4ujPn0+k+tAX8Ewo4DwyZZRpfmO=3SCchPbma9n=dQ@mail.gmail.com>
Subject: Re: ZFS feature check too strict? Booting from a single pool
 alongside encrypted datasets works if we ignore check_mos_features
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a32;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa32.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============8699565560567481835=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8699565560567481835==
Content-Type: multipart/alternative; boundary="0000000000005f8f9a0602cfccbb"

--0000000000005f8f9a0602cfccbb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dim. 13 ao=C3=BBt 2023, 12:54, digitalsignalperson <
andy@digitalsignalperson.com> a =C3=A9crit :

> Hi,
>
> I've found that grub can boot from a single pool without explicitly
> disabling any ZFS features (as long as unimplemented features aren't
> active). Furthermore, disabling check_mos_features allows for booting fro=
m
> a pool where encrypted datasets may be present, but where grub only needs
> to read from unencrypted datasets. I'm wondering if a change can be made =
to
> relax these restrictions around ZFS feature checking. This would simplify
> many use cases and reduce the need to use multiple pools with grub.
> Here's an example (zfs 2.1.12) where grub has no problem booting with
> kernels and initramfs from rpool/sys/BOOT/default as shown below:
>
> zpool create -f \
>     -o ashift=3D12 \
>     -O acltype=3Dposixacl \
>     -O canmount=3Doff \
>     -O compression=3Dlz4 \
>     -O normalization=3DformD \
>     -O relatime=3Don \
>     -O atime=3Doff \
>     -O xattr=3Dsa \
>     -o autotrim=3Don \
>     -O mountpoint=3Dnone \
>     -o cachefile=3Dnone \
>     -R ${ALTROOT} \
>     ${RPOOLNAME} ${RPOOLDEV}
>
> zfs create -o canmount=3Doff -o mountpoint=3Dnone ${RPOOLNAME}/sys
> zfs create -o canmount=3Dnoauto -o mountpoint=3D/ ${RPOOLNAME}/sys/ROOT/d=
efault
> zfs create -o canmount=3Doff -o mountpoint=3Dnone ${RPOOLNAME}/sys/BOOT
> zfs create -o mountpoint=3D/boot ${RPOOLNAME}/sys/BOOT/default
>
> I didn't think this was possible since all the ZFS-on-root guides follow
> the pattern of creating a bpool and rpool, where bpool will only enable
> specific features compatible with grub.
>
> Let's change the dataset config so we encrypt everything except BOOT:
>
> echo "12345678" | zfs create -o canmount=3Doff -o mountpoint=3Dnone -o
> encryption=3Don -o keylocation=3Dprompt -o keyformat=3Dpassphrase ${RPOOL=
NAME}/sys
> zfs create -o canmount=3Doff -o mountpoint=3Dnone ${RPOOLNAME}/sys/ROOT
> zfs create -o canmount=3Dnoauto -o mountpoint=3D/ ${RPOOLNAME}/sys/ROOT/d=
efault
> zfs create -o canmount=3Doff -o mountpoint=3Dnone -o encryption=3Doff
> ${RPOOLNAME}/sys/BOOT
> zfs create -o canmount=3Dnoauto -o mountpoint=3D/boot
> ${RPOOLNAME}/sys/BOOT/default
>
> Now grub will not be able to boot anything, regardless of the grub.cfg
> only referencing things in sys/BOOT and not the encrypted datasets. If I
> remember right it will print "unknown filesystem" when trying to load
> anything or do anything like an "ls (hd0,gpt4)" on the pool's filesystem.
> Also note grub-mkconfig will no longer include the `insmod zfs` and `set
> root=3D` parts, but adding them back manually or using the F2 console and
> looking at `set debug=3Dzfs` will further confirm being stuck.
>
> But a small patch fixes this. By ignoring check_mos_features() in
> zfs_mount(), grub-mkconfig creates a proper grub.cfg again, and I can
> successfully boot from this unencrypted rpool/sys/BOOT/default, meanwhile
> rpool/sys is the encryption root with rpool/sys/ROOT/default and anything
> else encrypted.
>
> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> index 0e195db97..c08b367bd 100644
> --- a/grub-core/fs/zfs/zfs.c
> +++ b/grub-core/fs/zfs/zfs.c
> @@ -3705,10 +3705,11 @@ zfs_mount (grub_device_t dev)
>   if (ub->ub_version >=3D SPA_VERSION_FEATURES &&
>       check_mos_features(&osp->os_meta_dnode, ub_endian, data) !=3D 0)
>     {
> -      grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
> -      grub_free (osp);
> -      zfs_unmount (data);
> -      return NULL;
> +      grub_dprintf ("zfs", "Ignoring unsupported features\n");
> +      // grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
> +      // grub_free (osp);
> +      // zfs_unmount (data);
> +      // return NULL;
>     }
>
>   /* Got the MOS. Save it at the memory addr MOS. */
>
>
> Could such a change be accepted? Removing the check entirely seem to have
> no risk since everything is read-only. And as shown here, prematurely
> erroring out is wrong because grub could do all the reads it needed to
> without running into any of the unimplemented features. And other more
> specific errors are thrown otherwise if grub still fails.
>
> Trying to understand in more detail the ZFS features required for reading
> data, I looked at what features were *disabled* on a bpool created with
> recommended settings for grub:
>
>  feature@multi_vdev_crash_dump
>  feature@large_dnode
>  feature@sha512
>  feature@skein
>  feature@edonr
>  feature@encryption
>  feature@device_removal
>  feature@obsolete_counts
>  feature@bookmark_v2
>  feature@redaction_bookmarks
>  feature@redacted_datasets
>  feature@bookmark_written
>  feature@log_spacemap
>  feature@livelist
>  feature@device_rebuild
>  feature@zstd_compress
>  feature@draid
>
> Narrowing these, I asked ChatGPT which of these are required for reading
> data:
>
Don't trust ChatGPT. At least zstd_compress is needed if enabled. Please do
your own homework rather than trusting AI.

> - feature@large_dnode: Enables support for larger dnodes, which improves
> space efficiency and read performance. Required for reading data stored
> with large dnodes.
> - feature@sha512: Provides support for SHA-512 hash algorithms, which are
> used for data integrity checks during reads and writes.
> - feature@skein: Provides support for Skein hash algorithms, which are
> used for data integrity checks during reads and writes.
> - feature@edonr: Provides support for Edon-R hash algorithms, which are
> used for data integrity checks during reads and writes.
> - feature@encryption: Enables encryption features for data at rest.
> Required to read encrypted data.
> - feature@log_spacemap: Optimizes the handling of log spacemaps, which
> can improve metadata read performance.
>
> Out of these, the only read-related feature I think I'd ever run into is
> encryption, and as shown above we can just point grub to read from a
> non-encrypted dataset and it's happy.
>
Most likely encryption is actually supported, just not marked as such. See
zfskey command

>
> I was also curious about the presence of grub-core/fs/zfs/zfscrypt.c and
> grub's zfs code having calls to this in various places to seemingly be ab=
le
> to load a key and decrypt data. It has history back to 2011, but I couldn=
't
> figure out how it works or if it's dead at this point.  Hacking around a
> bit beyond ignoring the check_mos_features, if I try to read from an
> encrypted dataset the first error I think comes up is "compression
> algorithm inherit not supported". I also tried using zfskey and insmod
> zfscrypt, but didn't get past "no key for txg " amongst other errors.
>
> -andy
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000005f8f9a0602cfccbb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le dim. 13 ao=C3=BBt 2023, 12:54, digitalsignalperson =
&lt;<a href=3D"mailto:andy@digitalsignalperson.com">andy@digitalsignalperso=
n.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><=
u></u>

 =20

   =20
 =20
  <div>
    <p>Hi,=C2=A0</p>
    <p>I&#39;ve found that grub can boot from a single pool without
      explicitly disabling any ZFS features (as long as unimplemented
      features aren&#39;t active). Furthermore, disabling check_mos_feature=
s
      allows for booting from a pool where encrypted datasets may be
      present, but where grub only needs to read from unencrypted
      datasets. I&#39;m wondering if a change can be made to relax these
      restrictions around ZFS feature checking. This would simplify many
      use cases and reduce the need to use multiple pools with grub.<br>
    </p>
    Here&#39;s an example (zfs 2.1.12) where grub has no problem booting
    with kernels and initramfs from rpool/sys/BOOT/default as shown
    below:<br>
    <p>zpool create -f \<br>
      =C2=A0=C2=A0=C2=A0 -o ashift=3D12 \<br>
      =C2=A0=C2=A0=C2=A0 -O acltype=3Dposixacl \<br>
      =C2=A0=C2=A0=C2=A0 -O canmount=3Doff \<br>
      =C2=A0=C2=A0=C2=A0 -O compression=3Dlz4 \<br>
      =C2=A0=C2=A0=C2=A0 -O normalization=3DformD \<br>
      =C2=A0=C2=A0=C2=A0 -O relatime=3Don \<br>
      =C2=A0=C2=A0=C2=A0 -O atime=3Doff \<br>
      =C2=A0=C2=A0=C2=A0 -O xattr=3Dsa \<br>
      =C2=A0=C2=A0=C2=A0 -o autotrim=3Don \<br>
      =C2=A0=C2=A0=C2=A0 -O mountpoint=3Dnone \<br>
      =C2=A0=C2=A0=C2=A0 -o cachefile=3Dnone \<br>
      =C2=A0=C2=A0=C2=A0 -R ${ALTROOT} \<br>
      =C2=A0=C2=A0=C2=A0 ${RPOOLNAME} ${RPOOLDEV}<br>
    </p>
    <p>zfs create -o canmount=3Doff -o mountpoint=3Dnone ${RPOOLNAME}/sys<b=
r>
      zfs create -o canmount=3Dnoauto -o mountpoint=3D/
      ${RPOOLNAME}/sys/ROOT/default<br>
      zfs create -o canmount=3Doff -o mountpoint=3Dnone
      ${RPOOLNAME}/sys/BOOT<br>
      zfs create -o mountpoint=3D/boot ${RPOOLNAME}/sys/BOOT/default<br>
      <br>
      I didn&#39;t think this was possible since all the ZFS-on-root guides
      follow the pattern of creating a bpool and rpool, where bpool will
      only enable specific features compatible with grub. <br>
    </p>
    <p>Let&#39;s change the dataset config so we encrypt everything except
      BOOT:</p>
    <p>echo &quot;12345678&quot; | zfs create -o canmount=3Doff -o mountpoi=
nt=3Dnone
      -o encryption=3Don -o keylocation=3Dprompt -o keyformat=3Dpassphrase
      ${RPOOLNAME}/sys<br>
      zfs create -o canmount=3Doff -o mountpoint=3Dnone
      ${RPOOLNAME}/sys/ROOT<br>
      zfs create -o canmount=3Dnoauto -o mountpoint=3D/
      ${RPOOLNAME}/sys/ROOT/default<br>
      zfs create -o canmount=3Doff -o mountpoint=3Dnone -o encryption=3Doff
      ${RPOOLNAME}/sys/BOOT<br>
      zfs create -o canmount=3Dnoauto -o mountpoint=3D/boot
      ${RPOOLNAME}/sys/BOOT/default<br>
    </p>
    <p>Now grub will not be able to boot anything, regardless of the
      grub.cfg only referencing things in sys/BOOT and not the encrypted
      datasets. If I remember right it will print &quot;unknown filesystem&=
quot;
      when trying to load anything or do anything like an &quot;ls
      (hd0,gpt4)&quot; on the pool&#39;s filesystem. Also note grub-mkconfi=
g will
      no longer include the `insmod zfs` and `set root=3D` parts, but
      adding them back manually or using the F2 console and looking at
      `set debug=3Dzfs` will further confirm being stuck.<br>
    </p>
    <p>But a small patch fixes this. By ignoring check_mos_features() in
      zfs_mount(), grub-mkconfig creates a proper grub.cfg again, and I
      can successfully boot from this unencrypted
      rpool/sys/BOOT/default, meanwhile rpool/sys is the encryption root
      with rpool/sys/ROOT/default and anything else encrypted.<br>
    </p>
    <p><span style=3D"font-family:monospace"><span style=3D"color:#000000;b=
ackground-color:#ffffff">diff --git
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
        =C2=A0=C2=A0if (ub-&gt;ub_version &gt;=3D SPA_VERSION_FEATURES &amp=
;&amp;
        <br>
        =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0check_mos_features(&amp;osp-&gt=
;os_meta_dnode, ub_endian,
        data) !=3D 0)
        <br>
        =C2=A0=C2=A0=C2=A0=C2=A0{
        <br>
        - =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;=
Unsupported features in
        pool&quot;);
        <br>
        - =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0grub_free (osp);
        <br>
        - =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0zfs_unmount (data);
        <br>
        - =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return NULL;
        <br>
        + =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0grub_dprintf (&quot;zfs&quot;, &quo=
t;Ignoring unsupported features\n&quot;);
        <br>
        + =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0// grub_error (GRUB_ERR_BAD_FS, &qu=
ot;Unsupported features in
        pool&quot;);
        <br>
        + =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0// grub_free (osp);
        <br>
        + =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0// zfs_unmount (data);
        <br>
        + =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0// return NULL;
        <br>
        =C2=A0=C2=A0=C2=A0=C2=A0}
        <br>
        =C2=A0<br>
        =C2=A0=C2=A0/* Got the MOS. Save it at the memory addr MOS. */<br>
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
    <p>=C2=A0feature@multi_vdev_crash_dump<br>
      =C2=A0feature@large_dnode<br>
      =C2=A0feature@sha512<br>
      =C2=A0feature@skein<br>
      =C2=A0feature@edonr<br>
      =C2=A0feature@encryption<br>
      =C2=A0feature@device_removal<br>
      =C2=A0feature@obsolete_counts<br>
      =C2=A0feature@bookmark_v2<br>
      =C2=A0feature@redaction_bookmarks<br>
      =C2=A0feature@redacted_datasets<br>
      =C2=A0feature@bookmark_written<br>
      =C2=A0feature@log_spacemap<br>
      =C2=A0feature@livelist<br>
      =C2=A0feature@device_rebuild<br>
      =C2=A0feature@zstd_compress<br>
      =C2=A0feature@draid</p>
    <p>Narrowing these, I asked ChatGPT which of these are required for
      reading data:<br></p></div></blockquote></div></div><div dir=3D"auto"=
>Don&#39;t trust ChatGPT. At least zstd_compress is needed if enabled. Plea=
se do your own homework rather than trusting AI.=C2=A0</div><div dir=3D"aut=
o"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div><p>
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
    <p>Out of these, the only read-related feature I think I&#39;d ever run
      into is encryption, and as shown above we can just point grub to
      read from a non-encrypted dataset and it&#39;s happy.</p></div></bloc=
kquote></div></div><div dir=3D"auto">Most likely encryption is actually sup=
ported, just not marked as such. See zfskey command</div><div dir=3D"auto">=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div><p> <br>
    </p>
    <p>I was also curious about the presence of
      grub-core/fs/zfs/zfscrypt.c and grub&#39;s zfs code having calls to
      this in various places to seemingly be able to load a key and
      decrypt data. It has history back to 2011, but I couldn&#39;t figure
      out how it works or if it&#39;s dead at this point.=C2=A0 Hacking aro=
und a
      bit beyond ignoring the check_mos_features, if I try to read from
      an encrypted dataset the first error I think comes up is
      &quot;compression algorithm inherit not supported&quot;. I also tried=
 using
      zfskey and insmod zfscrypt, but didn&#39;t get past &quot;no key for =
txg &quot;
      amongst other errors.<br>
    </p>
    <p>-andy<br>
    </p>
    <p></p>
  </div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000005f8f9a0602cfccbb--


--===============8699565560567481835==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8699565560567481835==--

