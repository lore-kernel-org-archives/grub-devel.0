Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hEwIy-0007TA-L2
	for mharc-grub-devel@gnu.org; Fri, 12 Apr 2019 09:33:20 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34575)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hEwIw-0007St-3d
	for grub-devel@gnu.org; Fri, 12 Apr 2019 09:33:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hEwIv-0007RZ-6c
	for grub-devel@gnu.org; Fri, 12 Apr 2019 09:33:18 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:42628)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hEwIu-0007Qt-TG
	for grub-devel@gnu.org; Fri, 12 Apr 2019 09:33:17 -0400
Received: by mail-ed1-x544.google.com with SMTP id x61so8330432edc.9
	for <grub-devel@gnu.org>; Fri, 12 Apr 2019 06:33:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=dUSiVEDWF6onL9o2ihzHbWe5oUGQPLlGY2D6yAhfrWI=;
	b=i/lDSIkvXwMcIna669fZAH/3vReO71vgXt9cVEvEfvIkt3I03GTG45//VrmK7IytMN
	unbr9QWElDY3pMNgb96Kmug5//hbA5dWPVAy+MD9TVPz0pe8pWRTlVNp8HAGwkMLTAK1
	jNYIFEhY16fw2Yg4gmQHGHiPQTfCS476tyXOr/BhxbObGyvD0qnBMwZ0Qu++9FJdKkcM
	UA8UkKMAF60RxMPnRGX+IG7gCxMmBtCob1sKd8lVhZ3uAIbFXDq2IedDDOraw1myy1OP
	S2bR2KFD8LInaN2+ublwAfw4wqnq7B83uTsZYFhcfcp9PE50q0zfRa+0EjkqIFu9dqXG
	AuxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=dUSiVEDWF6onL9o2ihzHbWe5oUGQPLlGY2D6yAhfrWI=;
	b=cqaBdkysPZlkGQjbePb4K489gVBfDWAWufGxJ/PYqkOkAqn9HqkhT8vnXw5FK/v9ko
	xO/AW8Aby5nva1nSgegC5qOWGJrs1N3a/ExHTDYcUvBJ/j96EE3hC9cBxW5lTbjha8ez
	k2BCji9xO1LtChlu+8vzQ88P9ci9l6w6NPkKU4ws6GSmZqU0LGbti3NCYmYXNdOfBxIk
	I2MdgD1CTrx74+7ajC+xFqnzRzz89mh9nnLHK6SH+WmfsxNv7+Et9U3Q7zQKTDCPmfhJ
	kzKMPMlY8mh94iv2589HtVAHWF7WBNSmmtflL5M6hRVgx1dzOh0/rcD6beVMwxD2aRhs
	5exw==
X-Gm-Message-State: APjAAAUwY7dOTyrVgEi7Zp3JqIL/8ldVeouBJPObvAGj4IUOXJkdOH8O
	6d1Iz7W95NKyIsFIO6iEKFpealaTW9JfGTMgBXY=
X-Google-Smtp-Source: APXvYqxENJ04Cy2mUcU5ueUvQ2R/Zs/czenj4RPK7jvngn3qVYQulQhTnXnmjUH7v5R/CedZ5cX4xp2YvW5ef4eJzpU=
X-Received: by 2002:a17:906:2d42:: with SMTP id
	e2mr31173353eji.153.1555075994959; 
	Fri, 12 Apr 2019 06:33:14 -0700 (PDT)
MIME-Version: 1.0
References: <20190412115959.18097-1-daniel.kiper@oracle.com>
In-Reply-To: <20190412115959.18097-1-daniel.kiper@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Apr 2019 01:33:02 +1200
Message-ID: <CAEaD8JOryeKOz0udtTWfvrPh38ZxQ8MzXCjR7JgSjfjcCXgFDg@mail.gmail.com>
Subject: Re: [PATCH] x86/msr: Fix build with older GCC versions
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, adrian15sgd@gmail.com, 
	Eric Snowberg <eric.snowberg@oracle.com>, glaubitz@physik.fu-berlin.de,
	jesusdf@gmail.com, Christian Hesse <list@eworm.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::544
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Apr 2019 13:33:19 -0000

LGTM.
Just a note: it's a correct usage of extern, just not consistent with
rest of codebase and not supported by old gcc

On Sat, Apr 13, 2019 at 12:02 AM Daniel Kiper <daniel.kiper@oracle.com> wro=
te:
>
> Some older GCC versions produce following error when x86 MSR modules are =
build:
>
>   In file included from commands/i386/rdmsr.c:29:0:
>   ../include/grub/i386/rdmsr.h:27:29: error: no previous prototype for =
=E2=80=98grub_msr_read=E2=80=99 [-Werror=3Dmissing-prototypes]
>    extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
>                                ^
>   cc1: all warnings being treated as errors
>
> This is due to incorrect use of extern keyword. So, replace it with
> static keyword.
>
> Additionally, fix incorrect coding style.
>
> Reported-by: Eric Snowberg <eric.snowberg@oracle.com>
> Reported-by: adrian15 <adrian15sgd@gmail.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  include/grub/i386/rdmsr.h | 3 ++-
>  include/grub/i386/wrmsr.h | 3 ++-
>  2 files changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
> index bddb7bbbb..c0a0c717a 100644
> --- a/include/grub/i386/rdmsr.h
> +++ b/include/grub/i386/rdmsr.h
> @@ -24,7 +24,8 @@
>   *       Accessing a reserved or unimplemented MSR address results in a =
GP#.
>   */
>
> -extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
> +static inline grub_uint64_t
> +grub_msr_read (grub_uint32_t msr_id)
>  {
>    grub_uint32_t low, high;
>
> diff --git a/include/grub/i386/wrmsr.h b/include/grub/i386/wrmsr.h
> index e14d7807f..dea60aed1 100644
> --- a/include/grub/i386/wrmsr.h
> +++ b/include/grub/i386/wrmsr.h
> @@ -24,7 +24,8 @@
>   *       Accessing a reserved or unimplemented MSR address results in a =
GP#.
>   */
>
> -extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t ms=
r_value)
> +static inline void
> +grub_msr_write(grub_uint32_t msr_id, grub_uint64_t msr_value)
>  {
>    grub_uint32_t low =3D msr_value, high =3D msr_value >> 32;
>
> --
> 2.11.0
>


--=20
Regards
Vladimir 'phcoder' Serbinenko

