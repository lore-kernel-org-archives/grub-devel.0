Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1avtXl-0007zp-7P
	for mharc-grub-devel@gnu.org; Thu, 28 Apr 2016 17:32:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1avtXj-0007xk-Df
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:32:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1avtXi-0004vc-77
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:32:15 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:35606)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1avtXi-0004vO-2k
	for grub-devel@gnu.org; Thu, 28 Apr 2016 17:32:14 -0400
Received: by mail-yw0-x22e.google.com with SMTP id g133so129468045ywb.2
	for <grub-devel@gnu.org>; Thu, 28 Apr 2016 14:32:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=K8u9NWwBqOO3kmRlcTT5NCM4ARmxCGbaLRW5hJ16KGU=;
	b=CaWXDmMGT8uFCpfcdTdFyLIktTtkLU9SFE3u0/KPS78aQIOu1Jz+1iJg4O4vqhFGpu
	MUpMVwRJu6D41VipDLlwnHAy6n6TQZiwnuohWqP5X9QU+uCfJFsvHDwQv9hXRtzuQhbA
	OGOwVzVsamTnSEskM9jVCLChJ4piVRDUPUaJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=K8u9NWwBqOO3kmRlcTT5NCM4ARmxCGbaLRW5hJ16KGU=;
	b=DedutwSgeFiorS+L+Q5wZ5j0rtYDgDviVFalFKGATatcJjEk/W2zVRIsNtCpMEY8DS
	ojU/sxyohbJIZdDL8S3Op8XEcBVDjWExFW8mRROHdOIkA7XGH+nujmRPuR1hMrFqQpp7
	emVAGrk1Ez5bO0ifa3Np6Cy3jFdehtNbBZtmFAhyQJ1sH9hyQxRe7HNb+aAYeEioLQEu
	cLAP8BYIOCJ1NVg0pwoY/+J727WYlrMP+iwqxqoeHCaTyyA6G/X0/zX8mgDTWB+Xm98d
	5/iOb4sn+mLmebxTPSdOXE6BSOPFvMOogTHtwPkniLp9Sgx8iv9KnjDZhfP/AnzGuuBE
	Ee0Q==
X-Gm-Message-State: AOPr4FXo3T4L/IiIuOOdo3EH+Nhc99HE3RWRppT8QztTgjTljbeicG6KoOquzfukFLPKeOgwMH/Tfd3h07wYoeFh
MIME-Version: 1.0
X-Received: by 10.13.252.197 with SMTP id m188mr9110617ywf.281.1461879133349; 
	Thu, 28 Apr 2016 14:32:13 -0700 (PDT)
Received: by 10.13.217.74 with HTTP; Thu, 28 Apr 2016 14:32:13 -0700 (PDT)
In-Reply-To: <46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
	<CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
	<CALrw=nHq+2kova4Lt+MawyF4+iaVHh4syVVYjkZgvNwweLpZ8Q@mail.gmail.com>
	<46B0C4EA-6158-4F12-A6EE-D2903327C8DB@cloudflare.com>
Date: Thu, 28 Apr 2016 22:32:13 +0100
Message-ID: <CALrw=nGOyceHTHX_BQd8en6Eb9S76BJ3dRvAZ-6SFZQ4AVy8xw@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Thu, 28 Apr 2016 21:32:16 -0000

Is this going to 2.02? I think it should, because it is a bug.

On Thu, Apr 21, 2016 at 5:54 PM, Ignat Korchagin <ignat@cloudflare.com> wrote:
> Best of both worlds: I left the READBUF_SIZE as is for the rest of the code, but rather reallocate the buffer with appropriate length for subpackets specifically. Hashing is outside of the keyid search function, so the name is good this time.
>
> Still did not get your response about PGP private test key. If it is not available, I can regenerate it and resign all test files for future use.
>
> diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
> index 4268eaa..91e1da6 100644
> --- a/grub-core/commands/verify.c
> +++ b/grub-core/commands/verify.c
> @@ -445,6 +445,38 @@
>    return ret;
>  }
>
> +static grub_uint64_t
> +grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t sub_len)
> +{
> +  const grub_uint8_t *ptr;
> +  grub_uint32_t l;
> +  grub_uint64_t keyid = 0;
> +
> +  for (ptr = sub; ptr < sub + sub_len; ptr += l)
> +    {
> +      if (*ptr < 192)
> +       l = *ptr++;
> +      else if (*ptr < 255)
> +       {
> +         if (ptr + 1 >= sub + sub_len)
> +           break;
> +         l = (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
> +         ptr += 2;
> +       }
> +      else
> +       {
> +         if (ptr + 5 >= sub + sub_len)
> +           break;
> +         l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> +         ptr += 5;
> +       }
> +      if (*ptr == 0x10 && l >= 8)
> +       keyid = grub_get_unaligned64 (ptr + 1);
> +    }
> +
> +  return keyid;
> +}
> +
>  static grub_err_t
>  grub_verify_signature_real (char *buf, grub_size_t size,
>                             grub_file_t f, grub_file_t sig,
> @@ -529,20 +561,31 @@
>             break;
>           hash->write (context, readbuf, r);
>         }
> +    grub_free (readbuf);
> +
> +    readbuf = grub_malloc (rem);
> +    if (!readbuf)
> +      goto fail;
>
>      hash->write (context, &v, sizeof (v));
>      hash->write (context, &v4, sizeof (v4));
> -    while (rem)
> +
> +    r = 0;
> +    while (r < rem)
>        {
> -       r = grub_file_read (sig, readbuf,
> -                           rem < READBUF_SIZE ? rem : READBUF_SIZE);
> -       if (r < 0)
> +       grub_ssize_t rr = grub_file_read (sig, readbuf + r, rem - r);
> +       if (rr < 0)
>           goto fail;
> -       if (r == 0)
> +       if (rr == 0)
>           break;
> -       hash->write (context, readbuf, r);
> -       rem -= r;
> +       r += rr;
>        }
> +    if (r != rem)
> +      goto fail;
> +    hash->write (context, readbuf, rem);
> +    keyid = grub_subpacket_keyid_search (readbuf, rem);
> +    grub_free (readbuf);
> +
>      hash->write (context, &v, sizeof (v));
>      s = 0xff;
>      hash->write (context, &s, sizeof (s));
> @@ -550,40 +593,34 @@
>      r = grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
>      if (r != sizeof (unhashed_sub))
>        goto fail;
> -    {
> -      grub_uint8_t *ptr;
> -      grub_uint32_t l;
> -      rem = grub_be_to_cpu16 (unhashed_sub);
> -      if (rem > READBUF_SIZE)
> -       goto fail;
> -      r = grub_file_read (sig, readbuf, rem);
> -      if (r != rem)
> -       goto fail;
> -      for (ptr = readbuf; ptr < readbuf + rem; ptr += l)
> -       {
> -         if (*ptr < 192)
> -           l = *ptr++;
> -         else if (*ptr < 255)
> -           {
> -             if (ptr + 1 >= readbuf + rem)
> -               break;
> -             l = (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
> -             ptr += 2;
> -           }
> -         else
> -           {
> -             if (ptr + 5 >= readbuf + rem)
> -               break;
> -             l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> -             ptr += 5;
> -           }
> -         if (*ptr == 0x10 && l >= 8)
> -           keyid = grub_get_unaligned64 (ptr + 1);
> -       }
> -    }
> +    rem = grub_be_to_cpu16 (unhashed_sub);
> +    readbuf = grub_malloc (rem);
> +    if (!readbuf)
> +      goto fail;
> +
> +    r = 0;
> +    while (r < rem)
> +      {
> +       grub_ssize_t rr = grub_file_read (sig, readbuf + r, rem - r);
> +       if (rr < 0)
> +         goto fail;
> +       if (rr == 0)
> +         break;
> +       r += rr;
> +      }
> +    if (r != rem)
> +      goto fail;
> +
> +    if (keyid == 0)
> +      keyid = grub_subpacket_keyid_search (readbuf, rem);
> +    grub_free (readbuf);
>
>      hash->final (context);
>
> +    readbuf = grub_zalloc (READBUF_SIZE);
> +    if (!readbuf)
> +      goto fail;
> +
>      grub_dprintf ("crypt", "alive\n");
>
>      hval = hash->read (context);
>

