Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C73B106ACCD
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 18:01:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0kLU-0002eG-L3; Thu, 12 Mar 2026 14:01:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0kL3-0002cY-Rb
 for grub-devel@gnu.org; Thu, 12 Mar 2026 14:00:58 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0kL0-00031y-RQ
 for grub-devel@gnu.org; Thu, 12 Mar 2026 14:00:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773338444;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=WxphMgRinxfMroHvgTXFplHQpkaBObAiGBXsNxkmOQk=;
 b=er26IwJWdKg8rIzijQBrVd7K3hjCUlWAXgZ6sOSyznTpCc+VPHpcpPm6+v/pqc0hstRZrU
 +Dd/kdvHHw5ySWBUiRErBhKvP5Imu2QFlzE/zFdUnGWxxYyVYE+/PBvzo4fWpe+IUAsmf4
 euCBVZHd8+iw3ZGWr9K2ZDyp1Z+qtmk=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-457-dL-CG2K6Nx2BXk2CuMLeKw-1; Thu, 12 Mar 2026 14:00:42 -0400
X-MC-Unique: dL-CG2K6Nx2BXk2CuMLeKw-1
X-Mimecast-MFC-AGG-ID: dL-CG2K6Nx2BXk2CuMLeKw_1773338442
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-509011403a7so995721cf.1
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 11:00:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773338442; x=1773943242;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=WxphMgRinxfMroHvgTXFplHQpkaBObAiGBXsNxkmOQk=;
 b=h1i6rvyjPht0xBs2zuS7cfna89AYDFXEjaX8XLyR+171bu7NMw1CgArxtvRhsIx569
 qARy/+YdfL7nBFVjFmPJkaZs1YNuiYwJFQv2VavI5Bqx9yaU/CP39w49fOlLQBSdsidh
 qt44x53EM6FaxuuN2EDAsI9ygS9HJDswIg6G5iBqGu7I/OrFvSENd9Smf+5uAZNuJIN3
 7jfzYOhp4KYvXGoUN6650WmNpJmFjmtGgyggr3FWBaRLMaiQdu3YAJ7MV1xbLT8S2kz8
 2KWjhIqSApaRSYaIlLmwUW8a0ZTvEaf244ZXK7zQYXlGGdleVzjO9IRjCSLMxZRe0u3A
 FKYw==
X-Gm-Message-State: AOJu0YxlvI2ksX2CMYRGeXaCPiNYiBp1Xxi9maS0F2Vfpagyw4pPPDZA
 92/RBjqbqMInWBsgJ/dTrgLMRdwILLhrtca061xvGSA/qFvKovyYmQOuOzufIQbKmu2ym/8/89d
 RruqVFpwvOGAIckiIJYAbvNheLI++JUCOrEN8yrIGJaEhHdU2E+G16d22qPcjX6i0pFPA076W7P
 k/kMsHzWsrETExMxF2hVyBZYLMF+cjFNX5TZG7sQM6
X-Gm-Gg: ATEYQzxgOpIq2Xk/vuauy9attcdBtzKy4dvJ2uiQlf+QIQ9L5jirPyO+MG2ZLOXAl+E
 0YmEvAG8b6YSI/2++pY6hnpdYfMFl8Gau5zAPm030MPjCIaE5YK+b4ihbSWD6dA3xIAp/19A45v
 qYot6bKpFh8AHW/eIX49YhB3Zr9C9ySt27IEGktOt/jmi9hkbZXWOBSmM/c84RsbL9ZxRU5I4gX
 6rsjA==
X-Received: by 2002:ac8:7d51:0:b0:509:238f:ad9b with SMTP id
 d75a77b69052e-50957e1b096mr4489551cf.54.1773338440748; 
 Thu, 12 Mar 2026 11:00:40 -0700 (PDT)
X-Received: by 2002:ac8:7d51:0:b0:509:238f:ad9b with SMTP id
 d75a77b69052e-50957e1b096mr4486941cf.54.1773338439035; Thu, 12 Mar 2026
 11:00:39 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
In-Reply-To: <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
Date: Thu, 12 Mar 2026 12:00:27 -0600
X-Gm-Features: AaiRm53D7O84ArzAtjA7PMGtj-tQ-MBg9vrL0-hlsUHL3Z6NYB9_Beldxuu9HDE
Message-ID: <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: Andrew Hamilton <adhamilt@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mogOizB5QGslldz1R_xVoGOnk9KbhZd3s7ODQ5s_PV4_1773338442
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
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7545430464632171111=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7545430464632171111==
Content-Type: multipart/alternative; boundary="000000000000b9c38f064cd787b4"

--000000000000b9c38f064cd787b4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Will this info be updated on the
> https://www.gnu.org/software/grub/
>  site?
>

Yes, that is the plan. In fact, not just the above but also these


- ML https://www.gnu.org/software/grub/grub-mailinglist.html
- Bugs https://savannah.gnu.org/bugs/?group=3Dgrub/
- lore https://lore.kernel.org/grub-devel/

These may take some time but volunteers are welcome to speed up the process=
.


> Do you think this patch post will get the attention from all the key user=
s
> of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to start
> planning to update their build tools to point to a new place?
>

I do not think so.

What do you think is the best way to reach the outside distro/buildroot/YP
community?

BTW, We will send an email soon with migration details as mentioned in the
commit description.


>
> Will some pointer be left in place from the current Git and mailing list
> to the new location, and archive of the current list for future reference=
?
>

Good points, I'm not sure of the best path but at least you pointed out
what is needed. Let me talk to the team about it.


>
> Thanks,
> Andrew
>
> On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> wrote:
>
>> We are announcing the new place where the GRUB repository [1] will be
>> hosted
>> and its corresponding mailing list [2]. The repository at freedesktop [1=
]
>> would
>> become soon the upstream repository, so new contributions will need to
>> be done through merge-requests.
>>
>> The decision to migrate to a more modern repository system (freedesktop =
is
>> indeed a gitlab instance) is clear and based on several proposed
>> options, freedesktop turned out to be the best option. More
>> information about this migration is comming soon.
>>
>> [1] https://gitlab.freedesktop.org/gnu-grub/grub/
>> [2]
>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedeskt=
op.org/
>>
>> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>> ---
>>  MAINTAINERS | 10 ++++------
>>  1 file changed, 4 insertions(+), 6 deletions(-)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index eeef70f42f..2d7dcc2073 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -14,10 +14,9 @@ file to get more information how to properly report
>> this kind of bugs to
>>  the maintainers.
>>
>>  The GRUB development happens on the grub-devel mailing list [1]. The
>> latest
>> -GRUB source code is available at Savannah git repository [2].
>> -
>> -Users can ask for help on the help-grub mailing list [3].
>> +GRUB source code is available at freedesktop git repository [2].
>>
>> +Users can also ask for help on the same grub-devel mailing list [1].
>>
>>  List of past GRUB maintainers and people who strongly contributed to th=
e
>> project
>>
>>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>> @@ -32,6 +31,5 @@ strongly contributed to the project:
>>    - Yoshinori K. Okuji.
>>
>>
>> -[1] https://lists.gnu.org/mailman/listinfo/grub-devel
>> -[2]
>> https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+reposi=
tory
>> -[3]
>> <https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+repos=
itory-[3]>
>> https://lists.gnu.org/mailman/listinfo/help-grub
>> +[1]
>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedeskt=
op.org/
>> +[2] https://gitlab.freedesktop.org/gnu-grub/grub/
>> --
>> 2.52.0
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000b9c38f064cd787b4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12,=
 2026 at 11:21=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gm=
ail.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><div dir=3D"auto">Will this info be updated on t=
he=C2=A0<div style=3D"font-size:inherit"><a href=3D"https://www.gnu.org/sof=
tware/grub/" style=3D"font-size:inherit" target=3D"_blank">https://www.gnu.=
org/software/grub/</a></div>=C2=A0site?</div></blockquote><div><br></div><d=
iv>Yes, that is the plan. In fact, not just the above but also these</div><=
div><br></div><div><br>- ML <a href=3D"https://www.gnu.org/software/grub/gr=
ub-mailinglist.html">https://www.gnu.org/software/grub/grub-mailinglist.htm=
l</a><br>- Bugs <a href=3D"https://savannah.gnu.org/bugs/?group=3Dgrub/">ht=
tps://savannah.gnu.org/bugs/?group=3Dgrub/</a><br>- lore <a href=3D"https:/=
/lore.kernel.org/grub-devel/">https://lore.kernel.org/grub-devel/</a><br></=
div><div><br></div><div>These may take some time but volunteers are welcome=
 to speed up the process.</div><div><br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto">Do you t=
hink this patch post will get the attention from all the key users of Grub =
(like distribution maintainers, Buildroot, Yocto, etc.) to start planning t=
o update their build tools to point to a new place?</div></blockquote><div>=
<br></div><div>I do not think so.=C2=A0</div><div><br></div><div>What do=C2=
=A0you think is the best way to reach the outside distro/buildroot/YP commu=
nity?</div><div><br></div><div>BTW, We will send an email soon with migrati=
on details as mentioned in the commit description.</div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><br></div=
><div dir=3D"auto">Will some pointer be left in place from the current Git =
and mailing list to the new location, and archive of the current list for f=
uture reference?</div></blockquote><div><br></div><div>Good points, I&#39;m=
 not sure of the best path but at least you pointed out what is needed. Let=
 me talk to the team about it.</div><div>=C2=A0</div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto">T=
hanks,</div><div dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 12:31=E2=
=80=AFPM Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.o=
rg" target=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">We are announcing the new place whe=
re the GRUB repository [1] will be hosted<br>
and its corresponding mailing list [2]. The repository at freedesktop [1] w=
ould<br>
become soon the upstream repository, so new contributions will need to<br>
be done through merge-requests.<br>
<br>
The decision to migrate to a more modern repository system (freedesktop is<=
br>
indeed a gitlab instance) is clear and based on several proposed<br>
options, freedesktop turned out to be the best option. More<br>
information about this migration is comming soon.<br>
<br>
[1] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"norefe=
rrer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><b=
r>
[2] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.lis=
ts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fre=
edesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
<br>
Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com"=
 target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0MAINTAINERS | 10 ++++------<br>
=C2=A01 file changed, 4 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/MAINTAINERS b/MAINTAINERS<br>
index eeef70f42f..2d7dcc2073 100644<br>
--- a/MAINTAINERS<br>
+++ b/MAINTAINERS<br>
@@ -14,10 +14,9 @@ file to get more information how to properly report this=
 kind of bugs to<br>
=C2=A0the maintainers.<br>
<br>
=C2=A0The GRUB development happens on the grub-devel mailing list [1]. The =
latest<br>
-GRUB source code is available at Savannah git repository [2].<br>
-<br>
-Users can ask for help on the help-grub mailing list [3].<br>
+GRUB source code is available at freedesktop git repository [2].<br>
<br>
+Users can also ask for help on the same grub-devel mailing list [1].<br>
<br>
=C2=A0List of past GRUB maintainers and people who strongly contributed to =
the project<br>
=C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
@@ -32,6 +31,5 @@ strongly contributed to the project:<br>
=C2=A0 =C2=A0- Yoshinori K. Okuji.<br>
<br>
<br>
-[1] <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
-[2] <a href=3D"https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=
=3Dview+git+repository-[3]" rel=3D"noreferrer" target=3D"_blank">https://gi=
t.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=3Dview+git+repository<br>
-[3]</a> <a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/he=
lp-grub</a><br>
+[1] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.li=
sts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fr=
eedesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
+[2] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"noref=
errer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><=
br>
-- <br>
2.52.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>
</blockquote></div></div>

--000000000000b9c38f064cd787b4--



--===============7545430464632171111==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7545430464632171111==--


