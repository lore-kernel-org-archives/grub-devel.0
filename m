Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWYVP-0002Dr-1d
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2023 03:05:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pWYVM-0002Bo-KW
 for grub-devel@gnu.org; Mon, 27 Feb 2023 03:05:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pWYVK-0004JI-Gr
 for grub-devel@gnu.org; Mon, 27 Feb 2023 03:05:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1677485101;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=epBYqARtDcKi2soyjd5VsXEib0OsrtxnqpXQnp79Kzc=;
 b=F8Au0y+u8EYvZpYTP2jHRPUY6aMd7WTvKUX0/tuh034uKv54NMzow6K75PVQupQAvCq3pF
 X8DH6FZkV9+9mbXxEFgwyxsa7/XCvzW4UjJbTK6OhIfntnwkZn5mNu14TeD/lxVMZdx8nU
 CG+GpE6/CraZgi19KoQuyM+d8oIOUjo=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-582-CYNdA0ilOgOTjLh6_aI-VA-1; Mon, 27 Feb 2023 03:04:59 -0500
X-MC-Unique: CYNdA0ilOgOTjLh6_aI-VA-1
Received: by mail-lj1-f200.google.com with SMTP id
 m5-20020a2ea585000000b00295ba03f905so514392ljp.12
 for <grub-devel@gnu.org>; Mon, 27 Feb 2023 00:04:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=epBYqARtDcKi2soyjd5VsXEib0OsrtxnqpXQnp79Kzc=;
 b=juslORAX+QmeIPPiYolq9suBP1N9k+piihiXsSkr3bcE1Tx+8l13iIINtPDYB3HtdG
 6XnZJdFcNB+OekilSSPM6S7o+Q6n2+4S/nKbwCj3ov8Yw/zeyittxW31WuGRMRqNBTzt
 1GI55Hj6CGwGtD6NuoQxABsvBL3I0blHzNHgKS9eXKJpIJngoGTHjaRCSY6yK44auJrY
 dHqJTNMHPkSh9YWoMUJbSxQzCGZxhf15cCPH6QZ1SjOAshPy0H+h4Fyi/10H9mEw0zoO
 4oVvd0BcHQEppU7uCr0lXQCvIvnjy2n+Wi9+EOTDLl9dwDok2gWQ82pmmqw8CgR5ifVq
 nqww==
X-Gm-Message-State: AO0yUKUQh1opl2iO63jQcFGUk8m0zYr0tHicQ77W7YcEThn5IYT1Wg9G
 4CZEHKIrTsfgoJg2KorlkZLRG/FHY/f138uGNv8JR/aWzkIPfs4RwkkDEqqs2sMjMgE/CQrB2fF
 9+sChhZ7x32F9JjwLFlYH4z4YbaA=
X-Received: by 2002:ac2:4311:0:b0:4dd:a058:f088 with SMTP id
 l17-20020ac24311000000b004dda058f088mr4347760lfh.8.1677485097952; 
 Mon, 27 Feb 2023 00:04:57 -0800 (PST)
X-Google-Smtp-Source: AK7set++ZjWoQsc266QFOIVFSTJbYIHvDikNebleKZlqgZvG4izWfpUZtxqNuWsx0VbDbldxHPX1YmoUWMlQ4Q4zaq8=
X-Received: by 2002:ac2:4311:0:b0:4dd:a058:f088 with SMTP id
 l17-20020ac24311000000b004dda058f088mr4347756lfh.8.1677485097682; Mon, 27 Feb
 2023 00:04:57 -0800 (PST)
MIME-Version: 1.0
References: <20230220185630.1404033-1-osteffen@redhat.com>
 <20230220185630.1404033-5-osteffen@redhat.com>
 <87fsatlehb.fsf@minerva.mail-host-address-is-not-set>
In-Reply-To: <87fsatlehb.fsf@minerva.mail-host-address-is-not-set>
From: Oliver Steffen <osteffen@redhat.com>
Date: Mon, 27 Feb 2023 09:04:46 +0100
Message-ID: <CA+bRGFrtaR14U+5G+CttNFatxg_q6KDKo=gCcrySn6P_i1FeBA@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] util/grub.d: activate bli module on EFI
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative; boundary="0000000000005d287405f5a9efad"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 27 Feb 2023 08:05:06 -0000

--0000000000005d287405f5a9efad
Content-Type: text/plain; charset="UTF-8"

On Sat, Feb 25, 2023 at 8:41 PM Javier Martinez Canillas <javierm@redhat.com>
wrote:

> Oliver Steffen <osteffen@redhat.com> writes:
>
> Hello Oliver,
>
> > Add a new configuration drop-in file that loads the
> > boot-loader-interface (bli) module and runs the command in case we are
> > booting on  the EFI platform.
> >
> > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> > ---
>
> [...]
>
> > +
> > +cat << EOF
> > +if [ "\$grub_platform" = "efi" ]; then
> > +  insmod boot-loader-interface
> > +  boot-loader-interface
> > +fi
>
> Just a drop by comment, you renamed in v2 the module and command to
> "bli", so this snippet won't work anymore. I also noticed that you
> missed to update the module and command name in some commit messages
> as well.
>

Yes! Thanks! I'll fix that in the next round :-)

-Oliver



> --
> Best regards,
>
> Javier Martinez Canillas
> Core Platforms
> Red Hat
>
>

--0000000000005d287405f5a9efad
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Sat, Feb 25, 2023 at 8:41 PM Javier Martinez Can=
illas &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt; =
wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Oliver St=
effen &lt;<a href=3D"mailto:osteffen@redhat.com" target=3D"_blank">osteffen=
@redhat.com</a>&gt; writes:<br>
<br>
Hello Oliver,<br>
<br>
&gt; Add a new configuration drop-in file that loads the<br>
&gt; boot-loader-interface (bli) module and runs the command in case we are=
<br>
&gt; booting on=C2=A0 the EFI platform.<br>
&gt;<br>
&gt; Signed-off-by: Oliver Steffen &lt;<a href=3D"mailto:osteffen@redhat.co=
m" target=3D"_blank">osteffen@redhat.com</a>&gt;<br>
&gt; ---<br>
<br>
[...]<br>
<br>
&gt; +<br>
&gt; +cat &lt;&lt; EOF<br>
&gt; +if [ &quot;\$grub_platform&quot; =3D &quot;efi&quot; ]; then<br>
&gt; +=C2=A0 insmod boot-loader-interface<br>
&gt; +=C2=A0 boot-loader-interface<br>
&gt; +fi<br>
<br>
Just a drop by comment, you renamed in v2 the module and command to<br>
&quot;bli&quot;, so this snippet won&#39;t work anymore. I also noticed tha=
t you<br>
missed to update the module and command name in some commit messages<br>
as well.<br></blockquote><div><br></div><div><div style=3D"font-size:small"=
 class=3D"gmail_default">Yes! Thanks! I&#39;ll fix that in the next round :=
-)</div></div><div><br></div><div><div style=3D"font-size:small" class=3D"g=
mail_default">-Oliver</div><br></div><div>=C2=A0</div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">
-- <br>
Best regards,<br>
<br>
Javier Martinez Canillas<br>
Core Platforms<br>
Red Hat<br>
<br>
</blockquote></div></div>

--0000000000005d287405f5a9efad--


