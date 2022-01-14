Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8DHP-0006Uv-Vq
	for mharc-grub-devel@gnu.org; Thu, 13 Jan 2022 22:29:33 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55766)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8DHN-0006Uc-C5
 for grub-devel@gnu.org; Thu, 13 Jan 2022 22:29:29 -0500
Received: from [2607:f8b0:4864:20::f30] (port=34729
 helo=mail-qv1-xf30.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8DHK-00051X-VG
 for grub-devel@gnu.org; Thu, 13 Jan 2022 22:29:29 -0500
Received: by mail-qv1-xf30.google.com with SMTP id iw1so9026811qvb.1
 for <grub-devel@gnu.org>; Thu, 13 Jan 2022 19:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=zud411b7WErPQ2Zofa2aS2z9HxTFFqYb6sYvRUvdUbI=;
 b=DI1BRBnC0yOp5g4cU2xrMgnY7hvzs+WVbzpJgveJP6jKFrhpXbbdz1fio44KMGIAqY
 7BJcBMWYQh3Es7TKHCv47YX1H+1cGnzeFiIvls4CeQTpIY3ndDzqpvsLoAVN6jzXDLOS
 aZgOVqX11bj4FNBdjQ98yc4u+cwPzea0lgNHlQ4CtwkRTDIu0CckLrjQ/6bDoMRxAB99
 /7oI/j+UjoCTY+ZNGK2rWqrOHECcqi60kAgUw0YeAYpAvArS1aJYy4S8ogQ6P/JZG4pm
 fg3M2e5xTz4yC4svExGt+qwH54V9l9APFgDv7X5ggw03H8N+EsPTptaU5wl8pxQMG7hg
 0K3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=zud411b7WErPQ2Zofa2aS2z9HxTFFqYb6sYvRUvdUbI=;
 b=dTQb5vS/rlmoPwYLWMV4qIWz3IwcYp4bVRyVNla+9dgAJ75t3CfjoHqACDhBQqv1cm
 7odQjvYD0XWtist3Bz9lHItH2ceIE9qeNMGf27epsc5mX3DuHGR5PFbdJE/jXnrAXfYv
 9IAzr9S9G5pcrU4IR9uPN6JQVKGxjEXCEaJpIOHGgFtHcxiyqh0/AkKGqIHFGLxZn43c
 xsQdQwS8rudPU/5kMNnST2DFEjnktdFYG2wYR3NdG4S9YxMocnq8QjrbEkaGvTVk2w7o
 AbwXzdP9p6S2/2RZ97GHuL32YNNi47XfN+AgcFLZOZtKN09fMMI15sm6vAiHFLuUAw5H
 49wQ==
X-Gm-Message-State: AOAM530p7cHrPMhse6sqqIjq2L6iWke0SqYIPKE6NnwsbnDJTd5N/Tzs
 UlsTyym4e8BCknGG6wCHDsr6dg==
X-Google-Smtp-Source: ABdhPJxDx2QkAU2IDWVwW8jNfTcUABmi6pfU4qhIl8HkXwx01wI0PlZsM8/AF6FsCmHyonDdnSc+Ew==
X-Received: by 2002:a05:6214:c84:: with SMTP id
 r4mr6269790qvr.54.1642130965013; 
 Thu, 13 Jan 2022 19:29:25 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([163.172.58.132])
 by smtp.gmail.com with ESMTPSA id m18sm264878qkn.103.2022.01.13.19.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jan 2022 19:29:24 -0800 (PST)
Date: Thu, 13 Jan 2022 21:26:57 -0600
From: Glenn Washburn <development@efficientek.com>
To: Jamo <jamofer@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] http module is not checking correctly HTTP headers
Message-ID: <20220113212657.0d52af2d@crass-HP-ZBook-15-G2>
In-Reply-To: <20220113230556.162283-1-jamofer@gmail.com>
References: <CAO3k2X1E2Zistzt7HTBTQL7kbdSUqfUhPuKL2Zoj1BZvA8cK7Q@mail.gmail.com>
 <20220113230556.162283-1-jamofer@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f30
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f30;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf30.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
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
X-List-Received-Date: Fri, 14 Jan 2022 03:29:29 -0000

On Fri, 14 Jan 2022 00:05:59 +0100
Jamo <jamofer@gmail.com> wrote:

> From: Javier Moragon <jamofer@gmail.com>
> 
> I applied the last suggestion in this patch and I've finally realized 
> how to use git send-email.
> 
> I'm sorry for the unnecesary mails and I hope for next contributions
> I won't make the same mistakes, Thank you!

No worries, we all had to learn at some point. There are still a couple
issues. One is that this space is for the commit message. For instance,
based on your first email it might be:

  According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
  shall be case insensitive and we are now forced to read headers like
  `Content-Length` capitalized.

  The problem with that is when a HTTP server responds with a
  `content-length` header in lowercase GRUB gets stuck because HTTP
  module doesn't know the length of the transmision and the call never
  ends.

Another issue is that when you update a patch, you should update its
version number. See the "-v" option in git-format-patch. Also, the list
convention is to start a new thread when submitting an updated patch.
So no need to do have an "In-Reply-To" header on the next update.

> 
> ---

If you want to have some text that will not get recorded in the commit,
like the text after your email above, you can put that here.

>  grub-core/net/http.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..7a56ec7ef 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -130,7 +130,7 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>        data->first_line_recv = 1;
>        return GRUB_ERR_NONE;
>      }
> -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
> +  if (grub_strncasecmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
>        == 0 && !data->size_recv)
>      {
>        ptr += sizeof ("Content-Length: ") - 1;
> @@ -138,8 +138,8 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>        data->size_recv = 1;
>        return GRUB_ERR_NONE;
>      }
> -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> -		   sizeof ("Transfer-Encoding: chunked") - 1) == 0)
> +  if (grub_strncasecmp (ptr, "Transfer-Encoding: chunked",
> +                        sizeof ("Transfer-Encoding: chunked") - 1) == 0)

Almost there. The code style guidelines for this project use a TAB
character for every 8 spaces. It looks like you used all spaces to do
the indent.

>      {
>        data->chunked = 1;
>        return GRUB_ERR_NONE;

Glenn

