Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C84606A331
	for <grub-devel@archiver.kernel.org>; Wed, 11 Nov 2026 17:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eW5d9ZIs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xRCJw-0005KT-GI; Wed, 11 Nov 2026 12:41:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xRCJs-0005Dj-Q0
 for grub-devel@gnu.org; Wed, 11 Nov 2026 12:41:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xRCJq-0001kN-Hg
 for grub-devel@gnu.org; Wed, 11 Nov 2026 12:41:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1794418867;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6lNkq1/o2Y3TJdIZwkxwCVEAMZH8Pg33xMQqH8i4uEk=;
 b=eW5d9ZIsUwYHM3oSG2sxlyxZaWiWj+yZliWWf0WNNhXx76agHn9BlztXaFaMuV8B2J2CNN
 +dFJoa5FagCZGzjHRRYmQhHg1GfPwxruSGcdsCkVzPQAZib7PmuVv8KddM7Wj8Yg/bU6Tq
 N1y+BDTOrpz+Ijd8RiL9SCZAD6urNHw=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-eme9l0zUOmK249hU8CsHGQ-1; Wed, 11 Nov 2026 12:41:05 -0500
X-MC-Unique: eme9l0zUOmK249hU8CsHGQ-1
X-Mimecast-MFC-AGG-ID: eme9l0zUOmK249hU8CsHGQ_1794418865
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-91c8a517107so94837456d6.3
 for <grub-devel@gnu.org>; Wed, 11 Nov 2026 09:41:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1794418865; x=1795023665;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6lNkq1/o2Y3TJdIZwkxwCVEAMZH8Pg33xMQqH8i4uEk=;
 b=PLDMqbNdUkIOZnHS/cBMG4i9XBtG6wM/kEbLvhbZS5cD6HKjQxv/n9S8sBWyPzMPDv
 RCPEK+jQH6bGvmT9/89oDnRh0gRDot6zU9WYZyPU2mIn4RwR1Toy4cr7OQusPp/qVGYB
 J9GUwEADO7pUkpI2P7oL9s4vqBkxYFZ6wiLYyAgBHZ8O3A+4eq3zYbeMBqHvhxK2fst1
 g9ztrxVjlra0bBw5wYbKVukilX1IDCgqKWpU/lLYn6PW4quSQHtzXuNcyESzy4Tl6Wke
 7xSGWRN1RAVZu6J/VqFbha3hf1UCZ3V333B9ntgVSOS/97xdcsZ3RmMaIG7npFSuVbSV
 5BcQ==
X-Gm-Message-State: APuU4Z93DWghpG4YbRNnEH2rNDVCK7/NY6iBC7xwzvvuk3VzTbGDVRN0
 TLAOLFZOe2q5Aeb93irGW0aTc9exbSkW16NKnCjHtTnc08UOf1rL6cRixZPU/0WNsm5CnYFwVDn
 t4DpHjD05wsrRcbU0SIoeRfmo9pQ+avXQjsOKJKEvyCBMjcDRZPMlQCkbcwFzNxo45e1SEsa7TU
 UV3B8Z9GVgtHYh/0gi9EKFreCrrLYtKe6/uJPFow==
X-Gm-Gg: AYBFou1OVZlNTwcEcM0PI+Q32WYRb1pC5ZVTtgp+1K6gVFc+EGA5TLhxwQ/HM1Hdylc
 qroRFmKVNVTBIR65EoeM7CRQncGNy13QMCWRoSlBS2d9sxm/F81SUaJ01Ngj+AxK27oWVG/VBBZ
 nMghYYK7V51N0mB+gmK9yo/McEfw/+Lq9lMINInEtP7LxPJW59i1DYhU5tV4O1BXA4hOX3KSo7r
 z87dE40p0QUvQahJ4iEyj+z3bicOzVvHQymtE1/uFgn/vjNq0zt5pjPtvmD
X-Received: by 2002:a05:6214:311a:b0:91e:bc7f:313b with SMTP id
 6a1803df08f44-91f04110102mr47653076d6.38.1794418864848; 
 Wed, 11 Nov 2026 09:41:04 -0800 (PST)
X-Received: by 2002:a05:6214:311a:b0:91e:bc7f:313b with SMTP id
 6a1803df08f44-91f04110102mr47652476d6.38.1794418863948; Wed, 11 Nov 2026
 09:41:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111152046.13568-1-linux@zary.sk>
In-Reply-To: <20261111152046.13568-1-linux@zary.sk>
Date: Wed, 11 Nov 2026 11:40:51 -0600
X-Gm-Features: AclHuK-pTxalF5I7aF50iBc3K_GViJzm2azy4PnfvG4Tl1G-bOLTyhWHotAtlAA
Message-ID: <CACF7NThC45Zugxc4ueCiAaT4q+67LgNXLDs9EcGFwV-o0RwGUA@mail.gmail.com>
Subject: Re: [PATCH] disk/i386/pc/biosdisk: Avoid repeated
 get_diskinfo_int13_extensions calls
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4GTsxGyHuR3XmGMCqGVAwRX7WGMMssVgUmg00yot59w_1794418865
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, Ondrej Zary <linux@zary.sk>
Content-Type: multipart/mixed; boundary="===============7627823256895744564=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7627823256895744564==
Content-Type: multipart/alternative; boundary="000000000000f6ec8b066003b22d"

--000000000000f6ec8b066003b22d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The project has moved to GitLab and contributions go into standard MRs.
Check the following file

https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING

Leo



On Wed, Nov 11, 2026 at 11:34=E2=80=AFAM Ondrej Zary via Grub-devel <
grub-devel@gnu.org> wrote:

> Synology DS411+II BIOS breaks when get_diskinfo_int13_extensions is calle=
d
> 16 times. All subsequent int13 disk accesses will fail.
>
> As GRUB opens and closes disks multiple times, biosdisk calls that functi=
on
> repeatedly, resulting in failure before loading normal.mod.
>
> Call the function only once for each hard drive and cache the output.
>
> Signed-off-by: Ondrej Zary <linux@zary.sk>
> ---
>  grub-core/disk/i386/pc/biosdisk.c | 29 ++++++++++++++++++++++++++++-
>  1 file changed, 28 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/disk/i386/pc/biosdisk.c
> b/grub-core/disk/i386/pc/biosdisk.c
> index 4b9bae0d1..a8d1ce8c5 100644
> --- a/grub-core/disk/i386/pc/biosdisk.c
> +++ b/grub-core/disk/i386/pc/biosdisk.c
> @@ -34,6 +34,16 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  static int cd_drive =3D 0;
>  static int grub_biosdisk_rw_int13_extensions (int ah, int drive, void
> *dap);
>
> +/* Synology DS411+II BIOS breaks when get_diskinfo_int13_extensions is
> called
> +   16 times. Call it only once for each hard drive and cache the output
> here. */
> +struct hdd_params_cache_entry
> +{
> +  grub_uint64_t total_sectors;
> +  grub_uint16_t bytes_per_sector;
> +};
> +/* for drives 0x80..0x8f */
> +static struct hdd_params_cache_entry hdd_params_cache[16];
> +
>  static int grub_biosdisk_get_num_floppies (void)
>  {
>    struct grub_bios_int_registers regs;
> @@ -366,13 +376,21 @@ grub_biosdisk_open (const char *name, grub_disk_t
> disk)
>        version =3D grub_biosdisk_check_int13_extensions (drive);
>        if (version)
>         {
> +         struct hdd_params_cache_entry *cached =3D NULL;
>           struct grub_biosdisk_drp *drp
>             =3D (struct grub_biosdisk_drp *) grub_absolute_pointer
> (GRUB_MEMORY_MACHINE_SCRATCH_ADDR);
>
>           /* Clear out the DRP.  */
>           grub_memset (drp, 0, sizeof (*drp));
>           drp->size =3D sizeof (*drp);
> -         if (! grub_biosdisk_get_diskinfo_int13_extensions (drive, drp))
> +         /* Use cached data if cache entry is valid */
> +         if (drive >=3D 0x80 && drive < 0x90 && hdd_params_cache[drive -
> 0x80].total_sectors)
> +           {
> +             cached =3D &hdd_params_cache[drive - 0x80];
> +             drp->total_sectors =3D cached->total_sectors;
> +             drp->bytes_per_sector =3D cached->bytes_per_sector;
> +           }
> +         if (cached || ! grub_biosdisk_get_diskinfo_int13_extensions
> (drive, drp))
>             {
>               data->flags =3D GRUB_BIOSDISK_FLAG_LBA;
>
> @@ -389,6 +407,13 @@ grub_biosdisk_open (const char *name, grub_disk_t
> disk)
>                   && drp->bytes_per_sector >=3D 512
>                   && drp->bytes_per_sector <=3D 16384)
>                 disk->log_sector_size =3D grub_log2ull
> (drp->bytes_per_sector);
> +             /* Cache the data */
> +             if (drive >=3D 0x80 && drive < 0x90)
> +               {
> +                 cached =3D &hdd_params_cache[drive - 0x80];
> +                 cached->total_sectors =3D total_sectors;
> +                 cached->bytes_per_sector =3D 1 << disk->log_sector_size=
;
> +               }
>             }
>         }
>      }
> @@ -686,6 +711,8 @@ GRUB_MOD_INIT(biosdisk)
>    if (boot_drive >=3D 0x90)
>      cd_drive =3D boot_drive;
>
> +  grub_memset (hdd_params_cache, 0, sizeof (hdd_params_cache));
> +
>    grub_disk_dev_register (&grub_biosdisk_dev);
>  }
>
> --
> 2.47.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000f6ec8b066003b22d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The project has moved to GitLab and contributions go into =
standard MRs. Check the following file<div><br></div><div><a href=3D"https:=
//gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING">https://=
gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING</a></div><d=
iv><br></div><div>Leo<br><div><br></div><div><br></div></div></div><br><div=
 class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Wed, Nov 11, 2026 at 11:34=E2=80=AFAM Ondrej Zary via Grub-devel=
 &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.=
8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Synology DS411=
+II BIOS breaks when get_diskinfo_int13_extensions is called<br>
16 times. All subsequent int13 disk accesses will fail.<br>
<br>
As GRUB opens and closes disks multiple times, biosdisk calls that function=
<br>
repeatedly, resulting in failure before loading normal.mod.<br>
<br>
Call the function only once for each hard drive and cache the output.<br>
<br>
Signed-off-by: Ondrej Zary &lt;<a href=3D"mailto:linux@zary.sk" target=3D"_=
blank">linux@zary.sk</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/i386/pc/biosdisk.c | 29 ++++++++++++++++++++++++++++-<=
br>
=C2=A01 file changed, 28 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/disk/i386/pc/biosdisk.c b/grub-core/disk/i386/pc/bio=
sdisk.c<br>
index 4b9bae0d1..a8d1ce8c5 100644<br>
--- a/grub-core/disk/i386/pc/biosdisk.c<br>
+++ b/grub-core/disk/i386/pc/biosdisk.c<br>
@@ -34,6 +34,16 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0static int cd_drive =3D 0;<br>
=C2=A0static int grub_biosdisk_rw_int13_extensions (int ah, int drive, void=
 *dap);<br>
<br>
+/* Synology DS411+II BIOS breaks when get_diskinfo_int13_extensions is cal=
led<br>
+=C2=A0 =C2=A016 times. Call it only once for each hard drive and cache the=
 output here. */<br>
+struct hdd_params_cache_entry<br>
+{<br>
+=C2=A0 grub_uint64_t total_sectors;<br>
+=C2=A0 grub_uint16_t bytes_per_sector;<br>
+};<br>
+/* for drives 0x80..0x8f */<br>
+static struct hdd_params_cache_entry hdd_params_cache[16];<br>
+<br>
=C2=A0static int grub_biosdisk_get_num_floppies (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_bios_int_registers regs;<br>
@@ -366,13 +376,21 @@ grub_biosdisk_open (const char *name, grub_disk_t dis=
k)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0version =3D grub_biosdisk_check_int13_extensions=
 (drive);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (version)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct hdd_params_cache_entry *cached =
=3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_biosdisk_drp *drp<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D (struct grub_biosdisk_drp *) =
grub_absolute_pointer (GRUB_MEMORY_MACHINE_SCRATCH_ADDR);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Clear out the DRP.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memset (drp, 0, sizeof (*drp));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 drp-&gt;size =3D sizeof (*drp);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! grub_biosdisk_get_diskinfo_int13_e=
xtensions (drive, drp))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Use cached data if cache entry is val=
id */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (drive &gt;=3D 0x80 &amp;&amp; drive =
&lt; 0x90 &amp;&amp; hdd_params_cache[drive - 0x80].total_sectors)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cached =3D &amp;hdd_params=
_cache[drive - 0x80];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drp-&gt;total_sectors =3D =
cached-&gt;total_sectors;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drp-&gt;bytes_per_sector =
=3D cached-&gt;bytes_per_sector;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cached || ! grub_biosdisk_get_diskin=
fo_int13_extensions (drive, drp))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;flags =3D GRUB_BI=
OSDISK_FLAG_LBA;<br>
<br>
@@ -389,6 +407,13 @@ grub_biosdisk_open (const char *name, grub_disk_t disk=
)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; d=
rp-&gt;bytes_per_sector &gt;=3D 512<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; d=
rp-&gt;bytes_per_sector &lt;=3D 16384)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 disk-&gt;log_sector=
_size =3D grub_log2ull (drp-&gt;bytes_per_sector);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Cache the data */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (drive &gt;=3D 0x80 &am=
p;&amp; drive &lt; 0x90)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cached =3D &=
amp;hdd_params_cache[drive - 0x80];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cached-&gt;t=
otal_sectors =3D total_sectors;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cached-&gt;b=
ytes_per_sector =3D 1 &lt;&lt; disk-&gt;log_sector_size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -686,6 +711,8 @@ GRUB_MOD_INIT(biosdisk)<br>
=C2=A0 =C2=A0if (boot_drive &gt;=3D 0x90)<br>
=C2=A0 =C2=A0 =C2=A0cd_drive =3D boot_drive;<br>
<br>
+=C2=A0 grub_memset (hdd_params_cache, 0, sizeof (hdd_params_cache));<br>
+<br>
=C2=A0 =C2=A0grub_disk_dev_register (&amp;grub_biosdisk_dev);<br>
=C2=A0}<br>
<br>
-- <br>
2.47.3<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--000000000000f6ec8b066003b22d--



--===============7627823256895744564==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7627823256895744564==--


