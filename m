Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qCJuU-00078E-UQ
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2023 08:59:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCGCG-0000aB-El
 for grub-devel@gnu.org; Thu, 22 Jun 2023 05:01:44 -0400
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qCGCE-0006kW-QX
 for grub-devel@gnu.org; Thu, 22 Jun 2023 05:01:44 -0400
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-1a2cc92f12aso1960438fac.0
 for <grub-devel@gnu.org>; Thu, 22 Jun 2023 02:01:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1687424501; x=1690016501;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=WDYdZrnMJC5EU3oU/u8Pz0n5GPqBVHKelhkptpi/N6s=;
 b=isffAToAa47/4cyWkhW4Xig1GiY4ZGn2IVP8r9L8mYcO9Qc6zaecD6fqjPhEDsQrgm
 If32qdEfCzs0PvEBZ55ql9CyEDvUPnu+fS32zXYSDe1Dk+truOtpjXMEgHTE0rA1CtKa
 tVaCZNL6zbj9bnZwV+jhHiVYzpwtjmqUMi3ZkukyAMH/+j1vYBByhBFeS/TUJWF/BH18
 nOALcRaAclTxxr7HrmW0Cxh5MhSjtjyeaHD4x6znASakU1ZncA32feM9Xy4uyX19/xV4
 K/IdI6bMC/l+bMS5pzWVmc382U9XZ5pcbf2djbr3ZjsUFh1Fmgl1FwWCY2jxhn09nxk1
 nxoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687424501; x=1690016501;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WDYdZrnMJC5EU3oU/u8Pz0n5GPqBVHKelhkptpi/N6s=;
 b=LVuzw/hKw+rGekf2DTXjuKnXywPK8DP4FfNGAFi2tzUAquZTRAJ37yQovX8rcB08dd
 LFe04ddiGAe96Un8/yFHfIbOyojbIQiOxI9T3LLlhP2OBc7+dHtN71L2ZbU3FhQBUI5n
 tfep4wW5/0VwGfcxpWzygJwN20OPBJvWn2wfYs9R77OI4mVLew6TUpMnKHEuSxOYzKgg
 4acwxpIG3Gse8iS/HIQFcknGFQlUPBwVBTLkK5j1tDPN3EjBy4yzxD6XTJLYrTMRlhpx
 5gfC5pekWaLYKUGsba6SShRLVqW5r+2ZyFq4prLitWO5ZcyBpwFVtkhQtGgifoi71mgk
 NVHQ==
X-Gm-Message-State: AC+VfDy/s9yDoRfHzmh6pKxWud7MXNDT2nqoYrbTwc7k9C9fMam+SS6v
 wAw2q00ljgr2KYj+HKy7fQBtFk2AeZJxwgyAucgLYuH08ws=
X-Google-Smtp-Source: ACHHUZ5BR9dDDMYlLT9Y8T4GhkjPj5QmjXAxv9qheCVX36UiLRbMKCLFfZt1xtr5R0EB4JDgmlXzvg/0mTL9w2/fQfc=
X-Received: by 2002:aca:bdc6:0:b0:39a:aa9d:916 with SMTP id
 n189-20020acabdc6000000b0039aaa9d0916mr12559817oif.4.1687424501397; Thu, 22
 Jun 2023 02:01:41 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
In-Reply-To: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Date: Thu, 22 Jun 2023 11:01:29 +0200
Message-ID: <CAHfPjO8Lenvw9OmHQWVfT9BQei2GqJn8z0WH+nN28rWC+kgduA@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="000000000000fdc19505feb4210e"
Received-SPF: pass client-ip=2001:4860:4864:20::36;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-oa1-x36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 22 Jun 2023 08:59:34 -0400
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
X-List-Received-Date: Thu, 22 Jun 2023 09:01:44 -0000

--000000000000fdc19505feb4210e
Content-Type: text/plain; charset="UTF-8"

Hi,
further debugged it, it appears to be the patchset from Ard to cause this
bad shim verification breakage.
greetings
tpowa

-- 
Tobias Powalowski
Arch Linux Developer & Package Maintainer (tpowa)
https://www.archlinux.org <http://www.archlinux.org>
tpowa@archlinux.org
Archboot Developer
https://archboot.com

--000000000000fdc19505feb4210e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div>Hi,<div>further debugged it, it=
 appears to be the patchset from Ard to cause this bad shim verification br=
eakage.</div><div>greetings</div><div>tpowa<br><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr"><br></div></div><span class=3D"gmail_s=
ignature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature"><=
div dir=3D"ltr">Tobias Powalowski<div>Arch Linux Developer &amp; Package Ma=
intainer (tpowa)</div><div><a href=3D"http://www.archlinux.org" target=3D"_=
blank">https://www.archlinux.org</a></div><div><a href=3D"mailto:tpowa@arch=
linux.org" target=3D"_blank">tpowa@archlinux.org</a></div><div>Archboot Dev=
eloper</div><div><a href=3D"https://archboot.com" target=3D"_blank">https:/=
/archboot.com</a></div><div><br></div><div><br></div></div></div></div></di=
v>

--000000000000fdc19505feb4210e--

