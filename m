Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGFBV-0004df-08
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGFBN-0004d4-HW
 for grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:01 -0500
Received: from mail-yb1-xb31.google.com ([2607:f8b0:4864:20::b31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGFBL-0007S4-HN
 for grub-devel@gnu.org; Fri, 13 Jan 2023 03:13:01 -0500
Received: by mail-yb1-xb31.google.com with SMTP id p188so21540476yba.5
 for <grub-devel@gnu.org>; Fri, 13 Jan 2023 00:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=S/YmORAlNhD/CV8zxV4+Spcb3aRdQ8AoSc1cp3TsHaE=;
 b=psu6s3fZEkzgwLVPAasaUWKxrXwBz01pvIeaHnh6VA1p9f/xJODbiNR1k6rXEDSrEi
 HvJOJHP5Nbvz75GCW1uLRU8vbGC2f7/3eesjWRz8JjRpUM5+duUztotr5SFqr+kgfGVN
 Gf66QiMz4Uvo3Hr5utkPzAuVv93/s9wnSjQfTByhbBXWAHlow1Whd+T0G/KnKqLFB3BP
 sqL8oS8WThedGPd+Wp1+vZmL5MOHTprXXjyuIOdFLFCA7GVRh1C+TIN061A/HB+WiyZa
 Fuwuvs8RiBXu5zbwQBqlEpFPOVhEFKGW9l+RLgBM6vHUNl2s6z54hprXyCfQ9LzQdABl
 ATrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=S/YmORAlNhD/CV8zxV4+Spcb3aRdQ8AoSc1cp3TsHaE=;
 b=Vbwbk0D82LDfDgrXDe6Tk13Qblyvny1VgtkYElN3Fbkq0n/aFcOtNRtM+aBKa3xCDL
 6XqYO0IYn7WqWrfxHnRpd6kM7Txi6Mls8MLzYtwExcDV+fMWPN9AkBRkpX/mSOluZ9lw
 Mf5lN6je6CvApuaHstPKGB1c0qbacfV6WRpnjdUecfjowhQb8pY2jTmlM7KIV8gJRkxK
 vKerkOiwP6Jv8TZc9+KMiiotZwrXN6/z9CVu69CA1paEy+R/WlhDJ5iA/M/1hZLmmHBN
 eQa0t1OB/eNp26+1IzyROixQOboX+W9x1hA/jHtyKntGdcpts+CX4ryxPdsT3LJmLekr
 gZHg==
X-Gm-Message-State: AFqh2kroBy5WTk1DadxkfTJ5d7W208ieoTe/QBEtQ5pGTsNH4hf2Rioy
 0UDPGwPLXlW0uI2Pm4Sf+6/32CP/IkODB9rveuCYbfnZ+cdd0Q==
X-Google-Smtp-Source: AMrXdXtCODm8HwZOxOYp89jrSazEsvQve1hUP9AyOQlJ5UG58LDNOTBbMgGfWQjtNO/C4Fc4S3ioRci/1aiZaEJh5Sc=
X-Received: by 2002:a25:6b51:0:b0:7cb:116e:898 with SMTP id
 o17-20020a256b51000000b007cb116e0898mr297672ybm.629.1673597578105; Fri, 13
 Jan 2023 00:12:58 -0800 (PST)
MIME-Version: 1.0
References: <cover.1673596114.git.nvinson234@gmail.com>
 <afc217e8ce907a8a97bd407175d2ff782e8c5714.1673596114.git.nvinson234@gmail.com>
In-Reply-To: <afc217e8ce907a8a97bd407175d2ff782e8c5714.1673596114.git.nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Jan 2023 11:12:46 +0300
Message-ID: <CAEaD8JM5HY0HEz=TQKx9PS43VVCzuU1Rg6bz3UamikhdVgCWTg@mail.gmail.com>
Subject: Re: [PATCH 1/1] gentpl.py: Remove .interp section from .img files.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000023da0905f220cdc4"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b31;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb31.google.com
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
X-List-Received-Date: Fri, 13 Jan 2023 08:13:01 -0000

--00000000000023da0905f220cdc4
Content-Type: text/plain; charset="UTF-8"

LGTM

On Fri, 13 Jan 2023 at 10:58, Nicholas Vinson <nvinson234@gmail.com> wrote:

> Whn building .img files, a .interp section from the .image files will
> sometimes be copied into the .img file. This additional section pushes
> the .img file beyond the 512-byte limit and causes grub-install to fail
> to run for i386-pc platforms.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  gentpl.py | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/gentpl.py b/gentpl.py
> index 9f51e4fb6..88abe5b0a 100644
> --- a/gentpl.py
> +++ b/gentpl.py
> @@ -766,7 +766,7 @@ def image(defn, platform):
>  if test x$(TARGET_APPLE_LINKER) = x1; then \
>    $(MACHO2IMG) $< $@; \
>  else \
> -  $(TARGET_OBJCOPY) $(""" + cname(defn) + """_OBJCOPYFLAGS)
> --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R
> .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -R
> .note.gnu.property -R .ARM.exidx $< $@; \
> +  $(TARGET_OBJCOPY) $(""" + cname(defn) + """_OBJCOPYFLAGS)
> --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R
> .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -R
> .note.gnu.property -R .ARM.exidx -R .interp $< $@; \
>  fi
>  """)
>
> --
> 2.39.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000023da0905f220cdc4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">On Fri, 13 Jan 2023 at 10:58, Nicholas Vinson &l=
t;<a href=3D"mailto:nvinson234@gmail.com">nvinson234@gmail.com</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left-width:1px;border-left-style:solid;padding-left:1ex;border-=
left-color:rgb(204,204,204)">Whn building .img files, a .interp section fro=
m the .image files will<br>
sometimes be copied into the .img file. This additional section pushes<br>
the .img file beyond the 512-byte limit and causes grub-install to fail<br>
to run for i386-pc platforms.<br>
<br>
Signed-off-by: Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com" =
target=3D"_blank">nvinson234@gmail.com</a>&gt;<br>
---<br>
=C2=A0gentpl.py | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/gentpl.py b/gentpl.py<br>
index 9f51e4fb6..88abe5b0a 100644<br>
--- a/gentpl.py<br>
+++ b/gentpl.py<br>
@@ -766,7 +766,7 @@ def image(defn, platform):<br>
=C2=A0if test x$(TARGET_APPLE_LINKER) =3D x1; then \<br>
=C2=A0 =C2=A0$(MACHO2IMG) $&lt; $@; \<br>
=C2=A0else \<br>
-=C2=A0 $(TARGET_OBJCOPY) $(&quot;&quot;&quot; + cname(defn) + &quot;&quot;=
&quot;_OBJCOPYFLAGS) --strip-unneeded -R .note -R .comment -R .note.gnu.bui=
ld-id -R .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -=
R .note.gnu.property -R .ARM.exidx $&lt; $@; \<br>
+=C2=A0 $(TARGET_OBJCOPY) $(&quot;&quot;&quot; + cname(defn) + &quot;&quot;=
&quot;_OBJCOPYFLAGS) --strip-unneeded -R .note -R .comment -R .note.gnu.bui=
ld-id -R .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -=
R .note.gnu.property -R .ARM.exidx -R .interp $&lt; $@; \<br>
=C2=A0fi<br>
=C2=A0&quot;&quot;&quot;)<br>
<br>
-- <br>
2.39.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>-- <br><div dir=3D"ltr" class=3D"gmail_signature" =
data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Se=
rbinenko<br></div>

--00000000000023da0905f220cdc4--

