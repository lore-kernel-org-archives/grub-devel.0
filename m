Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppcSL-0000WF-4V
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 18:08:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcSJ-0000Vy-Lx
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:08:43 -0400
Received: from mail-yb1-xb2d.google.com ([2607:f8b0:4864:20::b2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcSI-00078W-2M
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:08:43 -0400
Received: by mail-yb1-xb2d.google.com with SMTP id
 3f1490d57ef6-b8f59a1071fso182076276.1
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 15:08:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682028521; x=1684620521;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CsO8GeuxvFfyAoGikuIQZC5qOyfluWn/uCvyYWnmwhg=;
 b=my1XNZh2r4HXubidN6I4Ppy/NqjikeaQAPf2wJZW8OFe7vK4av2KzJse2wCf5c5ok8
 KiHUYwuYDRWiNy7xhniGy9Ql+OsPHsAwMKPHmCO8qDOGqa8zoRfhk11bM3O8+0rzBQVc
 /0z6FevsTw9nzFcBjYINKS27wWapei1j2ps/H800uTsnWhQVhKl1nPzv19IyHJgUcKfW
 ObXySWHeEmaiCQvfLAATmpE6SZ7f5UWWdCbFRiZhh8gl/IXEsc3sr/wzMx1hGq6YzgW6
 NTwOnELucfQdKKEAOMoSe2hBDv7dEuTvBDY9X/2RQjsy4djnvx/bfSlnP2nWKzhd4trZ
 Zu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682028521; x=1684620521;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CsO8GeuxvFfyAoGikuIQZC5qOyfluWn/uCvyYWnmwhg=;
 b=KTuyewRfu6v2yTa7qnyrfSzceOSTwyEUaAMuCAbpaH+hFDgxSsa/+Zzrl2il4vl9cV
 LUe67tB8IOfbjTABvya9BWv650ZRLhO5U0J6KFDLEYf6aJfxi7Ll4GiGGufe1+Xi7Z0t
 GGAt6gAd6vcjFp04niQ5ZU0eB9fgYYO4AFw8BLO/xpJ2OJT7Ur+luMb1WsKKHApJ32YP
 4s9cl8GxuOUtOrzmBPgIVKXD41ZHX5ICDLdJgINadzfQ7SMLOkWYuOOF0s2IS9QH3hU6
 fQKdahg4pJnZuaPwpJAitQw/NmDUW20iDEuI01hEr1Ce88vBVWhAlQaPgsEXW2UFLGBv
 DuWw==
X-Gm-Message-State: AAQBX9dc4nXLdDZh8W/zOE7V91ouAEmeTScWjoqiU1wG6MQ8cnfSHVsV
 3NQUwQJFf467uMamj3i6JJGPwwE9t/mn9Z/BmLL5mG4SGWk=
X-Google-Smtp-Source: AKy350Z5bbhHUQxCdeY8uNk1QvHrCaJmEtEdl4AZPPthCXeo7jgDea5pJcykZHY2wlgT/9Kvq0fb9+NP/AYlwAbZpxg=
X-Received: by 2002:a25:ac8d:0:b0:b90:1f41:ee with SMTP id
 x13-20020a25ac8d000000b00b901f4100eemr373419ybi.56.1682028520815; 
 Thu, 20 Apr 2023 15:08:40 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <ba8d2f87ec53510d6425370d9cd7fef90293c9b6.1682012254.git.lidong.chen@oracle.com>
In-Reply-To: <ba8d2f87ec53510d6425370d9cd7fef90293c9b6.1682012254.git.lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Apr 2023 00:08:28 +0200
Message-ID: <CAEaD8JPS+o46ZeN_sNNi2DqdhOeeME8=0mo1A_nGHGofiaDo=Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] fs/hfsplus: Validate btree node size
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, lidong.chen@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2d;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2d.google.com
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
X-List-Received-Date: Thu, 20 Apr 2023 22:08:43 -0000

LGTM

On Thu, Apr 20, 2023 at 8:00=E2=80=AFPM Lidong Chen <lidong.chen@oracle.com=
> wrote:
>
> The invalid btree node size can cause crashes when parsing
> the btree. The fix is to ensure the btree node size is within
> the valid range defined in the HFS Plus techical note, TN1150.
>
> https://developer.apple.com/library/archive/technotes/tn/tn1150.html
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/fs/hfsplus.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
> index 6337cbfcb..1ffebc8be 100644
> --- a/grub-core/fs/hfsplus.c
> +++ b/grub-core/fs/hfsplus.c
> @@ -84,6 +84,9 @@ struct grub_hfsplus_catfile
>  #define GRUB_HFSPLUS_FILEMODE_DIRECTORY        0040000
>  #define GRUB_HFSPLUS_FILEMODE_SYMLINK  0120000
>
> +#define HFSPLUS_BTNODE_MINSZ   (1 << 9)
> +#define HFSPLUS_BTNODE_MAXSZ   (1 << 15)
> +
>  /* Some pre-defined file IDs.  */
>  enum
>    {
> @@ -584,6 +587,10 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree=
 *btree,
>        return 0;
>      }
>
> +  if (btree->nodesize < HFSPLUS_BTNODE_MINSZ ||
> +      btree->nodesize > HFSPLUS_BTNODE_MAXSZ)
> +    return grub_error (GRUB_ERR_BAD_FS, "invalid HFS+ btree node size");
> +
>    node =3D grub_malloc (btree->nodesize);
>    if (! node)
>      return grub_errno;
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

