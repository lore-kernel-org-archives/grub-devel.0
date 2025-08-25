Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3979CA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 14:53:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYYv-0005HQ-Bz; Mon, 25 Aug 2025 10:52:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uqY4Z-0006lI-Ky
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:21:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uqY4T-00007M-K5
 for grub-devel@gnu.org; Mon, 25 Aug 2025 10:21:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1756131673;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kUfbj7bzoC/iYeEBszqgtYOO0eZOZpaBX9yUk5mRJmI=;
 b=XWPx5BOGvj+Mxo8C1SF6OPMwKsaJKwDzMKVu9NYpDps2SRM8rcJdwPGoU8TEzDngCS1yPm
 YorB4IjIAhDlarrprgcQhvmsuSrbz/vA+IbTMc/ixcDCscdeLvKqrMuiK9arTWMR9f+lmK
 qJUfKoKTi3Sa6tehaK9ZHKcwsXTwc6g=
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-RmMfaD5JOWKIzgiJSn4Bsg-1; Mon, 25 Aug 2025 10:19:41 -0400
X-MC-Unique: RmMfaD5JOWKIzgiJSn4Bsg-1
X-Mimecast-MFC-AGG-ID: RmMfaD5JOWKIzgiJSn4Bsg_1756131580
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-52214717ec6so271029137.2
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 07:19:41 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756131580; x=1756736380;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=kUfbj7bzoC/iYeEBszqgtYOO0eZOZpaBX9yUk5mRJmI=;
 b=syoCog9UbKMQ8epierSGXKuB3JYaWM3PiiQiOO/DFUONOisshhzXKIS/oELfqWsV+j
 JuQD9uTpc+K8L/Ybe5yNk+t3rABB0B2b9vSFrWOE63iogEHEFb6zK2MnPvX6zI4mJPwz
 6Cfaf5HUnOhFRoS7+2RRz49ESb/ELQtr39JwsS5DNSrKKl4HSEdrJ7K9bycJ4lY3ns3x
 SYaLG6jC3jeKyLhjQCoasRPMpGcIBs9wtndcC0buuO4wDiCEp4ozpdzQfzKLsqQoHSDJ
 r5c2mKeicuomyhdq28y7wVjBzOEIBqytYQpHehD5gmNOG7HUiQiw83mS8we8cqYFT3s+
 oMKQ==
X-Gm-Message-State: AOJu0YzfNJ55PQm2f0gtFCL2ompkPB6y99XUcSDbpHaSJSHa79ifH6L2
 yBoN5WtQfIL5LcnRS77ICtnCDDP7avABug+77HfVB+I9JbdRC8n/F1btMDh7qQ8fq3Q5aqoqQeJ
 RcNBgdb+2iCs1OqHM9zjgiHP5trbjG32dUT9s7yYHYDLz+Bz21BLdyIw1tJuxekCGX+OMymuP/U
 dvUoeOOkapTSi2zBpLcM/8pSSXEvq3PjLCWrw=
X-Gm-Gg: ASbGnctsC5OcuQJaVSUaih+54FXG5XLWhoIRGZZWENw8aXJr5XnOkA/BsF1pyC5e9Li
 vi1cLKenrYtrA9hmP8hQZkYwP+ytSt+t0z+MHoN3W1Y4ORqt7aAX8UBwKyc5/shhV/bn7DnUaAa
 Twm8GuhSCFf23xYOc/jOx7pcdPZn+7d60ziUNBV6wRGG6RBEsQr1rr
X-Received: by 2002:a05:6102:5045:b0:4e9:9659:3a5f with SMTP id
 ada2fe7eead31-51d0d3295fcmr3656264137.10.1756131580467; 
 Mon, 25 Aug 2025 07:19:40 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGNbEGc6vSmuxNlXjkaTt8AW9GTSwmwcvBVDTfoZyLXBnZ8viZFVcD84MW72ELnbXHYvovRRtL52KWxDSkL6IM=
X-Received: by 2002:a05:6102:5045:b0:4e9:9659:3a5f with SMTP id
 ada2fe7eead31-51d0d3295fcmr3656222137.10.1756131579832; Mon, 25 Aug 2025
 07:19:39 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=DYFyHdjOWneu+dqjJsUp6Ho8hkynq=WzORMk5OSGmRU4Q@mail.gmail.com>
In-Reply-To: <CA+04=DYFyHdjOWneu+dqjJsUp6Ho8hkynq=WzORMk5OSGmRU4Q@mail.gmail.com>
Date: Mon, 25 Aug 2025 08:19:23 -0600
X-Gm-Features: Ac12FXzLbulKxAgqiSPjn3pePYhkxTYi-fAswB4l-D3Bk0sWuWQUUThb1UfnkfU
Message-ID: <CACF7NTiZ=r_BmWOS9VGHbsJU7B53GQLC+vBucF_ac+ympooCUw@mail.gmail.com>
Subject: Re: Doc Improvements - GRUB Stack Protector and NX Support?
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: u3kwI3U1TP8RVG3eqp8WvOzufddrPEOddKeSYm8CA4w_1756131580
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 25 Aug 2025 10:52:37 -0400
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
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============4273940635796477954=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4273940635796477954==
Content-Type: multipart/alternative; boundary="000000000000febc01063d313e4b"

--000000000000febc01063d313e4b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Aug 23, 2025 at 9:36=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> Hello,
>
> I'm taking a pass through updating the GRUB docs prior to the 2.14 and
> wanted to make sure the Security section was as complete as possible.
>
> I had some questions I was wondering if anyone knew -
> 1. I see an option for stack protector during the configure stage, is thi=
s
> officially supported / known to work?
>

my 2 cents: I recently worked on 1 and on strong protection and it seems to
be working fine for UEFI systems. By working I mean the
-fstack-protector-strong gcc flag is there when
--enable-stack-protector=3Dstrong is indicated on the configuration step


> 2. There were some additions to support NX over the last couple years, is
> that officially working / supported - and any special things needed to
> enable it on a supported platform?
> 3. Any other new security topics I should try to cover (recent TPM relate=
d
> improvements already appear to be captured)?
>
>
> Thanks!
> Andrew
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000febc01063d313e4b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Aug 23,=
 2025 at 9:36=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gma=
il.com">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex"><div dir=3D"ltr">Hello,<br><div><br></div><div>I&=
#39;m taking a pass through updating the GRUB docs prior to the 2.14 and wa=
nted to make sure the Security section was as complete as possible.</div><d=
iv><br></div><div>I had some questions I was wondering if anyone knew -</di=
v><div>1. I see an option for stack protector during the configure stage, i=
s this officially supported / known to work?</div></div></blockquote><div><=
br></div><div>my 2 cents: I recently worked on 1 and on strong protection a=
nd it seems to be working fine for UEFI systems. By working I mean the -fst=
ack-protector-strong gcc flag is there when --enable-stack-protector=3Dstro=
ng is indicated on the configuration step</div><div>=C2=A0</div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div>2. There were =
some additions to support NX over the last couple years, is that officially=
 working / supported - and any special things needed to enable it on a supp=
orted platform?</div><div>3. Any other new security topics I should try to =
cover (recent TPM related improvements already appear to be captured)?</div=
><div><br></div><div><br></div><div>Thanks!</div><div>Andrew</div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000febc01063d313e4b--



--===============4273940635796477954==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4273940635796477954==--


