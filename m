Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F19A1105F7A6
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 15:16:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w14F7-0005u1-I9; Fri, 13 Mar 2026 11:16:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w14F4-0005tV-1Q
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:15:58 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w14F1-0005db-0L
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:15:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773414952;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=q6sNe9Q9+AkcUcNRvY+ypO+XbWibk4qUbZv0PfI7rSc=;
 b=iD4qJ3wy6jTVkyfRaZAKGK0jtuoa2DgLYBe0odwPvlLYFfHRC0e9VAsrWcRdYRyK7kJAuh
 gQrkbFfriz8BlO08NSN+GyzuIUMCosdmhdcNXuTP1e8sajiQXaWTw/+WeeT8V9csVci3z/
 Mg0Z34TykRCPIUsHuSFHVefqBRBCtY8=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-427-Zb-d6LUdPnWUh8OQiFgB2w-1; Fri, 13 Mar 2026 11:15:51 -0400
X-MC-Unique: Zb-d6LUdPnWUh8OQiFgB2w-1
X-Mimecast-MFC-AGG-ID: Zb-d6LUdPnWUh8OQiFgB2w_1773414951
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-89a0013d87bso370429106d6.2
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 08:15:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773414951; x=1774019751;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=q6sNe9Q9+AkcUcNRvY+ypO+XbWibk4qUbZv0PfI7rSc=;
 b=kjDpj51D9U+uPOpY+ycvqy4sl/f4mGCsI2BeouDNun9KnYesybO0LWWBN1n8Hdzt1U
 mJjPi8OSZzS1aT8RxTwiB23zPhUXX8H/lXVf24FaITZK1oDPBebNgW1elzDhZF6XClTA
 CEGDB71M9qkl8h1F5fcQM539eWIURzeM/M3T+ernDxC5iKljUm9+VAcibqwNREqih8kV
 P38FbelGoJE+p2zHYRfAHKTTzPxzr7wqEZtMqVIG1NPSiGMyswJainLmLlK0moYjXhd+
 f1NeQ3MF3G01BLemwA0YX8BgNkVCeO21Eg8CNsxEhNRBIqvgEu+xDNbPenWFneBomgZe
 sTxA==
X-Gm-Message-State: AOJu0Yzbti7JV6A6Nz2ZnycR4Hkql4ddtgB1zKdWMSK/4RvPhgVK0B0b
 rOi3tnKXMglnWV+zPTYjVqELVGJuX//+XqEXx2Pwi2IHSMk8eMDzG1AYkLYnxmpYJNgEecOAHyT
 bgYdTeKeNkEnsIkT/ISpifpiYlAEzV9msxkXH/Q3v9qWanlL8PR/mLNlMTBJ57+1rayANgzuMGa
 KPi+RJB69qNDZrpZ3ioqCORmkRruE=
X-Gm-Gg: ATEYQzwZ3tHHjkP+yqPidiitlBg+XHJbCqi/+JYhoNq5Nq8X4fgIKtYEtSQgPxGRUvV
 uM5plsuUE9tIvKnIKP3gZWHUMfypLKTqXc5SVbp83iGaJJTGrljXxJlk2xr8kBl4r9y0zRpqfmH
 KdJ+zeplYxB4+WPRTyVOMzncmTwjA9NvpAHhgw3yDkUAkG6g6tj50y/VvElSBF8xHZZDt1Ro7e9
 ODFiQ==
X-Received: by 2002:a05:6214:cc3:b0:89a:126a:5b6e with SMTP id
 6a1803df08f44-89a81d32955mr58924146d6.4.1773414950595; 
 Fri, 13 Mar 2026 08:15:50 -0700 (PDT)
X-Received: by 2002:a05:6214:cc3:b0:89a:126a:5b6e with SMTP id
 6a1803df08f44-89a81d32955mr58923296d6.4.1773414949968; Fri, 13 Mar 2026
 08:15:49 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
 <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
 <CAEg-Je9OjVzNyaVQtuLd4DWZ+mqPytGuJf+mg+uv+VihOwebyQ@mail.gmail.com>
In-Reply-To: <CAEg-Je9OjVzNyaVQtuLd4DWZ+mqPytGuJf+mg+uv+VihOwebyQ@mail.gmail.com>
Date: Fri, 13 Mar 2026 09:15:37 -0600
X-Gm-Features: AaiRm50GEy-m5RZ5Ij7Gb15hFnHjtydBPtMidBcNlSIji2sqmZGsXgHxZHi10oE
Message-ID: <CACF7NThhCeSuW9R9sUDdqLz5YcfiXTiUO9hp8vL-YvO4rBzaFA@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: Neal Gompa <ngompa13@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oYEFjSvhEnx3UXhyVEXbtCvh5HlE05BT6cRfY7GijhI_1773414951
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
 Andrew Hamilton <adhamilt@gmail.com>
Content-Type: multipart/mixed; boundary="===============2178122377628732149=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2178122377628732149==
Content-Type: multipart/alternative; boundary="00000000000021f4e9064ce9587a"

--00000000000021f4e9064ce9587a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Mar 13, 2026 at 6:39=E2=80=AFAM Neal Gompa <ngompa13@gmail.com> wro=
te:

> On Thu, Mar 12, 2026 at 2:02=E2=80=AFPM Leo Sandoval via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> >
> >
> > On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmai=
l.com>
> wrote:
> >>
> >> Will this info be updated on the
> >> https://www.gnu.org/software/grub/
> >>  site?
> >
> >
> > Yes, that is the plan. In fact, not just the above but also these
> >
> >
> > - ML https://www.gnu.org/software/grub/grub-mailinglist.html
> > - Bugs https://savannah.gnu.org/bugs/?group=3Dgrub/
> > - lore https://lore.kernel.org/grub-devel/
> >
> > These may take some time but volunteers are welcome to speed up the
> process.
> >
> >>
> >> Do you think this patch post will get the attention from all the key
> users of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to
> start planning to update their build tools to point to a new place?
> >
> >
> > I do not think so.
> >
> > What do you think is the best way to reach the outside
> distro/buildroot/YP community?
> >
> > BTW, We will send an email soon with migration details as mentioned in
> the commit description.
> >
> >>
> >>
> >> Will some pointer be left in place from the current Git and mailing
> list to the new location, and archive of the current list for future
> reference?
> >
> >
> > Good points, I'm not sure of the best path but at least you pointed out
> what is needed. Let me talk to the team about it.
> >
>
> It should be possible to import the existing grub-devel mailing list
> data into the fdo list instance, so that the history is preserved. I
> recommend doing that.
>

Agree and that is the plan. We do not want to lose any bit from current
mailing list.

>
> --
> =E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=
=EF=BC=81/ Always, there's only one truth!
>
>

--00000000000021f4e9064ce9587a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Mar 13,=
 2026 at 6:39=E2=80=AFAM Neal Gompa &lt;<a href=3D"mailto:ngompa13@gmail.co=
m">ngompa13@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">On Thu, Mar 12, 2026 at 2:02=E2=80=AFPM Leo Sandoval v=
ia Grub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton &lt;<a href=
=3D"mailto:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt;=
 wrote:<br>
&gt;&gt;<br>
&gt;&gt; Will this info be updated on the<br>
&gt;&gt; <a href=3D"https://www.gnu.org/software/grub/" rel=3D"noreferrer" =
target=3D"_blank">https://www.gnu.org/software/grub/</a><br>
&gt;&gt;=C2=A0 site?<br>
&gt;<br>
&gt;<br>
&gt; Yes, that is the plan. In fact, not just the above but also these<br>
&gt;<br>
&gt;<br>
&gt; - ML <a href=3D"https://www.gnu.org/software/grub/grub-mailinglist.htm=
l" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/grub/g=
rub-mailinglist.html</a><br>
&gt; - Bugs <a href=3D"https://savannah.gnu.org/bugs/?group=3Dgrub/" rel=3D=
"noreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?group=3Dgrub/=
</a><br>
&gt; - lore <a href=3D"https://lore.kernel.org/grub-devel/" rel=3D"noreferr=
er" target=3D"_blank">https://lore.kernel.org/grub-devel/</a><br>
&gt;<br>
&gt; These may take some time but volunteers are welcome to speed up the pr=
ocess.<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; Do you think this patch post will get the attention from all the k=
ey users of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to=
 start planning to update their build tools to point to a new place?<br>
&gt;<br>
&gt;<br>
&gt; I do not think so.<br>
&gt;<br>
&gt; What do you think is the best way to reach the outside distro/buildroo=
t/YP community?<br>
&gt;<br>
&gt; BTW, We will send an email soon with migration details as mentioned in=
 the commit description.<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Will some pointer be left in place from the current Git and mailin=
g list to the new location, and archive of the current list for future refe=
rence?<br>
&gt;<br>
&gt;<br>
&gt; Good points, I&#39;m not sure of the best path but at least you pointe=
d out what is needed. Let me talk to the team about it.<br>
&gt;<br>
<br>
It should be possible to import the existing grub-devel mailing list<br>
data into the fdo list instance, so that the history is preserved. I<br>
recommend doing that.<br></blockquote><div><br></div><div>Agree and that is=
 the plan. We do not want to lose any bit from current mailing list.</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
<br>
-- <br>
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>
<br>
</blockquote></div></div>

--00000000000021f4e9064ce9587a--



--===============2178122377628732149==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2178122377628732149==--


