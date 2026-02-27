Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D614C103FFAC
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 22:22:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vw6Bm-00068o-Qp; Fri, 27 Feb 2026 17:20:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vw6Bh-00067D-QO
 for grub-devel@gnu.org; Fri, 27 Feb 2026 17:19:57 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vw6Bg-0007oE-8X
 for grub-devel@gnu.org; Fri, 27 Feb 2026 17:19:57 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-389e2950f54so33880431fa.0
 for <grub-devel@gnu.org>; Fri, 27 Feb 2026 14:19:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772230794; cv=none;
 d=google.com; s=arc-20240605;
 b=NGuvwPDMbtRgzDg0LbJWyIdcwJiovkOUHVol+AOjikZbJgG6kgQJfiKGbYwEbnQRVK
 ASc0N4pPPaQKsslRB0DSgcrLVZVnOc9JTfT555pZgS1CaWLU+0hqXN+0uYjPV7Ojt4e8
 MDWy93mdVYqeMVyksk9Win/fJ9ZY9baAwQWgh/wZVZWylnI//2osxJi03tCE+qFS2Swi
 7V8RJu+w5JduSovhk3iG0XZ07ToSxrmGqwaj3HsLa/bSKvLk9Ahik+1RkSsW5I61VLRd
 B2xaCDew2H/TPx7p/j5ryu/bcj6jIM659yEr0Q2wHBMmElGed7MigD6podEK58vtjHsa
 EAvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=QiuGZio/bQ/1Acj5yD8I2X3oTBxaEDukgXFVY1qnawo=;
 fh=WDF3eYv6odsYAPrgf2aAKN2shDfCfTtF34/ECwT002c=;
 b=hkMbS2hLhzgX0BMzzIjJOPz+TUTnYWCNiGE+i+L9tsFNZXr66c3Grl6E9nSR5z/HQ6
 /eKPPlLGVHOqq3FIT62T4Ah+fBVWt+fhFPoG7mL7SKLPb7+E4n4UBHGM/DzYppEQ3Fh6
 pchfilc39N/5SxS6XvtNcTOpCXaRdU3Fzx3TqsUXCk4abtRwrJSfv3M4VzjjaiHq9M5b
 muIwc8rjcWpVELFtuGFk3eZvadCaIuLtbFg9OAYHjYOKuZvz7a52NfW/fsvVzqs2SWNj
 5euxvp9HGcVJSLhe+Pfw7QtYgCFEq+K5XLKo2Y7uzv76I5m3YB6CNuTBeAIau9T0Fygm
 EBjw==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772230794; x=1772835594; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=QiuGZio/bQ/1Acj5yD8I2X3oTBxaEDukgXFVY1qnawo=;
 b=UDjXCKK5pIvdr7G4IrKrrB9yo5M7rm4mMT80aAmHvXNHZtSVMmYYY/BphPC9LXYRbN
 O+hfU/8Y+wBY2lATMOWlxSt+/1PwYAKx2r+VpMFZKgbcJ4ZLH9TZ0fOxINBd8twtYrDf
 RGom1Z/3pHn72mOOos4WagOsxWTxZi+rqb2N43Egp4ELx2ksBbLUiaRNe4JJmKTE1Ghw
 WPhj3qLyoBkY1vQPE01ctRlKlsjn4DML6ASS2JWd6v8E27RvR99DigAzH6HeFREig9WO
 QS4AytzIVPPMmbDMAQB5uZ5jLjdtYOl685wKOMf+h167wUPw4eWCSpBnDPv6heIHOyk7
 1B+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772230794; x=1772835594;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QiuGZio/bQ/1Acj5yD8I2X3oTBxaEDukgXFVY1qnawo=;
 b=ipEG5k3nGBbVp81apogNPabeSvtuh64BwuScHHEVaurB/tLalkDJ4ebA3ish67fHc1
 LinbUq4keqny2KHWiBSV8BGrkoCEKUN1LHphLR6gDafSios5jYiRmE2GG5GAxYlAqNub
 CRQX/x0zbU39MiDqxgMOyMCMXiWuj2IyQ0VpWutUf7HBPa7Bour2qFaZ+3sz62FvgJcq
 Nyk4ux+Hi5l0SVBqN5byfhT7cOBDTDsQBE9uKcWkLgx9gfFNqGveUL8QDO5an47q1suV
 u9PWAuQNMGeev5h7zP3R5vtD61TCKokE2F/Kk2fdcADyw9VC2xfp8g1/WdvIjo5QmlYg
 GFqg==
X-Gm-Message-State: AOJu0Yxff61wI2dXC1DnxYKAydbcRIwdoFo5FpTe1Dxa4ctdLDN3ll6e
 6AVIuEgmxYRKsylIjueiGNVnqLzmnJYajwmdwemN77V06gQh8+IULwvyrJrPS2HVH+ni6DkDSls
 ATA9Qpn/uy/dvnMJsrgnORH1/gsEwiwQ=
X-Gm-Gg: ATEYQzzwELzXPb2SNUFQ8YnQaCKF+HxhwQdLV+3ilAAT5vWQ8rGN9ddUPn7DOjFn6UU
 jzRwwK0436vQc9CyDE8Ez00YYaPGhnQ9f41WI4x2RsmiPdtdzUVJdWXWaFjrzO2MJ7WzlHwfKk5
 GZE5MPNNr7+v5D5jg9s4syfZGoW1L15sO4ZXUlhhg8nCgBwD742HTB7avdcpu11UOcRxYLVGDUg
 jXv0oENM1PjxPPQjk5VaPb7OsVfSNi0mun51wlOp0419xaIITsqHRZ1vT2WfE4f0OXEvUgp78b+
 9JePuTgThOryWPPVU3YYwUAL+g==
X-Received: by 2002:a2e:a917:0:b0:387:6b1:ceb with SMTP id
 38308e7fff4ca-389ff748889mr28370641fa.16.1772230793376; 
 Fri, 27 Feb 2026 14:19:53 -0800 (PST)
MIME-Version: 1.0
References: <20260227134143.72746-1-sudhakar@linux.ibm.com>
In-Reply-To: <20260227134143.72746-1-sudhakar@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 28 Feb 2026 01:19:43 +0300
X-Gm-Features: AaiRm50Oi7vHdfvkZ24kz6KFa0pOZRh-MNehQs9d9plAjZEQWWhknNLAVcJ9Tus
Message-ID: <CAEaD8JPrDY4aKZUNmmYEkMjT9no0RVXvDnaAEFC9-3-=GHqsJg@mail.gmail.com>
Subject: Re: [PATCH] powerpc_ieee1275: Excluding the PKS for grub-emu on
 32-bit PowerPC
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, sridharm@linux.ibm.com, 
 ssrish@linux.ibm.com, Marta Lewandowska <mlewando@redhat.com>, 
 Stefan Berger <stefanb@linux.ibm.com>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3356985722464913310=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3356985722464913310==
Content-Type: multipart/alternative; boundary="000000000000e63b86064bd5a263"

--000000000000e63b86064bd5a263
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The header is under powerpc/ieee1275. How does it get included in the first
place? The problem is with it's including in emu, not its contents

Regards

Le ven. 27 f=C3=A9vr. 2026, 16:42, Sudhakar Kuppusamy <sudhakar@linux.ibm.c=
om> a
=C3=A9crit :

> Configuring the build with --with-platform=3Demu fails on 32-bit PowerPC
> with:
>
> /usr/bin/ld: appendedsig.module: in function `grub_mod_init':
> /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1615:(.t=
ext+0x2ab4):
> undefined reference to `grub_pks_get_keystore'
> /usr/bin/ld: appendedsig.module: in function `create_dbs_from_pks':
> /home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1400:(.t=
ext+0x2c3c):
> undefined reference to `grub_pks_free_data'
> collect2: error: ld returned 1 exit status
>
> Fixing this by excluding the Platform Keystore (PKS) for grub-emu on
> 32-bit PowerPC.
>
> Reported-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
> Signed-off-by: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
> ---
>  include/grub/powerpc/ieee1275/platform_keystore.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/powerpc/ieee1275/platform_keystore.h
> b/include/grub/powerpc/ieee1275/platform_keystore.h
> index 931ada224..3bfb594a3 100644
> --- a/include/grub/powerpc/ieee1275/platform_keystore.h
> +++ b/include/grub/powerpc/ieee1275/platform_keystore.h
> @@ -96,7 +96,7 @@ struct grub_pks
>  };
>  typedef struct grub_pks grub_pks_t;
>
> -#if defined(__powerpc__)
> +#if defined(__powerpc__) && !(GRUB_MACHINE_EMU)
>  /* Initialization of the Platform Keystore. */
>  extern void
>  grub_pks_keystore_init (void);
> --
> 2.50.1 (Apple Git-155)
>
>

--000000000000e63b86064bd5a263
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>The header is under powerpc/ieee12=
75. How does it get included in the first place? The problem is with it&#39=
;s including in emu, not its contents</div><div><br></div><div data-smartma=
il=3D"gmail_signature">Regards</div></div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">Le ven. 27 f=C3=A9vr. 2026, 16:42, Sudh=
akar Kuppusamy &lt;<a href=3D"mailto:sudhakar@linux.ibm.com" target=3D"_bla=
nk" rel=3D"noreferrer">sudhakar@linux.ibm.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">Configuring the build with --with-pl=
atform=3Demu fails on 32-bit PowerPC with:<br>
<br>
/usr/bin/ld: appendedsig.module: in function `grub_mod_init&#39;:<br>
/home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1615:(.tex=
t+0x2ab4): undefined reference to `grub_pks_get_keystore&#39;<br>
/usr/bin/ld: appendedsig.module: in function `create_dbs_from_pks&#39;:<br>
/home/glaubitz/grub/grub-core/commands/appendedsig/appendedsig.c:1400:(.tex=
t+0x2c3c): undefined reference to `grub_pks_free_data&#39;<br>
collect2: error: ld returned 1 exit status<br>
<br>
Fixing this by excluding the Platform Keystore (PKS) for grub-emu on 32-bit=
 PowerPC.<br>
<br>
Reported-by: John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@physi=
k.fu-berlin.de" rel=3D"noreferrer noreferrer" target=3D"_blank">glaubitz@ph=
ysik.fu-berlin.de</a>&gt;<br>
Signed-off-by: Sudhakar Kuppusamy &lt;<a href=3D"mailto:sudhakar@linux.ibm.=
com" rel=3D"noreferrer noreferrer" target=3D"_blank">sudhakar@linux.ibm.com=
</a>&gt;<br>
---<br>
=C2=A0include/grub/powerpc/ieee1275/platform_keystore.h | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/include/grub/powerpc/ieee1275/platform_keystore.h b/include/gr=
ub/powerpc/ieee1275/platform_keystore.h<br>
index 931ada224..3bfb594a3 100644<br>
--- a/include/grub/powerpc/ieee1275/platform_keystore.h<br>
+++ b/include/grub/powerpc/ieee1275/platform_keystore.h<br>
@@ -96,7 +96,7 @@ struct grub_pks<br>
=C2=A0};<br>
=C2=A0typedef struct grub_pks grub_pks_t;<br>
<br>
-#if defined(__powerpc__)<br>
+#if defined(__powerpc__) &amp;&amp; !(GRUB_MACHINE_EMU)<br>
=C2=A0/* Initialization of the Platform Keystore. */<br>
=C2=A0extern void<br>
=C2=A0grub_pks_keystore_init (void);<br>
-- <br>
2.50.1 (Apple Git-155)<br>
<br>
</blockquote></div>
<br><br></div>

--000000000000e63b86064bd5a263--


--===============3356985722464913310==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3356985722464913310==--

