Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHQSx-0003Ol-Su
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 11:00:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHQSu-0003Ng-70
 for grub-devel@gnu.org; Thu, 06 Jul 2023 11:00:17 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHQSm-0003Sx-C6
 for grub-devel@gnu.org; Thu, 06 Jul 2023 11:00:11 -0400
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-991f9148334so21000466b.1
 for <grub-devel@gnu.org>; Thu, 06 Jul 2023 08:00:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1688655605; x=1691247605;
 h=in-reply-to:from:references:cc:to:content-language:subject
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GR01dHnq8OBcERMNgue5bnM2WFB+6xeH9n0j9AmTmfQ=;
 b=UG/jR5GaaYhJbz0lDEyIM1pARNWcpkoPp5tGWC2TNaTjQC/YpAlNmii+mK6ms4y0pu
 v+IMLeUOnsL1QlqBELKo3TQWOzSSi2XsPs2gSlkfVF1Raf8SklXodaZLFjsdjf45KrPu
 XFbGpH0ohOgzbqbgMRzvaE0SdZXUq9ALPy6k2Q1zjQICxJwq0febRKqI6AtY5bdamZcu
 ushWOjp7uUxmdlvOHLI9hTAGvubVhsmUtwXw8ZL9pDW4WiEGhRyZrShAuhfq29T4PcJu
 kExeng4+qSs5JwFGFDnj1sGyEl5wNv0i5NgZhR5TNc5L6nw6tytWL1WnW2PWIL+E2PeH
 hKWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688655605; x=1691247605;
 h=in-reply-to:from:references:cc:to:content-language:subject
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=GR01dHnq8OBcERMNgue5bnM2WFB+6xeH9n0j9AmTmfQ=;
 b=aHRGzaZr0b2nkttWJRb/SEtA5cpuKdoBWZGqQYV31lvaTETsh7CfhmY4XDtUw/5mOa
 5zqKaT7ZmsuBePE+uGMCZppekBrs38IdkmLVmNC8gYx9W8r4cpm6ZT1Ntw3k0aGcmScy
 fCM6YC70jFaq7FIi0vwHvYI1u+W3jeoVH8fQtT+Q5m8VVeKT4KOsrMOsb5V3uc8yr2IC
 JaZFCo11A5xx0jfNYxCVbVeCdSGDqvBkgjHK1/jNTKe0moI2T6W18ImUClzSrlMMur7f
 n9eZDVOjca+L2EwnQ4uZZddny8FXb6kWLTtkGn1vzcEAPAenBCenb/OrhkTYiSTYdXKX
 /fAg==
X-Gm-Message-State: ABy/qLYjmf1pJkxbp5qGYC7hcirNth01sgM/ybe5Zary1LbDO5dG91yo
 3fyEjYHHwLOxwBH5eFJ095vah7IXjtbnMq51
X-Google-Smtp-Source: APBJJlHiV/oFx3mTuiITxoCjX/r3meQVV+mJJeARms4mItgNvWZ/dkTURtT7m7bLZQNVp/rvtEQm+g==
X-Received: by 2002:a17:906:1da:b0:988:c8bb:e3ac with SMTP id
 26-20020a17090601da00b00988c8bbe3acmr1552621ejj.7.1688655605076; 
 Thu, 06 Jul 2023 08:00:05 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 cf18-20020a170906b2d200b00991481e7c53sm898784ejb.206.2023.07.06.08.00.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 06 Jul 2023 08:00:04 -0700 (PDT)
Content-Type: multipart/alternative;
 boundary="------------h6OTX7NjyMwrl099mx8Isndf"
Message-ID: <f27e9862-96b6-4bc8-fd86-d665ad8203d8@googlemail.com>
Date: Thu, 6 Jul 2023 17:00:03 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.12.0
Subject: Re: Next Arch Linux shim_lock error with latest grub.git
Content-Language: en-US, de-DE
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <9275ee01-b369-82db-0cbb-c76e8d8d7005@googlemail.com>
 <20230706135320.xpp63vlo5msbidaq@tomti.i.net-space.pl>
 <a88e69aa-6742-85e3-6596-666a7524bae6@googlemail.com>
 <20230706144911.lbmaoozufdlvwhry@tomti.i.net-space.pl>
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
In-Reply-To: <20230706144911.lbmaoozufdlvwhry@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-0.091, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 06 Jul 2023 15:00:18 -0000

This is a multi-part message in MIME format.
--------------h6OTX7NjyMwrl099mx8Isndf
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Probably. If you could share with me a link to the binary/package which
> fails I could double check all symbols are in place.
>
> Daniel

Hi Daniel,

https://mirror.f4st.host/archlinux/core/os/x86_64/grub-2%3A2.06.r591.g6425c12cd-1-x86_64.pkg.tar.zst

Tobias

-- 
Tobias Powalowski
Arch Linux Developer (tpowa)
https://www.archlinux.org
tpowa@archlinux.org

Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de

--------------h6OTX7NjyMwrl099mx8Isndf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <blockquote type="cite"
      cite="mid:20230706144911.lbmaoozufdlvwhry@tomti.i.net-space.pl">
      <pre class="moz-quote-pre" wrap="">Probably. If you could share with me a link to the binary/package which
fails I could double check all symbols are in place.

Daniel
</pre>
    </blockquote>
    <p>Hi Daniel,</p>
    <pre><a class="moz-txt-link-freetext" href="https://mirror.f4st.host/archlinux/core/os/x86_64/grub-2%3A2.06.r591.g6425c12cd-1-x86_64.pkg.tar.zst">https://mirror.f4st.host/archlinux/core/os/x86_64/grub-2%3A2.06.r591.g6425c12cd-1-x86_64.pkg.tar.zst</a>

Tobias
</pre>
    <p></p>
    <pre class="moz-signature" cols="72">-- 
Tobias Powalowski
Arch Linux Developer (tpowa)
<a class="moz-txt-link-freetext" href="https://www.archlinux.org">https://www.archlinux.org</a>
<a class="moz-txt-link-abbreviated" href="mailto:tpowa@archlinux.org">tpowa@archlinux.org</a>

Archboot Developer
<a class="moz-txt-link-freetext" href="https://archboot.com">https://archboot.com</a>

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
<a class="moz-txt-link-freetext" href="https://www.st-martin-apo.de">https://www.st-martin-apo.de</a>
<a class="moz-txt-link-abbreviated" href="mailto:info@st-martin-apo.de">info@st-martin-apo.de</a></pre>
  </body>
</html>

--------------h6OTX7NjyMwrl099mx8Isndf--

