Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDgIf-0005S0-1G
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 03:06:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1qDgId-0005Rh-8o
 for grub-devel@gnu.org; Mon, 26 Jun 2023 03:06:11 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1qDgIb-0000TN-J1
 for grub-devel@gnu.org; Mon, 26 Jun 2023 03:06:10 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-3f90b8ace97so42926105e9.2
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 00:06:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1687763167; x=1690355167;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=C0kjcEmzbNONqKn8SnE5DuZKKsbtBGMx6Ensp1ccnGM=;
 b=I4c1r9twT+BojaEf6/AYbtyGZpxdDvwoK7gzmz8u7BsPpKYbuxWB1vrTZEjHcanwKM
 Tn6XgfucT7+bzX3EYyCwMBWvZWLk5ZEAuJDV/KBcmO4wwbOAQy6CI50tWuBrHcICgjN/
 ImrxgYEtQjzojw0Kzuu+0Qk8IBRsiU0rbMfrTThEp6VzE/UW4ti6RjZSYPRxg9pEiFRf
 dQ60TcuLZph1+ZgqiCS/wVN3KjJta3oBNjNJ03dzWLejf2IOxTdAPzvwgQSwtQKO3D5w
 h1KbNYdXzl9IyaxsykPye0bHLDeyO+LREe4LWU0jnm6EFFYU8xUVOlDtthwFH2747cBy
 JYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687763167; x=1690355167;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=C0kjcEmzbNONqKn8SnE5DuZKKsbtBGMx6Ensp1ccnGM=;
 b=awS56GmR6SlOPIqOHm5tCvxewbJxUDWQLGOu7l6yqbGko3d1QBdH17yyeSAopZbPVm
 UKmdcrDsx/ToSV/2nuXr8TwUgbz9s3f4r+nQ/jIbH/U3Iu8D8VruRdwxR/dm9ERQR+gr
 28U/ZBAxCQjGaIM4Ls7yeTTH/r1LOwFceO9Mnp8mKW/ZeCoOEI7nHdtPvPwIegOZ9z2Z
 /wHGwE5/N4s06A4yGHiR5alZHWPThxbVh+JiAds6XS+mQ1xMdBFAM0giISidXLyZfUuo
 mfLXO9mfLPMcqD77spJZBobovhAu1iB6uXDDF9CkvgoEnezbltDMGPZWN9nPA2Jgu7Ev
 dPJA==
X-Gm-Message-State: AC+VfDyPatTsy3iaz11qB2Gq930BDFmA6XRHwgHVhHUvJmuSv0YBpJTm
 DzYZbjmPzhQkds95O/hDwrZyiyMIs78OfxfTc4ED5t4a
X-Google-Smtp-Source: ACHHUZ58X8c8IAG5IuuRa4ZP2FBK3CIOB/NK2WoWaQuwZ1qIpwCrOKQsog0UB2ueTGxWcubuag0qLe7orEGwdf6dEqY=
X-Received: by 2002:adf:e903:0:b0:313:dee2:e052 with SMTP id
 f3-20020adfe903000000b00313dee2e052mr6120482wrm.26.1687763166918; Mon, 26 Jun
 2023 00:06:06 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
In-Reply-To: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Mon, 26 Jun 2023 09:05:55 +0200
Message-ID: <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 26 Jun 2023 07:06:11 -0000

On Thu, Jun 22, 2023 at 3:00=E2=80=AFPM Tobias Powalowski via Grub-devel
<grub-devel@gnu.org> wrote:
>
> Hi,
> just curious since the patchset from 25.05.2023, I cannot use Secure Boot=
 on my project anymore. The kernel hash cannot be validated anymore and shi=
m bails out with bad shim signature.
> Any help would be appreciated.
> greetings
> tpowa

According to shim documentation the shim lock protocol should use SysV
abi instead of MS abi.
So could you try if it solves your issue if you remove
"__grub_efi_api" from the verify function of
grub_efi_shim_lock_protocol in include/grub/efi/api.h in around line
1780

