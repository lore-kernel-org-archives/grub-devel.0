Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppcRX-0000Cq-Ur
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 18:07:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcRW-0000Cb-2N
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:07:54 -0400
Received: from mail-yb1-xb2b.google.com ([2607:f8b0:4864:20::b2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcRU-0006ne-2I
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:07:53 -0400
Received: by mail-yb1-xb2b.google.com with SMTP id
 3f1490d57ef6-b953887e70eso1002532276.1
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 15:07:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682028471; x=1684620471;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zJpqRy6/5Ncp/XymXDdKLiefVoLMJ7SQJlH+jtTHyCk=;
 b=mS7XWKAPRkc91bvxuQSwRenHglE27Yn3910n/LyNdJDEgIfl282L4SybzTmPcZvuzA
 E8axUhFI9FmRi4CtUH6kNKrkatqhUFzoxsCF13cRr3/ocV1AMsjjoQ1L3btsPX4Xs5vg
 eNgiIg/CX+PrUPwr6PpTlwpzqqHUx1MpNAAlxlH2IzE2c4thzwbHmShm4/4MXQnOhsaG
 gc29uMhboIXFTUuxGKqk6UFIBqcXQSzpDgCkgfhXFbkrbEjzC3+VM5t2iOobHnlw/uIC
 snoISgVQS1RialJ9+y7omTW4o/t4b17RYa9QJlSUkf16ZfbOqcuz8TnAkUdbwbIPTJIC
 gfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682028471; x=1684620471;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zJpqRy6/5Ncp/XymXDdKLiefVoLMJ7SQJlH+jtTHyCk=;
 b=MjS5Cqpwu2n8F787g/qtfT1bFUvKKCgeiJccsTUfd43PzNbiTOKnY3ZctkV0D1ZZmc
 ksn/+QnU4VOnMfO0HHEOjtf6AQ5B65obg4YrWlD4JHTEK3Ki7y0DYuoUiK4Vt7wj2vp0
 6AXn2R1q5ZbTEvIhgnJr+R3wlbwvoa+Shk+ejG41D/m6iJoOtguiKnwL42iQxpf9rlrm
 vck3LcGjXQpnNoG3/nJjYyJAyE7YDzECQJGvYlXQrgxKfnidy765nYn/Akqs/qS8AGiW
 AJ9E7Mkymls9WQ83XSXN4yBP9TWKN3gSdc2yqbQAgWpkBi1+DkbEhhS9j015l+noNaDA
 Z2rg==
X-Gm-Message-State: AAQBX9dqhFqgWFXxcFkpmApiYv//OqRnfv4Ij1xwgYowEoNLagjxpuuK
 Hlbs7D85W8DkgKqwOeLbcrVX9r9yeGOWFAC25jJw3zjmZzI=
X-Google-Smtp-Source: AKy350bYmaLFRvCdzKiDAgzaDIguZmwTps28W4T4yBz2cbE7KsYVrR8/PEEmkJ8WPxNFc0uZdPXQ69+6X6kceslQxvo=
X-Received: by 2002:a25:d013:0:b0:b8f:54c8:9b52 with SMTP id
 h19-20020a25d013000000b00b8f54c89b52mr424325ybg.51.1682028470749; Thu, 20 Apr
 2023 15:07:50 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <3d3a731c9e90ba2718c7eb887d47d7f7b9ee346b.1682012254.git.lidong.chen@oracle.com>
In-Reply-To: <3d3a731c9e90ba2718c7eb887d47d7f7b9ee346b.1682012254.git.lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Apr 2023 00:07:38 +0200
Message-ID: <CAEaD8JP0iXqptK_UcG8Q68TDqTDC8btoVfy+Df6we0Qda8bmpQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] fs/hfsplus: Set grub errno to prevent NULL pointer
 access
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, lidong.chen@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2b;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2b.google.com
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
X-List-Received-Date: Thu, 20 Apr 2023 22:07:54 -0000

On Thu, Apr 20, 2023 at 8:00=E2=80=AFPM Lidong Chen <lidong.chen@oracle.com=
> wrote:
>
> When an invalid node size is detected in grub_hfsplus_mount(), data pinte=
r
> is freed. Thus, file->data is not set. The code should also set the
> grub error when that happens to indicate an error and to avoid accessing
> the unintialized file->data in grub_file_close().
file->data is set to NULL in grub_file_open as part of zalloc. What
sets it to something else?
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/fs/hfsplus.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
> index 9c1f12574..cf13e8a63 100644
> --- a/grub-core/fs/hfsplus.c
> +++ b/grub-core/fs/hfsplus.c
> @@ -357,7 +357,10 @@ grub_hfsplus_mount (grub_disk_t disk)
>                           (header.key_compare =3D=3D GRUB_HFSPLUSX_BINARY=
COMPARE));
>
>    if (data->catalog_tree.nodesize < 2)
> -    goto fail;
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "invalid catalog node size");
> +      goto fail;
> +    }
>
>    if (grub_hfsplus_read_file (&data->extoverflow_tree.file, 0, 0,
>                               sizeof (struct grub_hfsplus_btnode),
> @@ -374,7 +377,10 @@ grub_hfsplus_mount (grub_disk_t disk)
>    data->extoverflow_tree.nodesize =3D grub_be_to_cpu16 (header.nodesize)=
;
>
>    if (data->extoverflow_tree.nodesize < 2)
> -    goto fail;
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "invalid extents overflow node size")=
;
> +      goto fail;
> +    }
>
>    data->extoverflow_tree_ready =3D 1;
>
> --
> 2.39.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

