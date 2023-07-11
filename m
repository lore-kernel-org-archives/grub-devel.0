Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJGU4-0003Aa-Ed
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2023 12:45:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJGU1-0003AE-VE
 for grub-devel@gnu.org; Tue, 11 Jul 2023 12:45:02 -0400
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qJGTz-0005An-TL
 for grub-devel@gnu.org; Tue, 11 Jul 2023 12:45:01 -0400
Received: by mail-vk1-xa33.google.com with SMTP id
 71dfb90a1353d-47e4521e5baso2238626e0c.1
 for <grub-devel@gnu.org>; Tue, 11 Jul 2023 09:44:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1689093899;
 x=1691685899; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=qAJgjl17kbiN/REjNwrhx9Doov1Qtw9Sg8s2WvE8V1c=;
 b=2MiUenJA3c/lwRYt1TNNN9UzvhuX4jE9qVYQzyBHz3cuQOn/dfPjy70VIGT2v9mbtV
 yr4/w5h6wbpc8dS6eHNTg4OOYsQ7DzIwfqtkCw6lmdzyAD6zI4hzrSc7IplUulfKUCSI
 ZFGIl4qA4Z82CBG41GfwTraEcicJdoogp++YosuHHF1DN2UzfXqMc/P37E4oFX/K68D3
 AdM4qncaFY2DG4enqNcfMEVR2YN9P6qfrBXJ0kV34+EznrsW+a61yKWPVmGex9XI8lV/
 pO1pJy/Fs6PgYwqIWwPivRwSG9lDr752xFIdB9OvbZSh1YEHSfSXksg/18l5/2bfYjJm
 oj8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689093899; x=1691685899;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=qAJgjl17kbiN/REjNwrhx9Doov1Qtw9Sg8s2WvE8V1c=;
 b=BT8JcI7YCi+s+4MCzWLzaBbnD2CYVCiWzzK9xolEcCzKAtvldpJVxtdeAHhg48nU7g
 ihcQYfGNQAcZcSvNoScQ3q1tQpx3R2XUDT2XB8mACC/8PGpRylY64Ez/2clKJKNxrwcY
 lTB2yxdsMCPffI28EY0uEse4v8eEsaUhmKPlrsGtA6jswbobXUgWBM2MQr11OM7sYWtM
 LzjG73j94w5TQARbJYpn6cnRuWk2K0lkHUNDkPf+cWnA1U6yhxrd16mPJkBkwEjrH0ET
 xVRysgBRiPOux0ji2ymkTBMDbI14VgEQ0brBD1XCDZuqavWVz7CIP1MZEH2+Nl37e2Ze
 jzaw==
X-Gm-Message-State: ABy/qLYtiTN2XIeClb3K5xzyexjwIyPKE6nBe0dm5fQxLwBWqRZGnoHl
 uoJXhfI2mQ8YJxOrPg+LgK9WEA==
X-Google-Smtp-Source: APBJJlGVKn+PsxjWSJoOi88zBt3m1wJBM5S1dWIboskcBeKry+Rvvo5G0XYSKXD+eGAco2rDlTi+XA==
X-Received: by 2002:a1f:59c4:0:b0:471:8ca7:88c3 with SMTP id
 n187-20020a1f59c4000000b004718ca788c3mr8115806vkb.6.1689093898863; 
 Tue, 11 Jul 2023 09:44:58 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 n20-20020ac5c894000000b00471ba5b8734sm260791vkl.48.2023.07.11.09.44.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 11 Jul 2023 09:44:58 -0700 (PDT)
Date: Tue, 11 Jul 2023 11:44:52 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 osteffen@redhat.com
Subject: Re: [PATCH] util/grub.d/25_bli.in: fix shebang on unmerged-usr
Message-ID: <20230711114452.368ade5d@crass-HP-ZBook-15-G2>
In-Reply-To: <ZKzgz8PhpYaIArK0@dj3ntoo>
References: <ZKzgz8PhpYaIArK0@dj3ntoo>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a33;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa33.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 11 Jul 2023 16:45:02 -0000

On Mon, 10 Jul 2023 23:55:43 -0500
Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:

> On an unmerged-usr system, grub-mkconfig errors out with the following
> error due to /usr/bin/sh not existing:
> 
> /usr/sbin/grub-mkconfig: /etc/grub.d/25_bli: /usr/bin/sh: bad interpreter: No such file or directory
> 
> Use a /bin/sh shebang to fix the error as well as match the other
> existing files.
> 
> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> ---
>  util/grub.d/25_bli.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
> index 6e4538716..26e27a019 100644
> --- a/util/grub.d/25_bli.in
> +++ b/util/grub.d/25_bli.in
> @@ -1,4 +1,4 @@
> -#!/usr/bin/sh
> +#! /bin/sh
>  set -e
>  
>  # grub-mkconfig helper script.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn


