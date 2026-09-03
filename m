Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E4D5C61DD3
	for <grub-devel@archiver.kernel.org>; Thu,  3 Sep 2026 16:41:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x2AUL-0001Jb-4K; Thu, 03 Sep 2026 12:40:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1x2AUJ-0001JE-A3
 for grub-devel@gnu.org; Thu, 03 Sep 2026 12:40:31 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1x2AUH-00033B-8M
 for grub-devel@gnu.org; Thu, 03 Sep 2026 12:40:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1788453627;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=VZdKwPhqQtsNQEgk5VMnGuPHhWNkfGTgpm9olq0NkLs=;
 b=do4RBLCM7nlu/Ub9qwt4YaGW2iEO1SRRXvPM+KkJGZVp1Mz8Qlk2BP+YhG8cAWYIs1PPQ4
 bJLQdavBVnwmA9A8cW69i9EkKPYjXQ27E7s8hHBa3fzqJZEwa0SWmRGrbsJzPzlkcBFJNO
 UrqlWRDPXnURsJzpOQA5KyO4TXZ7QQ0=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-642-hhhEFO7mOjKcyIi1An-g9w-1; Thu, 03 Sep 2026 12:40:26 -0400
X-MC-Unique: hhhEFO7mOjKcyIi1An-g9w-1
X-Mimecast-MFC-AGG-ID: hhhEFO7mOjKcyIi1An-g9w_1788453625
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-90e96bdbbdaso974476d6.2
 for <grub-devel@gnu.org>; Thu, 03 Sep 2026 09:40:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1788453625; x=1789058425;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VZdKwPhqQtsNQEgk5VMnGuPHhWNkfGTgpm9olq0NkLs=;
 b=s+rB/B9SsyDQ/4E7m9kUFwFQUhgVd8ECvNgXIRUSWszBuFj5f1ajrv6d+mehJzXV9f
 t4yful6HPlyNrWrKfcc7ldNQ4dSMIlCrfyfm03OS9wOMQL4phj5WiLjejPnIUvxKadFm
 v/vEjh+B02RhN+8w5Olj1sPflkOhvmW2KAI6JPj3KvSy1PoOVVhRO7r2p+kC/x7ys20b
 MuGNjazazhUB0+hoTjq/WllJr77LlRtsWxJ4FzA9jmq0dNQjJ/ELO8qQu6I4ufg89u1u
 15SKsX4zHTwAoi8XmhVMYqwkjj7A+Ljs61PTwEGaOuPznJgbEITDT24FY3klwBeasCFX
 gw9Q==
X-Gm-Message-State: AFuF++k34YNFq21tJx0RYnOe2BA9t0H/d8+GKoT1XyJYCq5UyEgRqijj
 +X8CeVW/4QIhLDgMCW1AupX4pQtQxGTO+rl8vXeLhVkfb0xepESSjttudK21u8hJ/d92CVcp45Y
 G3L98Tpv2nf+6D2KIraEBWD5WwjTYfiZbrJPfH5TYc7Vm4tQ+7ZH7pRaummbn4AzQzI+kefPrFJ
 DSOVWjqPGZTaw6yG5h7GUAN0VVS89WEOdSBS9/uA==
X-Gm-Gg: AYBFou11du9FLo2T4wtgifEIQhlP3tIyeCybTDgiSShVh8iOtHRN2G/uAREhYMJKerQ
 E995dkyJOppPGS3SyhxSu7JdllBf1Nu6oAGi5qYFVg35QCoKae83zfXeEKwG/CjEVdjFNxZvUXx
 B0ipc9qJJyxcMjV5NjAqIdjJ1Kx8EBDbMOdRAtnBthfhkRnNCUTnORtLC56PYwivDEWgBfC6Dzo
 EwhuGdkPlyNcj9RopizGQ43bTcfKIm+r+l/F6CAU3liTTQPX+algbuIBi+niA==
X-Received: by 2002:a05:6214:8582:20b0:90c:e133:1995 with SMTP id
 6a1803df08f44-9103efc94b3mr3429106d6.6.1788453625179; 
 Thu, 03 Sep 2026 09:40:25 -0700 (PDT)
X-Received: by 2002:a05:6214:8582:20b0:90c:e133:1995 with SMTP id
 6a1803df08f44-9103efc94b3mr3428496d6.6.1788453624614; Thu, 03 Sep 2026
 09:40:24 -0700 (PDT)
MIME-Version: 1.0
References: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
 <20240222152108.2ssco2qqlirv6xuq@tomti.i.net-space.pl>
 <PH7PR11MB6401E20C3F7682AEF5682E22D7B72@PH7PR11MB6401.namprd11.prod.outlook.com>
In-Reply-To: <PH7PR11MB6401E20C3F7682AEF5682E22D7B72@PH7PR11MB6401.namprd11.prod.outlook.com>
Date: Thu, 3 Sep 2026 10:40:11 -0600
X-Gm-Features: AcwNN1U3XHbcQsXtsQBjYXfglhoZJKev89vrf8Cpgg8Z5RLVGP2eYasLNnPmRwo
Message-ID: <CACF7NTj9i7SFn8g-AnOFmkqps8wbE9VcU8ir97W3OmPB+K3=ew@mail.gmail.com>
Subject: Re: Failed to build with "-mretpoline"
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RIORRvZVr_hSHaaqxXCOpCXiF2BW8C3sCI_bkDg3r60_1788453625
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
Cc: Leo Sandoval <lsandova@redhat.com>, Daniel Kiper <dkiper@net-space.pl>,
 "Oleksiy Obitotskyy -X \(oobitots - GLOBALLOGIC INC at Cisco\)"
 <oobitots@cisco.com>
Content-Type: multipart/mixed; boundary="===============4419742585622647210=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4419742585622647210==
Content-Type: multipart/alternative; boundary="000000000000fe1f2c065a96ce6f"

--000000000000fe1f2c065a96ce6f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 3, 2026 at 1:50=E2=80=AFAM Oleksiy Obitotskyy -X (oobitots -
GLOBALLOGIC INC at Cisco) via Grub-devel <grub-devel@gnu.org> wrote:

> Sorry for the delay.
>

Hi Oleksiy

Things have changed in the project, and this mailing list is no longer
"active". In summary, we moved to GitLab for MR and issue tracking.

Please create an account on gitlab (and ask it to verify it) and report
this issue as indicated at [1]

[1] https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING


> I'm return back to this issue.
>
> Here is the problem:
>
>    - clang with -mretpoline generates weak __llvm_retpoline_* symbols in
>    every GRUB unit/module
>    - dependency generator (genmoddep.awk) incorrectly treats these common
>    symbols as duplicate module-owned symbols
>
>
> ```
> ...
> | mv syminfo.lst.new syminfo.lst
> | cat syminfo.lst | sort | gawk -f ../../grub-2.12/grub-core/genmoddep.aw=
k
> > moddep.lst || (rm -f moddep.lst; exit 1)
> | __llvm_retpoline_eax in adler32 is duplicated in acpi
> | __llvm_retpoline_ecx in adler32 is duplicated in acpi
> | __llvm_retpoline_edi in adler32 is duplicated in acpi
> | __llvm_retpoline_edx in adler32 is duplicated in acpi
> | __llvm_retpoline_eax in affs is duplicated in adler32
> | __llvm_retpoline_ecx in affs is duplicated in adler32
> | __llvm_retpoline_edi in affs is duplicated in adler32
> | __llvm_retpoline_edx in affs is duplicated in adler32
> | __llvm_retpoline_eax in afs is duplicated in affs
> | __llvm_retpoline_ecx in afs is duplicated in affs
> | __llvm_retpoline_edi in afs is duplicated in affs
> | __llvm_retpoline_edx in afs is duplicated in affs
> ...
> | __llvm_retpoline_eax in zstd is duplicated in zfsinfo
> | __llvm_retpoline_ecx in zstd is duplicated in zfsinfo
> | __llvm_retpoline_edi in zstd is duplicated in zfsinfo
> | __llvm_retpoline_edx in zstd is duplicated in zfsinfo
> | make[3]: *** [Makefile:51201: moddep.lst] Error 1
> ```
>
> Regards,
> Oleksiy
>
>
> ------------------------------
> *From:* Daniel Kiper <dkiper@net-space.pl>
> *Sent:* Thursday, February 22, 2024 16:21
> *To:* Oleksiy Obitotskyi -X (oobitots - GLOBALLOGIC INC at Cisco) <
> oobitots@cisco.com>
> *Cc:* grub-devel@gnu.org <grub-devel@gnu.org>
> *Subject:* Re: Failed to build with "-mretpoline"
>
> Hi,
>
> On Fri, Feb 09, 2024 at 10:48:24AM +0000, Oleksiy Obitotskyi -X (oobitots
> - GLOBALLOGIC INC at Cisco) via Grub-devel wrote:
> > Hi,
> >
> > We are bulding grub with clang that use -mretpoline option. This leads =
to
> > symbols __llvm_retpoline_[eax/ecx/edx, etc.] generated into binaries. A=
nd
> > caused  duplicates error during moddep.lst creation.
> > I'm not sure if this fix will be a bit project specific?
> >
> > diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk
> > index 2474363..f859854 100644
> > --- a/grub-core/genmoddep.awk
> > +++ b/grub-core/genmoddep.awk
> > @@ -18,7 +18,7 @@ BEGIN {
> > {
> > if ($1 =3D=3D "defined") {
> > - if ($3 !~ /^\.refptr\./ && $3 in symtab) {
> > + if ($3 !~ /__llvm_retpoline_.*/ && $3 !~ /^\.refptr\./ && $3
> in symtab) {
> > printf "%s in %s is duplicated in %s\n", $3, $2, symtab[$3]
> >"/dev/stderr";
> > error++;
> > }
>
> Could you explain why do you use -mretpoline to compile GRUB?
> What is your use case?
>
> Daniel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fe1f2c065a96ce6f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Sep 3, =
2026 at 1:50=E2=80=AFAM Oleksiy Obitotskyy -X (oobitots - GLOBALLOGIC INC a=
t Cisco) via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-deve=
l@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex"><div class=3D"msg-5723122498089756831">




<div dir=3D"ltr">
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
Sorry for the delay.</div></div></div></blockquote><div><br></div><div>Hi O=
leksiy</div><div><br></div><div>Things have changed in the project, and thi=
s mailing list is no longer &quot;active&quot;. In summary, we moved to Git=
Lab for MR and issue tracking.</div><div><br></div><div>Please create an ac=
count on gitlab (and ask it to verify it) and report this issue as indicate=
d at [1]</div><div><br></div><div>[1]=C2=A0<a href=3D"https://gitlab.freede=
sktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING">https://gitlab.freedesk=
top.org/gnu-grub/grub/-/blob/master/CONTRIBUTING</a></div><div><span style=
=3D"background-color:transparent">=C2=A0</span></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div class=3D"msg-5723122498089756831"><div dir=
=3D"ltr">
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
I&#39;m return back to this issue.</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
Here is the problem:</div>
<ul style=3D"margin-top:0px;margin-bottom:0px">
<li style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Calib=
ri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0);margin-top:0px;marg=
in-bottom:0px;list-style-type:&quot;- &quot;">
<div role=3D"presentation">clang with -mretpoline generates weak __llvm_ret=
poline_* symbols in every GRUB unit/module</div>
</li><li style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,=
Calibri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0);margin-top:0px=
;margin-bottom:0px;list-style-type:&quot;- &quot;">
<div role=3D"presentation">dependency generator (genmoddep.awk) incorrectly=
 treats these common symbols as duplicate module-owned symbols</div>
</li></ul>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
<br>
</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
```</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
...</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
| mv <a href=3D"http://syminfo.lst.new" target=3D"_blank">syminfo.lst.new</=
a> syminfo.lst</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| cat syminfo.lst | sort | gawk -f ../../grub-2.12/grub-core/genmoddep.awk =
&gt; moddep.lst || (rm -f moddep.lst; exit 1)</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_eax in adler32 is duplicated in acpi</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_ecx in adler32 is duplicated in acpi</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edi in adler32 is duplicated in acpi</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edx in adler32 is duplicated in acpi</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_eax in affs is duplicated in adler32</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_ecx in affs is duplicated in adler32</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edi in affs is duplicated in adler32</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edx in affs is duplicated in adler32</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_eax in afs is duplicated in affs</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_ecx in afs is duplicated in affs</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edi in afs is duplicated in affs</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edx in afs is duplicated in affs</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
...</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_eax in zstd is duplicated in zfsinfo</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_ecx in zstd is duplicated in zfsinfo</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edi in zstd is duplicated in zfsinfo</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| __llvm_retpoline_edx in zstd is duplicated in zfsinfo</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
| make[3]: *** [Makefile:51201: moddep.lst] Error 1</div>
<div style=3D"font-family:Aptos,Aptos_EmbeddedFont,Aptos_MSFontService,Cali=
bri,Helvetica,sans-serif;font-size:11pt;color:rgb(0,0,0)">
```</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
<br>
</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
Regards,</div>
<div style=3D"margin-top:0px;margin-bottom:0px;font-family:Aptos,Aptos_Embe=
ddedFont,Aptos_MSFontService,Calibri,Helvetica,sans-serif;font-size:11pt;co=
lor:rgb(0,0,0)">
Oleksiy</div>
<div><br>
</div>
<div style=3D"font-family:Calibri,Arial,Helvetica,sans-serif;font-size:12pt=
;color:rgb(0,0,0)">
<br>
</div>
<hr style=3D"display:inline-block;width:98%">
<div style=3D"font-family:Calibri,Arial,Helvetica,sans-serif;font-size:12pt=
;color:rgb(0,0,0)">
<b>From:</b> Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" target=
=3D"_blank">dkiper@net-space.pl</a>&gt;<br>
<b>Sent:</b> Thursday, February 22, 2024 16:21<br>
<b>To:</b> Oleksiy Obitotskyi -X (oobitots - GLOBALLOGIC INC at Cisco) &lt;=
<a href=3D"mailto:oobitots@cisco.com" target=3D"_blank">oobitots@cisco.com<=
/a>&gt;<br>
<b>Cc:</b> <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-dev=
el@gnu.org</a> &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">=
grub-devel@gnu.org</a>&gt;<br>
<b>Subject:</b> Re: Failed to build with &quot;-mretpoline&quot;</div>
<div style=3D"font-family:Calibri,Arial,Helvetica,sans-serif;font-size:12pt=
;color:rgb(0,0,0)">
<br>
</div>
<div style=3D"font-size:11pt">Hi,<br>
<br>
On Fri, Feb 09, 2024 at 10:48:24AM +0000, Oleksiy Obitotskyi -X (oobitots -=
 GLOBALLOGIC INC at Cisco) via Grub-devel wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; We are bulding grub with clang that use -mretpoline option. This leads=
 to<br>
&gt; symbols __llvm_retpoline_[eax/ecx/edx,=C2=A0etc.] generated into=C2=A0=
binaries. And<br>
&gt; caused=C2=A0 duplicates error during moddep.lst creation.<br>
&gt; I&#39;m not sure if this fix will be a bit project specific?<br>
&gt;<br>
&gt; diff --git a/grub-core/genmoddep.awk b/grub-core/genmoddep.awk<br>
&gt; index 2474363..f859854 100644<br>
&gt; ---=C2=A0a/grub-core/genmoddep.awk<br>
&gt; +++=C2=A0b/grub-core/genmoddep.awk<br>
&gt; @@ -18,7 +18,7 @@ BEGIN {<br>
&gt; {<br>
&gt; if ($1 =3D=3D &quot;defined&quot;) {<br>
&gt; - if ($3 !~ /^\.refptr\./ &amp;&amp;=C2=A0$3 in=C2=A0symtab) {<br>
&gt; + if ($3 !~ /__llvm_retpoline_.*/ &amp;&amp;=C2=A0$3 !~ /^\.refptr\./ =
&amp;&amp;=C2=A0$3 in=C2=A0symtab) {<br>
&gt; printf &quot;%s in %s is duplicated in %s\n&quot;,=C2=A0$3,=C2=A0$2,=
=C2=A0symtab[$3] &gt;&quot;/dev/stderr&quot;;<br>
&gt; error++;<br>
&gt; }<br>
<br>
Could you explain why do you use -mretpoline to compile GRUB?<br>
What is your use case?<br>
<br>
Daniel</div>
</div>

_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></blockquote></div></div>

--000000000000fe1f2c065a96ce6f--



--===============4419742585622647210==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4419742585622647210==--


