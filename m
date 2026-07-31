Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98A11C5516F
	for <grub-devel@archiver.kernel.org>; Fri, 31 Jul 2026 20:02:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wptQr-0007lC-Jq; Fri, 31 Jul 2026 16:02:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <0100019fb9c5006f-c6684b11-b3ee-4de7-b57d-54798b260dfe-000000@mail.guk.ca>)
 id 1wptQo-0007l0-QO
 for grub-devel@gnu.org; Fri, 31 Jul 2026 16:02:11 -0400
Received: from a8-221.smtp-out.amazonses.com ([54.240.8.221])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from
 <0100019fb9c5006f-c6684b11-b3ee-4de7-b57d-54798b260dfe-000000@mail.guk.ca>)
 id 1wptQm-0004j4-7w
 for grub-devel@gnu.org; Fri, 31 Jul 2026 16:02:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=hzohq5ovkuoizhsmoef2ensmwtjt76tz; d=guk.ca; t=1785528123;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:To:Cc:Content-Type;
 bh=3Txfi0xJ/v0uD20SViX3wkLTkv114iimpwbZ+ZH+3Ps=;
 b=BACk/xEyvVqSny1OXPRzRgKEsDvyImnKIgr9EHWhaY7+dFJdvAKC3K6RFX7HERkr
 KkCVmVyN3JwiXeWEr3TvC28FfRbV/Dj/xPRv49CX9frKLZQKSvFnvYMIUuc1Vw7vz7Y
 zDHpNXZ+eLr6Rh8U1+DdAgvBNXHDIpbcBpYsTS58YcsNeFEV2Rru9R5c/VJGOOC0eIR
 3j2zx29FVcyNE3TDQVSe34nGGX7PolNKBAL8ZUzi9KPqthYFGUNJSLaitSS1FYVjlNX
 FFln6zpKLzvziB1iCD8iEgR36Tek8vFsbenBYMMPHYdlaUmRKTCEjdQY6CDkoiy7ok2
 hLutd4mq4w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1785528123;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:To:Cc:Content-Type:Feedback-ID;
 bh=3Txfi0xJ/v0uD20SViX3wkLTkv114iimpwbZ+ZH+3Ps=;
 b=fXcBpEHyDrZ7Jtv3LSpzDWXoH3wwDAli4zP0SlxeZKnSJaslVo7t4zE/wBmNAdbH
 l+zDiF0H7wjF9nKL2Y9Zl0ea26TdQOp2G/uH4n+/E+flO9XNZYLxg2W11eNe93KtC+n
 vDkp6O+egeU4UWjX4j240VFSTGHb3uYmXOwt4c+Q=
X-Gm-Message-State: AOJu0YyNj3Qy/qojQSfAzvBmA/DN0p8UNEkpHNKLK9mkgmRinQd+O4Wi
 gcuOmPy8XDtTUSLtPsC5ZqHBZoLsTfDHRi4Qef/F+cxkYDqZtDyHP9ZJjPa4Uc/HOpt5QADEamA
 AUg8GtqK5CtN3WRGTFNZs1lvF7Qd9Jvw=
X-Received: by 2002:a05:6870:3346:b0:456:b6b3:5b64 with SMTP id
 586e51a60fabf-459058aeee8mr2860619fac.1.1785528122846; Fri, 31 Jul 2026
 13:02:02 -0700 (PDT)
MIME-Version: 1.0
References: <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@email.amazonses.com>
 <CACF7NTgJM0ANskbF5noeFx5vx2qVdF-w77BtcDWqsPE7iaZmeg@mail.gmail.com>
In-Reply-To: <CACF7NTgJM0ANskbF5noeFx5vx2qVdF-w77BtcDWqsPE7iaZmeg@mail.gmail.com>
Date: Fri, 31 Jul 2026 20:02:03 +0000
X-Gmail-Original-Message-ID: <CAOL6zb8_kH64e35zvq6pF67DNK-_6W4r0njgSHqgBBR4GaDVxg@mail.gmail.com>
X-Gm-Features: AUfX_mxJ35i6SdbUUWMuVDpDVYIdI-f74JInqj5ASAHaLDSkJLCh7XuKpTYA7Ak
Message-ID: <0100019fb9c5006f-c6684b11-b3ee-4de7-b57d-54798b260dfe-000000@email.amazonses.com>
Subject: Re: [PATCH] fs/zfs/zfs: Mark bookmark_v2 and bookmark_written as
 supported
To: Leo Sandoval <lsandova@redhat.com>
Feedback-ID: ::1.us-east-1.h0Fbkplxai/NZMVX6igk1QEbBZ3mG7/qpt1Zt6rzbPQ=:AmazonSES
X-SES-Outgoing: 2026.07.31-54.240.8.221
Received-SPF: pass client-ip=54.240.8.221;
 envelope-from=0100019fb9c5006f-c6684b11-b3ee-4de7-b57d-54798b260dfe-000000@mail.guk.ca;
 helo=a8-221.smtp-out.amazonses.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
From: Maximo Guk via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Maximo Guk <maximo@guk.ca>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2312213374519935169=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2312213374519935169==
Content-Type: multipart/alternative; boundary="0000000000007fb4c00657eda920"

--0000000000007fb4c00657eda920
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Theo

Thank you. Created it here
https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/202.

Maximo

On Fri, Jul 31, 2026 at 12:38=E2=80=AFPM Leo Sandoval <lsandova@redhat.com>=
 wrote:

> Hi Maximo
>
> We have moved to a GitLab MR based development workflow so please create
> an MR instead.
>
> Instructions are at:
> https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING
>
> Leo
>
> On Fri, Jul 31, 2026 at 1:11=E2=80=AFAM Maximo Guk via Grub-devel <
> grub-devel@gnu.org> wrote:
>
>> We don't need any actual adjustments as we don't use the affected
>> structures.
>>
>> Both features are read-incompatible - they are registered without
>> ZFEATURE_FLAG_READONLY_COMPAT and are therefore recorded in the pool's
>> features_for_read - so check_mos_features() refuses to mount any pool
>> where
>> either is active. Neither affects a structure GRUB reads:
>> com.datto:bookmark_v2 only enlarges bookmark objects and
>> com.delphix:bookmark_written only adds bookmark accounting fields, while
>> GRUB
>> never enumerates bookmarks. Note that com.delphix:bookmarks itself is
>> READONLY_COMPAT and so never appears in features_for_read.
>>
>> This follows commit c464f1ec3 (fs/zfs/zfs: Mark vdev_zaps_v2 and
>> head_errlog
>> as supported), which added com.delphix:head_errlog - likewise recorded i=
n
>> features_for_read and likewise unused by GRUB.
>>
>> Signed-off-by: Maximo Guk <maximo@guk.ca>
>> ---
>> Found this when a nightly ZFS send/recv backup created a bookmark on the
>> pool
>> holding /boot. The machine ran fine that day and simply failed to boot o=
n
>> the
>> next restart, with nothing to indicate what had changed.
>>
>> Reproduced on Ubuntu 26.04 (GRUB 2.14, OpenZFS 2.4.1), single-pool ZFS
>> root:
>> creating a bookmark makes "grub-probe --target=3Dfs /" fail (the same
>> check_mos_features() path used at boot), and destroying it restores both
>> the
>> feature state and booting.
>>
>> This is not specific to one backup tool - zrepl, sanoid/syncoid and
>> zfs-autobackup all create bookmarks to anchor incremental sends without
>> retaining snapshots. zrepl carries an open issue for the same interactio=
n:
>> https://github.com/zrepl/zrepl/issues/501
>>
>> Earlier discussion of GRUB's feature allowlist, including a proposal to
>> relax
>> check_mos_features() wholesale (this patch is the narrower alternative):
>> https://github.com/openzfs/zfs/discussions/15169
>>
>> Happy to test any alternative approach.
>>
>>  grub-core/fs/zfs/zfs.c | 2 ++
>>  1 file changed, 2 insertions(+)
>>
>> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
>> index 83dfa6d52..5d0c50b69 100644
>> --- a/grub-core/fs/zfs/zfs.c
>> +++ b/grub-core/fs/zfs/zfs.c
>> @@ -296,6 +296,8 @@ static const char *spa_feature_names[] =3D {
>>    "com.klarasystems:vdev_zaps_v2",
>>    "com.delphix:head_errlog",
>>    "org.freebsd:zstd_compress",
>> +  "com.datto:bookmark_v2",
>> +  "com.delphix:bookmark_written",
>>    NULL
>>  };
>>
>> --
>> 2.53.0
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>

--0000000000007fb4c00657eda920
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello Theo<div><br></div><div>Thank you. Created it here <=
a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/202=
">https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/202</a>.</d=
iv><div><br></div><div>Maximo</div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Fri, Jul 31, 2026 at 12:38=E2=80=AFPM=
 Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" target=3D"_blank">=
lsandova@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex"><div dir=3D"ltr">Hi Maximo<div><br></div><div>We have mo=
ved to a GitLab MR based development workflow so please create an MR instea=
d.=C2=A0</div><div><br></div><div>Instructions=C2=A0are at:=C2=A0<a href=3D=
"https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING" ta=
rget=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/C=
ONTRIBUTING</a></div><div><br></div><div>Leo</div></div><br><div class=3D"g=
mail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jul 31, 2026 at 1=
:11=E2=80=AFAM Maximo Guk via Grub-devel &lt;<a href=3D"mailto:grub-devel@g=
nu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">We don&#39;t need any actual ad=
justments as we don&#39;t use the affected structures.<br>
<br>
Both features are read-incompatible - they are registered without<br>
ZFEATURE_FLAG_READONLY_COMPAT and are therefore recorded in the pool&#39;s<=
br>
features_for_read - so check_mos_features() refuses to mount any pool where=
<br>
either is active. Neither affects a structure GRUB reads:<br>
com.datto:bookmark_v2 only enlarges bookmark objects and<br>
com.delphix:bookmark_written only adds bookmark accounting fields, while GR=
UB<br>
never enumerates bookmarks. Note that com.delphix:bookmarks itself is<br>
READONLY_COMPAT and so never appears in features_for_read.<br>
<br>
This follows commit c464f1ec3 (fs/zfs/zfs: Mark vdev_zaps_v2 and head_errlo=
g<br>
as supported), which added com.delphix:head_errlog - likewise recorded in<b=
r>
features_for_read and likewise unused by GRUB.<br>
<br>
Signed-off-by: Maximo Guk &lt;<a href=3D"mailto:maximo@guk.ca" target=3D"_b=
lank">maximo@guk.ca</a>&gt;<br>
---<br>
Found this when a nightly ZFS send/recv backup created a bookmark on the po=
ol<br>
holding /boot. The machine ran fine that day and simply failed to boot on t=
he<br>
next restart, with nothing to indicate what had changed.<br>
<br>
Reproduced on Ubuntu 26.04 (GRUB 2.14, OpenZFS 2.4.1), single-pool ZFS root=
:<br>
creating a bookmark makes &quot;grub-probe --target=3Dfs /&quot; fail (the =
same<br>
check_mos_features() path used at boot), and destroying it restores both th=
e<br>
feature state and booting.<br>
<br>
This is not specific to one backup tool - zrepl, sanoid/syncoid and<br>
zfs-autobackup all create bookmarks to anchor incremental sends without<br>
retaining snapshots. zrepl carries an open issue for the same interaction:<=
br>
<a href=3D"https://github.com/zrepl/zrepl/issues/501" rel=3D"noreferrer" ta=
rget=3D"_blank">https://github.com/zrepl/zrepl/issues/501</a><br>
<br>
Earlier discussion of GRUB&#39;s feature allowlist, including a proposal to=
 relax<br>
check_mos_features() wholesale (this patch is the narrower alternative):<br=
>
<a href=3D"https://github.com/openzfs/zfs/discussions/15169" rel=3D"norefer=
rer" target=3D"_blank">https://github.com/openzfs/zfs/discussions/15169</a>=
<br>
<br>
Happy to test any alternative approach.<br>
<br>
=C2=A0grub-core/fs/zfs/zfs.c | 2 ++<br>
=C2=A01 file changed, 2 insertions(+)<br>
<br>
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c<br>
index 83dfa6d52..5d0c50b69 100644<br>
--- a/grub-core/fs/zfs/zfs.c<br>
+++ b/grub-core/fs/zfs/zfs.c<br>
@@ -296,6 +296,8 @@ static const char *spa_feature_names[] =3D {<br>
=C2=A0 =C2=A0&quot;com.klarasystems:vdev_zaps_v2&quot;,<br>
=C2=A0 =C2=A0&quot;com.delphix:head_errlog&quot;,<br>
=C2=A0 =C2=A0&quot;org.freebsd:zstd_compress&quot;,<br>
+=C2=A0 &quot;com.datto:bookmark_v2&quot;,<br>
+=C2=A0 &quot;com.delphix:bookmark_written&quot;,<br>
=C2=A0 =C2=A0NULL<br>
=C2=A0};<br>
<br>
-- <br>
2.53.0<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>
</blockquote></div>

--0000000000007fb4c00657eda920--


--===============2312213374519935169==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2312213374519935169==--

