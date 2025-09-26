Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6C5BCAC5AE
	for <grub-devel@archiver.kernel.org>; Fri, 26 Sep 2025 16:15:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2B5s-0007gt-7J; Fri, 26 Sep 2025 12:14:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2B5p-0007es-3F
 for grub-devel@gnu.org; Fri, 26 Sep 2025 12:14:45 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v2B5g-0007Nb-A7
 for grub-devel@gnu.org; Fri, 26 Sep 2025 12:14:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758903265;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xUygIZ0NOJWZgXQwo4r/DoNe/Yo43vOFoyC1ge1xfoo=;
 b=K8xoN7fB+Zna9wvR0i7SNEs6KbCemCytFsiUSlTAYeMjB9p2Hu4y3iAA4Tu2Gszd6TxxWe
 hfht44ysQ+p4xR8D4/SnGr/l3rc8hVoIKBvc3JTq43pZVeGkzOcSgBbZhjRqxSwSVa13z8
 /m+nef95NN5GtYM/5LhYGVMdRh7/brk=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-gl-xiwyZOp-Ys96U5EKmzg-1; Fri, 26 Sep 2025 12:14:24 -0400
X-MC-Unique: gl-xiwyZOp-Ys96U5EKmzg-1
X-Mimecast-MFC-AGG-ID: gl-xiwyZOp-Ys96U5EKmzg_1758903263
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-803339f345bso48623596d6.2
 for <grub-devel@gnu.org>; Fri, 26 Sep 2025 09:14:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758903263; x=1759508063;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xUygIZ0NOJWZgXQwo4r/DoNe/Yo43vOFoyC1ge1xfoo=;
 b=iBnYxj2Hn/1ezt6sLXeP/rN7T1qrE5VDJ3boejRDmoP26c8hRtUjqyrRbe2Y/SYsRn
 RGYjCirRvueix+pIAws14qq+FdUyiw0BtWLRFNelaYADeUr2PijAMndiIJaR2w8HP1VK
 CBnJzzgtauLx/+Vhf/kupSTtuLixpXaYtZYweC6kLH9UW/JgyvGOi3m9NoLjF3ECfiQm
 l/MyE5zAozDV6DUoH1CJoGJDFkG7RbB0xK9D4wfxbhsblkRtaAsiUZHrPP2OnY0GX53F
 mgofdrw/k2B00HWOlJB9PNKewVnyYUjoo7BqBFQJbKs+7b4VRvBxJ+kAiykDK0wYRVVG
 p0nw==
X-Gm-Message-State: AOJu0Yww4O3LK9nN8twNDOUCwxfMP9Fr8cjPApiHHdKulliv6t7ctC5X
 b2OeGmNUSq2YMahORUjRMs6RK8+7JdFRX3SY7PU30pqQs3+zzExjh5aeCPI8PmUHZKKl1ArHA9o
 5CfcVsyD0qquXbdBSasuj3nZr7SJ6DNMEuEuVbjkEt/gb8FeiZOEXG9bJXVsA/Mi1UTcXv1wVtO
 NA/clmKG8pHS4Ex/njE9Ursei9as0=
X-Gm-Gg: ASbGncu/xzxZ3oMvcZu5eYqlF8LUvQ+E6tpJ/W5Xq7UL3/PCpSm72d9zb9GsBIBbPcU
 V6r/U36WD8iXr/Vs8rNp6vxIlkMflCnh0T5VLoM0k7chUVNaB6fu2ZyqL7dBdNc0KzuOT74rsau
 I/RTcW9cAZqJF5awJCq38R0Y84UuZX5Ow6lf/vCVeAOe6WY070gcU=
X-Received: by 2002:a05:6214:21e1:b0:7f4:2ff:8c6b with SMTP id
 6a1803df08f44-7fc2c8a71a6mr91517646d6.5.1758903263289; 
 Fri, 26 Sep 2025 09:14:23 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IF2M7ahbGVPRVRnIEtcOUCu/24rXviLkvpbvobXgbE+QBaGlgo/Q1w/MonJamT4Qki/EfGf0UFbEJqnuQ1mP1U=
X-Received: by 2002:a05:6214:21e1:b0:7f4:2ff:8c6b with SMTP id
 6a1803df08f44-7fc2c8a71a6mr91517146d6.5.1758903262626; Fri, 26 Sep 2025
 09:14:22 -0700 (PDT)
MIME-Version: 1.0
References: <20250923233332.2748851-1-lsandova@redhat.com>
 <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
 <CACF7NThk12Hzv1BcE1LijzZhwzNYg52OBtoj54gAFTqkrpw+Wg@mail.gmail.com>
 <CAEaD8JPXHxJZvNVi0P4iMrzqM5y4oktKF+FPfgcxgwAhiQoeZg@mail.gmail.com>
In-Reply-To: <CAEaD8JPXHxJZvNVi0P4iMrzqM5y4oktKF+FPfgcxgwAhiQoeZg@mail.gmail.com>
Date: Fri, 26 Sep 2025 10:14:11 -0600
X-Gm-Features: AS18NWC4EYiGfRzFdRPx0Ju0RqeDhIGObP_jEbsET3etjTL59guKejAzWYZpcU8
Message-ID: <CACF7NThyPpHBSx21MJLyqHNAdmmuGm5vocYcbDCxHUT0gNKQ6A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9n4LwBs1Rzwz9vimUqg-8y7z_40SCgsRMxt9y_PRPjk_1758903263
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
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7500721061660882964=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7500721061660882964==
Content-Type: multipart/alternative; boundary="00000000000029d83c063fb6949d"

--00000000000029d83c063fb6949d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Sep 26, 2025 at 9:58=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Le jeu. 25 sept. 2025, 21:04, Leo Sandoval <lsandova@redhat.com> a =C3=A9=
crit :
>
>>
>>
>> On Wed, Sep 24, 2025 at 1:55=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>> What is the influence on core.img size on i386-pc? Are we still within
>>> our promises for supporting 31K gaps with simple config?
>>>
>>
>> running this in both grub versions
>>
>> $ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk part_msdos ext2
>>
>> core.img file increases from  34538 to 35132 bytes, so the increase is
>> about 0.6K.
>>
>
> 0.6K out of 31K is a lot. Is there a way to decrease this overhead?
>

I forgot to indicate that this increase includes this patch and the other
in the series, which includes the function name also. In general, this 0.6K
increase includes the file:function:line_number on the logs.

No idea how to decrease it. Any suggestion to try?


>
>
>>>>  extern grub_err_t EXPORT_VAR(grub_errno);
>>>>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>>>>
>>>> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ..=
.)
>>>> -    __attribute__ ((format (GNU_PRINTF, 2, 3)));
>>>> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file,
>>>> const int line, const char *fmt, ...)
>>>> +       __attribute__ ((format (GNU_PRINTF, 4, 5)));
>>>> +
>>>> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__,
>>>> fmt, ##__VA_ARGS__)
>>>> +
>>>> +
>>>>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
>>>> ((noreturn));
>>>>  void EXPORT_FUNC(grub_error_push) (void);
>>>>  int EXPORT_FUNC(grub_error_pop) (void);
>>>> --
>>>> 2.50.1
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>

--00000000000029d83c063fb6949d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Sep 26,=
 2025 at 9:58=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div>=
<br></div><div><br></div><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le jeu. 25 sept. 2025, 21:04, Leo Sandoval &lt;<a href=3D"m=
ailto:lsandova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Sep 24, 2025 at 1:55=E2=80=
=AFPM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@g=
mail.com" rel=3D"noreferrer" target=3D"_blank">phcoder@gmail.com</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D=
"auto"><div>What is the influence on core.img size on i386-pc? Are we still=
 within our promises for supporting 31K gaps with simple config?</div></div=
></blockquote><div>=C2=A0</div><div>running this in both grub versions</div=
><div><br></div><div>$ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdis=
k part_msdos ext2</div><div><br></div><div>core.img file increases from=C2=
=A0 34538 to=C2=A035132 bytes, so the increase is about 0.6K.</div></div></=
div></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">=
0.6K out of 31K is a lot. Is there a way to decrease this overhead?</div></=
div></blockquote><div><br></div><div>I forgot to indicate that this increas=
e includes this patch and the other in the series, which includes the funct=
ion name also. In general, this 0.6K increase includes the file:function:li=
ne_number on the logs.</div><div><br></div><div>No idea how to decrease it.=
 Any suggestion to try?=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><div dir=3D"auto"><div dir=3D"auto"><br></div><d=
iv dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex"><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><br>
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

--00000000000029d83c063fb6949d--



--===============7500721061660882964==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7500721061660882964==--


