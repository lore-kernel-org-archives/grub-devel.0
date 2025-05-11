Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4809C3ABC3
	for <grub-devel@archiver.kernel.org>; Sun, 11 May 2025 14:11:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uE7OB-0006Qt-6E; Sun, 11 May 2025 10:10:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1uE7O7-0006PJ-Ui
 for grub-devel@gnu.org; Sun, 11 May 2025 10:10:44 -0400
Received: from kabab.cs.huji.ac.il ([132.65.116.210])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <irush@cs.huji.ac.il>)
 id 1uE7O4-0005Fa-LH
 for grub-devel@gnu.org; Sun, 11 May 2025 10:10:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cs.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=xTDfHLapjEgpp/tb3G2s6gM5JAEcUmdOfaQedBAMsNk=; 
 b=D1J58HWktbBNRsYfJvf3WtuQyK60/XHNXox5FZqbHDPpBpyR4CFwJIPXL+PmIsTQIdsDyf3UweemMVNQ7qsMDctXJUsbZWjzrfGpeilDSc9MBbb3UGF/6zWhywq7s8Q0PLDNjXzYYyXj9f5GHbzZ7/+mm7SrF5QFeCr11f5DzqWeyCeI1yw1uL++rqO8dvOsHJPnuNh2zY+CLuwYtFVDh0M8G74h/duWNECwJp273Cc+nOqVcAm3Q5qZdcqJpsVvalG9TtdO1qaKJkpE5SfUbAfvdoMA/ACMx9eWENqJFZdkqbUQR5qGBtnIKsi/GIhNrcxcGuf6PlIR8DWt25mQSA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=cse.huji.ac.il; s=57791128; 
 h=Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
 bh=xTDfHLapjEgpp/tb3G2s6gM5JAEcUmdOfaQedBAMsNk=; 
 b=hJtapHT852U6tPzz+9F3Six+mmIXDU6LZnvtaiC3qoepDC8YqvAfPFA93z4JFMidqohBkqgdCyDBJt63KjXMUwui9RvWBJrmBVYtrXieqrYhDC6i/YGWyGcMZem6NXix5umYrX+tYZ1JmfAskIDYqyCQHO05xRDLlevv5FFaId6dD9uBdOmxpiECfZSajPyQofcwsbEBTdH7lvkJ2M5v0bfqdEJxRxUWsQiX130UJue5irnrHMQAsnQNhxC5N9t0zJ9rAfNAcFHDGUCGsSOYuuAmsQzk+T8aoWJTLYCe12HBCT3FUzdQiRvU/B20KdCRQ5nnlIWwQfBO1SHCY9km+g==;
Received: from e-14.cs.huji.ac.il
 ([132.65.116.46] helo=outmail.cs.huji.ac.il ident=exim)
 by kabab.cs.huji.ac.il with esmtp id 1uE7Nh-0004gQ-2r
 for grub-devel@gnu.org; Sun, 11 May 2025 17:10:17 +0300
Received: from [209.85.208.54] (helo=mail-ed1-f54.google.com)
 by outmail.cs.huji.ac.il with esmtpsa id 1uE7Nf-00000000CDM-2hON
 for grub-devel@gnu.org; Sun, 11 May 2025 17:10:17 +0300
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-5efe8d9ebdfso6685279a12.3
 for <grub-devel@gnu.org>; Sun, 11 May 2025 07:10:17 -0700 (PDT)
X-Gm-Message-State: AOJu0YxTPMrmnzocI4R5ePoOkBtNaAn8cfeB+xKNE01U1mDVLqW8h9zE
 2W0Wv1XZO/S0fWwkswxjtEMxbHCTJI7Neh2N1jbjmXgO8LdIMhfKjvXpL4+ujvH9K/2FHKUmAf2
 mYvjB9pXO1nkx0erII+kTiBd7PQInNREAkdzB
X-Google-Smtp-Source: AGHT+IHQNsLh5k1epWJc5KaQ476F3OSa++FePKHiq6X2nCz/tNXt7c3+M+AJfTO9c4/Z1Bk5xHd2k4ynQUjwpRN5dDU=
X-Received: by 2002:a05:6402:5187:b0:5f5:6299:ad68 with SMTP id
 4fb4d7f45d1cf-5fca0759ac0mr8496597a12.11.1746972616348; Sun, 11 May 2025
 07:10:16 -0700 (PDT)
MIME-Version: 1.0
References: <20250508124748.574221-1-irush@cs.huji.ac.il>
 <CAEaD8JOW58yY_DbegmCgKmGvGvE5YpAw0pm=OFOfdoyDmrxH-w@mail.gmail.com>
In-Reply-To: <CAEaD8JOW58yY_DbegmCgKmGvGvE5YpAw0pm=OFOfdoyDmrxH-w@mail.gmail.com>
From: Yair Yarom <irush@cs.huji.ac.il>
Date: Sun, 11 May 2025 17:10:05 +0300
X-Gmail-Original-Message-ID: <CAAHNG4Y8a0r8C+meFcH1jR635rp8erigmitvAbk-qe9_zZOCoA@mail.gmail.com>
X-Gm-Features: AX0GCFtxcwwP4Ngp_88MTJgODMS8SYoHSlSczV800zmyazM-Si1jru3vCOCb8yo
Message-ID: <CAAHNG4Y8a0r8C+meFcH1jR635rp8erigmitvAbk-qe9_zZOCoA@mail.gmail.com>
Subject: Re: [PATCH] testpci: initial module
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: none client-ip=132.65.116.210; envelope-from=irush@cs.huji.ac.il;
 helo=kabab.cs.huji.ac.il
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3616494729625784225=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3616494729625784225==
Content-Type: multipart/alternative; boundary="0000000000003aed2e0634dcc25f"

--0000000000003aed2e0634dcc25f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 8 May 2025 at 17:30, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Le jeu. 8 mai 2025, 15:49, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit =
:
>
>> +#include <grub/normal.h>
>>
> What requires normal.h? Just curious
>
grub_file_getline is in normal.h


> +struct grub_testpci_devlist {
>> +  char** devices;
>> +  int n_devices;
>> +  int s_devices;
>>
> What is s_devices? Maybe a more descriptive name? From reading code I see
> that it's the number of allocated devices. Maybe name it allocated_device=
s?
>
I'll change it to devices_size with a comment (technically n_devices is the
number of allocated devices).


> +    grub_file_t listfile =3D grub_file_open(ctxt->state[0].arg,
>> GRUB_FILE_TYPE_NONE);
>>
> File type is wrong
>
What should be the file type? Should I create a new one (e.g.
GRUB_FILE_TYPE_DEVICE_LIST) ? If so, should I add it to
shim_lock_verifier_init? (we don't use secure boot, and I'm less familiar
with it)

Thanks,
    Yair.

--0000000000003aed2e0634dcc25f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><div></div><div><br></div><div>=
<div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"=
gmail_attr">On Thu, 8 May 2025 at 17:30, Vladimir &#39;phcoder&#39; Serbine=
nko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"a=
uto"><div><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=
Le jeu. 8 mai 2025, 15:49, Yair Yarom &lt;<a href=3D"mailto:irush@cs.huji.a=
c.il" rel=3D"noreferrer" target=3D"_blank">irush@cs.huji.ac.il</a>&gt; a =
=C3=A9crit=C2=A0:<br></div></div></div><div dir=3D"auto"><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">
+#include &lt;grub/normal.h&gt;<br></blockquote></div></div><div dir=3D"aut=
o">What requires normal.h? Just curious=C2=A0</div></div></blockquote><div>=
grub_file_getline is in normal.h</div><div>=C2=A0</div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><div dir=3D"auto"><div dir=3D"auto"><div clas=
s=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
+struct grub_testpci_devlist {<br>
+=C2=A0 char** devices;<br>
+=C2=A0 int n_devices;<br>
+=C2=A0 int s_devices;<br></blockquote></div></div><div dir=3D"auto">What i=
s s_devices? Maybe a more descriptive name? From reading code I see that it=
&#39;s the number of allocated devices. Maybe name it allocated_devices?</d=
iv></div></blockquote><div>I&#39;ll change it to devices_size with a commen=
t (technically n_devices is the number of allocated devices).</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto=
"><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">+=C2=A0 =C2=A0 grub_file_t listfile =3D grub_file_ope=
n(ctxt-&gt;state[0].arg, GRUB_FILE_TYPE_NONE);<br></blockquote></div></div>=
<div dir=3D"auto">File type is wrong</div></div></blockquote>What should be=
 the file type? Should I create a new one (e.g. GRUB_FILE_TYPE_DEVICE_LIST)=
 ? If so, should I add it to shim_lock_verifier_init? (we don&#39;t use sec=
ure boot, and I&#39;m less familiar with it)<br></div><div class=3D"gmail_q=
uote gmail_quote_container"><br></div><div class=3D"gmail_quote gmail_quote=
_container">Thanks,<br></div><div class=3D"gmail_quote gmail_quote_containe=
r">=C2=A0=C2=A0=C2=A0 Yair.<br></div></div></div>

--0000000000003aed2e0634dcc25f--


--===============3616494729625784225==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3616494729625784225==--

