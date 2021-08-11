Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mDo6r-0003aN-Io
	for mharc-grub-devel@gnu.org; Wed, 11 Aug 2021 09:17:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46026)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjsbeaton@gmail.com>)
 id 1mDo6p-0003aE-LD
 for grub-devel@gnu.org; Wed, 11 Aug 2021 09:17:27 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a]:46033)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mjsbeaton@gmail.com>)
 id 1mDo6o-0003VQ-64
 for grub-devel@gnu.org; Wed, 11 Aug 2021 09:17:27 -0400
Received: by mail-ej1-x62a.google.com with SMTP id qk33so4183918ejc.12
 for <grub-devel@gnu.org>; Wed, 11 Aug 2021 06:17:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=wkacsCXGxrqs7l5a0fBbpgjbiNVPRqbaFyhjrBzyv9k=;
 b=pnlLgvVDZVrgc8EniCJjfqpbMma/ljgu51NvBw+RkeRwCVShKtO0EM4aLz6T+Md2CT
 MwNGHfau+DSNlEkiz7ou+Nll4vYfzS9OElvTwFw1U6ZzNNqXqyxzZVkTLVeq56DIoRNe
 mdcW9uaDJIwKt41pm6j0TLTemZsI4BY3JBa5YW0haWo8Od7aaXr5aCfFZn3WJalCxiLV
 T+Rj7EzD7WpU9+5yVH/H1lJhTCls5IKM0bgNn9nw0aiBfFJQGUJ8m9Gjog+P+vTyICIO
 PYqn1eJ31EEyu9uMUPv07yhJKVWpvNZD2KKqaIYhk45ILhR3o+VMkuVevIsy96NUjYf7
 zHjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=wkacsCXGxrqs7l5a0fBbpgjbiNVPRqbaFyhjrBzyv9k=;
 b=SEZwzsvOWertjuz13TeanD2s9M0yPPGiSvJBIUQFZcwSMmpZ/B6Sru1tb/Gb0ZT0o+
 Jz1pMBUaAE6N/gF6UzKgM9jcND4+SjUhUKJ2NQDuGPsmosnT4Jc7w8PluU9tISZ1SDQd
 8He7DldhKKpWUPjE7FHmvNkVYEWroOzTHFZpRcMS5FohvQUXS4KfD1nK15xKy3T54THl
 Lv3I9IMnNqzf4UvFY7qGgBGm2prvu+l+pWMjNS7emSXc/1dhca36d4p5YzlBfQCqgYbS
 huH7GyY8yo4FXXcOJyHF9irqkyB3IAo1Ab7tJ0guyyggMyVFrji3Zyls0Fumw1mHQ4dE
 lZqg==
X-Gm-Message-State: AOAM531s3OijAFbMfBSq10Kn+NpcaFK5zmXkTwX4ulhqUKrPGwAu8UIR
 ZLgKUB+mJePJrNhWz/ZAl9ftPau0MetA14cGXMCaJkjv/ifjHQ==
X-Google-Smtp-Source: ABdhPJwHATVKwj4h8o7cihhAo9EfjP8aUzb9ZZ5PX+LZVBQ99yXZ4H9g82NVfNLDLgFw7q4JE92gAQNzHNFCfsT9xSc=
X-Received: by 2002:a17:906:bcdb:: with SMTP id
 lw27mr3720068ejb.292.1628687842648; 
 Wed, 11 Aug 2021 06:17:22 -0700 (PDT)
MIME-Version: 1.0
From: Mike Beaton <mjsbeaton@gmail.com>
Date: Wed, 11 Aug 2021 14:17:11 +0100
Message-ID: <CAHzAAWSsCVPvijzKkn0iaP5cL3V=q2U2w5RyrwT1Qk_Un=3Djg@mail.gmail.com>
Subject: blscfg module $early_initrd and $default_kernelopts variables
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000004fa57f05c9487014"
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=mjsbeaton@gmail.com; helo=mail-ej1-x62a.google.com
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
X-List-Received-Date: Wed, 11 Aug 2021 13:17:27 -0000

--0000000000004fa57f05c9487014
Content-Type: text/plain; charset="UTF-8"

I was wondering if anybody could possibly help out and clarify, is there
any official documentation around the existence, and correct use, of the
blscfg $early_initrd and $default_kernelopts variables?

https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L764
https://github.com/rhboot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L788

--0000000000004fa57f05c9487014
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I was wondering if anybody could possibly help out and cla=
rify, is there any official documentation around the existence, and correct=
 use, of the blscfg=C2=A0$early_initrd and $default_kernelopts variables?<b=
r><br><a href=3D"https://github.com/rhboot/grub2/blob/fedora-35/grub-core/c=
ommands/blscfg.c#L764">https://github.com/rhboot/grub2/blob/fedora-35/grub-=
core/commands/blscfg.c#L764</a><br><a href=3D"https://github.com/rhboot/gru=
b2/blob/fedora-35/grub-core/commands/blscfg.c#L788">https://github.com/rhbo=
ot/grub2/blob/fedora-35/grub-core/commands/blscfg.c#L788</a><br><div><br></=
div></div>

--0000000000004fa57f05c9487014--

