Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16367E6FE53
	for <grub-devel@archiver.kernel.org>; Sat,  7 Sep 2024 07:52:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smqED-0000cu-EX; Sat, 07 Sep 2024 03:51:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smqEB-0000cZ-NE
 for grub-devel@gnu.org; Sat, 07 Sep 2024 03:51:27 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1smqE9-00010G-R3
 for grub-devel@gnu.org; Sat, 07 Sep 2024 03:51:27 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2f75aaaade6so4206341fa.1
 for <grub-devel@gnu.org>; Sat, 07 Sep 2024 00:51:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725695483; x=1726300283; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CyQ3WRqbB8nkvh+tgQfz7paktX2qZ1Qq0HU2SX6TnL0=;
 b=JBg76UvAuCOq/tksIP5jOmaSRwMixSfFCMXrZZviGtFFz85Qz6C49Ihe6OQgkuqcFr
 dxR9qE3m+utkVdkNI0Y/BYwiuM4KKdOMTOiKBugJpB0yZ5BxBliNfpxasGuDweihUhJC
 F4NNroVU9lTSJdShO9k6gCsjRCcZlCJTv5ofN/bLXUXniwUv2MBhsHfRjfhGvRqgu6uo
 6HF8/nL0vi0NA/cQ27EZElzFU94kXg50zN+wsooMbdaMnpy78Lgs+546AsrV03DvmQ/j
 IqPeaGJtajNzfHR+kQWNOHNwW2wtF+h42ec1E2ZoBcKp72CD1KVInnLHwNAiZw7lQOB2
 hRQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725695483; x=1726300283;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CyQ3WRqbB8nkvh+tgQfz7paktX2qZ1Qq0HU2SX6TnL0=;
 b=XLOeA3rq+6np+5t4gHR3rcMwKkDGM/lLp+Hmc7uZsg1rv3KQ//Ws4jHbYdgjgz15NX
 U8by+4QD2nwxasfigSyHfwLPLpmfkzQKWYy36gZkwWY4jIBhCpKUN1x4fxyGv/Sskcfz
 bY+GYBBtUSdkHxEpqj/LA3yfrRHKR8FDsmFGFVrUvRt/45CRypTvQedwFUjySvaaHP1T
 RHT4Pqpx/I3BlJ+q4r/5DFxSqzqCKN0e/8BpDTszcHV21/h0A9yOgbF/QHqsy45tIEC+
 FpXP/EOcWYIGEhbNkMtx0KQRNA5sQRg+lves9shxfQP8VCyLIa/Uu3PMQKVLzUNZzR3J
 0UfA==
X-Gm-Message-State: AOJu0Yy7Sc+7t+1ithE44keuF98WfY83icyHN58/fmHptLZEqlh7oDML
 t6jjQoOg8ba9BQxW+6VVoO0Jc0vpLJGmhFkmgb5ee6j9uizAVF/Lo6zK0VrxPoVA4ZCalqDZQuS
 UH3gh1F6+fMwVjK+2fL9JfhaRj9VimE+urWo=
X-Google-Smtp-Source: AGHT+IGvfujR2JF9Js/WKd1gjX2i7h0Alftqp/q6UCaZL9WsEXm+dnDED91XVxPmRLegYkpoXlN/9wwTHvKHYoXyJZI=
X-Received: by 2002:a05:6512:4028:b0:52c:d905:9645 with SMTP id
 2adb3069b0e04-536587aaf0cmr3201128e87.13.1725695482587; Sat, 07 Sep 2024
 00:51:22 -0700 (PDT)
MIME-Version: 1.0
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
In-Reply-To: <85fba0d5-de51-4736-9252-13576664cbc2@plouf.fr.eu.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 7 Sep 2024 10:51:13 +0300
Message-ID: <CAEaD8JMRaTUKxZjNrABQz-DtOxHPpA+5hAco-N0UC12itXe5MQ@mail.gmail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============1632351910907055394=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1632351910907055394==
Content-Type: multipart/alternative; boundary="0000000000003af131062182cae5"

--0000000000003af131062182cae5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 7 sept. 2024, 00:51, Pascal Hambourg <pascal@plouf.fr.eu.org> a
=C3=A9crit :

> On 06/09/2024 at 15:15, Askar Safin wrote:
> >
> > While testing this script I noticed this: if I boot from disk (i. e.
> > using "-drive" Qemu option), then "grub.cfg" is read from ESP, i. e.
> > FAT. But if I boot from CD (i. e. using "-cdrom" Qemu option), then
> > "grub.cfg" is read from main .iso partition, i. e. iso9660. I don't kno=
w
> > whether this is expected behavior or just a bug.
>
It's intended. ESP in El Torito is just an artifact of the spec. We always
use entire iso9660 to store our files on all the platforms

>
> I do not know either, but it matches my previous observation. When
> booting from a EFI partition on a regular disk, then $root is set to the
> EFI partition (hdX,Y). When booting from a EFI El Torito image on a CD,
> then $root is set to the whole CD (cdX), and the El Torito image is not
> visible.
>
> > FAT is case insensitive from GRUB point of view. But iso9660 is case
> > sensitive. So, the file (in case of CD boot) must be named exactly
> > /EFI/debian/grub.cfg. Name /efi/debian/grub.cfg will not work,
> I faced a similar issue when trying to use $cmdpath instead of the
> hardcoded prefix /EFI/debian; the case in $cmdpath is variable and
> depends on the UEFI firmware and boot method (from EFI boot entry,
> select boot device, select EFI file). I have seen "/EFI/BOOT" most often
> but also "/EFI/Boot" and "/efi/boot".
>
> On 06/09/2024 at 20:09, Thomas Schmitt wrote:
> >
> > I can confirm that many distro ISOs have a copy of the file tree of the=
ir
> > EFI system partition as file tree "/EFI/boot" in the ISO 9660 filesyste=
m.
> > Nobody seems to complain about the mixed case.
> > This copy normally plays no role in booting
>
> It plays a role in Debian ISOhybrid images when booting from CD with a
> monolithic signed GRUB image which fetches an early grub.cfg in the EFI
> partition, because GRUB does not see the El Torito image and can read
> the early grub.cfg only from the ISO 9660 filesystem.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000003af131062182cae5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le sam. 7 sept. 2024, 00:51, Pascal Hambourg &lt;<a hr=
ef=3D"mailto:pascal@plouf.fr.eu.org">pascal@plouf.fr.eu.org</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 06/09/2024 at 15:=
15, Askar Safin wrote:<br>
&gt; <br>
&gt; While testing this script I noticed this: if I boot from disk (i. e.<b=
r>
&gt; using &quot;-drive&quot; Qemu option), then &quot;grub.cfg&quot; is re=
ad from ESP, i. e.<br>
&gt; FAT. But if I boot from CD (i. e. using &quot;-cdrom&quot; Qemu option=
), then<br>
&gt; &quot;grub.cfg&quot; is read from main .iso partition, i. e. iso9660. =
I don&#39;t know<br>
&gt; whether this is expected behavior or just a bug.<br></blockquote></div=
></div><div dir=3D"auto">It&#39;s intended. ESP in El Torito is just an art=
ifact of the spec. We always use entire iso9660 to store our files on all t=
he platforms=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">
<br>
I do not know either, but it matches my previous observation. When <br>
booting from a EFI partition on a regular disk, then $root is set to the <b=
r>
EFI partition (hdX,Y). When booting from a EFI El Torito image on a CD, <br=
>
then $root is set to the whole CD (cdX), and the El Torito image is not <br=
>
visible.<br>
<br>
&gt; FAT is case insensitive from GRUB point of view. But iso9660 is case<b=
r>
&gt; sensitive. So, the file (in case of CD boot) must be named exactly<br>
&gt; /EFI/debian/grub.cfg. Name /efi/debian/grub.cfg will not work,<br>
I faced a similar issue when trying to use $cmdpath instead of the <br>
hardcoded prefix /EFI/debian; the case in $cmdpath is variable and <br>
depends on the UEFI firmware and boot method (from EFI boot entry, <br>
select boot device, select EFI file). I have seen &quot;/EFI/BOOT&quot; mos=
t often <br>
but also &quot;/EFI/Boot&quot; and &quot;/efi/boot&quot;.<br>
<br>
On 06/09/2024 at 20:09, Thomas Schmitt wrote:<br>
&gt;<br>
&gt; I can confirm that many distro ISOs have a copy of the file tree of th=
eir<br>
&gt; EFI system partition as file tree &quot;/EFI/boot&quot; in the ISO 966=
0 filesystem.<br>
&gt; Nobody seems to complain about the mixed case.<br>
&gt; This copy normally plays no role in booting<br>
<br>
It plays a role in Debian ISOhybrid images when booting from CD with a <br>
monolithic signed GRUB image which fetches an early grub.cfg in the EFI <br=
>
partition, because GRUB does not see the El Torito image and can read <br>
the early grub.cfg only from the ISO 9660 filesystem.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000003af131062182cae5--


--===============1632351910907055394==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1632351910907055394==--

