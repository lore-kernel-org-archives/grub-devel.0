Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B925CC27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 10:38:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKFAv-0001pj-EY; Thu, 20 Jun 2024 06:37:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1sKFAt-0001pK-Kx; Thu, 20 Jun 2024 06:37:51 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>)
 id 1sKFAs-0004kJ-1w; Thu, 20 Jun 2024 06:37:51 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-52bc035a7ccso766557e87.2; 
 Thu, 20 Jun 2024 03:37:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718879860; x=1719484660; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=UCjUMQL+FDBympVYLj2eVOzg3xuH9+zFwdR7fKkQjrY=;
 b=gdKqcTBREZxmZhyJI+3EafAdTAjYXxXHtn1JWZKTI6RqfrS+xYqlMzTUVCFWxjzOqu
 HsGC4ecjmIo4AUiTPZs6afx7f3j00TdTJz1i8EUhd5iDxvR2w4h6+XtXCdRDG7YPkYJi
 2YPEuxHAx3q5TzhyTFXAXp2eU8UwudlIfL8wnYuH7c/IHjz21S0mNd20CiDpVlvvoW38
 iH6YsmHQxbThlvVhx4F2B2VqZIb05m/cC+MggBFrKYGZwOhHhZ8SQNMlY58sV2gijKij
 G++90ilWOaljgwUYnU7Hh4sWwBSRWDQcm0m3xuncMhB/h0skQswrFOjWZcHVejnGsMyb
 W+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718879860; x=1719484660;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UCjUMQL+FDBympVYLj2eVOzg3xuH9+zFwdR7fKkQjrY=;
 b=vnqQDZPuc9OWwHQ2YJqyjUKBnHltSDj4PxO+5eSotpJ3k+pGSuFKqN+2YudZyITmke
 EFZwhU22yEUR5mq46Wz9+M5ufmkuX1rT8nlpBCiMiC2ENRMSRLifYfUjFdhokekZp4ff
 HNDXaOUpeau9egPWbbXHYaBoKM5VeO8MqvARKshqmzUdoropLRsl5FPhkIwO0HBMMSsr
 VxsVx8iZx+Nr1DaqDJGlOobkykwIRDm8/FxpjxkLfAan1AS3UMzhEZhqQ99n+YPTn2wn
 wHTNISK1Y2GGuM+QmWrpmDO8HtiU4M01jyO0fa4tP/es4eAgAX43mHhZvJ/8yHVHt+P2
 STYg==
X-Forwarded-Encrypted: i=1;
 AJvYcCWcCABO9FxTxfEohOyUyi/DJXC05OaQaDrCPjdExNiF58r2+UvyRO4Q6dMgDoB7N5678ODESrzYtXayTijKQHsbdYw=
X-Gm-Message-State: AOJu0Ywc4XKrpDiodZ1vkm44Y9o3aA9p6D42ilkuW/9h9Xw1zRM8btJv
 4Y7Qowwxy5sdkjZ55CNGE5L5A12j0hoHgSrS25nAc/+ob5UfdLj9ioWnRGoG5Bid75JNp1E097H
 uLyVqSoPO54CJdTtVhhhDwFBgphE=
X-Google-Smtp-Source: AGHT+IEJcZZ9eMD6pNAf+2DT46uvYS0m9z3JfC0YDnUF8/ECiSqZXHuByrWmoXUKL3VsIEzyi0LYesORTYZ9wQayFL8=
X-Received: by 2002:a2e:a168:0:b0:2ec:4811:e7b with SMTP id
 38308e7fff4ca-2ec48110f6dmr7147941fa.8.1718879859925; Thu, 20 Jun 2024
 03:37:39 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.2999.1717752901.1278.grub-devel@gnu.org>
 <7373f34e49262a459a9efedac77f15b1@imap.linux.ibm.com>
In-Reply-To: <7373f34e49262a459a9efedac77f15b1@imap.linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 20 Jun 2024 13:37:29 +0300
Message-ID: <CAEaD8JO5cLy9dNoa0QHL9zgXcn79wHRrBg69RhBBoBWqSQbLdw@mail.gmail.com>
Subject: Re: [PATCH v3 2/6] ieee1275/powerpc: enables device mapper discovery
To: avnish <avnish@imap.linux.ibm.com>
Cc: grub-devel-request@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Diego Domingos <diegodo@br.ibm.com>, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, The development of GRUB 2 <grub-devel@gnu.org>,
 Avnish Chouhan <avnish@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============7834516941915466267=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7834516941915466267==
Content-Type: multipart/alternative; boundary="000000000000766ae4061b4fe793"

--000000000000766ae4061b4fe793
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Concept of ofpathname is clear: return OF path to a given device or NULL if
none. Returning anything else is a bug even if it ends up helping you
somewhere.

Le jeu. 20 juin 2024, 12:45, avnish <avnish@imap.linux.ibm.com> a =C3=A9cri=
t :

> Hi Vladimir,
>
> We have implemented this code to enable the ieee1275 hint for grub. We
> had scenarios (in SLES) like the disk had PReP partition followed by an
> LVM and, inside this LVM , the boot partition. So, we implemented this
> code to make grub able to generate the hint.


Do you mean search hint? Correct hint for lvm is lvmid/... .

As for restricting to PPC: it solves exactly nothing of concerns.

--000000000000766ae4061b4fe793
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Concept of ofpathname is clear: return OF path to a =
given device or NULL if none. Returning anything else is a bug even if it e=
nds up helping you somewhere.<br><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">Le jeu. 20 juin 2024, 12:45, avnish &lt;<a href=
=3D"mailto:avnish@imap.linux.ibm.com">avnish@imap.linux.ibm.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladimir,<br>
<br>
We have implemented this code to enable the ieee1275 hint for grub. We <br>
had scenarios (in SLES) like the disk had PReP partition followed by an <br=
>
LVM and, inside this LVM , the boot partition. So, we implemented this <br>
code to make grub able to generate the hint.</blockquote></div></div><div d=
ir=3D"auto"><br></div><div dir=3D"auto">Do you mean search hint? Correct hi=
nt for lvm is lvmid/... .</div><div dir=3D"auto"><br></div><div dir=3D"auto=
">As for restricting to PPC: it solves exactly nothing of concerns.</div></=
div>

--000000000000766ae4061b4fe793--


--===============7834516941915466267==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7834516941915466267==--

