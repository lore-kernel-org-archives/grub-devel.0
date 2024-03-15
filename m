Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7FAC5C54E68
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 07:31:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rl21y-0005TB-Vv; Fri, 15 Mar 2024 03:31:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rl21x-0005So-65
 for grub-devel@gnu.org; Fri, 15 Mar 2024 03:31:05 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rl21v-0005zN-M6
 for grub-devel@gnu.org; Fri, 15 Mar 2024 03:31:04 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5131316693cso2351113e87.0
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 00:31:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710487861; x=1711092661; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=wehPS2kEKkREW3AN11EsCYAASYqr8Gk/vdvA5GOTKLk=;
 b=mX8uiW2FgC7iR3j+RiV7ZODsIJjg0nlGULDhVWEmMZNTMBL/6Rw1vTZ1N1EjeI9MlT
 ljJDP75SBfj9H3FaVJTlzYmE4zXwtQMc24PDlwohzs18SvQpMiMFlJ4Tvt950eVbhby/
 3NSJvfY4XAOnlcBMdIUY0TOgId3AsatKxBWAMcupluYsvTVY92owSiQ12Wo1JYqt8S7Z
 7aeoZNpsItgRzKBq0fxrEDOgKgpCUk+QwGWq0Gl1yoGQ67SLxIUqBbKMBr0qrIYZVjkI
 /e4dfIB5cr/cXVozwWewnD3AS898d9DNJ0WPY8SmeC07Ts62m7QEqqNp8KvtQmuMhIRP
 ECvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710487861; x=1711092661;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wehPS2kEKkREW3AN11EsCYAASYqr8Gk/vdvA5GOTKLk=;
 b=PhkBgEcDVqb0qrSjWeLefwOfjuQZ/UwkJHCHKE9l1y0yBh1pf01nbnYm4/j2QJO9FN
 ZxZIJxovTIM0xDjkj/V8X0+/Q6uD/4FfE27Tq9LDbYG12Q168CU6FIieR3pugeqViRMy
 t5wxNnzhc+LXGUxILwZnePBH+5oBrjIRYE1e/Aszom/ePYbHKSOf0nU/tjyoE8+PDejI
 TxhNfT0RKRZm85duetfHQp7lIKxgmXD5EGi+Xdfw6xIszspAvxeErYKBmAlOdVidNL9X
 V5d0cwL7xckMoV+LhxJZTEjq/tGkvhb0nUHh7Ws01NpCVe7a2pZNuV8VvnAuvDbwamKc
 dmNA==
X-Gm-Message-State: AOJu0YxSlEiRMWSHmXLD+Dc3e4K9a+pS1/vqArUG6hnzCWF8BZF2smK9
 gAJEb5pGGTM6l7ZGAe+NksDUyS/MZ4tTsMYRIDZW+74Mt3Cdu8bnT9ZqiwYz0ZQVoNTcohIve18
 rPKSawzZK2NU4K5c5AX3yZxRy99eeP/CngjzrLw==
X-Google-Smtp-Source: AGHT+IFPPGnPPOV1zLV6mH02SJS4GVbYq3kTRHYpWSLkfR1Qw4+lYFWESVLcUr3tiTeZGz1jwfEHjMLVJaNHCk5wTqw=
X-Received: by 2002:a2e:8949:0:b0:2d4:6765:65ec with SMTP id
 b9-20020a2e8949000000b002d4676565ecmr3009805ljk.42.1710487861328; Fri, 15 Mar
 2024 00:31:01 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-4-ross.lagerwall@citrix.com>
In-Reply-To: <20240313150748.791236-4-ross.lagerwall@citrix.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 10:30:50 +0300
Message-ID: <CAEaD8JPr_Mxi5pKUV+Ybpx+H8c7G=j+D4g3FQcc8n9yiydk19Q@mail.gmail.com>
Subject: Re: [PATCH 3/7] multiboot2: Add support for the load type header tag
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 xen-devel <xen-devel@lists.xenproject.org>, 
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1168994610443007299=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1168994610443007299==
Content-Type: multipart/alternative; boundary="0000000000005e05b50613adfde6"

--0000000000005e05b50613adfde6
Content-Type: text/plain; charset="UTF-8"

Not a full review. Just one blocking problem


>
>      }
> +  case MULTIBOOT_LOAD_TYPE_PE:
> +      grub_fatal ("Unsupported load type: %u\n", mld.load_type);
> +  default:
> +    /* should be impossible */
> +    grub_fatal ("Unknown load type: %u\n", mld.load_type);
>
Don't use grub_fatal for this. grub_fatal is only when continue to execute
grub is unwise. Here you just have an unsupported file. This is definitely
a GRUB_ERR_BAD_OS


>

--0000000000005e05b50613adfde6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Not a full review. Just one blocking problem<br><br><div =
class=3D"gmail_quote" dir=3D"auto"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br><br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 case MULTIBOOT_LOAD_TYPE_PE:<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fatal (&quot;Unsupported load type: %u\n&quot;, =
mld.load_type);<br>
+=C2=A0 default:<br>
+=C2=A0 =C2=A0 /* should be impossible */<br>
+=C2=A0 =C2=A0 grub_fatal (&quot;Unknown load type: %u\n&quot;, mld.load_ty=
pe);<br></blockquote></div><div dir=3D"auto">Don&#39;t use grub_fatal for t=
his. grub_fatal is only when continue to execute grub is unwise. Here you j=
ust have an unsupported file. This is definitely a GRUB_ERR_BAD_OS</div><di=
v dir=3D"auto"><br></div><div class=3D"gmail_quote" dir=3D"auto"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex"><br>
</blockquote></div></div>

--0000000000005e05b50613adfde6--


--===============1168994610443007299==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1168994610443007299==--

