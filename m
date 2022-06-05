Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nxvVC-0001LK-40
	for mharc-grub-devel@gnu.org; Sun, 05 Jun 2022 15:01:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37068)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvV9-0001JG-Ba
 for grub-devel@gnu.org; Sun, 05 Jun 2022 15:01:27 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31]:46068)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvV6-0005ja-8f
 for grub-devel@gnu.org; Sun, 05 Jun 2022 15:01:25 -0400
Received: by mail-vs1-xe31.google.com with SMTP id q14so11973202vsr.12
 for <grub-devel@gnu.org>; Sun, 05 Jun 2022 12:01:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=edAsQ9YVyZwNvZxpj27dkhqOIVczgJQT0i8jPxVf9K0=;
 b=rTkRb1yQvVXFjD5h2G/YNBuy4NYcNTYNLaHFjnyryvDwxepvmraUkEi9Ae7+B45w5E
 bL+Nc7TP86dL47UIaNVFu6R5p0kCr3grHkkfPlIyeTQhtRlq0QDyTMvtGWx1S/kkghVb
 TyUmF/qeX6+n4+Kvx3dlPC+bqz+MhrrH24Q6jomzHkEETokXTzQvxCT1cwnnKVNWYjG0
 yvSWYd9B9INK9Bx4j6kfIEoQDZqc2Yb7QVMBprligaNNJw3obID6XBXiNa0lJqOv08ki
 pN/JXSU3CVl2MqK4VLnB9voBuD4E50MVIMziA+bXV3TmVxqany4B96wMxRVpnSW8nga6
 KAQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=edAsQ9YVyZwNvZxpj27dkhqOIVczgJQT0i8jPxVf9K0=;
 b=cyJFCIM9Gz8ezQJWA1TMpCswmdhIwqS/trGoVEEB3BNIsoePbmnYiOcpV7TC+YYXVA
 OOvOuBscgpR8TboSqXbOQiaqlvAgS15qBHVGPT782WDKgKUmSy8HV5qXtqSgclS4Xaq6
 6LBo3sSuotb1q6CotIPLZJ5k7pp71f7wpNBxyovnQUQ/t9ZdeQ3fJfFOyDtdZB9MVfX2
 Bmobeju/UKNvz4TxXByYpncMSJlA3YyZrV1fo3mt3UPBgKLbT5/Z4BqV4gRndrrfT8Dn
 652zE43SrQl5FlhtoctJqI0TRBANiJbFlXScF3NEdmpq8WnneeQT/iVVRoHp0D1wJxTB
 8pvA==
X-Gm-Message-State: AOAM533z/fnfZPtTA81zsygD5tkgZOZqU90CgRVOX3twsDvL7tR1VVF7
 0FlYX0Q4JMU4h3K7/XU5IQD+EQ==
X-Google-Smtp-Source: ABdhPJzr8F/DJOOh7GWTv095TnN/yiy2pJlZV9G8N8HbuSdom3m+qgsZ5aIkbxpE2WqybBRwQSNAzQ==
X-Received: by 2002:a05:6102:a84:b0:34b:b9a7:f174 with SMTP id
 n4-20020a0561020a8400b0034bb9a7f174mr779050vsg.71.1654455682833; 
 Sun, 05 Jun 2022 12:01:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 s5-20020a67eac5000000b00348d42f7de6sm1444584vso.14.2022.06.05.12.01.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jun 2022 12:01:22 -0700 (PDT)
Date: Sun, 5 Jun 2022 14:00:44 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <20220605140044.5140c94e@crass-HP-ZBook-15-G2>
In-Reply-To: <3055f9f2fb2e2b418c037a4a3c1059b05f8b2701.1653926123.git.ps@pks.im>
References: <cover.1653926123.git.ps@pks.im>
 <3055f9f2fb2e2b418c037a4a3c1059b05f8b2701.1653926123.git.ps@pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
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
X-List-Received-Date: Sun, 05 Jun 2022 19:01:27 -0000

On Mon, 30 May 2022 18:01:01 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> JSON strings require certain characters to be encoded, either by using a
> single reverse solidus character "\" for a set of popular characters, or
> by using a Unicode representation of "\uXXXXX". The jsmn library doesn't
> handle unescaping for us, so we must implement this functionality for
> ourselves.
> 
> Add a new function `grub_json_unescape ()` that takes a potentially
> escaped JSON string as input and returns a new unescaped string.
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/lib/json/json.c | 98 +++++++++++++++++++++++++++++++++++++++
>  grub-core/lib/json/json.h | 12 +++++
>  2 files changed, 110 insertions(+)
> 
> diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
> index 1c20c75ea..3e5e25f79 100644
> --- a/grub-core/lib/json/json.c
> +++ b/grub-core/lib/json/json.c
> @@ -262,3 +262,101 @@ grub_json_getint64 (grub_int64_t *out, const grub_json_t *parent, const char *ke
>  
>    return GRUB_ERR_NONE;
>  }
> +
> +grub_err_t
> +grub_json_unescape (char **out, size_t *outlen, const char *in, size_t inlen)

Why not grub_size_t instead of size_t?

> +{
> +  grub_err_t ret = GRUB_ERR_NONE;
> +  size_t inpos, resultpos;

Same here.

> +  char *result;
> +
> +  result = grub_calloc (1, inlen + 1);

Should check for grub_calloc failure.

I like the idea of being able to do an inplace conversion if in ==
*out, which would save on memory and be safe as the out string length
should always be less than or equal to the length of the in string.
I'll admit its not really necessary for the current use-case.

> +
> +  for (inpos = resultpos = 0; inpos < inlen; inpos++)
> +    {
> +      if (in[inpos] == '\\')
> +	{
> +	  inpos++;
> +	  if (inpos >= inlen)
> +	    {
> +	      ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Expected escaped character");
> +	      goto err;
> +	    }
> +
> +	  switch (in[inpos])
> +	    {
> +	      case '"':
> +		result[resultpos++] = '"'; break;
> +	      case '/':
> +		result[resultpos++] = '/'; break;
> +	      case '\\':
> +		result[resultpos++] = '\\'; break;
> +	      case 'b':
> +		result[resultpos++] = '\b'; break;
> +	      case 'f':
> +		result[resultpos++] = '\f'; break;
> +	      case 'r':
> +		result[resultpos++] = '\r'; break;
> +	      case 'n':
> +		result[resultpos++] = '\n'; break;
> +	      case 't':
> +		result[resultpos++] = '\t'; break;
> +	      case 'u':
> +		{
> +		  unsigned char values[4] = {0};
> +		  int i;
> +
> +		  inpos++;
> +		  if (inpos + ARRAY_SIZE(values) > inlen)
> +		    {
> +		      ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Unicode sequence too short");
> +		      goto err;
> +		    }
> +
> +		  for (i = 0; i < 4; i++)
> +		    {
> +		      char c = in[inpos++];
> +
> +		      if (c >= '0' && c <= '9')
> +			values[i] = c - '0';
> +		      else if (c >= 'A' && c <= 'F')
> +			values[i] = c - 'A' + 10;
> +		      else if (c >= 'a' && c <= 'f')
> +			values[i] = c - 'a' + 10;
> +		      else
> +			{
> +			  ret = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +					    "Unicode sequence with invalid character '%c'", c);
> +			  goto err;
> +			}
> +		    }
> +
> +		  if (values[0] != 0 || values[1] != 0)
> +		    result[resultpos++] = values[0] << 4 | values[1];
> +		  result[resultpos++] = values[2] << 4 | values[3];
> +
> +		  /* Offset the increment that's coming in via the loop increment. */
> +		  inpos--;
> +
> +		  break;
> +		}
> +	      default:
> +		ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Unrecognized escaped character '%c'", in[inpos]);
> +		goto err;
> +	    }
> +	}
> +      else
> +	{
> +	  result[resultpos++] = in[inpos];
> +	}

Iirc, Daniel has questioned the need for brackets when the block is
one line.

> +    }
> +
> +  *out = result;
> +  *outlen = resultpos;

Might be good to check these, out and outlen, pointers for NULL before
using.

> +
> +err:
> +  if (ret != GRUB_ERR_NONE)
> +    grub_free (result);
> +
> +  return GRUB_ERR_NONE;

This should be "return ret;", otherwise this function always returns
success, even when it sets grub_errno.

> +}
> diff --git a/grub-core/lib/json/json.h b/grub-core/lib/json/json.h
> index 4ea2a22d8..37a5a5f57 100644
> --- a/grub-core/lib/json/json.h
> +++ b/grub-core/lib/json/json.h
> @@ -125,4 +125,16 @@ extern grub_err_t EXPORT_FUNC(grub_json_getint64) (grub_int64_t *out,
>  						   const grub_json_t *parent,
>  						   const char *key);
>  
> +/*
> + * Unescape escaped characters and Unicode sequences in the
> + * given JSON-encoded string. Returns a newly allocated string
> + * passed back via the `out` parameter that has a length of
> + * `*outlen`.
> + *
> + * See https://datatracker.ietf.org/doc/html/rfc8259#section-7 for more
> + * information on escaping in JSON.
> + */
> +extern grub_err_t EXPORT_FUNC(grub_json_unescape) (char **out, size_t *outlen,
> +						   const char *in, size_t inlen);
> +
>  #endif

Glenn

