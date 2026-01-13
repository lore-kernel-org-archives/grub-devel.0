Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58256D2D0E9
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 12:47:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfdo9-0005Gi-JN; Tue, 13 Jan 2026 07:47:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vfdo7-0005GT-Fc
 for grub-devel@gnu.org; Tue, 13 Jan 2026 07:47:35 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vfdo3-0007Mz-TR
 for grub-devel@gnu.org; Tue, 13 Jan 2026 07:47:33 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-382f4aa8dd1so58332301fa.3
 for <grub-devel@gnu.org>; Tue, 13 Jan 2026 04:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1768308449; x=1768913249; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=HNE0sAXUkBfuELb4yomQmCA9Z8wO7p5ChIokmg7VYBs=;
 b=F9gblTEtJ2rT+wMItUBOXvXS0nvhY5ZqC8hpwgKARztPpH+i9PmiRnGazBdu4dF8Kj
 Bqz2cpgiIhosC7et0VgtSn7BkXb36k2W5okOnJdhcUllvRSSOf34h3yLW/41Qy2TNLwb
 9KQlyEvp0nLnJYZEwXQlJNSOabRv1hu6UGWuHbqSCwfH3y+J+h74Bb7o3QOsvVTo1hcb
 ndO93mrOVVlGPxXvLC8qu4g46/9tJUar3yquLVzsQgpRHXu5k2ISe8n1CvzH/6LaZPB5
 gFDv7SKxwAbqUOwaCx8XcJxzrkoG+4gloY9ZgLsDodHYxPZMox6c4wSy6wAifpBCAv/k
 CqKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768308449; x=1768913249;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HNE0sAXUkBfuELb4yomQmCA9Z8wO7p5ChIokmg7VYBs=;
 b=jddXn9RoGqorOMbkqJhn4Gp2V/e2A1qWBnVM//MZwRv6v6Yi8IpAlMR4Oqs6qNG7IW
 +vnTXu3evQAFI6BPwggnshqlScZT1xpSISHSoY21kok0Jc9NIPPfGqCoreBNr57TpMc1
 4ReUEXz/hu3vKjoHI3dmw513CZmXpJxF52vy9Sn+bJ4+xN9HTf0r/xcHvAMwOdcvthds
 pl7YUPmTvjReK2ynvcYutnrzC6f+z7RZGo8UC9ROjftjfmC910KKHCvxWDE9+dtBY17a
 YexLasBPeDt7cetOIYla8B8dJma1F+PFzJJePDlBZy+fCpL3cxC8S5k0JrSvBOsefs95
 4JKQ==
X-Gm-Message-State: AOJu0Yz+g/5QjqzzC2KGqG2B+mliBr9JXs/mvIKjyvBv8lBUZW5siafl
 72ztpS2ArvSPMFDTxzbtrZMwTG22IAAJHt0mGlc2XISntDZuWEpeyJTSOZ1/QUAZRaxkWDmcgBS
 MlDEQGmXQ8xnlNkouIDH0oAdCyEMc6oYP5g==
X-Gm-Gg: AY/fxX5TCbYxNwi7172H0h/r4KbkmA1TAeujob519WH84SCV0IkJhKK6mzN2d4WCCPh
 +ncwqwhSSaqTQ89HttpDOsh9HSiJVo4yxTsyTng3uCPCDmJg1qh4LCiNuMT2InlbiH5S9LuGPNV
 tR3kPnJVsZtIdyEPkJVYvquImoeQ01O8fw+ishlJkD0BLNnZdrECFa02FTWxDdF81XT9kj0pyUF
 z9LthpzmAoRU6C94xyn93sjV9zh/CmUR8/UP279IJJoH+FOSuT9OaZqGjZkLm7QKZFbexONZQJI
 AkhHGpQ=
X-Google-Smtp-Source: AGHT+IGewjovXJFs3Sq/UfZvmX+85rOyQMrvVMvkmJ/2+rS5wtrTuVq4IL5ECf6cVn0wcPpe2v2HuLVUsit2TcRXgCk=
X-Received: by 2002:a05:651c:1604:b0:37a:2d23:9e78 with SMTP id
 38308e7fff4ca-382ff689b4cmr68041561fa.11.1768308448557; Tue, 13 Jan 2026
 04:47:28 -0800 (PST)
MIME-Version: 1.0
References: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
In-Reply-To: <CAHTA-ub75ievKUUbVNOjsfRrf_+b-M0Bne+wEDT+CU25iL66Uw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 13 Jan 2026 15:47:16 +0300
X-Gm-Features: AZwV_QhcsrrHg1STaTnWXQ64vWfFciq2br5MnjBoiWEI2vz2cziXpplBbW32bB0
Message-ID: <CAEaD8JMoxkaj7mZYJzggqkqeVa4EAiSJ+sLEKND4OHzZBV_C0A@mail.gmail.com>
Subject: Re: [RFC] Feature proposal: EFI variable check to enter grub menu
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mitchell Augustin <mitchell.augustin@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Content-Type: multipart/mixed; boundary="===============3116243202383365476=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3116243202383365476==
Content-Type: multipart/alternative; boundary="000000000000edfd7b0648446419"

--000000000000edfd7b0648446419
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I don't see any need for the change in menu module. You can do the same by
grub scripting. You just need a way to access EFI variables from grub shell
and there is already a patch for it

Regards

Le mar. 13 janv. 2026, 00:02, Mitchell Augustin via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Hi all!
>
> We're interested in implementing a small feature that would drop into
> the grub menu (same as when we press shift or f4) if some new EFI
> variable is set by the firmware. The motivation here is to enable
> firmware vendors to add menu entries that will set this new EFI
> variable before booting into the device with GRUB, enabling another
> method through which we can access the grub menu on systems where it
> is hidden / skipped by default.
>
> I have not previously done any upstream grub development, so I'm
> interested in hearing whether this is something the grub team would
> consider, or if there are any technical concerns.
>
> My thought is that this could be implemented within normal/menu.c if
> you'd be willing to add EFI-specific code there, perhaps along these
> lines (just an example, haven't been able to test yet since no
> firmware implements this feature):
>
> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
> index b946c834d..7f46d7514 100644
> --- a/grub-core/normal/menu.c
> +++ b/grub-core/normal/menu.c
> @@ -33,6 +33,9 @@
>  #include <grub/gfxterm.h>
>  #include <grub/dl.h>
>  #include <grub/safemath.h>
> +#ifdef GRUB_MACHINE_EFI
> +#include <grub/efi/efi.h>
> +#endif
>
>  /* Time to delay after displaying an error message about a
> default/fallback
>     entry failing to boot.  */
> @@ -615,6 +618,14 @@ run_menu (grub_menu_t menu, int nested, int
> *auto_boot, int *notify_boot)
>        /* Enter interruptible sleep until Escape or a menu hotkey is
> pressed,
>           or the timeout expires.  */
>        saved_time =3D grub_get_time_ms ();
> +#ifdef GRUB_MACHINE_EFI
> +      static grub_guid_t efi_variable_guid =3D
> GRUB_EFI_GLOBAL_VARIABLE_GUID;
> +      grub_size_t size =3D 0;
> +      grub_efi_status_t status;
> +      grub_uint8_t *enter_grub_menu =3D NULL;
> +      status =3D grub_efi_get_variable ("EnterGrubMenu", &efi_variable_g=
uid,
> +                                  &size, (void **) &enter_grub_menu);
> +#endif
>        while (1)
>   {
>     int key;
> @@ -632,6 +643,14 @@ run_menu (grub_menu_t menu, int nested, int
> *auto_boot, int *notify_boot)
>         break;
>       }
>
> +#ifdef GRUB_MACHINE_EFI
> +   if (enter_grub_menu)
> +     {
> +       timeout =3D -1;
> +       break;
> +     }
> +#endif
> +
>     if (timeout > 0 && has_second_elapsed (&saved_time))
>       {
>         timeout--;
> --
> 2.43.0
>
> Thanks in advance for your comments,
> --
> Mitchell Augustin
> Software Engineer - Ubuntu Partner Engineering
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000edfd7b0648446419
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>I don&#39;t see any need for the c=
hange in menu module. You can do the same by grub scripting. You just need =
a way to access EFI variables from grub shell and there is already a patch =
for it</div><div><br></div><div data-smartmail=3D"gmail_signature">Regards<=
/div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le mar. 13 janv. 2026, 00:02, Mitchell Augustin via Grub-devel &lt;<a =
href=3D"mailto:grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">gru=
b-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">Hi all!<br>
<br>
We&#39;re interested in implementing a small feature that would drop into<b=
r>
the grub menu (same as when we press shift or f4) if some new EFI<br>
variable is set by the firmware. The motivation here is to enable<br>
firmware vendors to add menu entries that will set this new EFI<br>
variable before booting into the device with GRUB, enabling another<br>
method through which we can access the grub menu on systems where it<br>
is hidden / skipped by default.<br>
<br>
I have not previously done any upstream grub development, so I&#39;m<br>
interested in hearing whether this is something the grub team would<br>
consider, or if there are any technical concerns.<br>
<br>
My thought is that this could be implemented within normal/menu.c if<br>
you&#39;d be willing to add EFI-specific code there, perhaps along these<br=
>
lines (just an example, haven&#39;t been able to test yet since no<br>
firmware implements this feature):<br>
<br>
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
index b946c834d..7f46d7514 100644<br>
--- a/grub-core/normal/menu.c<br>
+++ b/grub-core/normal/menu.c<br>
@@ -33,6 +33,9 @@<br>
=C2=A0#include &lt;grub/gfxterm.h&gt;<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/safemath.h&gt;<br>
+#ifdef GRUB_MACHINE_EFI<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+#endif<br>
<br>
=C2=A0/* Time to delay after displaying an error message about a default/fa=
llback<br>
=C2=A0 =C2=A0 entry failing to boot.=C2=A0 */<br>
@@ -615,6 +618,14 @@ run_menu (grub_menu_t menu, int nested, int<br>
*auto_boot, int *notify_boot)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Enter interruptible sleep until Escape or a m=
enu hotkey is pressed,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 or the timeout expires.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0saved_time =3D grub_get_time_ms ();<br>
+#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 =C2=A0 =C2=A0 static grub_guid_t efi_variable_guid =3D GRUB_EFI_GLO=
BAL_VARIABLE_GUID;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_size_t size =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_efi_status_t status;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint8_t *enter_grub_menu =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 status =3D grub_efi_get_variable (&quot;EnterGrubMenu=
&quot;, &amp;efi_variable_guid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;size, (void **) &amp;ent=
er_grub_menu);<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (1)<br>
=C2=A0 {<br>
=C2=A0 =C2=A0 int key;<br>
@@ -632,6 +643,14 @@ run_menu (grub_menu_t menu, int nested, int<br>
*auto_boot, int *notify_boot)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+#ifdef GRUB_MACHINE_EFI<br>
+=C2=A0 =C2=A0if (enter_grub_menu)<br>
+=C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0timeout =3D -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+#endif<br>
+<br>
=C2=A0 =C2=A0 if (timeout &gt; 0 &amp;&amp; has_second_elapsed (&amp;saved_=
time))<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 timeout--;<br>
-- <br>
2.43.0<br>
<br>
Thanks in advance for your comments,<br>
-- <br>
Mitchell Augustin<br>
Software Engineer - Ubuntu Partner Engineering<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div></div>

--000000000000edfd7b0648446419--


--===============3116243202383365476==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3116243202383365476==--

