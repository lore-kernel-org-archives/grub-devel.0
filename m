Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 690BEC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 02:29:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPvfS-0003Sf-Aq; Tue, 16 Jan 2024 21:28:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPvfQ-0003SX-QL
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:28:36 -0500
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPvfN-0000Og-Qw
 for grub-devel@gnu.org; Tue, 16 Jan 2024 21:28:36 -0500
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2cd1232a2c7so131117181fa.0
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 18:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705458510; x=1706063310; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=J1J9oR61K2PcagHvXbqB34UWqvliD7DIa65Qkw1qaeg=;
 b=QRUiYz86pLG3ghETKZPsUhAFkUkJIAzyG9q5Dw+MFrlL2HzKqHeKqv/TjJZJpkUcH6
 hplSXCpg9XgNcOBz218uvzoXfhTyLUKIKDAyqo8laHcCgc1V3kS2+s/KDO+4JvD5CWwm
 zAVrpcJZiVFaivWV7zsx3cvNc9SLihytP6tfYKedeATbOJTJAO07GI7jDoSzKkkU1u3A
 A30478UrmAWqQsD+wo/4RNITzRn/P37B0dlJj63y63HFaIayAKu0/cxaUiSvKML13ddM
 W9g/HFDUI4yyvHQdrigHH7PTvc84EuH7mfxjKBhLVGqEbsZIRKhyTPtol8tbQO6/X5Bt
 aqvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705458510; x=1706063310;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=J1J9oR61K2PcagHvXbqB34UWqvliD7DIa65Qkw1qaeg=;
 b=dvUi2SZ8wvS5wZuYV+vPZnV587eTeORkMUA4tmbeF7IWxUpkc7j7p/c8kzZZYYjH0d
 YVFULScQTS/eeoPxOQtAU6hvHPLPj6Oz8BzKaLiS4ncoyfKfjI4Ma6bmy3ylu/+Ry05v
 Xn3aJTfdpwFAQHBwd/xiqsfz6+2Iglg7eDNQVah4Iv10ZOdThcvTd9LzjK/FKOT6qv14
 lhJ8dULfTOxOxDJ14uNg18pO+KYdnsPBvVqZ0NrkVC0Q9snpZ56vRkaPjgNwjcUq86Rb
 M8TywRp2+sZIApp5zOd1rWIrH9hsqUwKml6azWj1kIsokzjLTanRp7Mads35ZPm6fJED
 Us2A==
X-Gm-Message-State: AOJu0YzRmiuQgIofbtxjS8UCMlm9ixrd+s3RVSYfZh05ggs6bXd3tO/U
 QwrTrTN/bqLcnUMa2aCKmmfZd3FQyNY8eowz0YY24jAxdYzy1UgI
X-Google-Smtp-Source: AGHT+IFb3P8d+cqDLoYW89jWIyX9KEc0VTnRAG7zyroQnUKWF6G8C7quqzFJu6ykIwkDCyD9uibfEO9HiHjOesC03DA=
X-Received: by 2002:a2e:9295:0:b0:2cd:98e4:552b with SMTP id
 d21-20020a2e9295000000b002cd98e4552bmr3544020ljh.10.1705458509885; Tue, 16
 Jan 2024 18:28:29 -0800 (PST)
MIME-Version: 1.0
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-4-glin@suse.com>
In-Reply-To: <20240116092100.1221-4-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 05:28:20 +0300
Message-ID: <CAEaD8JPoDZwvLF2BoTdNJUJjymhobGpQt3M+Z+7mps5_v6mR1g@mail.gmail.com>
Subject: Re: [PATCH v8 03/22] libtasn1: disable code not needed in grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, 
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com, 
 daniel.mihai@microsoft.com, jaredz@redhat.com, 
 Glenn Washburn <development@efficientek.com>, jejb@linux.ibm.com, 
 Michael Chang <mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6461050782534741783=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6461050782534741783==
Content-Type: multipart/alternative; boundary="000000000000a933cd060f1b0028"

--000000000000a933cd060f1b0028
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I would suggest something a bit more descriptive than if 0. What about
#ifdef GRUB_SKIPPED_IMPORTING ?

Le mar. 16 janv. 2024, 12:24, Gary Lin via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> From: Daniel Axtens <dja@axtens.net>
>
> We don't expect to be able to write ASN.1, only read it,
> so we can disable some code.
>
> Do that with #if 0/#endif, rather than deletion. This means
> that the difference between upstream and grub is smaller,
> which should make updating libtasn1 easier in the future.
>
> With these exclusions we also avoid the need for minmax.h,
> which is convenient because it means we don't have to
> import it from gnulib.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> Signed-off-by: Gary Lin <glin@suse.com>
> ---
>  grub-core/lib/libtasn1/lib/coding.c    | 12 ++++++++++--
>  grub-core/lib/libtasn1/lib/decoding.c  |  2 ++
>  grub-core/lib/libtasn1/lib/element.c   |  4 ++--
>  grub-core/lib/libtasn1/lib/errors.c    |  3 +++
>  grub-core/lib/libtasn1/lib/structure.c | 10 ++++++----
>  include/grub/libtasn1.h                | 15 +++++++++++++++
>  6 files changed, 38 insertions(+), 8 deletions(-)
>
> diff --git a/grub-core/lib/libtasn1/lib/coding.c
> b/grub-core/lib/libtasn1/lib/coding.c
> index ea5bc370e..841fe47a9 100644
> --- a/grub-core/lib/libtasn1/lib/coding.c
> +++ b/grub-core/lib/libtasn1/lib/coding.c
> @@ -30,11 +30,11 @@
>  #include "parser_aux.h"
>  #include <gstr.h>
>  #include "element.h"
> -#include "minmax.h"
>  #include <structure.h>
>
>  #define MAX_TAG_LEN 16
>
> +#if 0
>  /******************************************************/
>  /* Function : _asn1_error_description_value_not_found */
>  /* Description: creates the ErrorDescription string   */
> @@ -58,6 +58,7 @@ _asn1_error_description_value_not_found (asn1_node node=
,
>    Estrcat (ErrorDescription, "' not found");
>
>  }
> +#endif
>
>  /**
>   * asn1_length_der:
> @@ -244,6 +245,7 @@ asn1_encode_simple_der (unsigned int etype, const
> unsigned char *str,
>    return ASN1_SUCCESS;
>  }
>
> +#if 0
>  /******************************************************/
>  /* Function : _asn1_time_der                          */
>  /* Description: creates the DER coding for a TIME     */
> @@ -278,7 +280,7 @@ _asn1_time_der (unsigned char *str, int str_len,
> unsigned char *der,
>
>    return ASN1_SUCCESS;
>  }
> -
> +#endif
>
>  /*
>  void
> @@ -519,6 +521,7 @@ asn1_bit_der (const unsigned char *str, int bit_len,
>  }
>
>
> +#if 0
>  /******************************************************/
>  /* Function : _asn1_complete_explicit_tag             */
>  /* Description: add the length coding to the EXPLICIT */
> @@ -595,6 +598,7 @@ _asn1_complete_explicit_tag (asn1_node node, unsigned
> char *der,
>
>    return ASN1_SUCCESS;
>  }
> +#endif
>
>  const tag_and_class_st _asn1_tags[] =3D {
>    [ASN1_ETYPE_GENERALSTRING] =3D
> @@ -647,6 +651,8 @@ const tag_and_class_st _asn1_tags[] =3D {
>
>  unsigned int _asn1_tags_size =3D sizeof (_asn1_tags) / sizeof
> (_asn1_tags[0]);
>
> +
> +#if 0
>  /******************************************************/
>  /* Function : _asn1_insert_tag_der                    */
>  /* Description: creates the DER coding of tags of one */
> @@ -1423,3 +1429,5 @@ error:
>    asn1_delete_structure (&node);
>    return err;
>  }
> +
> +#endif
> \ No newline at end of file
> diff --git a/grub-core/lib/libtasn1/lib/decoding.c
> b/grub-core/lib/libtasn1/lib/decoding.c
> index b9245c486..92fc87c23 100644
> --- a/grub-core/lib/libtasn1/lib/decoding.c
> +++ b/grub-core/lib/libtasn1/lib/decoding.c
> @@ -1620,6 +1620,7 @@ asn1_der_decoding (asn1_node * element, const void
> *ider, int ider_len,
>    return asn1_der_decoding2 (element, ider, &ider_len, 0,
> errorDescription);
>  }
>
> +#if 0
>  /**
>   * asn1_der_decoding_element:
>   * @structure: pointer to an ASN1 structure
> @@ -1650,6 +1651,7 @@ asn1_der_decoding_element (asn1_node * structure,
> const char *elementName,
>  {
>    return asn1_der_decoding (structure, ider, len, errorDescription);
>  }
> +#endif
>
>  /**
>   * asn1_der_decoding_startEnd:
> diff --git a/grub-core/lib/libtasn1/lib/element.c
> b/grub-core/lib/libtasn1/lib/element.c
> index d4c558e10..5c7941e53 100644
> --- a/grub-core/lib/libtasn1/lib/element.c
> +++ b/grub-core/lib/libtasn1/lib/element.c
> @@ -191,7 +191,7 @@ _asn1_append_sequence_set (asn1_node node, struct
> node_tail_cache_st *pcache)
>    return ASN1_SUCCESS;
>  }
>
> -
> +#if 0
>  /**
>   * asn1_write_value:
>   * @node_root: pointer to a structure
> @@ -646,7 +646,7 @@ asn1_write_value (asn1_node node_root, const char
> *name,
>
>    return ASN1_SUCCESS;
>  }
> -
> +#endif
>
>  #define PUT_VALUE( ptr, ptr_size, data, data_size) \
>         *len =3D data_size; \
> diff --git a/grub-core/lib/libtasn1/lib/errors.c
> b/grub-core/lib/libtasn1/lib/errors.c
> index aef5dfe6f..0175ddedb 100644
> --- a/grub-core/lib/libtasn1/lib/errors.c
> +++ b/grub-core/lib/libtasn1/lib/errors.c
> @@ -57,6 +57,8 @@ static const libtasn1_error_entry error_algorithms[] =
=3D {
>    {0, 0}
>  };
>
> +
> +#if 0
>  /**
>   * asn1_perror:
>   * @error: is an error returned by a libtasn1 function.
> @@ -73,6 +75,7 @@ asn1_perror (int error)
>    const char *str =3D asn1_strerror (error);
>    fprintf (stderr, "LIBTASN1 ERROR: %s\n", str ? str : "(null)");
>  }
> +#endif
>
>  /**
>   * asn1_strerror:
> diff --git a/grub-core/lib/libtasn1/lib/structure.c
> b/grub-core/lib/libtasn1/lib/structure.c
> index 512dd601f..3e1e35ba5 100644
> --- a/grub-core/lib/libtasn1/lib/structure.c
> +++ b/grub-core/lib/libtasn1/lib/structure.c
> @@ -76,7 +76,7 @@ _asn1_find_left (asn1_node_const node)
>    return node->left;
>  }
>
> -
> +#if 0
>  int
>  _asn1_create_static_structure (asn1_node_const pointer,
>                                char *output_file_name, char *vector_name)
> @@ -155,7 +155,7 @@ _asn1_create_static_structure (asn1_node_const pointe=
r,
>
>    return ASN1_SUCCESS;
>  }
> -
> +#endif
>
>  /**
>   * asn1_array2tree:
> @@ -721,7 +721,7 @@ asn1_create_element (asn1_node_const definitions,
> const char *source_name,
>    return res;
>  }
>
> -
> +#if 0
>  /**
>   * asn1_print_structure:
>   * @out: pointer to the output file (e.g. stdout).
> @@ -1062,7 +1062,7 @@ asn1_print_structure (FILE * out, asn1_node_const
> structure, const char *name,
>         }
>      }
>  }
> -
> +#endif
>
>
>  /**
> @@ -1158,6 +1158,7 @@ asn1_find_structure_from_oid (asn1_node_const
> definitions,
>    return NULL;                 /* ASN1_ELEMENT_NOT_FOUND; */
>  }
>
> +#if 0
>  /**
>   * asn1_copy_node:
>   * @dst: Destination asn1 node.
> @@ -1207,6 +1208,7 @@ asn1_copy_node (asn1_node dst, const char *dst_name=
,
>
>    return result;
>  }
> +#endif
>
>  /**
>   * asn1_dup_node:
> diff --git a/include/grub/libtasn1.h b/include/grub/libtasn1.h
> index 51cc7879f..507e0679e 100644
> --- a/include/grub/libtasn1.h
> +++ b/include/grub/libtasn1.h
> @@ -318,6 +318,8 @@ extern "C"
>  /*  Functions definitions          */
>  /***********************************/
>
> +/* These functions are not used in grub and should not be referenced. */
> +# if 0
>    extern ASN1_API int
>      asn1_parser2tree (const char *file,
>                       asn1_node * definitions, char *error_desc);
> @@ -326,14 +328,17 @@ extern "C"
>      asn1_parser2array (const char *inputFileName,
>                        const char *outputFileName,
>                        const char *vectorName, char *error_desc);
> +# endif
>
>    extern ASN1_API int
>      asn1_array2tree (const asn1_static_node * array,
>                      asn1_node * definitions, char *errorDescription);
>
> +# if 0
>    extern ASN1_API void
>      asn1_print_structure (FILE * out, asn1_node_const structure,
>                           const char *name, int mode);
> +# endif
>
>    extern ASN1_API int
>      asn1_create_element (asn1_node_const definitions,
> @@ -347,9 +352,11 @@ extern "C"
>    extern ASN1_API int
>      asn1_delete_element (asn1_node structure, const char *element_name);
>
> +# if 0
>    extern ASN1_API int
>      asn1_write_value (asn1_node node_root, const char *name,
>                       const void *ivalue, int len);
> +# endif
>
>    extern ASN1_API int
>      asn1_read_value (asn1_node_const root, const char *name,
> @@ -366,9 +373,11 @@ extern "C"
>      asn1_number_of_elements (asn1_node_const element, const char *name,
>                              int *num);
>
> +# if 0
>    extern ASN1_API int
>      asn1_der_coding (asn1_node_const element, const char *name,
>                      void *ider, int *len, char *ErrorDescription);
> +# endif
>
>    extern ASN1_API int
>      asn1_der_decoding2 (asn1_node * element, const void *ider,
> @@ -379,6 +388,7 @@ extern "C"
>      asn1_der_decoding (asn1_node * element, const void *ider,
>                        int ider_len, char *errorDescription);
>
> +# if 0
>  /* Do not use. Use asn1_der_decoding() instead. */
>    extern ASN1_API int
>      asn1_der_decoding_element (asn1_node * structure,
> @@ -386,6 +396,7 @@ extern "C"
>                                const void *ider, int len,
>                                char *errorDescription)
>      _ASN1_GCC_ATTR_DEPRECATED;
> +# endif
>
>    extern ASN1_API int
>      asn1_der_decoding_startEnd (asn1_node element,
> @@ -411,12 +422,16 @@ extern "C"
>                                                             const char
>                                                             *oidValue);
>
> +# if 0
>      __LIBTASN1_PURE__
>      extern ASN1_API const char *asn1_check_version (const char
> *req_version);
> +# endif
>
>    __LIBTASN1_PURE__ extern ASN1_API const char *asn1_strerror (int error=
);
>
> +# if 0
>    extern ASN1_API void asn1_perror (int error);
> +# endif
>
>  # define ASN1_MAX_TAG_SIZE 4
>  # define ASN1_MAX_LENGTH_SIZE 9
> --
> 2.35.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a933cd060f1b0028
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I would suggest something a bit more descriptive than if =
0. What about #ifdef GRUB_SKIPPED_IMPORTING ?</div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 16 janv. 2024, 12:24, =
Gary Lin via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-deve=
l@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">From: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=3D"_bla=
nk" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
<br>
We don&#39;t expect to be able to write ASN.1, only read it,<br>
so we can disable some code.<br>
<br>
Do that with #if 0/#endif, rather than deletion. This means<br>
that the difference between upstream and grub is smaller,<br>
which should make updating libtasn1 easier in the future.<br>
<br>
With these exclusions we also avoid the need for minmax.h,<br>
which is convenient because it means we don&#39;t have to<br>
import it from gnulib.<br>
<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt;<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" target=3D"_bla=
nk" rel=3D"noreferrer">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/lib/libtasn1/lib/coding.c=C2=A0 =C2=A0 | 12 ++++++++++--<br=
>
=C2=A0grub-core/lib/libtasn1/lib/decoding.c=C2=A0 |=C2=A0 2 ++<br>
=C2=A0grub-core/lib/libtasn1/lib/element.c=C2=A0 =C2=A0|=C2=A0 4 ++--<br>
=C2=A0grub-core/lib/libtasn1/lib/errors.c=C2=A0 =C2=A0 |=C2=A0 3 +++<br>
=C2=A0grub-core/lib/libtasn1/lib/structure.c | 10 ++++++----<br>
=C2=A0include/grub/libtasn1.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 | 15 +++++++++++++++<br>
=C2=A06 files changed, 38 insertions(+), 8 deletions(-)<br>
<br>
diff --git a/grub-core/lib/libtasn1/lib/coding.c b/grub-core/lib/libtasn1/l=
ib/coding.c<br>
index ea5bc370e..841fe47a9 100644<br>
--- a/grub-core/lib/libtasn1/lib/coding.c<br>
+++ b/grub-core/lib/libtasn1/lib/coding.c<br>
@@ -30,11 +30,11 @@<br>
=C2=A0#include &quot;parser_aux.h&quot;<br>
=C2=A0#include &lt;gstr.h&gt;<br>
=C2=A0#include &quot;element.h&quot;<br>
-#include &quot;minmax.h&quot;<br>
=C2=A0#include &lt;structure.h&gt;<br>
<br>
=C2=A0#define MAX_TAG_LEN 16<br>
<br>
+#if 0<br>
=C2=A0/******************************************************/<br>
=C2=A0/* Function : _asn1_error_description_value_not_found */<br>
=C2=A0/* Description: creates the ErrorDescription string=C2=A0 =C2=A0*/<br=
>
@@ -58,6 +58,7 @@ _asn1_error_description_value_not_found (asn1_node node,<=
br>
=C2=A0 =C2=A0Estrcat (ErrorDescription, &quot;&#39; not found&quot;);<br>
<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/**<br>
=C2=A0 * asn1_length_der:<br>
@@ -244,6 +245,7 @@ asn1_encode_simple_der (unsigned int etype, const unsig=
ned char *str,<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
<br>
+#if 0<br>
=C2=A0/******************************************************/<br>
=C2=A0/* Function : _asn1_time_der=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
=C2=A0/* Description: creates the DER coding for a TIME=C2=A0 =C2=A0 =C2=A0=
*/<br>
@@ -278,7 +280,7 @@ _asn1_time_der (unsigned char *str, int str_len, unsign=
ed char *der,<br>
<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
-<br>
+#endif<br>
<br>
=C2=A0/*<br>
=C2=A0void<br>
@@ -519,6 +521,7 @@ asn1_bit_der (const unsigned char *str, int bit_len,<br=
>
=C2=A0}<br>
<br>
<br>
+#if 0<br>
=C2=A0/******************************************************/<br>
=C2=A0/* Function : _asn1_complete_explicit_tag=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0*/<br>
=C2=A0/* Description: add the length coding to the EXPLICIT */<br>
@@ -595,6 +598,7 @@ _asn1_complete_explicit_tag (asn1_node node, unsigned c=
har *der,<br>
<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0const tag_and_class_st _asn1_tags[] =3D {<br>
=C2=A0 =C2=A0[ASN1_ETYPE_GENERALSTRING] =3D<br>
@@ -647,6 +651,8 @@ const tag_and_class_st _asn1_tags[] =3D {<br>
<br>
=C2=A0unsigned int _asn1_tags_size =3D sizeof (_asn1_tags) / sizeof (_asn1_=
tags[0]);<br>
<br>
+<br>
+#if 0<br>
=C2=A0/******************************************************/<br>
=C2=A0/* Function : _asn1_insert_tag_der=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
=C2=A0/* Description: creates the DER coding of tags of one */<br>
@@ -1423,3 +1429,5 @@ error:<br>
=C2=A0 =C2=A0asn1_delete_structure (&amp;node);<br>
=C2=A0 =C2=A0return err;<br>
=C2=A0}<br>
+<br>
+#endif<br>
\ No newline at end of file<br>
diff --git a/grub-core/lib/libtasn1/lib/decoding.c b/grub-core/lib/libtasn1=
/lib/decoding.c<br>
index b9245c486..92fc87c23 100644<br>
--- a/grub-core/lib/libtasn1/lib/decoding.c<br>
+++ b/grub-core/lib/libtasn1/lib/decoding.c<br>
@@ -1620,6 +1620,7 @@ asn1_der_decoding (asn1_node * element, const void *i=
der, int ider_len,<br>
=C2=A0 =C2=A0return asn1_der_decoding2 (element, ider, &amp;ider_len, 0, er=
rorDescription);<br>
=C2=A0}<br>
<br>
+#if 0<br>
=C2=A0/**<br>
=C2=A0 * asn1_der_decoding_element:<br>
=C2=A0 * @structure: pointer to an ASN1 structure<br>
@@ -1650,6 +1651,7 @@ asn1_der_decoding_element (asn1_node * structure, con=
st char *elementName,<br>
=C2=A0{<br>
=C2=A0 =C2=A0return asn1_der_decoding (structure, ider, len, errorDescripti=
on);<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/**<br>
=C2=A0 * asn1_der_decoding_startEnd:<br>
diff --git a/grub-core/lib/libtasn1/lib/element.c b/grub-core/lib/libtasn1/=
lib/element.c<br>
index d4c558e10..5c7941e53 100644<br>
--- a/grub-core/lib/libtasn1/lib/element.c<br>
+++ b/grub-core/lib/libtasn1/lib/element.c<br>
@@ -191,7 +191,7 @@ _asn1_append_sequence_set (asn1_node node, struct node_=
tail_cache_st *pcache)<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
<br>
-<br>
+#if 0<br>
=C2=A0/**<br>
=C2=A0 * asn1_write_value:<br>
=C2=A0 * @node_root: pointer to a structure<br>
@@ -646,7 +646,7 @@ asn1_write_value (asn1_node node_root, const char *name=
,<br>
<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
-<br>
+#endif<br>
<br>
=C2=A0#define PUT_VALUE( ptr, ptr_size, data, data_size) \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 *len =3D data_size; \<br>
diff --git a/grub-core/lib/libtasn1/lib/errors.c b/grub-core/lib/libtasn1/l=
ib/errors.c<br>
index aef5dfe6f..0175ddedb 100644<br>
--- a/grub-core/lib/libtasn1/lib/errors.c<br>
+++ b/grub-core/lib/libtasn1/lib/errors.c<br>
@@ -57,6 +57,8 @@ static const libtasn1_error_entry error_algorithms[] =3D =
{<br>
=C2=A0 =C2=A0{0, 0}<br>
=C2=A0};<br>
<br>
+<br>
+#if 0<br>
=C2=A0/**<br>
=C2=A0 * asn1_perror:<br>
=C2=A0 * @error: is an error returned by a libtasn1 function.<br>
@@ -73,6 +75,7 @@ asn1_perror (int error)<br>
=C2=A0 =C2=A0const char *str =3D asn1_strerror (error);<br>
=C2=A0 =C2=A0fprintf (stderr, &quot;LIBTASN1 ERROR: %s\n&quot;, str ? str :=
 &quot;(null)&quot;);<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/**<br>
=C2=A0 * asn1_strerror:<br>
diff --git a/grub-core/lib/libtasn1/lib/structure.c b/grub-core/lib/libtasn=
1/lib/structure.c<br>
index 512dd601f..3e1e35ba5 100644<br>
--- a/grub-core/lib/libtasn1/lib/structure.c<br>
+++ b/grub-core/lib/libtasn1/lib/structure.c<br>
@@ -76,7 +76,7 @@ _asn1_find_left (asn1_node_const node)<br>
=C2=A0 =C2=A0return node-&gt;left;<br>
=C2=A0}<br>
<br>
-<br>
+#if 0<br>
=C2=A0int<br>
=C2=A0_asn1_create_static_structure (asn1_node_const pointer,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *output_file_name, char *vector_=
name)<br>
@@ -155,7 +155,7 @@ _asn1_create_static_structure (asn1_node_const pointer,=
<br>
<br>
=C2=A0 =C2=A0return ASN1_SUCCESS;<br>
=C2=A0}<br>
-<br>
+#endif<br>
<br>
=C2=A0/**<br>
=C2=A0 * asn1_array2tree:<br>
@@ -721,7 +721,7 @@ asn1_create_element (asn1_node_const definitions, const=
 char *source_name,<br>
=C2=A0 =C2=A0return res;<br>
=C2=A0}<br>
<br>
-<br>
+#if 0<br>
=C2=A0/**<br>
=C2=A0 * asn1_print_structure:<br>
=C2=A0 * @out: pointer to the output file (e.g. stdout).<br>
@@ -1062,7 +1062,7 @@ asn1_print_structure (FILE * out, asn1_node_const str=
ucture, const char *name,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
-<br>
+#endif<br>
<br>
<br>
=C2=A0/**<br>
@@ -1158,6 +1158,7 @@ asn1_find_structure_from_oid (asn1_node_const definit=
ions,<br>
=C2=A0 =C2=A0return NULL;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* ASN1_ELEMENT_NOT_FOUND; */<br>
=C2=A0}<br>
<br>
+#if 0<br>
=C2=A0/**<br>
=C2=A0 * asn1_copy_node:<br>
=C2=A0 * @dst: Destination asn1 node.<br>
@@ -1207,6 +1208,7 @@ asn1_copy_node (asn1_node dst, const char *dst_name,<=
br>
<br>
=C2=A0 =C2=A0return result;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/**<br>
=C2=A0 * asn1_dup_node:<br>
diff --git a/include/grub/libtasn1.h b/include/grub/libtasn1.h<br>
index 51cc7879f..507e0679e 100644<br>
--- a/include/grub/libtasn1.h<br>
+++ b/include/grub/libtasn1.h<br>
@@ -318,6 +318,8 @@ extern &quot;C&quot;<br>
=C2=A0/*=C2=A0 Functions definitions=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<b=
r>
=C2=A0/***********************************/<br>
<br>
+/* These functions are not used in grub and should not be referenced. */<b=
r>
+# if 0<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_parser2tree (const char *file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 asn1_node * definitions, char *error_desc);<br>
@@ -326,14 +328,17 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0 =C2=A0asn1_parser2array (const char *inputFileName,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const char *outputFileName,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0const char *vectorName, char *error_desc);<br>
+# endif<br>
<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_array2tree (const asn1_static_node * array,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0asn1_node * definitions, char *errorDescription);<br>
<br>
+# if 0<br>
=C2=A0 =C2=A0extern ASN1_API void<br>
=C2=A0 =C2=A0 =C2=A0asn1_print_structure (FILE * out, asn1_node_const struc=
ture,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 const char *name, int mode);<br>
+# endif<br>
<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_create_element (asn1_node_const definitions,<br>
@@ -347,9 +352,11 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_delete_element (asn1_node structure, const char *e=
lement_name);<br>
<br>
+# if 0<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_write_value (asn1_node node_root, const char *name=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 const void *ivalue, int len);<br>
+# endif<br>
<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_read_value (asn1_node_const root, const char *name=
,<br>
@@ -366,9 +373,11 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0 =C2=A0asn1_number_of_elements (asn1_node_const element, const=
 char *name,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int *num);<br>
<br>
+# if 0<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_der_coding (asn1_node_const element, const char *n=
ame,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0void *ider, int *len, char *ErrorDescription);<br>
+# endif<br>
<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_der_decoding2 (asn1_node * element, const void *id=
er,<br>
@@ -379,6 +388,7 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0 =C2=A0asn1_der_decoding (asn1_node * element, const void *ide=
r,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0int ider_len, char *errorDescription);<br>
<br>
+# if 0<br>
=C2=A0/* Do not use. Use asn1_der_decoding() instead. */<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_der_decoding_element (asn1_node * structure,<br>
@@ -386,6 +396,7 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const void *ider, int len,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *errorDescription)<br>
=C2=A0 =C2=A0 =C2=A0_ASN1_GCC_ATTR_DEPRECATED;<br>
+# endif<br>
<br>
=C2=A0 =C2=A0extern ASN1_API int<br>
=C2=A0 =C2=A0 =C2=A0asn1_der_decoding_startEnd (asn1_node element,<br>
@@ -411,12 +422,16 @@ extern &quot;C&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *oidValue);<=
br>
<br>
+# if 0<br>
=C2=A0 =C2=A0 =C2=A0__LIBTASN1_PURE__<br>
=C2=A0 =C2=A0 =C2=A0extern ASN1_API const char *asn1_check_version (const c=
har *req_version);<br>
+# endif<br>
<br>
=C2=A0 =C2=A0__LIBTASN1_PURE__ extern ASN1_API const char *asn1_strerror (i=
nt error);<br>
<br>
+# if 0<br>
=C2=A0 =C2=A0extern ASN1_API void asn1_perror (int error);<br>
+# endif<br>
<br>
=C2=A0# define ASN1_MAX_TAG_SIZE 4<br>
=C2=A0# define ASN1_MAX_LENGTH_SIZE 9<br>
-- <br>
2.35.3<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000a933cd060f1b0028--


--===============6461050782534741783==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6461050782534741783==--

