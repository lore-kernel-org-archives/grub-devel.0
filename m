Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k5emS-0006pH-4s
	for mharc-grub-devel@gnu.org; Tue, 11 Aug 2020 20:38:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56036)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1k5emR-0006pA-3b
 for grub-devel@gnu.org; Tue, 11 Aug 2020 20:38:11 -0400
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f]:37947)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <hanson.char@gmail.com>)
 id 1k5emP-0006oF-Ii
 for grub-devel@gnu.org; Tue, 11 Aug 2020 20:38:10 -0400
Received: by mail-vk1-xa2f.google.com with SMTP id m12so149075vko.5
 for <grub-devel@gnu.org>; Tue, 11 Aug 2020 17:38:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=qwpVzGRaWM9OlxqifRjUgU7oRJraM+nNyIk57rL/0iM=;
 b=EckxQOtoZjo/LcE9EbfOiWTTSD037WvQaJPiObk7mXeU+Xod3Px+6De6SBnKkLdKo3
 178/EbKg5xowQ3jX20eNyCT4+n5TxP8J28bHP5Or2EBVqxIExVYjBqE1Mz2WhVjG26FU
 nZyZHDQfpuGyfQZ6Xu2GKQBwpguSMTx5UroTuR1PNf5sxbydJ6ek6wsEkoVQTwWGH6cZ
 ZiJChowr0m/IbLXBlIFxWgAOPzh1MGtiygdukEZ6Vz8OGMIstiAuD2qugwft9BCQA3QK
 wjaZO7VxozJ4h//jTxP3X3vg3fn0qKDaSo5upad5T2yxBZezq7bF6ZHj+dIQpXCD8f4p
 5tSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=qwpVzGRaWM9OlxqifRjUgU7oRJraM+nNyIk57rL/0iM=;
 b=AuDP4XpTNdwcJ+lMBptEwWLbZpJ6kh4IIzpP3b35u9ILjHTfpf7pHQGcmvSbjrbTuC
 ZJXCgqgqqVN1BYaZcDIzrfVgRhkwT3SD/M+lVdYA7JVWdf0yuu3hgJY5e+EmdPSnoCON
 hpRIjCqYtvWCTnH4gYcbSPersDV693Iuz8RvEKa+Dov1tD9bjNXxmfFxfpwE5k3IAQJA
 Cio5PpdkXLn21R866isx06h8oArMMs/mPh4zuSUoRzphIxUSIZEIlEcEaFUYfi8xWlcc
 COhnS/sz4e7hnWcwwlsqWKK8N52WQdXQEdrvT7uxZUXM+nuVVXcHOQR2oii/A7+4dIVv
 /Eig==
X-Gm-Message-State: AOAM532d3scdfeLq0jm4iTEw34XxNwiNvuXJeyhS6tBHyWHcQymuOVX3
 jpumRf8GOqmE0Pg29yUfAAfXJ+ugaTabIIVGzwYudA==
X-Google-Smtp-Source: ABdhPJzkxmUTNOasP8UFHHhW6V+SwB8dOOs9UxS9VBPAZSDK6ADU6g+SBsaNVHFEnRKDmR1SQ4B3wXlobUMaqUiNMv4=
X-Received: by 2002:a1f:b650:: with SMTP id g77mr26665974vkf.24.1597192685596; 
 Tue, 11 Aug 2020 17:38:05 -0700 (PDT)
MIME-Version: 1.0
From: Hanson Char <hanson.char@gmail.com>
Date: Tue, 11 Aug 2020 17:37:54 -0700
Message-ID: <CABWguja8VpQneW2Y7FN6Wks-sKEa1kkOamTra7_WEn9ZqfunMQ@mail.gmail.com>
Subject: How to enable building tpm.mod into core.img ?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000a9b61205aca36693"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=hanson.char@gmail.com; helo=mail-vk1-xa2f.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 12 Aug 2020 00:38:11 -0000

--000000000000a9b61205aca36693
Content-Type: text/plain; charset="UTF-8"

Hi,

The tpm module included in grub 2.04 doesn't seem to be installed/loaded by
default.  How can I configure it such that it can be built and included
into the core.img?

Or is the tpm module ready for general use yet?

Regards,
Hanson

--000000000000a9b61205aca36693
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>The tpm module included in grub 2.0=
4 doesn&#39;t seem to be installed/loaded by default.=C2=A0 How can I confi=
gure it such that it can be built and included into the core.img?</div><div=
><br></div><div>Or is the tpm module ready for general use yet?</div><div><=
br></div><div>Regards,</div><div>Hanson</div></div>

--000000000000a9b61205aca36693--

