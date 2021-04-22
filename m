Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZalg-0000oQ-E2
	for mharc-grub-devel@gnu.org; Thu, 22 Apr 2021 10:57:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60760)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lZalY-0000mP-NY
 for grub-devel@gnu.org; Thu, 22 Apr 2021 10:57:17 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e]:46887)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lZalV-0001dc-3C
 for grub-devel@gnu.org; Thu, 22 Apr 2021 10:57:16 -0400
Received: by mail-ej1-x62e.google.com with SMTP id u21so69268683ejo.13
 for <grub-devel@gnu.org>; Thu, 22 Apr 2021 07:57:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=GYClS2MdqRsvHnvwp5S6DaPKkJTQ7gmHwfbKXO2lEP0=;
 b=oaHuvHlKqlRb3hGBeFFU5Yjb3ZyE6vi9ibVcWlYDHL2SJtZRXgicsspSBCJq5UZYX2
 X1LENIhH2O+tK/8ElKutnu3nREm7hbpvCKkYGVtXWmf5QMv21v553+ytP4X9h10tRZ7w
 NIvTlH2NqTTunG5NV6ToLRlATvfY4MuDJK5GPPKbZXfHoYRUln9li69IBXUbrcdYUOfj
 sRswKxpmjoscdIZmGGgvudPfDbHCOA/su+aJ57wAxvvZWfqJZgTbBuMyeuFyXtM6X9aT
 nC7qrz+Gy9dQDsEcNBLVRje0VmUWg3aiO9o1pzuRV4n2e5NLso9fOCHf9OSuExjrbioR
 HReA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=GYClS2MdqRsvHnvwp5S6DaPKkJTQ7gmHwfbKXO2lEP0=;
 b=tCvw730BcNS2LVTvBtbgFqH+AGycaLTk2naXi+XQbfQsbSsebT8KpvPoJOErpYEIKs
 lShAm8qBY/YK77+B6fwAFYSLphPZdbFBfq8Z8RjvfnTQMM0n5rdmfnM4aPV2R60idXBc
 U4L23nCtDq19iu+RHceicQ45JsEnjMcPhtsDIFuZP8MPzs9GRp6VsKko5o1XEE/P3U46
 G9jGX/0d0tYUo6Y3Q7ZoMSiWCEuxEl7heXgbS12rclvbZWOTj9JJCE1p98Vc+HffuTF9
 a9m1jw7l2gGUVmJrXiXaatgoyb/vlkrt+yGbKnL3T6x1Mni9ig8XAekTYg0wiF+bOEE4
 Hftg==
X-Gm-Message-State: AOAM531j9omrWeEh0iSIMClHxdEX6vH98PXOsxEFdU+r8gCKxr7xlhn+
 cCUXMP6NWxirEtZzvZxa7WzWKQBOBLQpeRM69tZ51w5b
X-Google-Smtp-Source: ABdhPJxHeOe/uXeTAc1iYTfZ2GhCg5EigKHoBg3YnVk59yJ6pa+9yyu8w1i3Z97NSvSlKUDu2f2uT0fyzuZ0NrNkof0=
X-Received: by 2002:a17:906:cc46:: with SMTP id
 mm6mr3982547ejb.138.1619103428365; 
 Thu, 22 Apr 2021 07:57:08 -0700 (PDT)
MIME-Version: 1.0
References: <20210419151650.207380-1-javierm@redhat.com>
In-Reply-To: <20210419151650.207380-1-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 22 Apr 2021 16:56:55 +0200
Message-ID: <CAEaD8JOmo2ncD9uguLexpxZaG83kOuj5WqVXADR3Y_8xxfbq=Q@mail.gmail.com>
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b3d15905c090e410"
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 22 Apr 2021 14:57:17 -0000

--000000000000b3d15905c090e410
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Filesystems are not mounted in GRUB. This patch will result in GRUB
outputting a warning on every access to any XFS that has this flag set,
even if it is not related to further booting. It will create an excessive
noise. FS drivers shouldn't print anything except dprintf's

Le lun. 19 avr. 2021 =C3=A0 17:22, Javier Martinez Canillas <javierm@redhat=
.com>
a =C3=A9crit :

> XFS now has an incompat feature flag to indicate that the filesystem need=
s
> to be repaired. The Linux kernel refuses to mount a filesystem that has i=
t
> set and only the xfs_repair tool is able to clear that flag.
>
> One option is to make the GRUB behaviour consistent with the Linux kernel=
,
> and don't allow to mount a XFS filesystem that needs to be repaired. But
> that will prevent to even boot to a rescue environment for the OS in orde=
r
> to repair the filesystem.
>
> To prevent this situation, let's GRUB attempt to mount the filesystem eve=
n
> when needs to be repaired. Since after all, it currently attempts to moun=
t
> even if is in an inconsistent state without trying to replay the jornal.
>
> For this reason, make it a best effort but print an error message when th=
e
> filesystem is mounted if needs to be repaired. That way, if booting fails
> later due the inconsistencies when traversing the filesystem, the user ca=
n
> understand why that and take any needed action.
>
> Suggested-by: Eric Sandeen <esandeen@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/fs/xfs.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 43023e03fb3..22e7e61d574 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -79,6 +79,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in
> dirent */
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode
> chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID
> */
> +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)        /* needs
> xfs_repair */
>
>  /*
>   * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -300,6 +301,16 @@ static int grub_xfs_sb_valid(struct grub_xfs_data
> *data)
>    return 0;
>  }
>
> +static int
> +grub_xfs_sb_needsrepair(struct grub_xfs_data *data)
> +{
> +  return ((data->sblock.version &
> +           grub_cpu_to_be16_compile_time(XFS_SB_VERSION_NUMBITS)) =3D=3D
> +          grub_cpu_to_be16_compile_time(XFS_SB_VERSION_5) &&
> +          data->sblock.sb_features_incompat &
> +
> grub_cpu_to_be32_compile_time(XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR));
> +}
> +
>  /* Filetype information as used in inodes.  */
>  #define FILETYPE_INO_MASK      0170000
>  #define FILETYPE_INO_REG       0100000
> @@ -915,6 +926,11 @@ grub_xfs_mount (grub_disk_t disk)
>    if (!grub_xfs_sb_valid(data))
>      goto fail;
>
> +  if (grub_xfs_sb_needsrepair(data))
> +    {
> +      grub_printf (N_("Filesystem needs repair. Please run a XFS repair
> tool"));
> +    }
> +
>    if (grub_add (grub_xfs_inode_size (data),
>        sizeof (struct grub_xfs_data) - sizeof (struct grub_xfs_inode) + 1=
,
> &sz))
>      goto fail;
> --
> 2.31.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b3d15905c090e410
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Filesystems are not mounted in GRUB. This patch will resu=
lt in GRUB outputting a warning on every access to any XFS that has this fl=
ag set, even if it is not related to further booting. It will create an exc=
essive noise. FS drivers shouldn&#39;t print anything except dprintf&#39;s=
=C2=A0</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_=
attr">Le lun. 19 avr. 2021 =C3=A0 17:22, Javier Martinez Canillas &lt;<a hr=
ef=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">XFS now has an incompat featur=
e flag to indicate that the filesystem needs<br>
to be repaired. The Linux kernel refuses to mount a filesystem that has it<=
br>
set and only the xfs_repair tool is able to clear that flag.<br>
<br>
One option is to make the GRUB behaviour consistent with the Linux kernel,<=
br>
and don&#39;t allow to mount a XFS filesystem that needs to be repaired. Bu=
t<br>
that will prevent to even boot to a rescue environment for the OS in order<=
br>
to repair the filesystem.<br>
<br>
To prevent this situation, let&#39;s GRUB attempt to mount the filesystem e=
ven<br>
when needs to be repaired. Since after all, it currently attempts to mount<=
br>
even if is in an inconsistent state without trying to replay the jornal.<br=
>
<br>
For this reason, make it a best effort but print an error message when the<=
br>
filesystem is mounted if needs to be repaired. That way, if booting fails<b=
r>
later due the inconsistencies when traversing the filesystem, the user can<=
br>
understand why that and take any needed action.<br>
<br>
Suggested-by: Eric Sandeen &lt;<a href=3D"mailto:esandeen@redhat.com" targe=
t=3D"_blank" rel=3D"noreferrer">esandeen@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
---<br>
<br>
=C2=A0grub-core/fs/xfs.c | 16 ++++++++++++++++<br>
=C2=A01 file changed, 16 insertions(+)<br>
<br>
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c<br>
index 43023e03fb3..22e7e61d574 100644<br>
--- a/grub-core/fs/xfs.c<br>
+++ b/grub-core/fs/xfs.c<br>
@@ -79,6 +79,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0#define XFS_SB_FEAT_INCOMPAT_FTYPE=C2=A0 =C2=A0 =C2=A0 (1 &lt;&lt; 0)=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* filetype in dirent */<br>
=C2=A0#define XFS_SB_FEAT_INCOMPAT_SPINODES=C2=A0 =C2=A0(1 &lt;&lt; 1)=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 /* sparse inode chunks */<br>
=C2=A0#define XFS_SB_FEAT_INCOMPAT_META_UUID=C2=A0 (1 &lt;&lt; 2)=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* metadata UUID */<br>
+#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 &lt;&lt; 4)=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* needs xfs_repair */<br>
<br>
=C2=A0/*<br>
=C2=A0 * Directory entries with ftype are explicitly handled by GRUB code.<=
br>
@@ -300,6 +301,16 @@ static int grub_xfs_sb_valid(struct grub_xfs_data *dat=
a)<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+static int<br>
+grub_xfs_sb_needsrepair(struct grub_xfs_data *data)<br>
+{<br>
+=C2=A0 return ((data-&gt;sblock.version &amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_be16_compile_time(XFS=
_SB_VERSION_NUMBITS)) =3D=3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_be16_compile_time(XFS_SB_VE=
RSION_5) &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;sblock.sb_features_incompat &a=
mp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_be32_compile_time(XFS_SB_FE=
AT_INCOMPAT_NEEDSREPAIR));<br>
+}<br>
+<br>
=C2=A0/* Filetype information as used in inodes.=C2=A0 */<br>
=C2=A0#define FILETYPE_INO_MASK=C2=A0 =C2=A0 =C2=A0 0170000<br>
=C2=A0#define FILETYPE_INO_REG=C2=A0 =C2=A0 =C2=A0 =C2=A00100000<br>
@@ -915,6 +926,11 @@ grub_xfs_mount (grub_disk_t disk)<br>
=C2=A0 =C2=A0if (!grub_xfs_sb_valid(data))<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
<br>
+=C2=A0 if (grub_xfs_sb_needsrepair(data))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (N_(&quot;Filesystem needs repair. Please=
 run a XFS repair tool&quot;));<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (grub_add (grub_xfs_inode_size (data),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (struct grub_xfs_data) - sizeof (struct g=
rub_xfs_inode) + 1, &amp;sz))<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
-- <br>
2.31.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000b3d15905c090e410--

