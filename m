Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 74E26C77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:39:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTl88-0001DY-3H; Mon, 23 Jun 2025 13:38:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uTl85-0001D7-T5
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:38:49 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uTl83-00009U-HQ
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:38:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1750700325;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9+D28CaFj3DvB/iN/I/RPjM0gkADNdqtuY2qdgxmOU4=;
 b=YrLuKJQ/tGiHUeYIcJK6kVQGetpADHUf7Gm7h9b0qERkknAbknylGhZvagx11pFnCvQsjY
 aCIAeGilG5AM4H8Qblr2mgXcVTMq+yS1G7xyzFo+ixsOsGAhc54LMebGp/adwkOH8zP68z
 oVOkj/suIe7fnENLIdILTkr2y5XpPdw=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-hM-HtPXIM2epcmx3PQKvPQ-1; Mon, 23 Jun 2025 13:38:44 -0400
X-MC-Unique: hM-HtPXIM2epcmx3PQKvPQ-1
X-Mimecast-MFC-AGG-ID: hM-HtPXIM2epcmx3PQKvPQ_1750700323
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-6fad2a25b65so86385396d6.3
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 10:38:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750700323; x=1751305123;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9+D28CaFj3DvB/iN/I/RPjM0gkADNdqtuY2qdgxmOU4=;
 b=grOIbF9FYWiYKl1mpFd3bgZ+LjELxjIghn5Orx3+KgPQHyyjfTuIiHIBmNUzhdqw6J
 saPkGBCqXcf9+Z8ylzzDgDFZYDnS51OppCzT1h/vwSYNaGXbiuAB2p4z6a57HLvKq00L
 zlfID58xGoKidgncKmo8mkUhZlg+B/vJzoWuLTkMrLzSgHe3oFbgcGDsS8tPeigJLbYA
 0O7zTCx2L0E5nsJa9F0ZmH/QtdodfRvI236hXhqKAndsFtL+2oalGJ2ooPCRp2eHfuTg
 bbn5EdUtfO9bvn1NuOp62RBsk855/yPcmrRhp42h67s0yij7lK30TrOb35b9g7PJdTwV
 L16w==
X-Gm-Message-State: AOJu0YyIZQyomdFLZsjPzc7ael01FcVNUdW8JIs5A00aLTu6H96JENou
 +3qBAOOWpUSS8jNI5u/RUb8eOGgS6ZAS0CCKgk2tmOa9FS0aUTW+noFLjegLT6OriX4N2ig9AmQ
 bSn1oVRYun5KaoORAlwWdchjTGIDA7gVFLLccvzyHgyZoC4XMGcf8TTBFwTUaw6aJjj9Vmx4msv
 honmentbsKEMc5NLr9bobkS3WiH5p+kvggk8Lw6g==
X-Gm-Gg: ASbGncuPNuqoXKuG5OoYtMw6BU6tRIp/hUaWqy6iQItOu2JQoro6k8oO06BXCkFG02L
 2j5i7rdTM4Zxa6FYsDIZlVSv9cU9VU/imGB0nvFbZRZyMg9J0cULP+cPHcZ6BHYDvmkGLnOydlp
 Cj5pUqtlEDO8S0/wsrlKUG3SIvS+p2fsOOgoE=
X-Received: by 2002:a05:6214:328e:b0:6fa:be5c:6190 with SMTP id
 6a1803df08f44-6fd0a5de854mr211027566d6.39.1750700323324; 
 Mon, 23 Jun 2025 10:38:43 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFEuVTaN+7lXOudfEj1Av5AHX5hcqsBtfXznXrn7dklsPYm0cLPZuoq6gHvDtzcPtG+2LoOJ4trIJvCdSL8U+s=
X-Received: by 2002:a05:6214:328e:b0:6fa:be5c:6190 with SMTP id
 6a1803df08f44-6fd0a5de854mr211027346d6.39.1750700323026; Mon, 23 Jun 2025
 10:38:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250621155038.146060-1-adhamilt@gmail.com>
 <20250621155038.146060-2-adhamilt@gmail.com>
In-Reply-To: <20250621155038.146060-2-adhamilt@gmail.com>
Date: Mon, 23 Jun 2025 11:38:30 -0600
X-Gm-Features: Ac12FXxc-mX5aEmVAWo4PWLqTHTq9Ubyh-zPdKLzqzlFyYmO_vj4qagvmNhg_ls
Message-ID: <CACF7NThDfX96H3TzxCsyDDQfVoWi8pJ=kLPcgoR0CGKiRSMogQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] tests: Correct netboot and file_filter test failure
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bCEogFxQZaGYQDKVx8kbfT9BsNpU82i6GpR5MOtHtRM_1750700323
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Cc: Leo Sandoval <lsandova@redhat.com>, daniel.kiper@oracle.com,
 Andrew Hamilton <adhamilt@gmail.com>
Content-Type: multipart/mixed; boundary="===============8268026025234588246=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8268026025234588246==
Content-Type: multipart/alternative; boundary="000000000000dcca0b063840aed5"

--000000000000dcca0b063840aed5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jun 21, 2025 at 9:52=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> Correct a test failure in netboot_test and file_filter_test
> caused by an issue cleaning up the tmp directory created
> for netboot. Netboot creates a subdirectory in the tmp
> folder that causes the rmdir to fail - so cleanup the
> subdirectory first.
>
> Fixes: 1d59f39b5f1b ("tests/util/grub-shell: Remove the
> work directory on successful run and debug is not on")
>
> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
>

Tested-by: Leo Sandoval <lsandova@redhat.com>

---
>  tests/util/grub-shell.in | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
> index 8baa3667a..2a874a85d 100644
> --- a/tests/util/grub-shell.in
> +++ b/tests/util/grub-shell.in
> @@ -711,6 +711,9 @@ elif [ x$boot =3D xemu ]; then
>      test -n "$debug" || rm -rf "$rootdir"
>      test -n "$debug" || rm -f "$roottar"
>  fi
> +if [ x$boot =3D xnet ]; then
> +    test -n "$debug" || rm -rf "$work_directory/netdir"
> +fi
>  test -n "$debug" || rm -f "${isofile}"
>  test -n "$debug" || rm -rf "${rom_directory}"
>  test -n "$debug" || rm -f "${tmpfile}" "${cfgfile}" "${goutfile}"
> --
> 2.39.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000dcca0b063840aed5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Jun 21,=
 2025 at 9:52=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gma=
il.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex">Correct a test failure in netboot_test and file_f=
ilter_test<br>
caused by an issue cleaning up the tmp directory created<br>
for netboot. Netboot creates a subdirectory in the tmp<br>
folder that causes the rmdir to fail - so cleanup the<br>
subdirectory first.<br>
<br>
Fixes: 1d59f39b5f1b (&quot;tests/util/grub-shell: Remove the<br>
work directory on successful run and debug is not on&quot;)<br>
<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" ta=
rget=3D"_blank">adhamilt@gmail.com</a>&gt;<br></blockquote><div><br></div><=
div>Tested-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">lsan=
dova@redhat.com</a>&gt;</div><div><br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">
---<br>
=C2=A0tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer" target=
=3D"_blank">grub-shell.in</a> | 3 +++<br>
=C2=A01 file changed, 3 insertions(+)<br>
<br>
diff --git a/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer"=
 target=3D"_blank">grub-shell.in</a> b/tests/util/<a href=3D"http://grub-sh=
ell.in" rel=3D"noreferrer" target=3D"_blank">grub-shell.in</a><br>
index 8baa3667a..2a874a85d 100644<br>
--- a/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer" target=
=3D"_blank">grub-shell.in</a><br>
+++ b/tests/util/<a href=3D"http://grub-shell.in" rel=3D"noreferrer" target=
=3D"_blank">grub-shell.in</a><br>
@@ -711,6 +711,9 @@ elif [ x$boot =3D xemu ]; then<br>
=C2=A0 =C2=A0 =C2=A0test -n &quot;$debug&quot; || rm -rf &quot;$rootdir&quo=
t;<br>
=C2=A0 =C2=A0 =C2=A0test -n &quot;$debug&quot; || rm -f &quot;$roottar&quot=
;<br>
=C2=A0fi<br>
+if [ x$boot =3D xnet ]; then<br>
+=C2=A0 =C2=A0 test -n &quot;$debug&quot; || rm -rf &quot;$work_directory/n=
etdir&quot;<br>
+fi<br>
=C2=A0test -n &quot;$debug&quot; || rm -f &quot;${isofile}&quot;<br>
=C2=A0test -n &quot;$debug&quot; || rm -rf &quot;${rom_directory}&quot;<br>
=C2=A0test -n &quot;$debug&quot; || rm -f &quot;${tmpfile}&quot; &quot;${cf=
gfile}&quot; &quot;${goutfile}&quot;<br>
-- <br>
2.39.5<br>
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

--000000000000dcca0b063840aed5--



--===============8268026025234588246==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8268026025234588246==--


