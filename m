Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76AE2F45A0D
	for <grub-devel@archiver.kernel.org>; Fri, 10 Apr 2026 19:35:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wBHdA-0006YR-0i; Fri, 10 Apr 2026 15:35:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wBHd8-0006YJ-LS
 for grub-devel@gnu.org; Fri, 10 Apr 2026 15:35:02 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wBHd5-00078U-9B
 for grub-devel@gnu.org; Fri, 10 Apr 2026 15:35:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1775849697;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=JAls1sUCw2jWn7n0oMeL8YD9l/NWrvIiSNkqRYssSho=;
 b=HO7JHmTHFuET4187T/tQMF6BhZ1xx6tpYACOhnYVaqAIEv7z/KpgShxqfT5k3vzzv3qThM
 mbXa97VKg/YyL/BDGHTojHjGKkeHDQAJqZ9OaxWZyp7i6BD8TTzmCTgoA1URv+C8FMCS6o
 MwqYdk47KF/0/uS/RlQtq/3DS9KU6sg=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-0hhd3slePAWyPQ1RzYj-8A-1; Fri, 10 Apr 2026 15:34:55 -0400
X-MC-Unique: 0hhd3slePAWyPQ1RzYj-8A-1
X-Mimecast-MFC-AGG-ID: 0hhd3slePAWyPQ1RzYj-8A_1775849695
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-8d397a12778so700907085a.3
 for <grub-devel@gnu.org>; Fri, 10 Apr 2026 12:34:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1775849695; x=1776454495;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JAls1sUCw2jWn7n0oMeL8YD9l/NWrvIiSNkqRYssSho=;
 b=D91hmVjNpV/VfiG3zqOIS0UYMU/j3ZdiOv315bAI/OLtQDvIXZepytNgq1WWi/K5rE
 NDCHjzFFAlvRUtpuQc4T+FJ8elB13YutWRmP/zJyfvh6KZEMouNkaazIYqBgIJPcWrTR
 80SS1fyfOqHXnm5j+2JNTB8REg+ge3HN8NfoYLV20U9cSIxud+WXE3oKY0/WHESAhhwq
 OThbM7jnXFBoK5j/rt62kFDOU987CEQdePXka9lhqPmYAeL07wgEunzDM+c9pUaeJdfu
 aMn5K3kCrsRjddb7HyzpVDm2+PDPoGytEehXbP0MHCgerFvAzmELKsMNYGtvWmBmqdTg
 RC9Q==
X-Gm-Message-State: AOJu0YwFLEk/0gO3g+yrbPUiBMgLePLdgSAoE0xtZO9rQn9GVaPDHRvb
 3zuYX6DxGXJf6fMaHqtdgCYBDqpEuqRdWGFJczgz8XSqo+SarV8+K4qcqm1JweENtL5Z2JBIhi9
 w+cnxRhAfY+nVIuT2/q0LFHY5DhRfw/KGTyn94UmRDoK/a46qxl2Ys3z5VqKmuMhdI/ZeLv05EZ
 oq+v64mz/CYM8Rx2zAM0z5Zo32Gn7hGQdsgwWVFA==
X-Gm-Gg: AeBDiesxQM9v6BpVp7TnqNBzw27LEoLf0psCxKg5cHAvuBLQJ0auMThAD+/Y4dslZfV
 LvAGkzasqPw/5sJ6vTZPQ4biqir+0xhpFL4kT/OO39tRGtnyqa/dAFuiaZZbXiaXGpR8IlYtg5B
 Q3mg/oDDBc2SB+Is9+vKs1AAzEz7P15Eu7PN8wRByBdK/I3oRC4Dqt6o1neWk1sHMV9dUSXmFtY
 SVc3hcb
X-Received: by 2002:a05:620a:298c:b0:8cd:b33a:7f94 with SMTP id
 af79cd13be357-8ddccb293ddmr658751385a.1.1775849694741; 
 Fri, 10 Apr 2026 12:34:54 -0700 (PDT)
X-Received: by 2002:a05:620a:298c:b0:8cd:b33a:7f94 with SMTP id
 af79cd13be357-8ddccb293ddmr658746485a.1.1775849694119; Fri, 10 Apr 2026
 12:34:54 -0700 (PDT)
MIME-Version: 1.0
Date: Fri, 10 Apr 2026 13:34:43 -0600
X-Gm-Features: AQROBzAbw_OYUpRRa6ALRMyZLqXq7lbmUjnmHhOTwaUSuQw6ambCc1EHu_xxIPo
Message-ID: <CACF7NThLdA_T1efkn==f1oaZBLAmzcN1pA--SmJzjTONzjOLQw@mail.gmail.com>
Subject: MRs created from previous grub-devel@gnu.org contributions
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CnSu3ClduzjW8KNN7kk8n6fVhJ_wVbSENF40q7IbP28_1775849695
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.54,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_KAM_HTML_FONT_INVALID=0.01 autolearn=ham autolearn_force=no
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
Cc: Leo Sandoval <lsandova@redhat.com>, grub-devel@lists.freedesktop.org,
 Pavel Valena <pvalena@redhat.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: multipart/mixed; boundary="===============4978069441146068452=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4978069441146068452==
Content-Type: multipart/alternative; boundary="000000000000315eda064f203aaf"

--000000000000315eda064f203aaf
Content-Type: text/plain; charset="UTF-8"

Hi team,

As you may have noticed, several MRs have been created in the new GRUB
repository [1] based on previous grub-devel@gnu.org contributions. The
intention is to bring that valuable work back into MRs and ideally merge as
much as possible.

For those that your name is on the MR list [2], please review the MRs
created on behalf of you, see if these are still relevant, either close
them or if valid, there are two options to do further modifications:


   -

   Create suggestions: gitlab has this one button when commenting on
   line(s) of code, and Pavel (he was the one that created all MRs) will
   accept any such suggestions (and squash all those)
   -

   Create a new MR; if this is the path, indicate the reason on the ticket
   and we can close it, and then open the new one


If your name is on the list but you have not yet registered to Freedesktop,
please check the instructions at [3].

Lastly, Pavel led all this work, and Marta and I reviewed it. Of course, if
you are the author, you have much more context than us, so I ask for your
attention if that is the case.


Leo

[1]
https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/?sort=updated_desc&state=opened&first_page_size=100

[2] https://github.com/pvalena/grub-devel/blob/main/MRS_BY_AUTHOR.md

[3]
https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING?ref_type=heads

--000000000000315eda064f203aaf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span id=3D"gmail-docs-internal-guid-1bf4dc81-7fff-8609-02=
24-c9ffa04dc2f9"><p dir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;ma=
rgin-bottom:0pt"><span style=3D"font-family:Arial,sans-serif;color:rgb(0,0,=
0);background-color:transparent;font-variant-numeric:normal;font-variant-ea=
st-asian:normal;font-variant-alternates:normal;vertical-align:baseline">Hi =
team,</span></p><br><p dir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt=
;margin-bottom:0pt"><span style=3D"font-family:Arial,sans-serif;color:rgb(0=
,0,0);background-color:transparent;font-variant-numeric:normal;font-variant=
-east-asian:normal;font-variant-alternates:normal;vertical-align:baseline">=
As you may have noticed, several MRs have been created in the new GRUB repo=
sitory [1] based on previous <a href=3D"mailto:grub-devel@gnu.org">grub-dev=
el@gnu.org</a> contributions. The intention is to bring that valuable work =
back into MRs and ideally merge as much as possible.</span></p><br><p dir=
=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;margin-bottom:0pt"><span =
style=3D"font-family:Arial,sans-serif;color:rgb(0,0,0);background-color:tra=
nsparent;font-variant-numeric:normal;font-variant-east-asian:normal;font-va=
riant-alternates:normal;vertical-align:baseline">For those that your name i=
s on the MR list [2], please review the MRs created on behalf of you, see i=
f these are still relevant, either close them or if valid, there are two op=
tions to do further modifications:</span></p><br><ul style=3D"margin-top:0p=
x;margin-bottom:0px"><li dir=3D"ltr" style=3D"list-style-type:disc;font-fam=
ily:Arial,sans-serif;color:rgb(0,0,0);background-color:transparent;font-var=
iant-numeric:normal;font-variant-east-asian:normal;font-variant-alternates:=
normal;vertical-align:baseline;white-space:pre"><p dir=3D"ltr" style=3D"lin=
e-height:1.38;margin-top:0pt;margin-bottom:0pt" role=3D"presentation"><span=
 style=3D"background-color:transparent;font-variant-numeric:normal;font-var=
iant-east-asian:normal;font-variant-alternates:normal;vertical-align:baseli=
ne">Create suggestions: gitlab has this one button when commenting on line(=
s) of code, and Pavel (he was the one that created all MRs) will=C2=A0 acce=
pt any such suggestions (and squash all those)</span></p></li><li dir=3D"lt=
r" style=3D"list-style-type:disc;font-family:Arial,sans-serif;color:rgb(0,0=
,0);background-color:transparent;font-variant-numeric:normal;font-variant-e=
ast-asian:normal;font-variant-alternates:normal;vertical-align:baseline;whi=
te-space:pre"><p dir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;margi=
n-bottom:0pt" role=3D"presentation"><span style=3D"background-color:transpa=
rent;font-variant-numeric:normal;font-variant-east-asian:normal;font-varian=
t-alternates:normal;vertical-align:baseline">Create a new MR; if this is th=
e path, indicate the reason on the ticket and we can close it, and then ope=
n the new one</span></p></li></ul><br><p dir=3D"ltr" style=3D"line-height:1=
.38;margin-top:0pt;margin-bottom:0pt"><span style=3D"font-family:Arial,sans=
-serif;color:rgb(0,0,0);background-color:transparent;font-variant-numeric:n=
ormal;font-variant-east-asian:normal;font-variant-alternates:normal;vertica=
l-align:baseline">If your name is on the list but you have not yet register=
ed to Freedesktop, please check the instructions at [3].</span></p><br><p d=
ir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;margin-bottom:0pt"><spa=
n style=3D"font-family:Arial,sans-serif;color:rgb(0,0,0);background-color:t=
ransparent;font-variant-numeric:normal;font-variant-east-asian:normal;font-=
variant-alternates:normal;vertical-align:baseline">Lastly, Pavel led all th=
is work, and Marta and I reviewed it. Of course, if you are the author, you=
 have much more context than us, so I ask for your attention if that is the=
 case.</span></p><p dir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;ma=
rgin-bottom:0pt"><span style=3D"font-family:Arial,sans-serif;color:rgb(0,0,=
0);background-color:transparent;font-variant-numeric:normal;font-variant-ea=
st-asian:normal;font-variant-alternates:normal;vertical-align:baseline"><br=
></span></p><p style=3D"line-height:1.38;margin-top:0pt;margin-bottom:0pt">=
<span style=3D"font-family:Arial,sans-serif;color:rgb(0,0,0);background-col=
or:transparent;font-variant-numeric:normal;font-variant-east-asian:normal;f=
ont-variant-alternates:normal;vertical-align:baseline">Leo</span></p><br><p=
 dir=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;margin-bottom:0pt"><s=
pan style=3D"font-family:Arial,sans-serif;color:rgb(0,0,0);background-color=
:transparent;font-variant-numeric:normal;font-variant-east-asian:normal;fon=
t-variant-alternates:normal;vertical-align:baseline">[1] <a href=3D"https:/=
/gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/?sort=3Dupdated_desc=
&amp;state=3Dopened&amp;first_page_size=3D100">https://gitlab.freedesktop.o=
rg/gnu-grub/grub/-/merge_requests/?sort=3Dupdated_desc&amp;state=3Dopened&a=
mp;first_page_size=3D100</a></span></p><p dir=3D"ltr" style=3D"line-height:=
1.38;margin-top:0pt;margin-bottom:0pt"><span style=3D"font-family:Arial,san=
s-serif;color:rgb(0,0,0);background-color:transparent;font-variant-numeric:=
normal;font-variant-east-asian:normal;font-variant-alternates:normal;vertic=
al-align:baseline">[2] <a href=3D"https://github.com/pvalena/grub-devel/blo=
b/main/MRS_BY_AUTHOR.md">https://github.com/pvalena/grub-devel/blob/main/MR=
S_BY_AUTHOR.md</a></span></p><p dir=3D"ltr" style=3D"line-height:1.38;margi=
n-top:0pt;margin-bottom:0pt"><span style=3D"font-family:Arial,sans-serif;co=
lor:rgb(0,0,0);background-color:transparent;font-variant-numeric:normal;fon=
t-variant-east-asian:normal;font-variant-alternates:normal;vertical-align:b=
aseline">[3] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/=
master/CONTRIBUTING?ref_type=3Dheads">https://gitlab.freedesktop.org/gnu-gr=
ub/grub/-/raw/master/CONTRIBUTING?ref_type=3Dheads</a></span></p></span><br=
 class=3D"gmail-Apple-interchange-newline"></div>

--000000000000315eda064f203aaf--



--===============4978069441146068452==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4978069441146068452==--


