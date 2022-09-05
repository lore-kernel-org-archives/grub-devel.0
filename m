Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oUzrs-00042O-Nz
	for mharc-grub-devel@gnu.org; Sun, 04 Sep 2022 20:21:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48352)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oUzrq-0003z0-Ae
 for grub-devel@gnu.org; Sun, 04 Sep 2022 20:21:34 -0400
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832]:36746)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oUzro-00035J-CR
 for grub-devel@gnu.org; Sun, 04 Sep 2022 20:21:33 -0400
Received: by mail-qt1-x832.google.com with SMTP id h21so5225277qta.3
 for <grub-devel@gnu.org>; Sun, 04 Sep 2022 17:21:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=x7xNJkmFG1CCujYWZPhGFJ1dffhc21wrP0I17Tfpbcc=;
 b=8CdwhbsJMr6cOvomhsfv8xhNTgr+pu0NcoilA0C4TK0i81FO4QXMT/iPc1B/8VyA7C
 5MUVqB3LMYqU4biMFlIE6iIgFuDZZOquvqhLyctWVTuVp0wbtHb12Ar83HVOf4fwwP0X
 rs5m+aE6hDQcFuhfbRdSTM9XdfrHNa6u/Y2RLn72iSd3BZREMwJSHVJRG1uCVf1ElDBz
 BmkYIX1xXWOTca1SniBC9rgb/aC6RoBa47N2DSEq6s6NBJYiIV12//NDDeUI139e5Lq8
 IsHXt8nG+dSpPUbNYd9AZONSNyCLJLzHEdHbH4diFtNd7KvjurYbpdXkIT2xI/S7D+Tp
 IYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=x7xNJkmFG1CCujYWZPhGFJ1dffhc21wrP0I17Tfpbcc=;
 b=ysQLTwTjGy0UzADMhZRqENZFb9bXBHEHoAj/zhlNTSBk30s7UinZ/zymSJoKKtWKXU
 7QEoJKzvftfM1CGDPS6pzShRXaF8MQjcjZGIqyNxkSGRP93dLPPRS+8UR5Zucc5Oo5KK
 OFV0aTSdc6bI9vpFzUcZDGh+51Jzm4hcXDYaKNFrPt885Bpfo9IIQI0P4VrEAy+VF+ka
 nusfXu/aiExZ1QYt2Ns9pQRvLEkc4IZf/TzDFSNgblz43oLTQEsrji5mM7q7le/xA/GT
 7saCXUAPKwb0SRx6U7iWvlTc6FZ3GrT/d5EcbIkyWpop8mt17XWwSY8i05WzSAh9itb3
 /P8w==
X-Gm-Message-State: ACgBeo2YSfU23bBG4Mc3yl6x32AF/Io/VkIFazHvr1jTO44u0tWIwsaS
 g4ogPsHIu5KkWTyKRCCntMMQnc2bCpiJMw==
X-Google-Smtp-Source: AA6agR5RfaqYJB9dslmf/9oM0pHHJazZ8o5eIGP/1K3KXvJel3vq9DSieDtmL+UJhuzKiNnCMn3hXA==
X-Received: by 2002:ac8:58c8:0:b0:344:87c2:c495 with SMTP id
 u8-20020ac858c8000000b0034487c2c495mr37267269qta.631.1662337290852; 
 Sun, 04 Sep 2022 17:21:30 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t12-20020ac8760c000000b003434d1a7a14sm5828044qtq.62.2022.09.04.17.21.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Sep 2022 17:21:30 -0700 (PDT)
Date: Sun, 4 Sep 2022 19:21:22 -0500
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v4 1/2] lsefi: fixed memory leaks
Message-ID: <20220904192122.3b2c343d@crass-HP-ZBook-15-G2>
In-Reply-To: <20220901072854.152640-1-rmetrich@redhat.com>
References: <20220901072854.152640-1-rmetrich@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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
X-List-Received-Date: Mon, 05 Sep 2022 00:21:34 -0000

On Thu,  1 Sep 2022 09:28:53 +0200
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> ---
>  grub-core/commands/efi/lsefi.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/lsef=
i.c
> index f46ba3b49..241be79f9 100644
> --- a/grub-core/commands/efi/lsefi.c
> +++ b/grub-core/commands/efi/lsefi.c
> @@ -136,8 +136,12 @@ grub_cmd_lsefi (grub_command_t cmd __attribute__ ((u=
nused)),
>  			 (unsigned) protocols[j]->data4[7]);
>  	}
> =20
> +      if (protocols)
> +	grub_efi_free_pool (protocols);

This has the same issue that Daniel mentioned on a prior version of
this series, namely that GRUB has no function named
grub_efi_free_pool(). I think it would be a good idea to add one
though. In the future, I recommend rebasing your patches onto the GRUB
master branch before submitting patches to the list. It appears as
though you're still using a branch with Redhat specific patches on it.

Glenn

>      }
> =20
> +  grub_free (handles);
> +
>    return 0;
>  }
> =20

