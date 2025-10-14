Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9BC9CCD184
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 15:18:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8gmv-0002If-Ku; Tue, 14 Oct 2025 11:18:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v8gmr-0002F4-JV
 for grub-devel@gnu.org; Tue, 14 Oct 2025 11:18:05 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v8gmo-0006VI-MM
 for grub-devel@gnu.org; Tue, 14 Oct 2025 11:18:05 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-639e1e8c8c8so10571091a12.1
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 08:17:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760455078; x=1761059878; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=uidbQfmG7iNAuzwx4iaJ1s6+4nUEcN7IxAeWzLLfsnA=;
 b=WwE2hf4gmcSCvqNcKsqMlX8gJ29iYrNtS5ZHRcMdHmppAswzGIBjDRbGPqOZ3hUB1i
 +R9Cb/TXQtNXVDesyJDRvZMRJAPvaWaFpll3co5PfA+qWqPdT+Zq5+MVrDUqNsIW5Fmp
 prLFQioqcalq4oXAznT/ZCtDO/lN2pl7NfJDpHOImJhaWpd1J/gfbm24R2J6B62nL65F
 Xk//TtlRrfUayUP50gZmkBX8BAzOxaGcdUHkkfsMZsU5RxewDoMVk6pFrFoVXkmPqw5w
 3SY0e5ydyMfTNd3FFtvhMvisO6lbEV+pI3HmXJ12ArdcjoqjQg/Idm1cIHqxCisgzPif
 IujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760455078; x=1761059878;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uidbQfmG7iNAuzwx4iaJ1s6+4nUEcN7IxAeWzLLfsnA=;
 b=sF9Fz41T4SKAVPY89rwFeJbRQIfH9c6xVkfsMaIIGqoJDCNMiNxxRy7vVqm0yneWH6
 ycdp+VXBLo14x8uBg2C+mai02v2PCksYiVRMLIfxd1HLWo4g9enLpjwq1rgcVIN4BksL
 IFfe8z01jhMgkc+MGk3HV9J62GhlKWFe/zshLrrxe1Lf1GZy2jeqppQ4J3HoCSCpq2dD
 VCs1mztU5/sSDkxv4SF+/3g+duilK0BY+13MxNup8UOKX/VnkpWVOILJyyJeHfaGUqKX
 VCov/Ep/hE9+JkQOU/NuwE9IQ/Du6JOsHD7D83g9+5ORX0yaBT+daXANrS2Dh+0pDw5A
 gpLA==
X-Forwarded-Encrypted: i=1;
 AJvYcCWLuD8rH4Ne0dBwVp/fM2MdPiDfgOHZpUXo8U3G+JLRqJSA7MboDRt3Dc7opQFupH1kkKglraHLLc+5@gnu.org
X-Gm-Message-State: AOJu0Yy5EpJarvcSyuqDWIH6UsiSr8Rm8ZgWLcMh7DVHFK3rI31527ge
 xF6MFLLW6Jy09FuzRxBgMRXZbuDmk6jCmRM5Dcf4bzHsHdTFagiH67SV3IutuTpeBTWu9MufBhi
 APt5ohtHrKn1IGF8OE04gbR6V3cc0GNU=
X-Gm-Gg: ASbGncs6FlN5x9k5ljHflKeQYfE8fkh8YnbO8+dxmX2MsRa4GTI19COyAcgQveLEciv
 rqH3AzuItqKCA2UJ0vqXEplrUlk2YeCm+R4eGlFY4gbW7O6ldkbVP2VoiLIvBS8OWMXbr4ERt1B
 DQG+jfCji6Y0omfJwM28ZCr/xuPnxNxTZ3zeQZyzeSfs4EKLbh6BYHwgqazOX/OTMySBeZDh+0c
 K1I77PTOyGTxe+hJd7PA1ov1w==
X-Google-Smtp-Source: AGHT+IFRPIlHUTjp1HQx6tiOseprD7VCXnwovPVFh9TbRNfe2KwjvdWzVn+Quk8HV+PsDnE+OtQ5GXAtkdHAcWAK7Is=
X-Received: by 2002:a17:907:7f0b:b0:b46:31be:e8fe with SMTP id
 a640c23a62f3a-b50aa48c4f0mr2768846966b.11.1760455077625; Tue, 14 Oct 2025
 08:17:57 -0700 (PDT)
MIME-Version: 1.0
References: <20250930022340.146838-1-adhamilt@gmail.com>
 <20251014085926.27196-1-safinaskar@gmail.com>
In-Reply-To: <20251014085926.27196-1-safinaskar@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Tue, 14 Oct 2025 10:17:45 -0500
X-Gm-Features: AS18NWBJpglVvDt1-kn_rKHyaQdFwI5PeQ5_zcKUWVGbvvddtVL90E47OwcJySQ
Message-ID: <CA+04=DaY8DRLGpDTTgQ3sihCC5YuCHbuoDCSGCeAHqP0ttXNPg@mail.gmail.com>
Subject: Re: [PATCH v2 0/1] Correct Video Corruption for EFI Plus Bochs/Cirrus
To: Askar Safin <safinaskar@gmail.com>
Cc: benh@debian.org, bluca@debian.org, daniel.kiper@oracle.com, 
 grub-devel@gnu.org, kibi@debian.org, safinaskar@zohomail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x534.google.com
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
Content-Type: multipart/mixed; boundary="===============3652653857368716247=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3652653857368716247==
Content-Type: multipart/alternative; boundary="0000000000008b84d806411fe322"

--0000000000008b84d806411fe322
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Daniel - can you take a look at this one to see if we can get it pulled in
to help those affected by this issue?

Thanks
Andrew

On Tue, Oct 14, 2025 at 3:59=E2=80=AFAM Askar Safin <safinaskar@gmail.com> =
wrote:

> Andrew Hamilton <adhamilt@gmail.com>:
> > Disable building video_bochs and video_cirrus for EFI x86 platforms
> (i386_efi
>
> Why this patch is not yet applied?
>
> --
> Askar Safin
>

--0000000000008b84d806411fe322
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Daniel - can you take a look at this one to see if we can=
 get it pulled in to help those affected by this issue?</div><div dir=3D"au=
to"><br></div><div dir=3D"auto">Thanks</div><div dir=3D"auto">Andrew</div><=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Tue, Oct 14, 2025 at 3:59=E2=80=AFAM Askar Safin &lt=
;<a href=3D"mailto:safinaskar@gmail.com">safinaskar@gmail.com</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">Andrew Hamilton &lt;<a href=3D"ma=
ilto:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt;:<br>
&gt; Disable building video_bochs and video_cirrus for EFI x86 platforms (i=
386_efi<br>
<br>
Why this patch is not yet applied?<br>
<br>
-- <br>
Askar Safin<br>
</blockquote></div></div>

--0000000000008b84d806411fe322--


--===============3652653857368716247==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3652653857368716247==--

