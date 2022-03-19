Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nVTEF-0008SY-Qj
	for mharc-grub-devel@gnu.org; Sat, 19 Mar 2022 03:10:23 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44210)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nVTEE-0008SL-6R
 for grub-devel@gnu.org; Sat, 19 Mar 2022 03:10:22 -0400
Received: from [2a00:1450:4864:20::633] (port=33739
 helo=mail-ej1-x633.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nVTEC-0003fI-J2
 for grub-devel@gnu.org; Sat, 19 Mar 2022 03:10:21 -0400
Received: by mail-ej1-x633.google.com with SMTP id pv16so20872953ejb.0
 for <grub-devel@gnu.org>; Sat, 19 Mar 2022 00:10:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=ar6a+ShWrKW1CGyxDUzHP2OnwYgbD5dg73rK/YwNi6Q=;
 b=Mn8u2bFIE0d+YC8BZVoXw79cJ2irO9bimV4htlGUFt4/vOsLZfBYzz9H8wJDF5DRLo
 FXzrwHSbzeOUog7wpcRaRVSYNyyWu+BH9ZsDjUE9X7wAyzgwl0DL97qLjP13Sb1dOO4o
 X4g6JxhrfT5A6tDL/bSMxlYcqj1TKyimO27knIDZV7oPj1wUwzCdyuKmgHcKiX3F3DHZ
 z0IUpnWrd4GhKi+eNrQcXfrCunufx27OzctpQVDq+qDHfIEDTXYAB0n7rtUs3GRk9BdQ
 ff/PDgRgxi8ZXBEcXTcm/B2BNTja2TL1k/kqGZO/J8GLmQIrBGhVK0ShALF2Y9YwOVPv
 keMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=ar6a+ShWrKW1CGyxDUzHP2OnwYgbD5dg73rK/YwNi6Q=;
 b=NIH94c61BAqw64K0wcWiDfM4HLQXnckhWDAc4gXAfWnauofbRa3X6byuaaDn7Fst/C
 Wz8aQJQThLy8XSVIBHDKOJRJCjaPx2WBjE3Aj8P/9GSts3G4hW7Mr2G1DeM8vTKQ/N5f
 o2PZowvK3thziI9IZyMDg2TwxV8XOstySI9wUcr57pQ+oN4ghpnyXNgppH2H8ex3Pz2M
 TtF6TD/mHUQVxWa176GtXjLCHEX45HzteTs6L7eOT9+Je84KuRuLyFF+DwiqLWLo82pz
 XEL8AbXEbpZ1kgBsLbCgU2x9yGWfF5pccckHBZ5R6PPkXuVMFdrF5Bu5PplAekpt16pA
 tnlQ==
X-Gm-Message-State: AOAM531aK2EDSqhm4rlvTM0t87/cKSKPtjHeb7IMTZmvwYMbTu/IyYHL
 AkFclsVrIKmuLSacbSz9TokvHx/QHmcIJ2lvrBQ/tQ3J
X-Google-Smtp-Source: ABdhPJxAj0OS7m622kbJUI65DyAneIH1u1p5Rb7fPvCvtNEfk4R78TLQJ2tA8ZGbJV0393C9hnSGwmBd8xQ7XuynqNg=
X-Received: by 2002:a17:906:a057:b0:6cf:2736:ba65 with SMTP id
 bg23-20020a170906a05700b006cf2736ba65mr11959950ejb.171.1647673815407; Sat, 19
 Mar 2022 00:10:15 -0700 (PDT)
MIME-Version: 1.0
References: <cb7ea388-f753-9c1d-ed1c-d89224e5f3e4@unive.it>
In-Reply-To: <cb7ea388-f753-9c1d-ed1c-d89224e5f3e4@unive.it>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 19 Mar 2022 08:10:01 +0100
Message-ID: <CAEaD8JP3_s_Ew0kMqV9=vk4R+RT9R1Q2RfH6ZuvEbdwsBFZRgw@mail.gmail.com>
Subject: Re: Sorry to bother you
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::633
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x633.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sat, 19 Mar 2022 07:10:22 -0000

Just set all the computers to network boot and then PXE-booted GRUB
can chainload into an OS installed on the computer

On Sat, Mar 19, 2022 at 6:56 AM filippo.portera
<filippo.portera@unive.it> wrote:
>
> Hello,
>
> I'm writing form the Universit=C3=A0 degli Studi "Ca' Foscari" di Venezia=
,
> Italy.
>
> We have this issue:
>
> 74 PCs with dual boot (Windows 10, and Ubuntu 18.04 LTS), with Windows
> 10 as the default boot option.
>
> We would like to centralize the O.S. boot option selection process for
> the whole 74 PCs.
>
> Do you think it would be possible to have the Grub2 software (that I
> think is installed near the MBR),
>
> to query a TCP/IP socket in order to decide which operating system it
> chooses to boot?
>
> Many thanks,
>
> filippo portera
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

