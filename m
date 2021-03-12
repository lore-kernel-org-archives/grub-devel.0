Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKm5u-00025D-H5
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 13:01:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKm5i-0001xa-6j
 for grub-devel@gnu.org; Fri, 12 Mar 2021 13:00:54 -0500
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636]:44898)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1lKm5Z-0007ue-IP
 for grub-devel@gnu.org; Fri, 12 Mar 2021 13:00:49 -0500
Received: by mail-ej1-x636.google.com with SMTP id ox4so39387302ejb.11
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 10:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=dx3hBRfDNhjc2SHZo3MCIXSXVyeU4Ahh/Bk5uXRz8pw=;
 b=LLLV4bSWm1cWhYeZ5y3tlerg8896hhcSGESGqaAbGJcCgM0b20yOPuF4hfOusVm4wg
 CXBjFvUy06vxwPyf5IAD0mdR0G2j/sxjh48+BobX1cTvUQ+zXTvWimnWi/2dbsSt7TUL
 1dCwHRqCeAbsyHMsIG4vylE7ha0E1fkN8IzWQEBMvpN5UeAHK7/JVtLsl1y6roNGArI8
 HOqWHK82JLPLqXt8ctt+zHP4RtFcQsJjSfN+PfvIEI2hUAkUXHEy4QlFiQvnFWnAPf+3
 Uy9Aq0iFidEV69XpLjFl54zZAp72dNGFV4AuvvyKo95OpWLjjPtBif2eBtIKCwPh4tli
 oikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=dx3hBRfDNhjc2SHZo3MCIXSXVyeU4Ahh/Bk5uXRz8pw=;
 b=CvfqefHAMt0qVfcsSOwLDNzWzxGIDDVZ3fn0VlTdpiRctx0lSKtmqf1LksqX1ldDI7
 niFHeidvmGp0SL6KuWqAtYMeDciry1LCUK3qhz7LELvO0U1AplWPmvWBYlR/VFt63Rq6
 nUmesAaWnitfyL8bvftKTXO8ctkjKPeQr24m1EuID7s5vkdskqzso6ZoVPbXN3LRDnnV
 gW869DrLCPLZ0AvA70TwGHFXtPU01MqCJt4PoW5UNgtCrpf+dqQRsTlBv7aNuNpxJlzr
 EyBrRIUTxprvVoKDwClvYUmrhMZNG1wXjGfQlEYO5PPAdU6fVx5C9qTkpSKzg+heAVkX
 37MA==
X-Gm-Message-State: AOAM530SJQWGDxtwpT2PAMQDxuzeRLMb4ax0iuo6LapVxOHeb235Rc9Q
 y453LPVFb/vqhkeNOic/wtRImjZ4rw/l7TseBBwP5BOg4EA=
X-Google-Smtp-Source: ABdhPJzzGuF2GYrRTHWooBotIFd7Bq4V8ALxStiOgT0izBJC4TqagBbf6oCvl60J2kHkkyIyuHKZzpxH0xNRpScCqck=
X-Received: by 2002:a17:906:7c48:: with SMTP id
 g8mr10023693ejp.138.1615572031472; 
 Fri, 12 Mar 2021 10:00:31 -0800 (PST)
MIME-Version: 1.0
References: <32eb0b0f-ebc8-4948-20b9-b357eda048fb@canonical.com>
 <CAHD1Q_wKNFKZTr2QNF5ddtK=N_Nt6ANw6iT0O=rrzZa-4h8kkg@mail.gmail.com>
In-Reply-To: <CAHD1Q_wKNFKZTr2QNF5ddtK=N_Nt6ANw6iT0O=rrzZa-4h8kkg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Mar 2021 19:00:18 +0100
Message-ID: <CAEaD8JP7cAyH3NA_eX4njjbL1JNMBgRtxLHbjKYpE8kOb4VG-A@mail.gmail.com>
Subject: Re: i386/biosdisk - int 13h/service 48h response buffer issue?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000b880e05bd5aada4"
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Mar 2021 18:00:59 -0000

--0000000000000b880e05bd5aada4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Most likely the issue is the BIOS giving wrong values. It's interesting
that you get different values from Linux BIOS info but my guess is that
Linux corrects wrong BIOS data by comparing with data reported by native
driver. This being said If like to be proven wrong. I would modify Linux to
save and/or print raw data or gets from BIOS to check this hypothesis

Le ven. 12 mars 2021 =C3=A0 17:18, Guilherme Piccoli <gpiccoli@canonical.co=
m> a
=C3=A9crit :

> Hi GRUB community, do we have any news about this one?
> Appreciate any advice.
>
> Cheers,
>
>
> Guilherme
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000b880e05bd5aada4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Most likely the issue is the BIOS giving wrong value=
s. It&#39;s interesting that you get different values from Linux BIOS info =
but my guess is that Linux corrects wrong BIOS data by comparing with data =
reported by native driver. This being said If like to be proven wrong. I wo=
uld modify Linux to save and/or print raw data or gets from BIOS to check t=
his hypothesis<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"=
gmail_attr">Le ven. 12 mars 2021 =C3=A0 17:18, Guilherme Piccoli &lt;<a hre=
f=3D"mailto:gpiccoli@canonical.com">gpiccoli@canonical.com</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi GRUB community, do w=
e have any news about this one?<br>
Appreciate any advice.<br>
<br>
Cheers,<br>
<br>
<br>
Guilherme<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000b880e05bd5aada4--

