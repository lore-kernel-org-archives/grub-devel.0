Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 139C6CAC5B8
	for <grub-devel@archiver.kernel.org>; Fri, 26 Sep 2025 22:54:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2HJU-0008BP-MP; Fri, 26 Sep 2025 18:53:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2HJQ-0008B3-4u
 for grub-devel@gnu.org; Fri, 26 Sep 2025 18:53:13 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2HJH-0005dw-MU
 for grub-devel@gnu.org; Fri, 26 Sep 2025 18:53:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758927173;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=AhTGA5g39uvtgC9yCr9276cqdNPXgMleEHS6I45+jkM=;
 b=FPcCL0OnDeCEyWw86rZolP+f9sFmnbsKYDlhEwXWwL8IWHFVI/tWwYE9qZSsdVLbeDkNAm
 RpLKwsrCvGMYE7sHDTq8+Ae67QVfHpXUGGwueQhR4CoWZ3VnIv5tpNwyUoNgw7ksMz4e/s
 p5hK4l7Ug7Jj4fcezpemdTr+cMexy5I=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-340-aMr8aMdeO6OMhRY1rFGFIg-1; Fri, 26 Sep 2025 18:52:52 -0400
X-MC-Unique: aMr8aMdeO6OMhRY1rFGFIg-1
X-Mimecast-MFC-AGG-ID: aMr8aMdeO6OMhRY1rFGFIg_1758927171
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-78e831e5a42so70273276d6.2
 for <grub-devel@gnu.org>; Fri, 26 Sep 2025 15:52:52 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758927171; x=1759531971;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=AhTGA5g39uvtgC9yCr9276cqdNPXgMleEHS6I45+jkM=;
 b=nIIolER905OvF/b1d6+6vUl8EunmeshVcH6AQurdT2l8LfwpOwJdY2aMeol9G2Aszk
 dsyrL0o5YZeMlCrpggMhc3dgrTsE9AB0nNdpZeei7jjLcQdAP3HDLlDBTWkcyGnIX8xP
 qXp+Nd7HN4PlbaQcjB0lWrjWxyOQHPyS73oo6j70uuueyyhE0955ClbN18Y7fR3uNjLi
 CyLD2l3iurbF+Jz6WoGPWmctqQOl51Ny4E810iH9uiwT7RXvBkUNheidtLHARevLFn8o
 ukwxg4kV1PcOIpZPi+3H71JzNFgPlqOPVL7pgyargy2VfZr3Dq2RDZxCWTDH37d8Y8g1
 O+OA==
X-Gm-Message-State: AOJu0YwWuIWy8mznuiJyyW69dYr6M1TGvmoW7gnFlNMaYBEiKwwuqv6N
 /zQFpkLfbwEfk7LUvbExQUAsVRjdDBh5+e4gLBSQgZ6G8sywVXMUmH2KSk1HtwdyaE69h+QweBR
 ogMBc2GmifrPZmhS1W8moL5gPhs6270n25FjUp5SzMAFL0Yc37HdRz2h5Aa0NKE4bj5IufSBQyu
 VcwAa+1+mWJ67GOqbSL+Y+w6ZPmlU=
X-Gm-Gg: ASbGncu/yAXVXi0wjnVREQ+n5PrEDShvdVwzeMo6tEYZm+ilDzQ5qS+KptjruhgXWZf
 MH3osEx0+QRfckRGZfDxoD6Zlg5STmXML2WpCZR+jxpGIg5keeZPHD/LUbtS7lNBT29M4ce8rSX
 XS0lmK2YrjQP0hW6nPIE67j64ykbeAnwl7US8FrnKbtlyRmoRJvfo=
X-Received: by 2002:a05:6214:f67:b0:7b0:b7fa:6222 with SMTP id
 6a1803df08f44-7fc42fb5c2dmr128223116d6.60.1758927171618; 
 Fri, 26 Sep 2025 15:52:51 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFYxAGAB8yii3Iw9xuLOj9x9sbhxMYIJkrLk0IuZCSMR16DcVjW6r65PlMn1LvKR3XM7cEiXwZ1gxAc30bGTIc=
X-Received: by 2002:a05:6214:f67:b0:7b0:b7fa:6222 with SMTP id
 6a1803df08f44-7fc42fb5c2dmr128222956d6.60.1758927171293; Fri, 26 Sep 2025
 15:52:51 -0700 (PDT)
MIME-Version: 1.0
References: <20250923233332.2748851-1-lsandova@redhat.com>
 <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
 <CACF7NThk12Hzv1BcE1LijzZhwzNYg52OBtoj54gAFTqkrpw+Wg@mail.gmail.com>
 <CAEaD8JPXHxJZvNVi0P4iMrzqM5y4oktKF+FPfgcxgwAhiQoeZg@mail.gmail.com>
 <CACF7NThyPpHBSx21MJLyqHNAdmmuGm5vocYcbDCxHUT0gNKQ6A@mail.gmail.com>
 <CA+04=Dau1r4oxZ1jeCopaqa-PhPRRy-w5W9b4EnLac4X0yH3dw@mail.gmail.com>
In-Reply-To: <CA+04=Dau1r4oxZ1jeCopaqa-PhPRRy-w5W9b4EnLac4X0yH3dw@mail.gmail.com>
Date: Fri, 26 Sep 2025 16:52:40 -0600
X-Gm-Features: AS18NWCiiEzJno6NbgyPcSpVdDBxdibDRoKNZzu6QGhncHlBn5kMcDqkzOy2jF4
Message-ID: <CACF7NTiN1GwtaFTLiMDYBi4mLjKALz=ofTKUFPQFFSXbKJFuig@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
To: Andrew Hamilton <adhamilt@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: l2jxz2EULb3qGB6LSWqdTzOQ25vJp7bil3t2QUkqcCo_1758927171
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.446,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: multipart/mixed; boundary="===============2654762246285457509=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2654762246285457509==
Content-Type: multipart/alternative; boundary="0000000000003b2b04063fbc25ac"

--0000000000003b2b04063fbc25ac
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Sep 26, 2025 at 10:51=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> How large is the i386 pc user base, do you think including a conditional
> compile to only add for uefi 64-bit covers most cases?
>

Great idea, thanks! I will bump then the series' version including the
related changes


>
> Just a thought.
>
> Thanks,
> Andrew
>
> On Fri, Sep 26, 2025 at 11:16=E2=80=AFAM Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> wrote:
>
>>
>>
>> On Fri, Sep 26, 2025 at 9:58=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>>
>>>
>>> Le jeu. 25 sept. 2025, 21:04, Leo Sandoval <lsandova@redhat.com> a
>>> =C3=A9crit :
>>>
>>>>
>>>>
>>>> On Wed, Sep 24, 2025 at 1:55=E2=80=AFPM Vladimir 'phcoder' Serbinenko =
<
>>>> phcoder@gmail.com> wrote:
>>>>
>>>>> What is the influence on core.img size on i386-pc? Are we still withi=
n
>>>>> our promises for supporting 31K gaps with simple config?
>>>>>
>>>>
>>>> running this in both grub versions
>>>>
>>>> $ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk part_msdos ext=
2
>>>>
>>>> core.img file increases from  34538 to 35132 bytes, so the increase is
>>>> about 0.6K.
>>>>
>>>
>>> 0.6K out of 31K is a lot. Is there a way to decrease this overhead?
>>>
>>
>> I forgot to indicate that this increase includes this patch and the othe=
r
>> in the series, which includes the function name also. In general, this 0=
.6K
>> increase includes the file:function:line_number on the logs.
>>
>> No idea how to decrease it. Any suggestion to try?
>>
>>
>>>
>>>
>>>>>>  extern grub_err_t EXPORT_VAR(grub_errno);
>>>>>>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>>>>>>
>>>>>> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt,
>>>>>> ...)
>>>>>> -    __attribute__ ((format (GNU_PRINTF, 2, 3)));
>>>>>> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file,
>>>>>> const int line, const char *fmt, ...)
>>>>>> +       __attribute__ ((format (GNU_PRINTF, 4, 5)));
>>>>>> +
>>>>>> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__,
>>>>>> fmt, ##__VA_ARGS__)
>>>>>> +
>>>>>> +
>>>>>>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
>>>>>> ((noreturn));
>>>>>>  void EXPORT_FUNC(grub_error_push) (void);
>>>>>>  int EXPORT_FUNC(grub_error_pop) (void);
>>>>>> --
>>>>>> 2.50.1
>>>>>>
>>>>>>
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>
>>>>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--0000000000003b2b04063fbc25ac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Sep 26,=
 2025 at 10:51=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gm=
ail.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><div dir=3D"auto">How large is the i386 pc user =
base, do you think including a conditional compile to only add for uefi 64-=
bit covers most cases?</div></blockquote><div><br></div><div>Great idea, th=
anks! I will bump then the series&#39; version including the related change=
s</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><=
div dir=3D"auto"><br></div><div dir=3D"auto">Just a thought.</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew=
</div><div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">On Fri, Sep 26, 2025 at 11:16=E2=80=AFAM Leo Sandoval via Grub-devel &=
lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.o=
rg</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Sep 26, 2025 at 9:58=E2=80=
=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@g=
mail.com" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div><b=
r></div><div><br></div><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">Le jeu. 25 sept. 2025, 21:04, Leo Sandoval &lt;<a href=3D"mail=
to:lsandova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><=
div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">On Wed, Sep 24, 2025 at 1:55=E2=80=AFP=
M Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" rel=3D"noreferrer" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"aut=
o"><div>What is the influence on core.img size on i386-pc? Are we still wit=
hin our promises for supporting 31K gaps with simple config?</div></div></b=
lockquote><div>=C2=A0</div><div>running this in both grub versions</div><di=
v><br></div><div>$ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk pa=
rt_msdos ext2</div><div><br></div><div>core.img file increases from=C2=A0 3=
4538 to=C2=A035132 bytes, so the increase is about 0.6K.</div></div></div><=
/blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">0.6K =
out of 31K is a lot. Is there a way to decrease this overhead?</div></div><=
/blockquote><div><br></div><div>I forgot to indicate that this increase inc=
ludes this patch and the other in the series, which includes the function n=
ame also. In general, this 0.6K increase includes the file:function:line_nu=
mber on the logs.</div><div><br></div><div>No idea how to decrease it. Any =
suggestion to try?=C2=A0</div></div></div><div dir=3D"ltr"><div class=3D"gm=
ail_quote"><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x"><div dir=3D"auto"><div dir=3D"auto"><br></div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0p=
x 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div d=
ir=3D"ltr"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddi=
ng-left:1ex"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex"><br>
=C2=A0extern grub_err_t EXPORT_VAR(grub_errno);<br>
=C2=A0extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];<br>
<br>
-grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)<br=
>
-=C2=A0 =C2=A0 __attribute__ ((format (GNU_PRINTF, 2, 3)));<br>
+grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, const =
int line, const char *fmt, ...)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__ ((format (GNU_PRINTF, 4, 5)));<br=
>
+<br>
+#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt, ##=
__VA_ARGS__)<br>
+<br>
+<br>
=C2=A0void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__ ((n=
oreturn));<br>
=C2=A0void EXPORT_FUNC(grub_error_push) (void);<br>
=C2=A0int EXPORT_FUNC(grub_error_pop) (void);<br>
-- <br>
2.50.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
</blockquote></div></div>
</blockquote></div></div></div>
</blockquote></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>
</blockquote></div></div>

--0000000000003b2b04063fbc25ac--



--===============2654762246285457509==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2654762246285457509==--


