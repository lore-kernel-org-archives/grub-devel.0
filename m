Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80834CD128A
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 18:03:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruFoA-0004dc-Si; Tue, 09 Apr 2024 14:02:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ruFo6-0004Vv-KW
 for grub-devel@gnu.org; Tue, 09 Apr 2024 14:02:56 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ruFo4-0005fB-Tr
 for grub-devel@gnu.org; Tue, 09 Apr 2024 14:02:54 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-516ef30b16eso3601532e87.3
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 11:02:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1712685767; x=1713290567; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=vMrnLT17+KblQO9PfO+74fqjFDU3Nbjo3cGrhdia/JQ=;
 b=Dlt+X7bsCFtB60me5pVswnE3YBnd+MIziLrsaNJNlICSjXflD3qWdN3GO0hyD+brL3
 9KVu/iSnMnfMzhpz0+/FBkuMUGQgPLJ4pnOd3oCCf/uXRC6ysX3qdGlzEoXKdtIzLVI1
 U87E5TQWVS9IWltzRwfQAyM+NP54rMLSfhqVl+cz1K0I7kdfwGYW/ByS8dx36/3j/D7g
 zbFL6j2wuT8iRhy1+DMJuEHeIwiVz8ypg/QcN4ZGB7gqDwbh6SSQY5CcQem8BLCxn83h
 xeIhfKFsvpiw1qPZOYsDqOvUPO4+eUseHNWqMuOSzDwZCt6gDhS3KMLYwML3awE72LG2
 OwbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712685767; x=1713290567;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=vMrnLT17+KblQO9PfO+74fqjFDU3Nbjo3cGrhdia/JQ=;
 b=JEP3wIY5QPwl4cr1kt70xMpQVsU+xzElG/5+wr9ngpLviOOCA0R3W2NcHdWc40Z/3V
 LvqbG/nAyNK7J3RZNqyC8OOLCFRb9QR3J7Yox380221pUhojPYyk171iWRILTOVJgu3E
 PHXvnlh8h6NfeyqEYyLyRywKQuKMBrtaPF+WJGJB0u+w8CirTkzfC3+l+ZkWmhus7/pE
 PvMCxbz8nn9AfP/ez+t9vuJ7cvhfkK2gJ7Z2tASBQLxGE9sEHqqYpJ40qrQh60Ov36ph
 LEHx5GQqB4n2A2ibyX3MfKR9H/sRc2eU+x66Cx+ztkVYNH+19RF9o5PUIB2Mzfv+yUHH
 ic8g==
X-Gm-Message-State: AOJu0YwGVPv+VM22DKYpUrqM7q8KIMQzl0KOcOR5k/7CWNVcYaDXLa/L
 im1K+5VrnXia7m3061+th/uxiPbYREeqYGNVYvLf5wLO31Lvif+HJbAxN9GIh49r6jZVeeNUGzT
 nY1RLaSVLCtiMQPMzD/UJd04pR9s=
X-Google-Smtp-Source: AGHT+IGj98N+f+C1MT/H34V1zguxPzKophvlHUtz9nXdTThfg8ZkV9YowdXvG7iQTquY69Oi+3uHnJ6PEwa7dxzI9bY=
X-Received: by 2002:a2e:b054:0:b0:2d8:4158:fa64 with SMTP id
 d20-20020a2eb054000000b002d84158fa64mr366612ljl.35.1712685766345; Tue, 09 Apr
 2024 11:02:46 -0700 (PDT)
MIME-Version: 1.0
References: <20240409175602.25519-1-daniel.kiper@oracle.com>
In-Reply-To: <20240409175602.25519-1-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Apr 2024 21:02:35 +0300
Message-ID: <CAEaD8JM1s-3FWm6_+OTnaQfnth7MPN3DXio4tykRgYzP79+3Fg@mail.gmail.com>
Subject: Re: [PATCH] windows: Add _stack_chk_guard/_stack_chk_fail symbols for
 Windows 64-bit target
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Glenn Washburn <development@efficientek.com>, Dave Pickens <drummer@pobox.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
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
Content-Type: multipart/mixed; boundary="===============0755499958763376982=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0755499958763376982==
Content-Type: multipart/alternative; boundary="000000000000b70b9f0615adba56"

--000000000000b70b9f0615adba56
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM. Reviewed-by: Vladimir Serbinenko

Le mar. 9 avr. 2024, 20:56, Daniel Kiper <daniel.kiper@oracle.com> a =C3=A9=
crit :

> Otherwise the GRUB cannot start when stack protector is enabled on EFI
> platforms.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  include/grub/stack_protector.h | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/include/grub/stack_protector.h
> b/include/grub/stack_protector.h
> index c88dc00b5..13d2657d9 100644
> --- a/include/grub/stack_protector.h
> +++ b/include/grub/stack_protector.h
> @@ -25,6 +25,10 @@
>  #ifdef GRUB_STACK_PROTECTOR
>  extern grub_addr_t EXPORT_VAR (__stack_chk_guard);
>  extern void __attribute__ ((noreturn)) EXPORT_FUNC (__stack_chk_fail)
> (void);
> +#if defined(_WIN64) && !defined(__CYGWIN__) /* MinGW, Windows 64-bit
> target. */
> +static grub_addr_t __attribute__ ((weakref("__stack_chk_guard")))
> EXPORT_VAR (_stack_chk_guard);
> +static void __attribute__ ((noreturn, weakref("__stack_chk_fail")))
> EXPORT_FUNC (_stack_chk_fail) (void);
> +#endif
>  #endif
>
>  #endif /* GRUB_STACK_PROTECTOR_H */
> --
> 2.11.0
>
>

--000000000000b70b9f0615adba56
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM. Reviewed-by: Vladimir Serbinenko=C2=A0</div><br><di=
v class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 9 avr=
. 2024, 20:56, Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">=
daniel.kiper@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">Otherwise the GRUB cannot start when stack protector is en=
abled on EFI platforms.<br>
<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0include/grub/stack_protector.h | 4 ++++<br>
=C2=A01 file changed, 4 insertions(+)<br>
<br>
diff --git a/include/grub/stack_protector.h b/include/grub/stack_protector.=
h<br>
index c88dc00b5..13d2657d9 100644<br>
--- a/include/grub/stack_protector.h<br>
+++ b/include/grub/stack_protector.h<br>
@@ -25,6 +25,10 @@<br>
=C2=A0#ifdef GRUB_STACK_PROTECTOR<br>
=C2=A0extern grub_addr_t EXPORT_VAR (__stack_chk_guard);<br>
=C2=A0extern void __attribute__ ((noreturn)) EXPORT_FUNC (__stack_chk_fail)=
 (void);<br>
+#if defined(_WIN64) &amp;&amp; !defined(__CYGWIN__) /* MinGW, Windows 64-b=
it target. */<br>
+static grub_addr_t __attribute__ ((weakref(&quot;__stack_chk_guard&quot;))=
) EXPORT_VAR (_stack_chk_guard);<br>
+static void __attribute__ ((noreturn, weakref(&quot;__stack_chk_fail&quot;=
))) EXPORT_FUNC (_stack_chk_fail) (void);<br>
+#endif<br>
=C2=A0#endif<br>
<br>
=C2=A0#endif /* GRUB_STACK_PROTECTOR_H */<br>
-- <br>
2.11.0<br>
<br>
</blockquote></div>

--000000000000b70b9f0615adba56--


--===============0755499958763376982==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0755499958763376982==--

