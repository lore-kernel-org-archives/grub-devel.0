Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDm3G-0002YH-2G
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 09:14:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qDm3D-0002XD-EW
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:14:40 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qDm37-0005Ep-HX
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:14:37 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-262ee777d1cso236520a91.1
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 06:14:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687785271; x=1690377271;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=tLoZibimQkPahHMjJ6xCVUHqJchc9aRKIJpNG05mHs0=;
 b=MoYEN9p1VJhl7nNo7q/LC/gIENRY8oaKJK694r7PTS+mCHbb7sk91WxlcHke+vy1vh
 cQPIX4J6wtgN/9Thv5e7Fsz+3kUlTOxijdtaTLp+4B2eKeWIgLD10zmvSMBenCcK6a1Z
 mNGq6xVUwKa8v+9IdmGezvwlPILHA9LGXspoPs8iU8Sem/TF0H5cbmo9HgUuX6iEheoR
 r/iHzwzzO+xrUn76ssg4km8doGUePvbIQreHrBihc7FWZsJ/KCks1ZkJJHHfbV+78m+e
 vpE3ly3+0JGOphquRPjC3wkSHkIgkP3adHejnAowG0ZoMC35JE2P9sbrGZo0+vFJCt2i
 fFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687785271; x=1690377271;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tLoZibimQkPahHMjJ6xCVUHqJchc9aRKIJpNG05mHs0=;
 b=T0VIV9sZeDVVQHJvuDE1vENoGpuewUV1nSLqkz7sc19GHw2d5WA+mNrH43q+1PLjbc
 e4OAlopy6Lzn9D+s/fL8TWNnnmd0w5qyfCrfF9CxMd5+cxn+/6/yk0DYYpsVua7bowPG
 e93+QJLDnFH0pXAQk5mk4kCBjz5FjbxwSdo3uoKm1NRSHpynSvQ7OzldcPCzSfKzMWjT
 lty0Ll5BKrMX25ZBnb8ZJViowYQk4nSqoNlViKDdQoeh5Wa6sIYkRu6Z0F4yXwo5wMGi
 BCeTlY1awfXaw8MbE869cASVrLUb4EHtVb3jR/9OV37aOSermN8xb+Cfb4Q8tVaV1Ogn
 3SPA==
X-Gm-Message-State: AC+VfDwC3wdtQvb+nKeqf22222XL0PjFnRrtNlnGBxxZTfHNVbBILjUs
 +VIGB9pI2n/o07AHOZetDKArfOATAASrv/AB0y5Gx0cOD6jo5w==
X-Google-Smtp-Source: ACHHUZ6W6JQWOa1GCh4gKrCoL0cn+pdCBrEJDkfa9ZIXvKP1FeEu6ETR3j6zo24e8zFNXyDV8FOXnj+OCHtwjaA1G3o=
X-Received: by 2002:a17:90a:a00e:b0:262:c2a1:c01f with SMTP id
 q14-20020a17090aa00e00b00262c2a1c01fmr8627869pjp.3.1687785270230; Mon, 26 Jun
 2023 06:14:30 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
 <CAHfPjO_O1RvU_oKQDrhfLMZUkd2_dMSxi2tPGr2KEFF-srs=Eg@mail.gmail.com>
 <20230626122835.ezpunlwozix2pcy6@tomti.i.net-space.pl>
In-Reply-To: <20230626122835.ezpunlwozix2pcy6@tomti.i.net-space.pl>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Mon, 26 Jun 2023 15:14:18 +0200
Message-ID: <CAHfPjO_n2oaZoLHb_0_dw0cm8=1BRrPLwx_PQkHLp=UPXw3xnA@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Content-Type: multipart/mixed; boundary="0000000000007d854e05ff08215b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-pj1-x102d.google.com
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
X-List-Received-Date: Mon, 26 Jun 2023 13:14:40 -0000

--0000000000007d854e05ff08215b
Content-Type: multipart/alternative; boundary="0000000000007d854c05ff082159"

--0000000000007d854c05ff082159
Content-Type: text/plain; charset="UTF-8"

Am Mo., 26. Juni 2023 um 14:28 Uhr schrieb Daniel Kiper <dkiper@net-space.pl
>:

> Hey,
>
> Thomas, good point. I completely missed that.
>
> Tobias, please try Ard patch with the change suggested by Thomas. If you
> have not done that yet...
>
> Daniel
>
> Hi Daniel, Thomas and Ard,
yes both together work :)
Sorry haven't tested it earlier with both enabled.

Attached is my used patch.

greetings
tpowa

-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de

--0000000000007d854c05ff082159
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Am Mo., 26. Juni 2023 um 14:28=C2=A0Uhr s=
chrieb Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-s=
pace.pl</a>&gt;:<br></div><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">Hey,<br>
<br>
Thomas, good point. I completely missed that.<br>
<br>
Tobias, please try Ard patch with the change suggested by Thomas. If you<br=
>
have not done that yet...<br>
<br>
Daniel<br><br>
</blockquote></div>Hi Daniel, Thomas and Ard,<div>yes both together work :)=
</div><div>Sorry haven&#39;t tested it earlier with both enabled.</div><div=
><br></div><div>Attached is my used patch.</div><div><br></div><div>greetin=
gs</div><div>tpowa</div><div><br></div><span class=3D"gmail_signature_prefi=
x">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature"><div dir=3D"ltr=
">Tobias Powalowski<div>Arch Linux Developer &amp; Package Maintainer (tpow=
a)</div><div><a href=3D"http://www.archlinux.org" target=3D"_blank">https:/=
/www.archlinux.org</a></div><div><a href=3D"mailto:tpowa@archlinux.org" tar=
get=3D"_blank">tpowa@archlinux.org</a></div><div>Archboot Developer</div><d=
iv><a href=3D"https://archboot.com" target=3D"_blank">https://archboot.com<=
/a></div><div><br></div><div>St. Martin-Apotheke</div><div>Herzog-Georg-Str=
. 25</div><div>89415 Lauingen</div><div><a href=3D"https://www.st-martin-ap=
o.de" target=3D"_blank">https://www.st-martin-apo.de</a></div><div><a href=
=3D"mailto:info@st-martin-apo.de" target=3D"_blank">info@st-martin-apo.de</=
a></div></div></div></div>

--0000000000007d854c05ff082159--

--0000000000007d854e05ff08215b
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0005-disable-ms-abi-for-shim-verify.patch"
Content-Disposition: attachment; 
	filename="0005-disable-ms-abi-for-shim-verify.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ljcvqyw80>
X-Attachment-Id: f_ljcvqyw80

LS0tIGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAkyMDIzLTA2LTI2IDA5OjIyOjQ4LjIyOTMyMjk0
OCArMDIwMAorKysgYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCTIwMjMtMDYtMjYgMDk6MjI6NTUu
MDQ2MDI1MjkxICswMjAwCkBAIC0xNzc3LDcgKzE3NzcsNyBAQAogCiBzdHJ1Y3QgZ3J1Yl9lZmlf
c2hpbV9sb2NrX3Byb3RvY29sCiB7Ci0gIGdydWJfZWZpX3N0YXR1c190IChfX2dydWJfZWZpX2Fw
aSAqdmVyaWZ5KSAodm9pZCAqYnVmZmVyLCBncnViX3VpbnQzMl90IHNpemUpOworICBncnViX2Vm
aV9zdGF0dXNfdCAoKnZlcmlmeSkgKHZvaWQgKmJ1ZmZlciwgZ3J1Yl91aW50MzJfdCBzaXplKTsK
IH07CiB0eXBlZGVmIHN0cnVjdCBncnViX2VmaV9zaGltX2xvY2tfcHJvdG9jb2wgZ3J1Yl9lZmlf
c2hpbV9sb2NrX3Byb3RvY29sX3Q7CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IGMxZWVmN2M5ODY1
ZjVkMGQuLjQ5YjE2OTMzODA5ZGJmNDQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpAQCAtMTgsNiArMTgs
NyBAQAoKICNpbmNsdWRlIDxncnViL2NoYXJzZXQuaD4KICNpbmNsdWRlIDxncnViL2NvbW1hbmQu
aD4KKyNpbmNsdWRlIDxncnViL2Vudi5oPgogI2luY2x1ZGUgPGdydWIvZXJyLmg+CiAjaW5jbHVk
ZSA8Z3J1Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9mZHQuaD4KQEAgLTQ1OCw2ICs0NTksMTEg
QEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fKCh1bnVz
ZWQpKSwKCiAgIGdydWJfZGxfcmVmIChteV9tb2QpOwoKKyNpZiBkZWZpbmVkKF9faTM4Nl9fKSAg
fHwgZGVmaW5lZChfX3g4Nl82NF9fKQorICBpZiAoZ3J1Yl9lbnZfZ2V0ICgic2hpbV9sb2NrIikg
IT0gTlVMTCkKKyAgICByZXR1cm4gZ3J1Yl9jbWRfbGludXhfeDg2X2xlZ2FjeSAoY21kLCBhcmdj
LCBhcmd2KTsKKyNlbmRpZgorCiAgIGlmIChhcmdjID09IDApCiAgICAgewogICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiZmlsZW5hbWUgZXhwZWN0ZWQiKSk7Cgo=
--0000000000007d854e05ff08215b--

