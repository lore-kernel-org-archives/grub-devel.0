Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFE60CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 13:08:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4J2p-0001OH-4U; Thu, 02 Oct 2025 09:08:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@vasilevsky.ca>)
 id 1v4J2f-0001Ic-Bb
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:08:17 -0400
Received: from sender4-op-o12.zoho.com ([136.143.188.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@vasilevsky.ca>)
 id 1v4J2U-00077E-UA
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:08:16 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1759410471; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=JP7AUW05mQSyEg2wVKRsz6vH0aYywfbHt1bWJGzasakFzcIx0ZduINQsnu8oMY9Bo+ZRuRIQs+xp5FsieTfz4jRJOG2o1H30HK/2bBypHqKJqXFpXacgAXiFavbl4lSnu37/vdkA2RlaKv2fgzh4oe00aSLHsdPoCRfS48uT0fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1759410471;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=0vlX89RVicAe0FUzHY70heITkVXnj9YB7qLBYX/ww0I=; 
 b=Rz0D/TT9CZqCdMQxYcq9mRKYnVS7nPbsY1V8NY3qebQKkOh5VfTl53Mb3/uj8vp2GysHgaSrasC6bDCaxWvyCuCBHTfUdMYQfhFN48L7QDTpNGxTCZjb5yB6Szjq1Ut3VaCN24cAxSqMTH//9PEuZyDHP4hFyd1OxMmJHzsIri0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=vasilevsky.ca;
 spf=pass  smtp.mailfrom=dave@vasilevsky.ca;
 dmarc=pass header.from=<dave@vasilevsky.ca>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1759410471; 
 s=zoho; d=vasilevsky.ca; i=dave@vasilevsky.ca;
 h=MIME-Version:References:In-Reply-To:From:From:Date:Date:Message-ID:Subject:Subject:To:To:Cc:Cc:Content-Type:Message-Id:Reply-To;
 bh=0vlX89RVicAe0FUzHY70heITkVXnj9YB7qLBYX/ww0I=;
 b=iNAvaL5x+y/8zSN40RttxiEJ7IR443tWULfYs1685IOwLeOQthKm1TiwhQcfhuo2
 a2ceCTHIZ65z9moJaTHEIr5YKSQOTkG6pTkVLfHJ1wA+VopT/2PGywRl5ltc/9vkJyR
 R5e1riFKx8eBECfrKmb61EkEwh6rTkFHAxJ49FQM=
Received: by mx.zohomail.com with SMTPS id 1759410469030795.9721928589413;
 Thu, 2 Oct 2025 06:07:49 -0700 (PDT)
Received: by mail-oo1-f44.google.com with SMTP id
 006d021491bc7-64b8b6cc06bso172925eaf.2
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 06:07:48 -0700 (PDT)
X-Gm-Message-State: AOJu0YxbCSFoUTaouUn82Pz6qtfIO0ZGdl9ONmZGjhBtEX1w38HP6DK4
 dp973WL0Q3BuNdSQ1dRnSRLIcnFzZwlxB205d29GBiNQObAFijOxMEnj5qGs2QmR2ylQ1Uq/dYi
 jBEKomuHO07x8jPfb+De0S00JuXHU6EA=
X-Google-Smtp-Source: AGHT+IGXwJ4z95PoI1/LRHSZ1NyMvAmI60h+C9WdlqrTT43/o8oVGNONohw736KE42NpTuL3vvBgDE3pkGrY4ALKXe0=
X-Received: by 2002:a05:6820:4082:b0:64d:a624:9467 with SMTP id
 006d021491bc7-64da624c726mr2247106eaf.1.1759410468082; Thu, 02 Oct 2025
 06:07:48 -0700 (PDT)
MIME-Version: 1.0
References: <20251001210349.802717-1-dave@vasilevsky.ca>
 <20251002122122.3anl7k777cxvip34@tomti.i.net-space.pl>
In-Reply-To: <20251002122122.3anl7k777cxvip34@tomti.i.net-space.pl>
From: Dave Vasilevsky <dave@vasilevsky.ca>
Date: Thu, 2 Oct 2025 09:07:21 -0400
X-Gmail-Original-Message-ID: <CAAoseZRh3nJ0hmjeXB7r7R3gTYsqEKROVJcE+4B9v08LHFMCwA@mail.gmail.com>
X-Gm-Features: AS18NWB3mk05B4sRqIVYDchIGZ9nxh44fZkk57r7704wNbkyqVANE6issp6jkIo
Message-ID: <CAAoseZRh3nJ0hmjeXB7r7R3gTYsqEKROVJcE+4B9v08LHFMCwA@mail.gmail.com>
Subject: Re: [PATCH] hfsplus: Allow reading files created by Mac OS 9
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
X-ZohoMailClient: External
Received-SPF: pass client-ip=136.143.188.12; envelope-from=dave@vasilevsky.ca;
 helo=sender4-op-o12.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============7769107508781609399=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7769107508781609399==
Content-Type: multipart/alternative; boundary="000000000000f6dd2206402cabb0"

--000000000000f6dd2206402cabb0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes that's perfect, please add the SOB. Thank you!

Dave

On Thu, Oct 2, 2025 at 8:21=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl> w=
rote:

> On Wed, Oct 01, 2025 at 05:03:48PM -0400, Dave Vasilevsky wrote:
> > The `permissions` field of hfsplus files is only used by Mac OS X. This
> > causes Grub to skip reading files created by Mac OS 9, since their
> > file mode is read as unknown. Instead, assume files with zero mode
> > are regular files.
> >
> > From Technote 1150: "The traditional Mac OS implementation of HFS Plus
> > does not use the permissions field. Files created by traditional Mac OS
> > have the entire field set to 0."
>
> Except missing SOB patch LGTM. I can add Signed-off-by on your behalf if
> you are OK with it.
>
> Daniel
>

--000000000000f6dd2206402cabb0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Yes that&#39;s perfect, please add the SOB. Thank you=
!</div><div><br></div><div>Dave</div></div><br><div class=3D"gmail_quote gm=
ail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Oct 2, 2=
025 at 8:21=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.=
pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">On Wed, Oct 01, 2025 at 05:03:48PM -0400, Dave Vasil=
evsky wrote:<br>
&gt; The `permissions` field of hfsplus files is only used by Mac OS X. Thi=
s<br>
&gt; causes Grub to skip reading files created by Mac OS 9, since their<br>
&gt; file mode is read as unknown. Instead, assume files with zero mode<br>
&gt; are regular files.<br>
&gt;<br>
&gt; From Technote 1150: &quot;The traditional Mac OS implementation of HFS=
 Plus<br>
&gt; does not use the permissions field. Files created by traditional Mac O=
S<br>
&gt; have the entire field set to 0.&quot;<br>
<br>
Except missing SOB patch LGTM. I can add Signed-off-by on your behalf if<br=
>
you are OK with it.<br>
<br>
Daniel<br>
</blockquote></div>

--000000000000f6dd2206402cabb0--


--===============7769107508781609399==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7769107508781609399==--

