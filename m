Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9003CAC59A
	for <grub-devel@archiver.kernel.org>; Fri, 19 Sep 2025 17:11:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uzedD-0007mL-I6; Fri, 19 Sep 2025 13:10:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uzedA-0007lD-Oi
 for grub-devel@gnu.org; Fri, 19 Sep 2025 13:10:44 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uzed7-0007qq-0w
 for grub-devel@gnu.org; Fri, 19 Sep 2025 13:10:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758301832;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=RGhaXdSyZBq5oLqQtjhlskjXxU8xgeT5R6tyH3cPdp4=;
 b=LtyUwFUpSuIK3NwppzVlfg3IxYa7ff83Of0tJqIuUOv4A08ePLIcyzknYZ3i+6QKlGAOVF
 5Xtj234TV/KwrhEmDIPF2CqeuPeg1rinw4j1fh/UT+L6ilsu9fSqb79oERHPZ/KxX0XByF
 dOdk4G6YQ4BI882ajOsYNuYQdYq+oCs=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-v_E4UAEqPgqOW_85LfWJjw-1; Fri, 19 Sep 2025 13:10:30 -0400
X-MC-Unique: v_E4UAEqPgqOW_85LfWJjw-1
X-Mimecast-MFC-AGG-ID: v_E4UAEqPgqOW_85LfWJjw_1758301830
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-78e30eaca8eso59663306d6.2
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 10:10:30 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758301830; x=1758906630;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=RGhaXdSyZBq5oLqQtjhlskjXxU8xgeT5R6tyH3cPdp4=;
 b=OiCuGxeWIO4Xcn9FL6d5iH/q6XldmLDgDwm9CokT4Ib12f4PXfpCo3rC4wDMb25dHF
 iOPtmaPgq2L2mCXrkWLI5VMlm8TJvuhktyDUGGXrQ5y2RpYKZChAN7g+Uz8Cy833dh+P
 VXVPScJ83KZswovK7fpu5q1lEQXoYSx1lSwCjAEoFFRxMrelKEs8FGZvKEcxknfAd1kA
 cU9lTTjjTD4jqbgvPTLXfBko+lb8UGbFAQOR0mB8pogWyucLeRzWaoj1pUg48yIY3MAg
 D9CqC5fnz8cIoZ7PQgQh2VJtqYL2YTSczuG2SxA28k+W4UFmsor3hKTyk/4MXtWcWDqy
 rhdw==
X-Gm-Message-State: AOJu0Yz0CVghZL+PCiSc4xMQxmgLmKoGIEYg4vd62+QYBK6w0EH+q3nm
 Z0hP6hkVD4zKX5mliA4Mq1qvpSphe8ys6fBtABHbHTLAUwcAoHUxAEo000wbgJn3DchipLtOeoY
 U6gz9CwyOdRp8GBf7tPRkR8ob5XdAyNw0cVWeerxWab+kwHqFc4X67bTOgj9zZO428UIExc1NN9
 RU9bwJlk/SqClR5yu7FygQuJC6w1ugJGfil8kOpQ==
X-Gm-Gg: ASbGncvOs18sASKPZDcWg72f6XjS3JWpINlhx/WjVbXk3svK4w/dWPocNlZX7yQpeOu
 AKMRCxCGuX6BWpyQc9qyg7DCw0PbZrio3+MKoydAeA6Z4mQkElVoyDlXAJyWEU/7rrmTdMY2nW8
 Wwbtwwp4uTBDL5DTGW5R1ep9N6RxSI3kVJkSyL5ANu1l+QBzU69HM=
X-Received: by 2002:ad4:5be4:0:b0:783:aeed:f597 with SMTP id
 6a1803df08f44-7991dfd758emr40765556d6.56.1758301829951; 
 Fri, 19 Sep 2025 10:10:29 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHHqB/b9hYkKTxE5/C0vVZdGJyq+U6RUR7qq5MproMLJCUs9e8PRxynoj34Gi85SaWngf6IS1iy5EbRhVAdhf0=
X-Received: by 2002:ad4:5be4:0:b0:783:aeed:f597 with SMTP id
 6a1803df08f44-7991dfd758emr40765216d6.56.1758301829439; Fri, 19 Sep 2025
 10:10:29 -0700 (PDT)
MIME-Version: 1.0
Date: Fri, 19 Sep 2025 11:10:18 -0600
X-Gm-Features: AS18NWCo1yBqfDseBzuX4FakKs-bIRND-J4MNb7TksfB6Baggh41hGjU1JqAYak
Message-ID: <CACF7NTjPq90Uh=rH2HruU2-Q9yrT6fukPPLa6yH=Jj_qnXPBEw@mail.gmail.com>
Subject: make check: error on erofs_test
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: u4ek7PKxNwClGPakFXesXeJttBzr1YVOtk6Dv9rn2Qk_1758301830
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.105,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============5394095135614443018=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5394095135614443018==
Content-Type: multipart/alternative; boundary="000000000000f3b070063f2a8b67"

--000000000000f3b070063f2a8b67
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I trying to pass all (make) checks on a Fedora f42 VM but I observing this
error (and several more that I will send separately) which is log on the
erofs_test.log after running 'make check'

+ ./grub-fs-tester erofs_compact
1024+0 records in
1024+0 records out
1048576 bytes (1.0 MB, 1.0 MiB) copied, 0.000699316 s, 1.5 GB/s
mkfs.erofs -L "g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81" -Eforce-inode-comp=
act
/tmp/grub-fs-tester.20250919185302726457590.erofs_compact.CG4/erofs_compact=
_512_4096_1_0.img
/tmp/grub-fs-tester.20250919185302726457590.erofs_compact.CG4/master
<E> erofs: invalid volume label
Try 'mkfs.erofs --help' for more information.
mkfs.erofs 1.8.10
FAIL erofs_test (exit status: 1)



which as error indicates, there is something wrong with the label. Label is
not ASCII which is perhaps intended.

Is this a known issue?

--000000000000f3b070063f2a8b67
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I trying to pass all (make) checks on a Fedora f42 VM but =
I observing this error (and several more that I will send separately) which=
 is log on the erofs_test.log after running &#39;make check&#39;<div><br></=
div><blockquote style=3D"margin:0px 0px 0px 40px;border:none;padding:0px"><=
div>+ ./grub-fs-tester erofs_compact</div><div>1024+0 records in</div><div>=
1024+0 records out</div><div>1048576 bytes (1.0 MB, 1.0 MiB) copied, 0.0006=
99316 s, 1.5 GB/s</div><div>mkfs.erofs -L &quot;g;/=C3=A9=D1=82 =F0=AF=A6=
=9B=F0=9F=98=81&quot; -Eforce-inode-compact /tmp/grub-fs-tester.20250919185=
302726457590.erofs_compact.CG4/erofs_compact_512_4096_1_0.img /tmp/grub-fs-=
tester.20250919185302726457590.erofs_compact.CG4/master</div><div>&lt;E&gt;=
 erofs: invalid volume label</div><div>Try &#39;mkfs.erofs --help&#39; for =
more information.</div><div>mkfs.erofs 1.8.10</div><div>FAIL erofs_test (ex=
it status: 1)</div></blockquote><div><br></div><div><br></div><div>which as=
 error indicates, there is something wrong with the label. Label is not ASC=
II which=C2=A0is perhaps intended.=C2=A0</div><div><br></div><div>Is this a=
 known issue?=C2=A0</div></div>

--000000000000f3b070063f2a8b67--



--===============5394095135614443018==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5394095135614443018==--


