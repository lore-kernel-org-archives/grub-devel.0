Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHLjr-0005Ak-5Y
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 05:57:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHLjo-0005Aa-IY
 for grub-devel@gnu.org; Thu, 06 Jul 2023 05:57:24 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qHLjm-0006jB-DS
 for grub-devel@gnu.org; Thu, 06 Jul 2023 05:57:24 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-98e2865e2f2so14948666b.0
 for <grub-devel@gnu.org>; Thu, 06 Jul 2023 02:57:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1688637440; x=1691229440;
 h=subject:from:to:content-language:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=f6EonD1R2XgV+cFYhmmiImdPC+AxgNHTIjOItLIokKo=;
 b=TTfIupIYv36zuYcxzTNFTMjxD+7fnf4xSCzZ4sii8GkmbqyMxEWtjOVPsXMBxiwvRZ
 abyFB0NKl0xvIEJ6m2sNP1MYxeramKlJ9YxlgVKgbLY+x62OFIe+R9ozh/G/qMK7dDqz
 us/AX/K7oLeQhRZY0OqJ8qF6gbkAB8lBdKAoseF4y2dZGuG8TkfFcDAzucy0Z8qyevoK
 g5+kdAISV9SWWfWMFkINIPNG8vXd8+P2yxz9wqaudY87FtxMDI4v662yHMeGhAB40HAR
 0S6fYywUJCvOeqgGuOu9+6hYFZdObFDRTxDfnmpA8+B4pbUmzj7K/eMpVYYsLdBBuBqy
 z9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688637440; x=1691229440;
 h=subject:from:to:content-language:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=f6EonD1R2XgV+cFYhmmiImdPC+AxgNHTIjOItLIokKo=;
 b=lFRxlidoXfTLjh1jKJ8Y7sxVcV/SmYGysl62dVR7dAQohdIeyYxVFH/YiBYxst3t78
 ZKEuShaOjgPVETWZSzGkLPenr2yLGsKEquUSkteN66F5ukDR9TUMh/hMm2u/GXIvUhdm
 RXrC4x75G+GuoPMmKzViYEYtxb7xOWEt7NtaZeQB51whBPArfeBkqXW967sg4HC/hdfb
 3i6zRbn9q4Hslfpit7UMxL6o42Inmo3EiZLFIAq4+aGn0e+IruyNYHzLJy7Loseq65iX
 LQcMKgczK9k5TtSXIec/QgliCttS5Bf7dKhSnx/ouDiWjKOkbv++EjehUiq+F4NKHuIG
 +Vxg==
X-Gm-Message-State: ABy/qLZY4RfLL7s5ZswGl9ZL4XO07x5CBOklR/q0j+ILetP1yKsmSkbK
 KuYOflta2SInx3kDdHbqqDUioavE+EHEUg==
X-Google-Smtp-Source: APBJJlHZZ1jiWygF/bAwZxenACdbz1qjbCBSPRQpYuTOlCLpIhjoI8idTTAkuSbY4KIWiX5ysOkS4g==
X-Received: by 2002:a17:906:7394:b0:974:5de8:b5ce with SMTP id
 f20-20020a170906739400b009745de8b5cemr1027084ejl.2.1688637440278; 
 Thu, 06 Jul 2023 02:57:20 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 bn19-20020a170906c0d300b00993a37aebc5sm588987ejb.50.2023.07.06.02.57.19
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 06 Jul 2023 02:57:19 -0700 (PDT)
Content-Type: multipart/alternative;
 boundary="------------Vl6xhSZELpyOa9dv0eYzH0CE"
Message-ID: <9275ee01-b369-82db-0cbb-c76e8d8d7005@googlemail.com>
Date: Thu, 6 Jul 2023 11:57:18 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.12.0
Content-Language: en-US, de-DE
To: grub-devel@gnu.org
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Subject: Next Arch Linux shim_lock error with latest grub.git
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ej1-x634.google.com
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
X-List-Received-Date: Thu, 06 Jul 2023 09:57:25 -0000

This is a multi-part message in MIME format.
--------------Vl6xhSZELpyOa9dv0eYzH0CE
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi here reported by some people:

https://www.reddit.com/r/archlinux/comments/14rlz7x/latest_grub_error

any idea, why this happens?

 From the comments section:

---

The actual error message that OP meant to say is |error: symbol 
'grub_is_shim_lock_enabled' not found|.

So like a symbol from the symbol table?

I found this commit from Monday which adds |bool 
grub_is_shim_lock_enabled(void)|, so that would make sense why the 
latest GRUB release breaks and why downgrading works:
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=6425c12cd77ad51ad24be84c092aefacf0875089 
<http://git.savannah.gnu.org/cgit/grub.git/commit/?id=6425c12cd77ad51ad24be84c092aefacf0875089>

Though I don't understand the packaging protocol enough for why pacman 
gave me binaries without this symbol. Or why this is only an issue for a 
handful of people.

---

greetings

tpowa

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

--------------Vl6xhSZELpyOa9dv0eYzH0CE
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hi here reported by some people:<br>
    </p>
    <p><a class="moz-txt-link-freetext" href="https://www.reddit.com/r/archlinux/comments/14rlz7x/latest_grub_error">https://www.reddit.com/r/archlinux/comments/14rlz7x/latest_grub_error</a></p>
    <p>any idea, why this happens?</p>
    <p>From the comments section:</p>
    <p>---<br>
    </p>
    <div data-testid="comment" class="_3cjCphgls6DH-irkVaA0GM ">
      <div class="_292iotee39Lmt0MkQZ2hPV RichTextJSON-root">
        <p class="_1qeIAgB0cPwnLhDF9XSiJM">The actual error message that
          OP meant to say is <code class="_34q3PgLsx9zIU5BiSOjFoM">error:
            symbol 'grub_is_shim_lock_enabled' not found</code>.</p>
        <p class="_1qeIAgB0cPwnLhDF9XSiJM">So like a symbol from the
          symbol table?</p>
        <p class="_1qeIAgB0cPwnLhDF9XSiJM">I found this commit from
          Monday which adds <code class="_34q3PgLsx9zIU5BiSOjFoM">bool
            grub_is_shim_lock_enabled(void)</code>, so that would make
          sense why the latest GRUB release breaks and why downgrading
          works:<br>
          <a
href="http://git.savannah.gnu.org/cgit/grub.git/commit/?id=6425c12cd77ad51ad24be84c092aefacf0875089"
            class="_3t5uN8xUmg0TOwRCOGQEcU moz-txt-link-freetext"
            rel="noopener nofollow ugc" target="_blank">http://git.savannah.gnu.org/cgit/grub.git/commit/?id=6425c12cd77ad51ad24be84c092aefacf0875089</a></p>
        <p class="_1qeIAgB0cPwnLhDF9XSiJM">Though I don't understand the
          packaging protocol enough for why pacman gave me binaries
          without this symbol. Or why this is only an issue for a
          handful of people.</p>
        <p class="_1qeIAgB0cPwnLhDF9XSiJM">---<br>
        </p>
      </div>
    </div>
    <p></p>
    <p>greetings</p>
    <p>tpowa<br>
    </p>
    <pre class="moz-signature" cols="72">Tobias Powalowski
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

--------------Vl6xhSZELpyOa9dv0eYzH0CE--

