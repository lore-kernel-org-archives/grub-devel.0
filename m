Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nBCN9-0003EN-Sv
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2022 04:07:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55352)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nBCN7-0003Bt-4e
 for grub-devel@gnu.org; Sat, 22 Jan 2022 04:07:45 -0500
Received: from [2a00:1450:4864:20::52f] (port=44831
 helo=mail-ed1-x52f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nBCN4-0005MZ-OE
 for grub-devel@gnu.org; Sat, 22 Jan 2022 04:07:44 -0500
Received: by mail-ed1-x52f.google.com with SMTP id u24so1010312eds.11
 for <grub-devel@gnu.org>; Sat, 22 Jan 2022 01:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=76ZQd1m7jY8KHRzLytmtV0dlvHwb04smeLgxswXlgAY=;
 b=UvkOzR7t5w3WoBV5if3k0WtlL8qYnMneZU0kj1X02I1KFFT+hiu9W1yjP0lbTMwlme
 4EewY+5Fp3xOktv0NfjdkILVg+ZRhpb6+dippZ2hQm9ouINWiz4/IBjjDakQ+ElyK/Qa
 tpMT5+vhh5DtEw3plyOMscI17BlGA+5otbJP7mj15WexwMV2wdkjCQQGgHzo+P/ZVkX9
 7OawLVz3AV8Ak7GuiDFISdaBThsas9i1d30ap9wHqLBFqT6iK9QHfRjJIfmyKuQPNDeP
 qNBr2k1AnoqiV2V6qIvnmu6S7A1AJPmVfHUscOwF+eOKJ4tVlJVhDqEYeM4fGy5pTnZu
 SKGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=76ZQd1m7jY8KHRzLytmtV0dlvHwb04smeLgxswXlgAY=;
 b=iTr05XXdJVznH1C17ds0I26rv65NQagoVLjEpKp7lcF+AlE+61vrorWzDupn0zizRK
 iHSN1TDSQkE23d7bkLTWdObBMYi3ogCE5Q1199And+HZe1XhFX3QSajeekQlnjmFlHdn
 ctBqDO0IbQvCSVNfDnda+rdMRVP5tJK/Kp0qqdiiuoeZxNdhCBnxf3+77kEELMVG5z8w
 2o35x9+QebH/oCwDUiKXiVGd41ALCnUJzydjgaDUr/sbHM9YEsxH1MFicWjMXM4h72cd
 aScgs3J87quYBCEu6nbIrUX1Cm0EnII8gtRnaHuQhOspSHJTNUtayznEA7/kMHBI5Rv2
 BuDg==
X-Gm-Message-State: AOAM533eRy+4ddrIJzjhCXRWpG0j+pL9cU60Aebsvp7FUDYBs4/7bRfP
 zJEEJ4oc3wWxk0X2OuvqgQTq639WB9hfp4T7UBMqHM1I
X-Google-Smtp-Source: ABdhPJwHbwBMQNPDDflUPS4rEG+yoItQqRYV7Tpl6vI1bhUFnq0FNu5R8YrBF8IVZKQ4zFatruNz6XEkLezx4g51cOE=
X-Received: by 2002:a05:6402:35ce:: with SMTP id
 z14mr7771052edc.220.1642842460346; 
 Sat, 22 Jan 2022 01:07:40 -0800 (PST)
MIME-Version: 1.0
References: <20220121193156.473370-1-heinrich.schuchardt@canonical.com>
In-Reply-To: <20220121193156.473370-1-heinrich.schuchardt@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 22 Jan 2022 10:07:28 +0100
Message-ID: <CAEaD8JN_JV7KB8QPtA7hCd2dOSpJJFo6u_VhV7P__kwTwM8NOg@mail.gmail.com>
Subject: Re: [PATCH 1/1] fat: fix listing the root directory
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::52f
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52f.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sat, 22 Jan 2022 09:07:45 -0000

Inserting dummy date of 1970-1-1 is a bad idea. Can we rather allow
timestamp to be missing instead of throwing error?

On Fri, Jan 21, 2022 at 8:33 PM Heinrich Schuchardt
<heinrich.schuchardt@canonical.com> wrote:
>
> ls / for a FAT partition leads to
>
>    error: invalid modification timestamp for /.
>
> Not all entries of the directory are displayed.
>
> Linux never updates the modification timestamp of the /. directory entry.
> The FAT specification allows the access and creation date fields to be
> zero.
>
> We should follow Linux and render initial FAT timestamps as start of
> the epoch.
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> ---
>  grub-core/fs/fat.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> index dd82e4ee3..35ff0b27c 100644
> --- a/grub-core/fs/fat.c
> +++ b/grub-core/fs/fat.c
> @@ -901,6 +901,18 @@ grub_fat_timestamp (grub_uint16_t time, grub_uint16_t date, grub_int64_t *nix) {
>      .second = (time & 0x001F) * 2,
>    };
>
> +  /*
> +   * The modification time of the root directory is never set by Linux.
> +   * Creation and access time are optional and can be zero.
> +   * Follow Linux and render FAT initial timestamps as the start of the epoch.
> +   */
> +  if (date == 0 && time == 0)
> +    {
> +      datetime.year = 1970;
> +      datetime.month = 1;
> +      datetime.day = 1;
> +    }
> +
>    /* The conversion below allows seconds=60, so don't trust its validation. */
>    if ((time & 0x1F) > 29)
>      return 0;
> --
> 2.33.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

