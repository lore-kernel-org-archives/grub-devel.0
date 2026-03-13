Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EC15107BCD9
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 20:18:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w18xL-0006lA-JK; Fri, 13 Mar 2026 16:17:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1w17ky-00080B-Q2
 for grub-devel@gnu.org; Fri, 13 Mar 2026 15:01:08 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1w17kt-0003jN-TV
 for grub-devel@gnu.org; Fri, 13 Mar 2026 15:01:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773428461;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=hiLwvjp4KKF/23wemXxzIzXcLA0i6dYfgaoNAprR/00=;
 b=iNDFSECmfdCDPPtoI3WfogJXtva0xR9a8WEh666PBj8JD3jxil/J3HgIYZftFl7TxP4+Qn
 BFXgGRh0R4TY5nMqg5esWhwu8Z18srzn+Z2c17j8X8IMCG269EJ6/lSjyjA4+3dIxigFze
 sP+8m4qVIMlS5TgFHd7uxlEN5wuHwdw=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-161-cr83MIJ3P3OGeA12chzxfw-1; Fri, 13 Mar 2026 14:59:46 -0400
X-MC-Unique: cr83MIJ3P3OGeA12chzxfw-1
X-Mimecast-MFC-AGG-ID: cr83MIJ3P3OGeA12chzxfw_1773428385
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-2be27d4e3e5so948281eec.1
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 11:59:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773428385; x=1774033185;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hiLwvjp4KKF/23wemXxzIzXcLA0i6dYfgaoNAprR/00=;
 b=F7D1UGySs6lKXo4GEBAoxR7LcSLArata2+crV28rGpk1sngmmlMnM6GnE2Rh7uQXJt
 TWBhQ7OfBDXd+W4TZirdvBZ9JKcuE4dCpNdDQICekoxzePhREAk8FTHTOh8sP91wIAIs
 xY1r0kS7LmBYckhTIdyIZefV5ilKYe2DJmxQ4EUJpIFw9eo3ANcpMjba6gAV8unFzpCE
 pkGaigYI9ijyr92tqF67p8wezxUNC0abglScWiSc6F6/ht7I//EWQnD8POJ+4J/KAUWi
 xRN6yFkXz0bssqChrHuKouFkAorarWNqugeFlddnD9y+K+65zqqyjTvgn1J5tWnL4seh
 2RTg==
X-Gm-Message-State: AOJu0Yy3tAuStnhGI1MhvyOrqkPhKwbZgg9R3ITU46lZ4SN5w0X7SDyk
 4L8nhhTNz7QhL6O2FcCUkutsPJzFuI9jTNEazrX3Xj8hVGyMCvy0w1Wc9gqFC2nUxDrhAmDIeqy
 bojBj6lBWIjo61Kl8aMeuSbGwkdOlLnfUGc+8RLqTck3a/neLY8tHuX8ed+zb/w2ZD6/1DvvHge
 hD5OuJdMrpdj8KgmdOeDaVAQoMU8JFOtN+iGvW8AKX
X-Gm-Gg: ATEYQzwv2O/AngKGSxww2hmdFwJltxGtCtjkD7OeBwyRzV8vXRFQW9TXCkhTUvEm34x
 OLHtikiDAoH0FlGChH0/ShHm3oDQl2c8sOZ3pQue8WO3xpGLgCCkVGlDICsZGXOgco2F9iKWHBO
 YunJN5r6xMcNQd/0qbit12BT8SOwaLnChrNLJocB7nkCyomI4PyC94bletToYJYz804q8zykLXJ
 kI+BlnRU0dfAJaE7b7YQ7GmhbRNb1Pk93jCLj901Fj+caDg2jTdBDIBQ716uHC8jA==
X-Received: by 2002:a05:693c:3743:b0:2be:c4a:d31b with SMTP id
 5a478bee46e88-2bea5523f8emr2178413eec.18.1773428385019; 
 Fri, 13 Mar 2026 11:59:45 -0700 (PDT)
X-Received: by 2002:a05:693c:3743:b0:2be:c4a:d31b with SMTP id
 5a478bee46e88-2bea5523f8emr2178402eec.18.1773428384603; Fri, 13 Mar 2026
 11:59:44 -0700 (PDT)
MIME-Version: 1.0
Date: Fri, 13 Mar 2026 19:59:33 +0100
X-Gm-Features: AaiRm53BNHjKo9Q8ye8qqRFsd0FylOiIJU-JadevRkE7UjaoeVAQ67MwJ3gVIfk
Message-ID: <CA+tGYp7ijT6xv_ufj1vcDfjATSnGu9Q9tM+B4SJg9+A1WQbqGg@mail.gmail.com>
Subject: GRUB repository moved to freedesktop
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: M2lwALKQEgxP1ZKv-taBqoxwJw-BFaiPJk-POY4lBAI_1773428385
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 13 Mar 2026 16:17:58 -0400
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>, Daniel Kiper <dkiper@net-space.pl>,
 Leo Sandoval <lsandova@redhat.com>, mate.kukri@canonical.com,
 Michael Chang <mchang@suse.com>, thomas.petazzoni@bootlin.com,
 richard.purdie@linuxfoundation.org, eworm@archlinux.org,
 development@efficientek.com, Pavel Valena <pvalena@redhat.com>
Content-Type: multipart/mixed; boundary="===============0974863722868216139=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0974863722868216139==
Content-Type: multipart/alternative; boundary="000000000000e636eb064cec78cc"

--000000000000e636eb064cec78cc
Content-Type: text/plain; charset="UTF-8"

Dear grub-devel,

As you are all aware, after many years of great work, Daniel Kiper has
stepped
down as the main GRUB maintainer.

With his prior approval, as well as that of the other maintainers, Vladimir
and
Alex, GRUB is moving to freedesktop, where it will benefit from modern
development tools like MRs and CI for every merge request, as well as clear
patch tracking.

You can find the repo at: https://gitlab.freedesktop.org/gnu-grub/grub/ and
the
new main website at: https://gnu-grub.freedesktop.org/ (still a WIP). We
will
update the gnu website, etc., in the coming days.

Leo will be taking over Daniel's technical duties, and Marta will help with
organization, communication, etc. Both of us have added our PGP keys to the
SECURITY file, and are therefore available as security contacts in case a
potential vulnerability is found.

We plan to work closely with GRUB maintainers from other distros as well as
all unaffiliated GRUB enthusiasts. Please reach out with questions, issues,
thoughts, and ideas. :)

Effective immediately, you can open MRs on gitlab instead of sending patches
here. We will continue to monitor this list for about a month, but encourage
all GRUB contributors to use the new workflow instead.

In order to contribute, you will need to have a gitlab account, and you will
additionally need to have your account verified, as described here:
https://gitlab.freedesktop.org/freedesktop/freedesktop/-/wikis/home This is
a
minor inconvenience, but you should get verified quickly.

We will automatically create MRs from patch sets that were already sent to
this
mailing list. If you don't wish to have your prior unmerged contribution
automatically converted, please reply with "I am opting out of automated
patch
processing."

Thank you for your contributions to GRUB so far, and please join us on this
exciting next step!

Leo Sandoval
Marta Lewandowska

--000000000000e636eb064cec78cc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Dear grub-devel,<br><br>As you are all aw=
are, after many years of great work, Daniel Kiper has stepped<br>down as th=
e main GRUB maintainer.<br><br>With his prior approval, as well as that of =
the other maintainers, Vladimir and<br>Alex, GRUB is moving to freedesktop,=
 where it will benefit from modern<br>development tools like MRs and CI for=
 every merge request, as well as clear<br>patch tracking.<br><br>You can fi=
nd the repo at: <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/">h=
ttps://gitlab.freedesktop.org/gnu-grub/grub/</a> and the<br>new main websit=
e at: <a href=3D"https://gnu-grub.freedesktop.org/">https://gnu-grub.freede=
sktop.org/</a> (still a WIP). We will<br>update the gnu website, etc., in t=
he coming days.<br><br>Leo will be taking over Daniel&#39;s technical dutie=
s, and Marta will help with<br>organization, communication, etc. Both of us=
 have added our PGP keys to the<br>SECURITY file, and are therefore availab=
le as security contacts in case a<br>potential vulnerability is found.<br><=
br>We plan to work closely with GRUB maintainers from other distros as well=
 as<br>all unaffiliated GRUB enthusiasts. Please reach out with questions, =
issues,<br>thoughts, and ideas. :)<br><br>Effective immediately, you can op=
en MRs on gitlab instead of sending patches<br>here. We will continue to mo=
nitor this list for about a month, but encourage<br>all GRUB contributors t=
o use the new workflow instead.<br><br>In order to contribute, you will nee=
d to have a gitlab account, and you will<br>additionally need to have your =
account verified, as described here:<br><a href=3D"https://gitlab.freedeskt=
op.org/freedesktop/freedesktop/-/wikis/home">https://gitlab.freedesktop.org=
/freedesktop/freedesktop/-/wikis/home</a> This is a<br>minor inconvenience,=
 but you should get verified quickly.<br><br>We will automatically create M=
Rs from patch sets that were already sent to this<br>mailing list. If you d=
on&#39;t wish to have your prior unmerged contribution<br>automatically con=
verted, please reply with &quot;I am opting out of automated patch<br>proce=
ssing.&quot;<br><br>Thank you for your contributions to GRUB so far, and pl=
ease join us on this<br>exciting next step!<br><br>Leo Sandoval<br>Marta Le=
wandowska</div>
</div>

--000000000000e636eb064cec78cc--



--===============0974863722868216139==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0974863722868216139==--


