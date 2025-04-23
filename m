Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC5B6C369CB
	for <grub-devel@archiver.kernel.org>; Wed, 23 Apr 2025 15:12:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7blc-0004eJ-8h; Wed, 23 Apr 2025 11:12:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7blZ-0004dt-Om
 for grub-devel@gnu.org; Wed, 23 Apr 2025 11:12:01 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7blW-0008Fw-8c
 for grub-devel@gnu.org; Wed, 23 Apr 2025 11:12:01 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-310447fe59aso209261fa.0
 for <grub-devel@gnu.org>; Wed, 23 Apr 2025 08:11:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745421116; x=1746025916; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=sUavCpng6maLV6t3sCeN8d/B1AVOnXD19VvTB0z4Hkw=;
 b=DSdm6AJ7BV/Hee7EjIrzAw0d5sbtxAlsLRF4etxnOh/Eq2cQxgdbCaudKm5UpPMlJ9
 n9m62WT09Eey3sTcAT7lYsKC/2nts74bJoSQ2MqAFG37MQCnLSdnqIs9XHSp+fBHEZ2B
 w/9rxKVa1aJfTv/mGQipXw96R6PtSzP1K7u1pEG2TwKP6VSNfVgyFjoz/FVrjLrdzBXI
 n/NutW6eBq5llS7bGzjCynzoXHQ3B7ReaTpnlUAUt1zGWP/IrHJ7V90ec+AhwdWCgITC
 SvAjxUEX6jttRFsS+Da6hFxYAmKpUibqPNx9AKrf+4jaJPWg4i90v+65ztN3U1qoy1C3
 M9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745421116; x=1746025916;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=sUavCpng6maLV6t3sCeN8d/B1AVOnXD19VvTB0z4Hkw=;
 b=lt0kUmIQh6osXYV8Wr6FAjcza/odnhkYBxkdw054NkQ8+rmKa5sUaVaBTwzHotecbl
 LsINecGnT4Z4umzA/dUPiYgD6si389Q7F6swalEzAkN39T703cZJbTD5wG0EUmTGqg0g
 mvThtbdIRtiPCgnYHcpAj24Mz82SGiDlHJRu7nqcx+ig+vrM/FruaFjBbvSMF2Lsdflb
 +oTlvKi3ESzwIeaRFbiwZ9CFFP7wB35t5GkYeps0k6IqcLcsW+xTuzbNzJJ6W6rPqU8u
 MRc5UMdp+aj7hpHM3rig4dIdjORg0ZWklMpkIVRrhGUcWWhonV1GsLiBv0f64RdlDlXL
 mKXg==
X-Gm-Message-State: AOJu0YwhD+8LsHS4P7suRSyQf3Qz6fapIqOhpbUUKsUXTj84eVLyV3sy
 +CmvsoRSJJSR8Y8Bw7AtGkZIpZU65u99BzVlrKsyzhXFjpNTQM6bZ3G9bdAqAFNkaBM9m3s8x6U
 1CD1XeWsgXRqUXKju3r2BlCbH+5vYy7QC
X-Gm-Gg: ASbGncuvDwMArNWjGIDYhME+ikU+RMJKkXlNbzxgON3CjRpTx1h/5JLxxMJZidCvLLl
 Dmj/pVKHyr2ZFVR0fYAMu6HDhkxoURHxSlxal/titvG4jBrs3pCV1sVdjjDNkgr4pjFpFLaGm6v
 W6LstD61EvMaZLH7hArL78nj4=
X-Google-Smtp-Source: AGHT+IFv2/B3WjsNiNmPCifV1HjRT4dZeFwUWf9Ftyn9pCIzpoERO/9clrJCLXQhDyI7f2pM2pqqTvvsqem3E20bpVI=
X-Received: by 2002:a05:651c:514:b0:30b:d562:c154 with SMTP id
 38308e7fff4ca-31090504201mr68797531fa.19.1745421115794; Wed, 23 Apr 2025
 08:11:55 -0700 (PDT)
MIME-Version: 1.0
References: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
In-Reply-To: <CAAHNG4aqXF4G6i7KiXeg9K+3dHe77wHX6oLJWk1y2htWGJio8g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Apr 2025 18:11:46 +0300
X-Gm-Features: ATxdqUFCPFfiLQgNwRSz9UUHFqqgrgYV957us75H_j1Ba3eIRX4Rmx7REG7zOoM
Message-ID: <CAEaD8JMoZn3osttQOvaN=ix8dG9ZYP9BFWgyuAa1mvOQyEcWEA@mail.gmail.com>
Subject: Re: Testing for specific PCI devices
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22c;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1412565592921295461=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1412565592921295461==
Content-Type: multipart/alternative; boundary="000000000000972be90633738575"

--000000000000972be90633738575
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello. Such a functionality would be beneficial for GRUB. For more details
I'd have to see at least the proposed interface if not the actual patches

Regards
Vladimir 'phcoder' Serbinenko

Le mer. 23 avr. 2025, 11:56, Yair Yarom <irush@cs.huji.ac.il> a =C3=A9crit =
:

> Hi,
>
> We have a netboot environment, and for some machines we need to add
> different kernel parameters (or different initrd) according to specific
> devices - usually network devices, iommu, etc. things that cannot be tune=
d
> after the kernel is up.
>
> For this we developed a 'testpci' grub command that can be used as an 'if=
'
> condition test. Is this of any interest to the community? I'm not sure
> what's the proper method for sending such ideas/patches.
>
> Regards,
>     Yair.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000972be90633738575
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hello. Such a functionality would be beneficial for =
GRUB. For more details I&#39;d have to see at least the proposed interface =
if not the actual patches</div><div><br></div><div data-smartmail=3D"gmail_=
signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div>=
<br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">Le mer. 23 avr. 2025, 11:56, Yair Yarom &lt;<a href=3D"mail=
to:irush@cs.huji.ac.il">irush@cs.huji.ac.il</a>&gt; a =C3=A9crit=C2=A0:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div>Hi,</div><div><b=
r></div><div>We have a netboot environment, and for some machines we need t=
o add different kernel parameters (or different initrd) according to specif=
ic devices - usually network devices, iommu, etc. things that cannot be tun=
ed after the kernel is up.<br></div><div><br></div><div>For this we develop=
ed a &#39;testpci&#39; grub command that can be used as an &#39;if&#39; con=
dition test. Is this of any interest to the community? I&#39;m not sure wha=
t&#39;s the proper method for sending such ideas/patches.</div><div><br></d=
iv><div>Regards,</div><div>=C2=A0=C2=A0=C2=A0 Yair.</div><div><br></div><br=
></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000972be90633738575--


--===============1412565592921295461==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1412565592921295461==--

