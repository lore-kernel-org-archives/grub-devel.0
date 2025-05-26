Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3C18C5AD49
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 19:54:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJdtW-0002or-Mr; Mon, 26 May 2025 15:53:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uJdtU-0002od-5T
 for grub-devel@gnu.org; Mon, 26 May 2025 15:53:56 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uJdtR-0005DO-74
 for grub-devel@gnu.org; Mon, 26 May 2025 15:53:55 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3106217268dso23397681fa.1
 for <grub-devel@gnu.org>; Mon, 26 May 2025 12:53:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748289230; x=1748894030; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=psPFIfnkUguPVmNKZQSVB1zuqq1oJEOh6x/9HC3qah8=;
 b=JkLvBY2sS446UomW+OegNzCKNqrxZK7tSixc2u9TOB7++4xzZciUfXPxAg8Kctl7JP
 AkdMHYnLQ76agJ6fTXo2MjfQVDW9bKKD4WnM7exZRJgzixKk7tcikDap1UfrL2rJiVcG
 bEWfgmIJlSwhxg4D+2xJTAzG23IyAlrw+SoxzE/ZcX1iiU3Z4yzR0O5GObRIKWReSOSR
 WbGWL1WRkU4ISB7WWbaJm9tt73HfpVn1hp3jLUCTBjJlcKS4IPzmm/OLrnVn9uSMjard
 UvF9FJgNC5FFvwMKV7JyuCwHAcUq6l5XBLsDDNf2SEt1/l3XpybCeJ/kZu3M/TSKx4Qv
 vOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748289230; x=1748894030;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=psPFIfnkUguPVmNKZQSVB1zuqq1oJEOh6x/9HC3qah8=;
 b=nEmWAy/fvNO6FXz4SofMVA08B2KO3QOv6fIZa1AvjuJ0znOxPOa9IcimiQ2ZTuKfqm
 6xWUtRB2NMQKOy4cQbgjNUscXQP3d5gHmMLTda/ayMwnfsIt1zPK176796AXduhuxLpg
 1i2R22RPSGKrClNLjGisGpft5s0S59vKgwrNsdXYMybDEtNVr3veQbVDVUHNCuceY1yl
 PMWb9laE/XFtuym47KGlTzpetjST5O70AfaKUHorLbq94N+RVSVc1tAX/RuJkF7TSF16
 K1xkEI5dx8azygR82zycH0Iyvw5MWvcxNU83KmSzN71jIuhkDhq46AAcaMyB1UCUaYnJ
 usSA==
X-Gm-Message-State: AOJu0Yygq32IQLcYxj6LDPT7QiAKxON4oB813Jx8A4JQ59GvFd9qz8BJ
 9Slw4+m7y1EKxeos1PzN9nO47qMzU9T7Rsq9g/QxE+8AXd4GjHlC3bWJvKmNxivjqzVoi5YGbqC
 MWnX8DySmQe+XUbrFGwjqPwGEWppdkQLbhdj5
X-Gm-Gg: ASbGncsAGTSgWOV6bXPwFwTGvV/dMt77UDkBeV1Xm3IH07waSjJJqG7R3l9C0/Nvsta
 ySsMnGRBkED2T4Y9amMTtYzbr0SOGL2TnSR7HeaC3eAv+0MCI9QLAQrwVwGcxK6zK61riPVbmwt
 nSbirsxACCRfubZ9P/x+3okGLZb55qotJLCQ==
X-Google-Smtp-Source: AGHT+IH6FL3lnjI78wlgYQmhjA3ALAxaZ55GpxIPDxGBuiX7eWi09jvpG9DVaQp7K9cseNHxzJm8AEw3+s02crDVjgo=
X-Received: by 2002:a05:651c:4181:b0:328:d9f:5ae7 with SMTP id
 38308e7fff4ca-3295b9e6ec6mr25137931fa.23.1748289230096; Mon, 26 May 2025
 12:53:50 -0700 (PDT)
MIME-Version: 1.0
References: <853421b8-f534-45a9-9c21-0769148fc4a5@jwo.cz>
In-Reply-To: <853421b8-f534-45a9-9c21-0769148fc4a5@jwo.cz>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 26 May 2025 22:53:41 +0300
X-Gm-Features: AX0GCFsi-EjgSzL6bcZc-OP5O7erfzeqhknKVSeOu1r89AMhQZW08A6tAWjarV0
Message-ID: <CAEaD8JMwPCu_cQ1axeaP2k9uHki5J9DW=6vgAbqXbtcrPFx-ZQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] Exporting variables to upper levels
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============1887642262264999756=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1887642262264999756==
Content-Type: multipart/alternative; boundary="000000000000864ea106360f4e65"

--000000000000864ea106360f4e65
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please explain what problem you try to solve. Bash doesn't do anything of
the kind. Why should we? Looks like a solution without a problem

Regards
Vladimir 'phcoder' Serbinenko

Le lun. 26 mai 2025, 20:34, Ji=C5=99=C3=AD 'bindiff' Wolker via Grub-devel =
<
grub-devel@gnu.org> a =C3=A9crit :

> This adds new options =E2=80=98-g=E2=80=99 and =E2=80=98-u=E2=80=99 to th=
e =E2=80=98export=E2=80=99 command.
>
> By default, the =E2=80=98export=E2=80=99 command exports the variables to
> lower environment context nesting levels, but not to the upper levels.
> This behavior is left unchanged from the original version.
>
> Using of the =E2=80=98-g=E2=80=99 option allows exporting of the given va=
riable(s)
> even to the upper levels.
>
> The =E2=80=98-u=E2=80=99 option complements the default behavior of =E2=
=80=98export=E2=80=99 command:
> It causes the variable to become local, i.e., un-exported.
> ---
>   grub-core/kern/env.c       | 11 ++++--
>   grub-core/normal/context.c | 70 ++++++++++++++++++++++++++++++--------
>   include/grub/env.h         | 11 +++++-
>   3 files changed, 75 insertions(+), 17 deletions(-)
>
> diff --git a/grub-core/kern/env.c b/grub-core/kern/env.c
> index 764068896..6b60c71de 100644
> --- a/grub-core/kern/env.c
> +++ b/grub-core/kern/env.c
> @@ -231,7 +231,8 @@ grub_register_variable_hook (const char *name,
>   }
>    grub_err_t
> -grub_env_export (const char *name)
> +grub_env_set_export_mode (const char *name,
> +                         enum grub_env_var_export mode)
>   {
>     struct grub_env_var *var;
>   @@ -245,7 +246,13 @@ grub_env_export (const char *name)
>         return err;
>         var =3D grub_env_find (name);
>       }
> -  var->global =3D 1;
> +  var->global =3D mode;
>      return GRUB_ERR_NONE;
>   }
> +
> +grub_err_t
> +grub_env_export (const char *name)
> +{
> +  return grub_env_set_export_mode (name, grub_env_var_exported);
> +}
> diff --git a/grub-core/normal/context.c b/grub-core/normal/context.c
> index ba185e915..8abe5065c 100644
> --- a/grub-core/normal/context.c
> +++ b/grub-core/normal/context.c
> @@ -22,6 +22,7 @@
>   #include <grub/misc.h>
>   #include <grub/mm.h>
>   #include <grub/command.h>
> +#include <grub/extcmd.h>
>   #include <grub/normal.h>
>   #include <grub/i18n.h>
>   @@ -88,7 +89,7 @@ grub_env_new_context (int export_all)
>                 grub_env_context_close ();
>                 return grub_errno;
>               }
> -           grub_env_export (var->name);
> +           grub_env_set_export_mode (var->name, var->global);
>             grub_register_variable_hook (var->name, var->read_hook,
> var->write_hook);
>           }
>       }
> @@ -115,31 +116,52 @@ grub_err_t
>   grub_env_context_close (void)
>   {
>     struct grub_env_context *context;
> +  struct grub_env_context *original_context;
>     int i;
>     struct menu_pointer *menu;
> +  grub_err_t last_err =3D GRUB_ERR_NONE;
>      if (! grub_current_context->prev)
>       return grub_error (GRUB_ERR_BAD_ARGUMENT,
>                        "cannot close the initial context");
>   -  /* Free the variables associated with this context.  */
> +  /* Restore the previous context.  */
> +  original_context =3D grub_current_context;
> +  context =3D grub_current_context->prev;
> +  grub_current_context =3D context;
> +
> +  /* Re-export global variables to the upper context. */
> +
>     for (i =3D 0; i < HASHSZ; i++)
>       {
>         struct grub_env_var *p, *q;
>   -      for (p =3D grub_current_context->vars[i]; p; p =3D q)
> +      for (p =3D original_context->vars[i]; p; p =3D q)
>         {
>           q =3D p->next;
> +
> +         /* Copy global variables to the upper context. */
> +         if (p->global =3D=3D grub_env_var_global) {
> +           if (grub_env_set (p->name, p->value) !=3D GRUB_ERR_NONE)
> +             {
> +               last_err =3D grub_errno;
> +             }
> +           else
> +             {
> +               grub_env_set_export_mode (p->name, p->global);
> +               grub_register_variable_hook (p->name, p->read_hook,
> p->write_hook);
> +             }
> +         }
> +
> +         /* Free the variables associated with this context.  */
>             grub_free (p->name);
>           grub_free (p->value);
>           grub_free (p);
>         }
>       }
>   -  /* Restore the previous context.  */
> -  context =3D grub_current_context->prev;
> -  grub_free (grub_current_context);
> -  grub_current_context =3D context;
> +  /* Free the previous context. */
> +  grub_free (original_context);
>      menu =3D current_menu->prev;
>     if (current_menu->menu)
> @@ -181,34 +203,54 @@ grub_env_extractor_close (int source)
>     return err;
>   }
>   -static grub_command_t export_cmd;
> +static grub_extcmd_t export_cmd;
>    static grub_err_t
> -grub_cmd_export (struct grub_command *cmd __attribute__ ((unused)),
> +grub_cmd_export (grub_extcmd_context_t ctxt,
>                  int argc, char **args)
>   {
> +  struct grub_arg_list *state =3D ctxt->state;
>     int i;
>   +  enum grub_env_var_export mode =3D grub_env_var_exported;
> +  if (state[0].set)
> +    mode =3D grub_env_var_local;
> +  if (state[1].set)
> +    mode =3D grub_env_var_global;
> +  if (state[0].set && state[1].set)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                      N_("canot use both -u and -a at once"));
> +
>     if (argc < 1)
>       return grub_error (GRUB_ERR_BAD_ARGUMENT,
>                        N_("one argument expected"));
>      for (i =3D 0; i < argc; i++)
> -    grub_env_export (args[i]);
> +    grub_env_set_export_mode (args[i], mode);
>      return 0;
>   }
>   +static const struct grub_arg_option export_options[] =3D
> +  {
> +    {"unexport", 'u', 0, N_("Undo exporting the variable."), 0, 0},
> +    {"global", 'g', 0, N_("Export also to parent contexts."), 0, 0},
> +    {0, 0, 0, 0, 0, 0}
> +  };
> +
>   void
>   grub_context_init (void)
>   {
> -  export_cmd =3D grub_register_command ("export", grub_cmd_export,
> -                                     N_("ENVVAR [ENVVAR] ..."),
> -                                     N_("Export variables."));
> +  export_cmd =3D grub_register_extcmd ("export", grub_cmd_export,
> +                                    GRUB_COMMAND_ACCEPT_DASH
> +                                    | GRUB_COMMAND_OPTIONS_AT_START,
> +                                    N_("[-u|-g] ENVVAR [ENVVAR] ..."),
> +                                    N_("Export variables."),
> +                                    export_options);
>   }
>    void
>   grub_context_fini (void)
>   {
> -  grub_unregister_command (export_cmd);
> +  grub_unregister_extcmd (export_cmd);
>   }
> diff --git a/include/grub/env.h b/include/grub/env.h
> index 6b9379a30..4634c09d3 100644
> --- a/include/grub/env.h
> +++ b/include/grub/env.h
> @@ -31,6 +31,13 @@ typedef const char *(*grub_env_read_hook_t) (struct
> grub_env_var *var,
>   typedef char *(*grub_env_write_hook_t) (struct grub_env_var *var,
>                                         const char *val);
>   +enum grub_env_var_export
> +{
> +  grub_env_var_local    =3D 0,
> +  grub_env_var_exported =3D 1,
> +  grub_env_var_global   =3D 2,
> +};
> +
>   struct grub_env_var
>   {
>     char *name;
> @@ -40,7 +47,7 @@ struct grub_env_var
>     struct grub_env_var *next;
>     struct grub_env_var **prevp;
>     struct grub_env_var *sorted_next;
> -  int global;
> +  enum grub_env_var_export global;
>   };
>    grub_err_t EXPORT_FUNC(grub_env_set) (const char *name, const char
> *val);
> @@ -58,6 +65,8 @@ grub_err_t EXPORT_FUNC(grub_register_variable_hook)
> (const char *name,
>   grub_err_t grub_env_context_open (void);
>   grub_err_t grub_env_context_close (void);
>   grub_err_t EXPORT_FUNC(grub_env_export) (const char *name);
> +grub_err_t EXPORT_FUNC(grub_env_set_export_mode) (const char *name,
> +                                                 enum grub_env_var_expor=
t
> mode);
>    void grub_env_unset_menu (void);
>   grub_menu_t grub_env_get_menu (void);
> --
> 2.45.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000864ea106360f4e65
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Please explain what problem you try to solve. Bash d=
oesn&#39;t do anything of the kind. Why should we? Looks like a solution wi=
thout a problem</div><div><br></div><div data-smartmail=3D"gmail_signature"=
>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><div c=
lass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_=
attr">Le lun. 26 mai 2025, 20:34, Ji=C5=99=C3=AD &#39;bindiff&#39; Wolker v=
ia Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This ad=
ds new options =E2=80=98-g=E2=80=99 and =E2=80=98-u=E2=80=99 to the =E2=80=
=98export=E2=80=99 command.<br>
<br>
By default, the =E2=80=98export=E2=80=99 command exports the variables to<b=
r>
lower environment context nesting levels, but not to the upper levels.<br>
This behavior is left unchanged from the original version.<br>
<br>
Using of the =E2=80=98-g=E2=80=99 option allows exporting of the given vari=
able(s)<br>
even to the upper levels.<br>
<br>
The =E2=80=98-u=E2=80=99 option complements the default behavior of =E2=80=
=98export=E2=80=99 command:<br>
It causes the variable to become local, i.e., un-exported.<br>
---<br>
=C2=A0 grub-core/kern/env.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 11 ++++--<br>
=C2=A0 grub-core/normal/context.c | 70 ++++++++++++++++++++++++++++++------=
--<br>
=C2=A0 include/grub/env.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 11 +++++-<br>
=C2=A0 3 files changed, 75 insertions(+), 17 deletions(-)<br>
<br>
diff --git a/grub-core/kern/env.c b/grub-core/kern/env.c<br>
index 764068896..6b60c71de 100644<br>
--- a/grub-core/kern/env.c<br>
+++ b/grub-core/kern/env.c<br>
@@ -231,7 +231,8 @@ grub_register_variable_hook (const char *name,<br>
=C2=A0 }<br>
=C2=A0 =C2=A0grub_err_t<br>
-grub_env_export (const char *name)<br>
+grub_env_set_export_mode (const char *name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0enum grub_env_var_export mode)<br>
=C2=A0 {<br>
=C2=A0 =C2=A0 struct grub_env_var *var;<br>
=C2=A0 @@ -245,7 +246,13 @@ grub_env_export (const char *name)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 var =3D grub_env_find (name);<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 var-&gt;global =3D 1;<br>
+=C2=A0 var-&gt;global =3D mode;<br>
=C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0 }<br>
+<br>
+grub_err_t<br>
+grub_env_export (const char *name)<br>
+{<br>
+=C2=A0 return grub_env_set_export_mode (name, grub_env_var_exported);<br>
+}<br>
diff --git a/grub-core/normal/context.c b/grub-core/normal/context.c<br>
index ba185e915..8abe5065c 100644<br>
--- a/grub-core/normal/context.c<br>
+++ b/grub-core/normal/context.c<br>
@@ -22,6 +22,7 @@<br>
=C2=A0 #include &lt;grub/misc.h&gt;<br>
=C2=A0 #include &lt;grub/mm.h&gt;<br>
=C2=A0 #include &lt;grub/command.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
=C2=A0 #include &lt;grub/normal.h&gt;<br>
=C2=A0 #include &lt;grub/i18n.h&gt;<br>
=C2=A0 @@ -88,7 +89,7 @@ grub_env_new_context (int export_all)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_context_cl=
ose ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_export (var-&gt;name);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set_export_mode (var-&gt=
;name, var-&gt;global);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_register_variable_hook (var-=
&gt;name, var-&gt;read_hook, <br>
var-&gt;write_hook);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
@@ -115,31 +116,52 @@ grub_err_t<br>
=C2=A0 grub_env_context_close (void)<br>
=C2=A0 {<br>
=C2=A0 =C2=A0 struct grub_env_context *context;<br>
+=C2=A0 struct grub_env_context *original_context;<br>
=C2=A0 =C2=A0 int i;<br>
=C2=A0 =C2=A0 struct menu_pointer *menu;<br>
+=C2=A0 grub_err_t last_err =3D GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0 =C2=A0if (! grub_current_context-&gt;prev)<br>
=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;cannot close the initial context&quot;);<br>
=C2=A0 -=C2=A0 /* Free the variables associated with this context.=C2=A0 */=
<br>
+=C2=A0 /* Restore the previous context.=C2=A0 */<br>
+=C2=A0 original_context =3D grub_current_context;<br>
+=C2=A0 context =3D grub_current_context-&gt;prev;<br>
+=C2=A0 grub_current_context =3D context;<br>
+<br>
+=C2=A0 /* Re-export global variables to the upper context. */<br>
+<br>
=C2=A0 =C2=A0 for (i =3D 0; i &lt; HASHSZ; i++)<br>
=C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_env_var *p, *q;<br>
=C2=A0 -=C2=A0 =C2=A0 =C2=A0 for (p =3D grub_current_context-&gt;vars[i]; p=
; p =3D q)<br>
+=C2=A0 =C2=A0 =C2=A0 for (p =3D original_context-&gt;vars[i]; p; p =3D q)<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 q =3D p-&gt;next;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Copy global variables to the upper co=
ntext. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (p-&gt;global =3D=3D grub_env_var_glo=
bal) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_env_set (p-&gt;name, p-&=
gt;value) !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0last_err =3D grub_e=
rrno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set_export=
_mode (p-&gt;name, p-&gt;global);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_register_varia=
ble_hook (p-&gt;name, p-&gt;read_hook, p-&gt;write_hook);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Free the variables associated with th=
is context.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (p-&gt;name);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (p-&gt;value);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (p);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 -=C2=A0 /* Restore the previous context.=C2=A0 */<br>
-=C2=A0 context =3D grub_current_context-&gt;prev;<br>
-=C2=A0 grub_free (grub_current_context);<br>
-=C2=A0 grub_current_context =3D context;<br>
+=C2=A0 /* Free the previous context. */<br>
+=C2=A0 grub_free (original_context);<br>
=C2=A0 =C2=A0 =C2=A0menu =3D current_menu-&gt;prev;<br>
=C2=A0 =C2=A0 if (current_menu-&gt;menu)<br>
@@ -181,34 +203,54 @@ grub_env_extractor_close (int source)<br>
=C2=A0 =C2=A0 return err;<br>
=C2=A0 }<br>
=C2=A0 -static grub_command_t export_cmd;<br>
+static grub_extcmd_t export_cmd;<br>
=C2=A0 =C2=A0static grub_err_t<br>
-grub_cmd_export (struct grub_command *cmd __attribute__ ((unused)),<br>
+grub_cmd_export (grub_extcmd_context_t ctxt,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int argc, cha=
r **args)<br>
=C2=A0 {<br>
+=C2=A0 struct grub_arg_list *state =3D ctxt-&gt;state;<br>
=C2=A0 =C2=A0 int i;<br>
=C2=A0 +=C2=A0 enum grub_env_var_export mode =3D grub_env_var_exported;<br>
+=C2=A0 if (state[0].set)<br>
+=C2=A0 =C2=A0 mode =3D grub_env_var_local;<br>
+=C2=A0 if (state[1].set)<br>
+=C2=A0 =C2=A0 mode =3D grub_env_var_global;<br>
+=C2=A0 if (state[0].set &amp;&amp; state[1].set)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_(&quot;canot use both -u and -a at once&quot;));<br>
+<br>
=C2=A0 =C2=A0 if (argc &lt; 1)<br>
=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0N_(&quot;one argument expected&quot;));<br>
=C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; argc; i++)<br>
-=C2=A0 =C2=A0 grub_env_export (args[i]);<br>
+=C2=A0 =C2=A0 grub_env_set_export_mode (args[i], mode);<br>
=C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0 }<br>
=C2=A0 +static const struct grub_arg_option export_options[] =3D<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 {&quot;unexport&quot;, &#39;u&#39;, 0, N_(&quot;Undo exporti=
ng the variable.&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 {&quot;global&quot;, &#39;g&#39;, 0, N_(&quot;Export also to=
 parent contexts.&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 {0, 0, 0, 0, 0, 0}<br>
+=C2=A0 };<br>
+<br>
=C2=A0 void<br>
=C2=A0 grub_context_init (void)<br>
=C2=A0 {<br>
-=C2=A0 export_cmd =3D grub_register_command (&quot;export&quot;, grub_cmd_=
export,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;ENVVAR =
[ENVVAR] ...&quot;),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;Export =
variables.&quot;));<br>
+=C2=A0 export_cmd =3D grub_register_extcmd (&quot;export&quot;, grub_cmd_e=
xport,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_COMMAND_ACCEPT_DA=
SH<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | GRUB_COMMAND_OPTIONS=
_AT_START,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[-u|-g] ENVVA=
R [ENVVAR] ...&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Export variab=
les.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 export_options);<br>
=C2=A0 }<br>
=C2=A0 =C2=A0void<br>
=C2=A0 grub_context_fini (void)<br>
=C2=A0 {<br>
-=C2=A0 grub_unregister_command (export_cmd);<br>
+=C2=A0 grub_unregister_extcmd (export_cmd);<br>
=C2=A0 }<br>
diff --git a/include/grub/env.h b/include/grub/env.h<br>
index 6b9379a30..4634c09d3 100644<br>
--- a/include/grub/env.h<br>
+++ b/include/grub/env.h<br>
@@ -31,6 +31,13 @@ typedef const char *(*grub_env_read_hook_t) (struct <br>
grub_env_var *var,<br>
=C2=A0 typedef char *(*grub_env_write_hook_t) (struct grub_env_var *var,<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const ch=
ar *val);<br>
=C2=A0 +enum grub_env_var_export<br>
+{<br>
+=C2=A0 grub_env_var_local=C2=A0 =C2=A0 =3D 0,<br>
+=C2=A0 grub_env_var_exported =3D 1,<br>
+=C2=A0 grub_env_var_global=C2=A0 =C2=A0=3D 2,<br>
+};<br>
+<br>
=C2=A0 struct grub_env_var<br>
=C2=A0 {<br>
=C2=A0 =C2=A0 char *name;<br>
@@ -40,7 +47,7 @@ struct grub_env_var<br>
=C2=A0 =C2=A0 struct grub_env_var *next;<br>
=C2=A0 =C2=A0 struct grub_env_var **prevp;<br>
=C2=A0 =C2=A0 struct grub_env_var *sorted_next;<br>
-=C2=A0 int global;<br>
+=C2=A0 enum grub_env_var_export global;<br>
=C2=A0 };<br>
=C2=A0 =C2=A0grub_err_t EXPORT_FUNC(grub_env_set) (const char *name, const =
char *val);<br>
@@ -58,6 +65,8 @@ grub_err_t EXPORT_FUNC(grub_register_variable_hook) <br>
(const char *name,<br>
=C2=A0 grub_err_t grub_env_context_open (void);<br>
=C2=A0 grub_err_t grub_env_context_close (void);<br>
=C2=A0 grub_err_t EXPORT_FUNC(grub_env_export) (const char *name);<br>
+grub_err_t EXPORT_FUNC(grub_env_set_export_mode) (const char *name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0enum grub_env_var_export mode);<br>
=C2=A0 =C2=A0void grub_env_unset_menu (void);<br>
=C2=A0 grub_menu_t grub_env_get_menu (void);<br>
-- <br>
2.45.3<br>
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

--000000000000864ea106360f4e65--


--===============1887642262264999756==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1887642262264999756==--

