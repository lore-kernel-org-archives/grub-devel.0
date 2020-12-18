Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kqD76-0003ES-FT
	for mharc-grub-devel@gnu.org; Fri, 18 Dec 2020 05:35:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqD74-0003BZ-41
 for grub-devel@gnu.org; Fri, 18 Dec 2020 05:35:54 -0500
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f]:41748)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqD72-0002du-9e
 for grub-devel@gnu.org; Fri, 18 Dec 2020 05:35:53 -0500
Received: by mail-io1-xd2f.google.com with SMTP id t8so1585133iov.8
 for <grub-devel@gnu.org>; Fri, 18 Dec 2020 02:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:subject:message-id:reply-to:mime-version
 :content-transfer-encoding;
 bh=Ea2N6tQdm8EIkuW5G2k4i/UMeOCrR7JukhlBP+S1QiY=;
 b=imH7RMk4MnaBtQu+dkuo9mnlHwgrWwK8OlEW/V0hpkQyIMXIOGS1I7x4F6J2EUnSPV
 qI5Ul/7sJUsilO4lJwcTCMuCwfcru6pWfgrZiSuU3kRU7+/JvXhf+VU//RbLmxth+axJ
 XDpTuQo2t5TfVX457JgqXJ6YEJzJCN1x54C9pIgTCVth8c1KZA6aZkw3XdIB5Omxw9Po
 vAeiKcQVCEVPpMZr84rNXyHjgCN6Io9hx/r7Q/xnWoefIAqvYxBH5gKGujEfSjcfZjX8
 P2nWYNViktnkEkak8JRrJIWFBQfPtX2o2WjIBqiEhpgCNl39zBE4pJReJshsvmNrsgsA
 Z8Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:subject:message-id:reply-to
 :mime-version:content-transfer-encoding;
 bh=Ea2N6tQdm8EIkuW5G2k4i/UMeOCrR7JukhlBP+S1QiY=;
 b=VVXas5IUKDMs3ojaMvpX/KDfiHso/tk6+xwjdCePHKFqSwMBcu2wSL7S/FCp2Yi8Pc
 hqrQqM6IV2h8hCM8fNg5VJWYFHVgKSwm1r+SZqKgd0dbSiAiaeYPpbALG/HmLc+JN7Aw
 t9RbPb7yAgvciF4UvHDFNsSjSSdpBZcrELS5EJ8VUDSSCdwtNNsjlDSeoTMCmzvGzkeZ
 BxK2WKtSLKN+dECnuVjY7svvuzqvERPH61+T98SuG0gE3egKYhqfgjuySDb/s7s7Efq8
 whjvqQvsCtBluFf0vVCNmcbQ/k7koxg1Cm5wZYCeOYpN3vgXm6r+29fYOZ7KZUAo/o71
 Un6g==
X-Gm-Message-State: AOAM530Vte1axYftOKIPvMm99UJ++12O2RWV37YacMKcdaG8Ou0IW5s6
 TZ4hKjT5faKhszlib1j2CZLbB7JF74gojQ==
X-Google-Smtp-Source: ABdhPJwt87Hso+pMBRAibujpix3IAL2sqrt26P1LVKdO171DCwsosasxIUwq5yKHCllO6TT5z4Z1Pg==
X-Received: by 2002:a02:3541:: with SMTP id y1mr2991503jae.66.1608287750016;
 Fri, 18 Dec 2020 02:35:50 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id c15sm5710461ils.87.2020.12.18.02.35.49
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2020 02:35:49 -0800 (PST)
Date: Fri, 18 Dec 2020 04:35:40 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Need help getting i386-coreboot tests working
Message-ID: <20201218043540.4ada0ddf@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 18 Dec 2020 10:35:54 -0000

Hi all,

I'm getting failures while running make check for i386-coreboot. I
believe I need to set GRUB_COREBOOT_ROM and GRUB_CBFSTOOL. Is anyone
running these tests? Are there pre-built binaries that will work for
the tests that I can grab off a public server somewhere? Even better,
any debian/ubuntu packages?

Glenn

