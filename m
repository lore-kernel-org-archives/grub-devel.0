Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfS82-00035g-5U
	for mharc-grub-devel@gnu.org; Sun, 31 May 2020 13:52:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36080)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jfS80-00035V-Fs
 for grub-devel@gnu.org; Sun, 31 May 2020 13:52:08 -0400
Received: from mail-qt1-x842.google.com ([2607:f8b0:4864:20::842]:33237)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jfS7y-00078I-Nf
 for grub-devel@gnu.org; Sun, 31 May 2020 13:52:08 -0400
Received: by mail-qt1-x842.google.com with SMTP id e16so6066398qtg.0
 for <grub-devel@gnu.org>; Sun, 31 May 2020 10:52:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dyfis.net; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=eYfYT5JSkb4XZvEDsBUoLL10F4sHEYzydVv/rI6K4WQ=;
 b=dSQYrDCWA20jCJzf9OMKKfbTqGPogiAOlporvha9JKWWxVEkH9z7KczCYPRyADQOJQ
 L0nMXnUni560xKfl6dwK2PjdKl4FRCY4nY7tBR/G3DGT7Wk6PcZEW2C/hCL0dLql2wDh
 m9rld26roTpWcHnn8WAUoGzYw8EotZY2PgLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=eYfYT5JSkb4XZvEDsBUoLL10F4sHEYzydVv/rI6K4WQ=;
 b=PckwkIhBXZYoK5r9jiwA0RvvUgUiXd+y0CNYbmNVnxc6Ot7FoZJjCkFH2uAl7lN4f3
 +i/bX1HOoxabBioKFM2FyOWjP4Wt7bo5duherWxzCnM4cQU0FM16Z8V2zjLc93TKwquj
 UUKyDpFlQYU7msJnWD1+iPhBTsX8XJxiX5ysDqD52MbGjQhy5ldgN04bQu91NSUv1t+0
 l91DBoM48VMANZ+5UJc1FZ2Fu9HK5tQFvwsU8gjgZWi0QJw6fJndBXgN9YiKdwaDmQSc
 kWOIPnd9rhdAoyEEPAnVtkm3mI6aNPK/E8xhFCWcUtg7k4OxWTEt7NgK5R4+kijWw6/d
 DlDQ==
X-Gm-Message-State: AOAM532l/AHN/CJTvhRDiieat3VOz9fvyLg52zr7jZAferOWs2mvD4UF
 Wx5GOaf90Dy+QDwphnUVv11/FA6t/85+Zgw4Qgj4h0bAW1k=
X-Google-Smtp-Source: ABdhPJxfUw8KXzH+GLNfgFcfIGU155YtMokaqfu1WsJ90huqsZOtazS3SlkzH39BygJ5y/9yihjqTn9q1Var+KIHEOY=
X-Received: by 2002:ac8:5646:: with SMTP id 6mr18104001qtt.296.1590947524676; 
 Sun, 31 May 2020 10:52:04 -0700 (PDT)
MIME-Version: 1.0
References: <20200530211727.GA9870@shiny5l>
In-Reply-To: <20200530211727.GA9870@shiny5l>
From: Charles Duffy <charles@dyfis.net>
Date: Sun, 31 May 2020 12:51:53 -0500
Message-ID: <CAEHm_shGEqkE7cRvZV9u5+9fwHA=DJskkxPgje-9RaAkM1o7aA@mail.gmail.com>
Subject: Re: [PATCH] pgp: Recognize issuer subpackets in either hashed or
 unhashed sections
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000010a5fc05a6f5568c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::842;
 envelope-from=charles@dyfis.net; helo=mail-qt1-x842.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 31 May 2020 17:52:08 -0000

--00000000000010a5fc05a6f5568c
Content-Type: text/plain; charset="UTF-8"

Looking at the mailing list archive, it appears that the patch may have
been munged by line wrap (unclear as to why; used `mutt -H` to send `git
format-patch`'s output).

Regardless, if it doesn't apply for anyone, a byte-for-byte unmodified copy
can also be found at
https://raw.githubusercontent.com/charles-dyfis-net/grub-openpgp-compat-test/fa5029ee0c2a8be073b05245c247c2610b5f864d/0001-pgp-Recognize-issuer-subpackets-in-either-hashed-or-.patch
<https://raw.githubusercontent.com/charles-dyfis-net/grub-openpgp-compat-test/master/0001-pgp-Recognize-issuer-subpackets-in-either-hashed-or-.patch>

Thanks/apologies/&c.,
-- Charles

On Sat, May 30, 2020 at 4:20 PM Charles Duffy <charles@dyfis.net> wrote:

> Currently, GRUB's OpenPGP signature parsing searches for the issuer
> field (specifying the key to use) only in the unhashed portion of the
> signature.
>
> RFC 4880 permits almost all fields (with the sole exception of signature
> creation time, which MUST be recognized only in the hashed area) to be
> present either in hashed or unhashed areas; and specifies that
> implementations should use the unhashed area only for "advisory
> information".
>
> While GnuPG's decision to consider issuer ID advisory is defensible
> (after all, one could simply do an exhaustive search of known public
> keys in its absence), it is not the only valid decision; in particular,
> the Go x/crypto/openpgp library chooses to store issuer ID in the hashed
> area.
>
> Without this patch, trying to verify a valid signature made by
> x/crypto/openpgp results in `error: public key 00000000 not found.`,
> because the `keyid` variable is unpopulated.
>
> This patch, originally written by Ignat Korchagin and ported to GRUB
> 2.04 by Daniel Axtens, remedies this. I (Charles Duffy) have tried to
> address review comments on the original requesting that named constants
> be used to enhance readability.
>
> There are still outstanding compatibility issues parsing public keys
> not serialized by GnuPG; these may be addressed in a later patch.
>
> Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> Signed-off-by: Charles Duffy <charles@dyfis.net>
> ---
>  grub-core/commands/pgp.c | 137 +++++++++++++++++++++++++++------------
>  1 file changed, 97 insertions(+), 40 deletions(-)
>
> diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c
> index bbf6871fe..b49b997c4 100644
> --- a/grub-core/commands/pgp.c
> +++ b/grub-core/commands/pgp.c
> @@ -39,6 +39,17 @@ enum
>      OPTION_SKIP_SIG = 0
>    };
>
> +enum
> +  {
> +    OPENPGP_SIG_SUBPACKET_TYPE_ISSUER = 16 /* subpacket contains 8-octet
> key id, see RFC4880 5.2.3.5 */
> +  };
> +
> +enum
> +  {
> +    OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT = 192,
> +    OPENPGP_SIG_SUBPACKET_LEN_5BYTE_CONST = 255
> +  };
> +
>  static const struct grub_arg_option options[] =
>    {
>      {"skip-sig", 's', 0,
> @@ -448,6 +459,47 @@ struct grub_pubkey_context
>    void *hash_context;
>  };
>
> +static grub_uint64_t
> +grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t
> sub_len)
> +{
> +  const grub_uint8_t *ptr;
> +  grub_uint32_t l;
> +  grub_uint64_t keyid = 0;
> +
> +  for (ptr = sub; ptr < sub + sub_len; ptr += l)
> +    {
> +      /* this algorithm is expressely given in RFC 4880 5.2.3.1 to parse
> length
> +       * specifications, which may be 1-byte, 2-byte or 5-bytes long */
> +      if (*ptr < OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT)
> +       l = *ptr++;
> +      /* 2-octet length field; the two high bits used to specify this
> format
> +       * are not part of the data, and the value as a whole is offset to
> avoid
> +       * having multiple ways to specify values that would fit in the
> 1-byte
> +       * form */
> +      else if (*ptr < OPENPGP_SIG_SUBPACKET_LEN_5BYTE_CONST)
> +       {
> +         if (ptr + 1 >= sub + sub_len)
> +           break;
> +         l = (((ptr[0] - OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT) <<
> GRUB_CHAR_BIT) | ptr[1])
> +                + OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT;
> +         ptr += 2;
> +       }
> +      /* 5-octet length field, 0xff constant followed by 4-byte value */
> +      else
> +       {
> +         if (ptr + 5 >= sub + sub_len)
> +           break;
> +         l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> +         ptr += 5;
> +       }
> +      /* determine whether we found the packet we're looking for */
> +      if (*ptr == OPENPGP_SIG_SUBPACKET_TYPE_ISSUER && l >= 8)
> +       keyid = grub_get_unaligned64 (ptr + 1);
> +    }
> +
> +  return keyid;
> +}
> +
>  static grub_err_t
>  grub_verify_signature_init (struct grub_pubkey_context *ctxt, grub_file_t
> sig)
>  {
> @@ -520,7 +572,7 @@ grub_verify_signature_real (struct grub_pubkey_context
> *ctxt,
>    gcry_mpi_t mpis[10];
>    grub_uint8_t pk = ctxt->v4.pkeyalgo;
>    grub_size_t i;
> -  grub_uint8_t *readbuf = NULL;
> +  grub_uint8_t *readbuf = NULL, *subpacket_buf = NULL;
>    unsigned char *hval;
>    grub_ssize_t rem = grub_be_to_cpu16 (ctxt->v4.hashed_sub);
>    grub_uint32_t headlen = grub_cpu_to_be32 (rem + 6);
> @@ -538,17 +590,29 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v, sizeof (ctxt->v));
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v4, sizeof (ctxt->v4));
> -  while (rem)
> +
> +  subpacket_buf = grub_malloc (rem);
> +  if (!subpacket_buf)
> +    goto fail;
> +
> +  r = 0;
> +  while (r < rem)
>      {
> -      r = grub_file_read (ctxt->sig, readbuf,
> -                         rem < READBUF_SIZE ? rem : READBUF_SIZE);
> -      if (r < 0)
> -       goto fail;
> -      if (r == 0)
> +      grub_ssize_t rr = grub_file_read (ctxt->sig, subpacket_buf + r, rem
> - r);
> +      if (rr < 0)
> +        goto fail;
> +      if (rr == 0)
>         break;
> -      ctxt->hash->write (ctxt->hash_context, readbuf, r);
> -      rem -= r;
> +      r += rr;
>      }
> +  if (r != rem)
> +    goto fail;
> +  ctxt->hash->write (ctxt->hash_context, subpacket_buf, rem);
> +
> +  keyid = grub_subpacket_keyid_search (subpacket_buf, rem);
> +  grub_free (subpacket_buf);
> +  subpacket_buf = NULL;
> +
>    ctxt->hash->write (ctxt->hash_context, &ctxt->v, sizeof (ctxt->v));
>    s = 0xff;
>    ctxt->hash->write (ctxt->hash_context, &s, sizeof (s));
> @@ -556,37 +620,27 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>    r = grub_file_read (ctxt->sig, &unhashed_sub, sizeof (unhashed_sub));
>    if (r != sizeof (unhashed_sub))
>      goto fail;
> -  {
> -    grub_uint8_t *ptr;
> -    grub_uint32_t l;
> -    rem = grub_be_to_cpu16 (unhashed_sub);
> -    if (rem > READBUF_SIZE)
> -      goto fail;
> -    r = grub_file_read (ctxt->sig, readbuf, rem);
> -    if (r != rem)
> -      goto fail;
> -    for (ptr = readbuf; ptr < readbuf + rem; ptr += l)
> -      {
> -       if (*ptr < 192)
> -         l = *ptr++;
> -       else if (*ptr < 255)
> -         {
> -           if (ptr + 1 >= readbuf + rem)
> -             break;
> -           l = (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
> -           ptr += 2;
> -         }
> -       else
> -         {
> -           if (ptr + 5 >= readbuf + rem)
> -             break;
> -           l = grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
> -           ptr += 5;
> -         }
> -       if (*ptr == 0x10 && l >= 8)
> -         keyid = grub_get_unaligned64 (ptr + 1);
> -      }
> -  }
> +
> +  rem = grub_be_to_cpu16 (unhashed_sub);
> +  subpacket_buf = grub_malloc (rem);
> +  if (!subpacket_buf)
> +    goto fail;
> +
> +  r = 0;
> +  while (r < rem)
> +    {
> +     grub_ssize_t rr = grub_file_read (ctxt->sig, subpacket_buf + r, rem
> - r);
> +     if (rr < 0)
> +       goto fail;
> +     if (rr == 0)
> +       break;
> +     r += rr;
> +    }
> +  if (r != rem)
> +    goto fail;
> +
> +  if (keyid == 0)
> +    keyid = grub_subpacket_keyid_search (subpacket_buf, rem);
>
>    ctxt->hash->final (ctxt->hash_context);
>
> @@ -656,10 +710,13 @@ grub_verify_signature_real (struct
> grub_pubkey_context *ctxt,
>      goto fail;
>
>    grub_free (readbuf);
> +  grub_free (subpacket_buf);
>
>    return GRUB_ERR_NONE;
>
>   fail:
> +  if (subpacket_buf)
> +    grub_free (subpacket_buf);
>    grub_free (readbuf);
>    if (!grub_errno)
>      return grub_error (GRUB_ERR_BAD_SIGNATURE, N_("bad signature"));
> --
> 2.25.4
>
>

--00000000000010a5fc05a6f5568c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Looking at the mailing list archive, it appears that the p=
atch may have been munged by line wrap (unclear as to why; used `mutt -H` t=
o send `git format-patch`&#39;s output).<div><div><br></div><div>Regardless=
, if it doesn&#39;t apply for anyone, a byte-for-byte unmodified copy can a=
lso be found at=C2=A0<a href=3D"https://raw.githubusercontent.com/charles-d=
yfis-net/grub-openpgp-compat-test/master/0001-pgp-Recognize-issuer-subpacke=
ts-in-either-hashed-or-.patch">https://raw.githubusercontent.com/charles-dy=
fis-net/grub-openpgp-compat-test/fa5029ee0c2a8be073b05245c247c2610b5f864d/0=
001-pgp-Recognize-issuer-subpackets-in-either-hashed-or-.patch</a></div></d=
iv><div><br></div><div>Thanks/apologies/&amp;c.,</div><div>-- Charles</div>=
</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=
On Sat, May 30, 2020 at 4:20 PM Charles Duffy &lt;<a href=3D"mailto:charles=
@dyfis.net">charles@dyfis.net</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">Currently, GRUB&#39;s OpenPGP signature parsin=
g searches for the issuer<br>
field (specifying the key to use) only in the unhashed portion of the<br>
signature.<br>
<br>
RFC 4880 permits almost all fields (with the sole exception of signature<br=
>
creation time, which MUST be recognized only in the hashed area) to be<br>
present either in hashed or unhashed areas; and specifies that<br>
implementations should use the unhashed area only for &quot;advisory<br>
information&quot;.<br>
<br>
While GnuPG&#39;s decision to consider issuer ID advisory is defensible<br>
(after all, one could simply do an exhaustive search of known public<br>
keys in its absence), it is not the only valid decision; in particular,<br>
the Go x/crypto/openpgp library chooses to store issuer ID in the hashed<br=
>
area.<br>
<br>
Without this patch, trying to verify a valid signature made by<br>
x/crypto/openpgp results in `error: public key 00000000 not found.`,<br>
because the `keyid` variable is unpopulated.<br>
<br>
This patch, originally written by Ignat Korchagin and ported to GRUB<br>
2.04 by Daniel Axtens, remedies this. I (Charles Duffy) have tried to<br>
address review comments on the original requesting that named constants<br>
be used to enhance readability.<br>
<br>
There are still outstanding compatibility issues parsing public keys<br>
not serialized by GnuPG; these may be addressed in a later patch.<br>
<br>
Signed-off-by: Ignat Korchagin &lt;<a href=3D"mailto:ignat@cloudflare.com" =
target=3D"_blank">ignat@cloudflare.com</a>&gt;<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank">dja@axtens.net</a>&gt;<br>
Signed-off-by: Charles Duffy &lt;<a href=3D"mailto:charles@dyfis.net" targe=
t=3D"_blank">charles@dyfis.net</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/pgp.c | 137 +++++++++++++++++++++++++++-----------=
-<br>
=C2=A01 file changed, 97 insertions(+), 40 deletions(-)<br>
<br>
diff --git a/grub-core/commands/pgp.c b/grub-core/commands/pgp.c<br>
index bbf6871fe..b49b997c4 100644<br>
--- a/grub-core/commands/pgp.c<br>
+++ b/grub-core/commands/pgp.c<br>
@@ -39,6 +39,17 @@ enum<br>
=C2=A0 =C2=A0 =C2=A0OPTION_SKIP_SIG =3D 0<br>
=C2=A0 =C2=A0};<br>
<br>
+enum<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 OPENPGP_SIG_SUBPACKET_TYPE_ISSUER =3D 16 /* subpacket contai=
ns 8-octet key id, see RFC4880 5.2.3.5 */<br>
+=C2=A0 };<br>
+<br>
+enum<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT =3D 192,<br>
+=C2=A0 =C2=A0 OPENPGP_SIG_SUBPACKET_LEN_5BYTE_CONST =3D 255<br>
+=C2=A0 };<br>
+<br>
=C2=A0static const struct grub_arg_option options[] =3D<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0{&quot;skip-sig&quot;, &#39;s&#39;, 0,<br>
@@ -448,6 +459,47 @@ struct grub_pubkey_context<br>
=C2=A0 =C2=A0void *hash_context;<br>
=C2=A0};<br>
<br>
+static grub_uint64_t<br>
+grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t sub_le=
n)<br>
+{<br>
+=C2=A0 const grub_uint8_t *ptr;<br>
+=C2=A0 grub_uint32_t l;<br>
+=C2=A0 grub_uint64_t keyid =3D 0;<br>
+<br>
+=C2=A0 for (ptr =3D sub; ptr &lt; sub + sub_len; ptr +=3D l)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* this algorithm is expressely given in RFC 4880 5.2=
.3.1 to parse length<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* specifications, which may be 1-byte, 2-byte o=
r 5-bytes long */<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr &lt; OPENPGP_SIG_SUBPACKET_LEN_2BYTE_LIMIT)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D *ptr++;<br>
+=C2=A0 =C2=A0 =C2=A0 /* 2-octet length field; the two high bits used to sp=
ecify this format<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* are not part of the data, and the value as a =
whole is offset to avoid<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* having multiple ways to specify values that w=
ould fit in the 1-byte<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* form */<br>
+=C2=A0 =C2=A0 =C2=A0 else if (*ptr &lt; OPENPGP_SIG_SUBPACKET_LEN_5BYTE_CO=
NST)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 1 &gt;=3D sub + sub_len)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D (((ptr[0] - OPENPGP_SIG_SUBPACKET_=
LEN_2BYTE_LIMIT) &lt;&lt; GRUB_CHAR_BIT) | ptr[1])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + OPENPGP_SIG_SUBP=
ACKET_LEN_2BYTE_LIMIT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 /* 5-octet length field, 0xff constant followed by 4-=
byte value */<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 5 &gt;=3D sub + sub_len)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D grub_be_to_cpu32 (grub_get_unalign=
ed32 (ptr + 1));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 5;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 /* determine whether we found the packet we&#39;re lo=
oking for */<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr =3D=3D OPENPGP_SIG_SUBPACKET_TYPE_ISSUER &am=
p;&amp; l &gt;=3D 8)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0keyid =3D grub_get_unaligned64 (ptr + 1);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return keyid;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_verify_signature_init (struct grub_pubkey_context *ctxt, grub_fi=
le_t sig)<br>
=C2=A0{<br>
@@ -520,7 +572,7 @@ grub_verify_signature_real (struct grub_pubkey_context =
*ctxt,<br>
=C2=A0 =C2=A0gcry_mpi_t mpis[10];<br>
=C2=A0 =C2=A0grub_uint8_t pk =3D ctxt-&gt;v4.pkeyalgo;<br>
=C2=A0 =C2=A0grub_size_t i;<br>
-=C2=A0 grub_uint8_t *readbuf =3D NULL;<br>
+=C2=A0 grub_uint8_t *readbuf =3D NULL, *subpacket_buf =3D NULL;<br>
=C2=A0 =C2=A0unsigned char *hval;<br>
=C2=A0 =C2=A0grub_ssize_t rem =3D grub_be_to_cpu16 (ctxt-&gt;v4.hashed_sub)=
;<br>
=C2=A0 =C2=A0grub_uint32_t headlen =3D grub_cpu_to_be32 (rem + 6);<br>
@@ -538,17 +590,29 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v, sizeof (ctxt-&gt;v));<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v4, sizeof (ctxt-&gt;v4));<br>
-=C2=A0 while (rem)<br>
+<br>
+=C2=A0 subpacket_buf =3D grub_malloc (rem);<br>
+=C2=A0 if (!subpacket_buf)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 r =3D 0;<br>
+=C2=A0 while (r &lt; rem)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 r =3D grub_file_read (ctxt-&gt;sig, readbuf,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0rem &lt; READBUF_SIZE ? rem : READBUF_SIZE);<br>
-=C2=A0 =C2=A0 =C2=A0 if (r &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 =C2=A0 =C2=A0 if (r =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ssize_t rr =3D grub_file_read (ctxt-&gt;sig, sub=
packet_buf + r, rem - r);<br>
+=C2=A0 =C2=A0 =C2=A0 if (rr &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0 if (rr =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 =C2=A0 ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, readb=
uf, r);<br>
-=C2=A0 =C2=A0 =C2=A0 rem -=3D r;<br>
+=C2=A0 =C2=A0 =C2=A0 r +=3D rr;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 if (r !=3D rem)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, subpacket_buf, rem)=
;<br>
+<br>
+=C2=A0 keyid =3D grub_subpacket_keyid_search (subpacket_buf, rem);<br>
+=C2=A0 grub_free (subpacket_buf);<br>
+=C2=A0 subpacket_buf =3D NULL;<br>
+<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;ctxt-&gt;=
v, sizeof (ctxt-&gt;v));<br>
=C2=A0 =C2=A0s =3D 0xff;<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;write (ctxt-&gt;hash_context, &amp;s, sizeof=
 (s));<br>
@@ -556,37 +620,27 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
=C2=A0 =C2=A0r =3D grub_file_read (ctxt-&gt;sig, &amp;unhashed_sub, sizeof =
(unhashed_sub));<br>
=C2=A0 =C2=A0if (r !=3D sizeof (unhashed_sub))<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 grub_uint8_t *ptr;<br>
-=C2=A0 =C2=A0 grub_uint32_t l;<br>
-=C2=A0 =C2=A0 rem =3D grub_be_to_cpu16 (unhashed_sub);<br>
-=C2=A0 =C2=A0 if (rem &gt; READBUF_SIZE)<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 r =3D grub_file_read (ctxt-&gt;sig, readbuf, rem);<br>
-=C2=A0 =C2=A0 if (r !=3D rem)<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 for (ptr =3D readbuf; ptr &lt; readbuf + rem; ptr +=3D l)<br=
>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr &lt; 192)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D *ptr++;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (*ptr &lt; 255)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 1 &gt;=3D readbuf + rem=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D (((ptr[0] &amp; ~192) &lt;&=
lt; GRUB_CHAR_BIT) | ptr[1]) + 192;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 2;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr + 5 &gt;=3D readbuf + rem=
)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0l =3D grub_be_to_cpu32 (grub_get_=
unaligned32 (ptr + 1));<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D 5;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr =3D=3D 0x10 &amp;&amp; l &gt;=3D 8)<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0keyid =3D grub_get_unaligned64 (ptr + 1)=
;<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 }<br>
+<br>
+=C2=A0 rem =3D grub_be_to_cpu16 (unhashed_sub);<br>
+=C2=A0 subpacket_buf =3D grub_malloc (rem);<br>
+=C2=A0 if (!subpacket_buf)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 r =3D 0;<br>
+=C2=A0 while (r &lt; rem)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0grub_ssize_t rr =3D grub_file_read (ctxt-&gt;sig, subp=
acket_buf + r, rem - r);<br>
+=C2=A0 =C2=A0 =C2=A0if (rr &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 =C2=A0if (rr =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0r +=3D rr;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (r !=3D rem)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 if (keyid =3D=3D 0)<br>
+=C2=A0 =C2=A0 keyid =3D grub_subpacket_keyid_search (subpacket_buf, rem);<=
br>
<br>
=C2=A0 =C2=A0ctxt-&gt;hash-&gt;final (ctxt-&gt;hash_context);<br>
<br>
@@ -656,10 +710,13 @@ grub_verify_signature_real (struct grub_pubkey_contex=
t *ctxt,<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
<br>
=C2=A0 =C2=A0grub_free (readbuf);<br>
+=C2=A0 grub_free (subpacket_buf);<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
<br>
=C2=A0 fail:<br>
+=C2=A0 if (subpacket_buf)<br>
+=C2=A0 =C2=A0 grub_free (subpacket_buf);<br>
=C2=A0 =C2=A0grub_free (readbuf);<br>
=C2=A0 =C2=A0if (!grub_errno)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_SIGNATURE, N_(&quot;bad=
 signature&quot;));<br>
-- <br>
2.25.4<br>
<br>
</blockquote></div>

--00000000000010a5fc05a6f5568c--

