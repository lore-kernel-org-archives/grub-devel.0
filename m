Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae6lB-0003yw-FM
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 15:00:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57944)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6l9-0003yl-2v
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:00:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6l7-00020h-ON
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:00:34 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35879)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6l7-00020b-DM
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:00:33 -0500
Received: by mail-wm0-x242.google.com with SMTP id l68so235719wml.3
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=lc1EmaxzfJbnCEXqawCoSNjKOQozZApkmERhZArso2Q=;
	b=nthlZrouJzLTUlB7SkJilrc4DizWhqtaUevEbcLx4L5vAHNQ0vAa4u/IzI8jwCdQCo
	8/UhtJdzxRjsmMvVs1Xw3cLQQjC8c3Vb37GHXEv6KvPaNThZl9Km76IWu8lWIYun2dwH
	avZ5OB5ZJ8VpQKS+S4/L5C0Ba0t0faLGzaGpD2hctqh2pOHVbmcLAr5KhYcuWb/RxD/2
	jHBanP6ARZ7PFTbGsS1hzz1WMwcQzFXt7+WHySO2XCzPltmMNAvO8XafFNxoA3F8it/N
	pUYRkFi2YE7RXmf438sis6xWFvNO+hbRoiD9CwD7e4V/ZOSh1L1+w079IBNMACAw4BJB
	GsDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=lc1EmaxzfJbnCEXqawCoSNjKOQozZApkmERhZArso2Q=;
	b=Nw2QNtWraudX9iymnX4XCFW3jazwHfCPPW+34fl0tCoJpwP02APnTHh+fUvdS7tQjK
	9F2ir/qVpZ7fpgBIHwwfhuOaSMA9hZ18M4MBEm1iXaBwcOnDm/+6b/EVAlhZwyPHIBiG
	eGrWhkFEasWOsT5Qeq/xrOEHotUKJYQNq31X/K1/nB6HX9xAFYKNGhwzPu3cSoRslrP3
	2PD2SLMq5MF96R61U0h558ZVCEjs2aolhGkGnihYkg4fgRxqTpbyLT5VLePun56i8EB8
	spncLg15Od9F0dTf2GmQcpBTXNvcwiNR20ZPW2A+A8OtW7e8Aozskr6rk7+S2j2JG79c
	tilA==
X-Gm-Message-State: AD7BkJLHVRtZkCSzifm5azhH1QgGGwnToLyDw/udIBJv/P3A/+3DlAQ+ud789Pd3PCFv6tSW7Ngs90AuZodhGA==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr5903883wjc.12.1457640032327;
	Thu, 10 Mar 2016 12:00:32 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:00:32 -0800 (PST)
In-Reply-To: <1456701744-202295-2-git-send-email-agraf@suse.de>
References: <1456701744-202295-1-git-send-email-agraf@suse.de>
	<1456701744-202295-2-git-send-email-agraf@suse.de>
Date: Thu, 10 Mar 2016 21:00:32 +0100
Message-ID: <CAEaD8JODzgukicqW4xQG25jJyR14Uw6AKBAS7rjveg18zBkjPQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] arm efi: Use fdt from firmware when available
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2870656603a052db7441f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
Cc: "leif.lindholm@linaro.org" <leif.lindholm@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Mar 2016 20:00:36 -0000

--001a11c2870656603a052db7441f
Content-Type: text/plain; charset=UTF-8

Is it something relevant for 2.02 or not?

On Monday, February 29, 2016, Alexander Graf <agraf@suse.de> wrote:

> If EFI is nice enough to pass us an FDT using configuration tables on 32bit
> ARM, we should really try and make use of it.
>
> Signed-off-by: Alexander Graf <agraf@suse.de <javascript:;>>
> ---
>  include/grub/arm/linux.h | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
>
> diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> index 059dbba..a66caad 100644
> --- a/include/grub/arm/linux.h
> +++ b/include/grub/arm/linux.h
> @@ -40,11 +40,7 @@
>  # define LINUX_PHYS_OFFSET        (0x00008000)
>  # define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
>  # define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
> -static inline grub_addr_t
> -grub_arm_firmware_get_boot_data (void)
> -{
> -  return 0;
> -}
> +# define grub_arm_firmware_get_boot_data
> (grub_addr_t)grub_efi_get_firmware_fdt
>  static inline grub_uint32_t
>  grub_arm_firmware_get_machine_type (void)
>  {
> --
> 1.8.5.6
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a11c2870656603a052db7441f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Is it something relevant for 2.02 or not?<br><br>On Monday, February 29, 20=
16, Alexander Graf &lt;<a href=3D"mailto:agraf@suse.de">agraf@suse.de</a>&g=
t; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">If EFI is nice enough to pass u=
s an FDT using configuration tables on 32bit<br>
ARM, we should really try and make use of it.<br>
<br>
Signed-off-by: Alexander Graf &lt;<a href=3D"javascript:;" onclick=3D"_e(ev=
ent, &#39;cvml&#39;, &#39;agraf@suse.de&#39;)">agraf@suse.de</a>&gt;<br>
---<br>
=C2=A0include/grub/arm/linux.h | 6 +-----<br>
=C2=A01 file changed, 1 insertion(+), 5 deletions(-)<br>
<br>
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h<br>
index 059dbba..a66caad 100644<br>
--- a/include/grub/arm/linux.h<br>
+++ b/include/grub/arm/linux.h<br>
@@ -40,11 +40,7 @@<br>
=C2=A0# define LINUX_PHYS_OFFSET=C2=A0 =C2=A0 =C2=A0 =C2=A0 (0x00008000)<br=
>
=C2=A0# define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)<br=
>
=C2=A0# define LINUX_FDT_PHYS_OFFSET=C2=A0 =C2=A0 (LINUX_INITRD_PHYS_OFFSET=
 - 0x10000)<br>
-static inline grub_addr_t<br>
-grub_arm_firmware_get_boot_data (void)<br>
-{<br>
-=C2=A0 return 0;<br>
-}<br>
+# define grub_arm_firmware_get_boot_data (grub_addr_t)grub_efi_get_firmwar=
e_fdt<br>
=C2=A0static inline grub_uint32_t<br>
=C2=A0grub_arm_firmware_get_machine_type (void)<br>
=C2=A0{<br>
--<br>
1.8.5.6<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11c2870656603a052db7441f--

