Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1juDLr-0003mL-6b
	for mharc-grub-devel@gnu.org; Sat, 11 Jul 2020 07:07:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52502)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1juDLo-0003m3-Rm
 for grub-devel@gnu.org; Sat, 11 Jul 2020 07:07:24 -0400
Received: from mail-ej1-x644.google.com ([2a00:1450:4864:20::644]:33277)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1juDLm-0006Jx-Vm
 for grub-devel@gnu.org; Sat, 11 Jul 2020 07:07:24 -0400
Received: by mail-ej1-x644.google.com with SMTP id n26so8788261ejx.0
 for <grub-devel@gnu.org>; Sat, 11 Jul 2020 04:07:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=ZgI5YKpgzq02nv6Ciws99tkLkj50r3eBj3QsjvZu+Ak=;
 b=u3imIzUfW6JGoe7IstXVaxjei69SEJ7wavA1aoxPGi1qImPA+jS4Uvh5VXVoDgk3yV
 2lzeZd5O68EKcJ3oPAyI3UpmciWUh+06y2LWEqcacvTUQ9zlfZuHOyiHJo+r6rj17CJ1
 ztKE+Zc6BSrZu8hmiZAUzO5L7o+z/FocnmF2fWBtxLzw2MClF8jPA8fg7OUhfX3tLQtN
 TwiliCCRIY1RFjJjYVRPCu2eBx4zIfeE2tTXvNLs+itr7BbD5GwNTO4tHkOvwGNXSpd1
 /JF0gnAZIsDpkn2I+oXh55hgdLr5o6PVpMbD0fzDyLOUhmp/dvpoGTd0TrwljGd9o/fn
 Cn3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=ZgI5YKpgzq02nv6Ciws99tkLkj50r3eBj3QsjvZu+Ak=;
 b=p5S11Kaa/fvwXZYiZOJ1wYYHhdNPKQw+Td4H/LKgfDYD4KKYQBW+3+BKgkz3fcWBev
 IDe2jlpCgRFwm+xnRCQecmGMovSKX/f4d50o4yglVdbuuf5WH0LpxVydtmy0Q3IekyCg
 r44DZwXFl1gNRQXhpWqOQ3iUdxZhgzSxTr70vPSCv/ufSmzWI0r+MT+GNTWwYeeOK6HX
 gxZofb+vDm5Pvp+CeAOaMjx9Y6eM5STv/hB4U8F42qAeCEtlR30mcE66eY+RbmObWlAv
 Az0G+LjufJeb8Yly9IU3AmQVcTd/NNTphZbRkE6v2l9lxuTKmDB7+cheeZO5SBBH6WAg
 tPtg==
X-Gm-Message-State: AOAM533K70zo2tIuyyD3c/6w/IVMMXAOSOKP8cP5vDZTz+pl9QLvrS0c
 gb5dKtruVQyZwVVzD6xbk3iQUYWOg91CSQ4MXSs=
X-Google-Smtp-Source: ABdhPJzTcaIxMMzhyI472DTfQ5tDAF5ukpXV3PTRxtG9nf8ChZzdekCOvsyaomw117ZHjzpQgnk+tSKnFZdB4RMB4b8=
X-Received: by 2002:a17:906:c415:: with SMTP id
 u21mr64245553ejz.45.1594465639259; 
 Sat, 11 Jul 2020 04:07:19 -0700 (PDT)
MIME-Version: 1.0
References: <20200709094910.31033-1-zhuguanghong@uniontech.com>
 <CAEaD8JMF31_JAh6YO10HRuWewO5Wbd6aW7EJV7qwLxhW5Ksdmg@mail.gmail.com>
 <173722886.2286858.1594372744187.JavaMail.xmail@bj-wm-cp-4>
 <CAEaD8JMLztRbqmoqGByyWQficPKcDNM2sEyDEQwRF55s5KMYCg@mail.gmail.com>
In-Reply-To: <CAEaD8JMLztRbqmoqGByyWQficPKcDNM2sEyDEQwRF55s5KMYCg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 11 Jul 2020 13:07:06 +0200
Message-ID: <CAEaD8JN1ctqumZH4mRg1Dh_5MTDgYze6h7myJBJcDA2bwSJ79g@mail.gmail.com>
Subject: Re: Re: [PATCH 1/1] grub-menulst2cfg.c
To: =?UTF-8?B?5pyx5YWJ5a6P?= <zhuguanghong@uniontech.com>, 
 The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000008e1d605aa287684"
Received-SPF: pass client-ip=2a00:1450:4864:20::644;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x644.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 Jul 2020 11:07:25 -0000

--00000000000008e1d605aa287684
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jul 11, 2020, 13:01 Vladimir 'phcoder' Serbinenko <phcoder@gmail.co=
m>
wrote:

>
>
> On Fri, Jul 10, 2020, 11:19 =E6=9C=B1=E5=85=89=E5=AE=8F <zhuguanghong@uni=
ontech.com> wrote:
>
>>
>> In many cases, entryname is null, so there is no need to call this
>> function often, it is faster to do this, what do you think?
>>
> Is it a tight loop where such an optimisation matters? Did you measure
> performance gain? If not, it's better to go for existing code conventions
> and readadble code
>
>>
>> free already checks for nullness of its argument. Any reason for this
>> patch?
>>
>>
>> On Thu, Jul 9, 2020, 15:11 GuangHong Zhu <zhuguanghong@uniontech.com>
>> wrote:
>>
>>> ---
>>>  util/grub-menulst2cfg.c | 4 +++-
>>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/util/grub-menulst2cfg.c b/util/grub-menulst2cfg.c
>>> index a39f86939..6f7587347 100644
>>> --- a/util/grub-menulst2cfg.c
>>> +++ b/util/grub-menulst2cfg.c
>>> @@ -124,7 +124,9 @@ main (int argc, char **argv)
>>>
>>>    free (buf);
>>>    free (suffix);
>>> -  free (entryname);
>>> +
>>> +  if(entryname)
>>> +    free (entryname);
>>>
>>>    if (in !=3D stdin)
>>>      fclose (in);
>>> --
>>> 2.20.1
>>>
>>>
>>>
>>>
>>>

--00000000000008e1d605aa287684
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Sat, Jul 11, 2020, 13:01 Vladimir &#39;phcoder&#39; Se=
rbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div><br>=
<br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri=
, Jul 10, 2020, 11:19 =E6=9C=B1=E5=85=89=E5=AE=8F &lt;<a href=3D"mailto:zhu=
guanghong@uniontech.com" target=3D"_blank" rel=3D"noreferrer">zhuguanghong@=
uniontech.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><p sty=
le=3D"margin:0px"><br></p><p style=3D"margin:0px">In many cases, entryname =
is null, so there is no need to call this function often, it is faster to d=
o this, what do you think?</p></blockquote></div></div><div dir=3D"auto">Is=
 it a tight loop where such an optimisation matters? Did you measure perfor=
mance gain? If not, it&#39;s better to go for existing code conventions and=
 readadble code</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><br><div dir=3D"auto">free already checks for nullnes=
s of its argument. Any reason for this patch?</div><p style=3D"margin:0px">=
<br></p><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On=
 Thu, Jul 9, 2020, 15:11 GuangHong Zhu &lt;<a href=3D"mailto:zhuguanghong@u=
niontech.com" rel=3D"noreferrer noreferrer" target=3D"_blank">zhuguanghong@=
uniontech.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">---<br=
>=C2=A0util/grub-menulst2cfg.c | 4 +++-<br>=C2=A01 file changed, 3 insertio=
ns(+), 1 deletion(-)<br><br>diff --git a/util/grub-menulst2cfg.c b/util/gru=
b-menulst2cfg.c<br>index a39f86939..6f7587347 100644<br>--- a/util/grub-men=
ulst2cfg.c<br>+++ b/util/grub-menulst2cfg.c<br>@@ -124,7 +124,9 @@ main (in=
t argc, char **argv)<br><br>=C2=A0 =C2=A0free (buf);<br>=C2=A0 =C2=A0free (=
suffix);<br>-=C2=A0 free (entryname);<br>+=C2=A0 <br>+=C2=A0 if(entryname)<=
br>+=C2=A0 =C2=A0 free (entryname);<br><br>=C2=A0 =C2=A0if (in !=3D stdin)<=
br>=C2=A0 =C2=A0 =C2=A0fclose (in);<br>-- <br>2.20.1<br><br><br><br><br></b=
lockquote></div></blockquote></div></div></div>
</blockquote></div>

--00000000000008e1d605aa287684--

