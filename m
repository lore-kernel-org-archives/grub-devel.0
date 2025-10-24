Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2033ACCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 18:19:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCMNP-0007Vk-5t; Fri, 24 Oct 2025 14:18:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vCMNN-0007Vc-OC
 for grub-devel@gnu.org; Fri, 24 Oct 2025 14:18:57 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vCMNK-0007iM-Io
 for grub-devel@gnu.org; Fri, 24 Oct 2025 14:18:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1761329931;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+e3Y9h0dzUnFW4Xs1OiJozyBUWWda/RFShKtCYkIs4U=;
 b=Om0eNH+uckLtooiLoT2qvnn6saSZYrR3c0Pg20Cju5tyrq0mT8rOCI+zPHsfI5FjJi0lAE
 lGLbpWwJ8CkV4BsXOXX1RzL4rxYVKYzgVNSl8gtiHwO4qzK/H//sgOJ+rWEvH8kqV9YRdo
 ElKVzfe+RN2GGd8O9Y5dmCdeoUD11FM=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-589-h9aauS01OruFPlb8N--fhg-1; Fri, 24 Oct 2025 14:18:49 -0400
X-MC-Unique: h9aauS01OruFPlb8N--fhg-1
X-Mimecast-MFC-AGG-ID: h9aauS01OruFPlb8N--fhg_1761329929
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-78f2b1bacfcso53596276d6.3
 for <grub-devel@gnu.org>; Fri, 24 Oct 2025 11:18:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761329929; x=1761934729;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+e3Y9h0dzUnFW4Xs1OiJozyBUWWda/RFShKtCYkIs4U=;
 b=MoQqwH3YKX2b1FCxGbTcG0Ghdh2Z2WBd6hToqIwLETUjlAUcR+zXbjPW94mDN1YsXK
 MZ4l3xF5jU3k5pcR/3eYlTTyFv/s/0cVoQZUTWt5QscJoQJO+jO4vvzdYmOqOqAcb0Pb
 HluzB9ujeuPf9/7kGZghepwwNAmeR4OPj+MOH0lM7fNJw27r5TEC6wJm9nWKKr/zx1H3
 qWkgcpS8lGWJrwcCEox1LkCZ9iGpipfmh5BWSBc4X0jlNwGJL0KRK9sxh+GnVFB8To7/
 4H3Z6qJjgs6dZKJ4wUMWb52Nufks7z3qcfrl4WHoqI4y1x6Q/CMm1481Yr7/5LpQWBNF
 ZlhA==
X-Gm-Message-State: AOJu0YyClzb8YF24U1Y46+Ip+F+I9Ay5ELMVRYrJmzNhJiDzw2ED6LRl
 CS+z8g6wK9X96kbt3hRXkFMC11TAr6vTFZ3z9jN1wpvp9nWz8XPr+YXC52SMgmhlNUPnBoJc7+H
 ejMyl1b64uU5DMHTDQ4DE+QorzG5uq41LU1GRyqD92wAA72RSXbMp8/k+LpQBvaaSb4tqg9H/jU
 /IxUKev83h6F83xmErRPBjRCH6roAhr/4EkLeCLg==
X-Gm-Gg: ASbGncvLEqYCdaZlUyG7hhge9ldYlLHVOezQeNgnRstSGOhFFV6AKYXmI071wchcHNF
 nh5aBO+zWVIzGqD2ipNPITuQqmDhnffdbDa9a86Ju238xYNrd2j9L5QkPH3MBFELuk2Q5ptPkvT
 gYeXDKvKKgkhF5EG0QuOXOaAgZtm0vcFRetlpSQtSnZEoYyd8ezm7PpCryvI5toh5n6cJwC+Akc
 WVjH8wcel8=
X-Received: by 2002:a05:6214:5c82:b0:87f:badd:9a4f with SMTP id
 6a1803df08f44-87fbadda0b9mr27726756d6.18.1761329928568; 
 Fri, 24 Oct 2025 11:18:48 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE7cM2AsUL2xQbpbfEh3+WxRRbnPARNiIE4u9W5PNRYhL58Q091M16APQfL9qDN6c3H3Mo1Sl5PLGMixhnPms8=
X-Received: by 2002:a05:6214:5c82:b0:87f:badd:9a4f with SMTP id
 6a1803df08f44-87fbadda0b9mr27726526d6.18.1761329928138; Fri, 24 Oct 2025
 11:18:48 -0700 (PDT)
MIME-Version: 1.0
References: <20251017090143.326215-1-mchang@suse.com>
 <20251017090143.326215-12-mchang@suse.com>
In-Reply-To: <20251017090143.326215-12-mchang@suse.com>
Date: Fri, 24 Oct 2025 12:18:37 -0600
X-Gm-Features: AWmQ_blkS-FrzdzFN3Qha6zEPCXJ48Froo0WpKcKospIKIasAXbqjbtas6nKMjM
Message-ID: <CACF7NTgbJUG+xOzjee177uy=LZWQH_cuQbzvwKLWnFbmLBUmHw@mail.gmail.com>
Subject: Re: [PATCH v6 11/12] docs: add Btrfs env block and special env vars
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ihepqs8xvC7BY39eox4JBdBIQ-6-u2wt1IxzRVrj-LI_1761329929
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, Michael Chang <mchang@suse.com>,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: multipart/mixed; boundary="===============4227475897020400434=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4227475897020400434==
Content-Type: multipart/alternative; boundary="000000000000b304650641eb94e8"

--000000000000b304650641eb94e8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

a minor merge conflict:

This patch in particular needs to be rebased to latest master

otherwise I am seeing this on my b4 command

$ b4 shazam
https://lore.kernel.org/grub-devel/CAEg-Je8-yE=3DupFm3RG_4LuG1fRhHGDtco9tEu=
ORE3N3CvqA2Kg@mail.gmail.com/T/#t
Grabbing thread from
lore.kernel.org/all/CAEg-Je8-yE%3DupFm3RG_4LuG1fRhHGDtco9tEuORE3N3CvqA2Kg@m=
ail.gmail.com/t.mbox.gz
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 19 messages in the thread
Analyzing 99 code-review messages
Checking attestation on all messages, may take a moment...
---
  =E2=9C=97 [PATCH v6 1/12] misc: add z length modifier support
  =E2=9C=97 [PATCH v6 2/12] tests: add z modifier printf tests
  =E2=9C=97 [PATCH v6 3/12] util/grub-editenv: add fs_envblk open helper
  =E2=9C=97 [PATCH v6 4/12] util/grub-editenv: add fs_envblk write helper
  =E2=9C=97 [PATCH v6 5/12] util/grub-editenv: wire set_variables to option=
al
fs_envblk
  =E2=9C=97 [PATCH v6 6/12] util/grub-editenv: wire unset_variables to opti=
onal
fs_envblk
  =E2=9C=97 [PATCH v6 7/12] util/grub-editenv: wire list_variables to optio=
nal
fs_envblk
  =E2=9C=97 [PATCH v6 8/12] util/grub-editenv: add probe call for external =
envblk
  =E2=9C=97 [PATCH v6 9/12] btrfs: add environment block to reserved header=
 area
  =E2=9C=97 [PATCH v6 10/12] 00_header.in: wire grub.cfg to use env_block w=
hen
present
  =E2=9C=97 [PATCH v6 11/12] docs: add Btrfs env block and special env vars
  =E2=9C=97 [PATCH v6 12/12] btrfs: update doc link for bootloader support
  ---
  =E2=9C=97 BADSIG: DKIM/suse.com
---
Total patches: 12
---
Applying: misc: add z length modifier support
Applying: tests: add z modifier printf tests
Applying: util/grub-editenv: add fs_envblk open helper
Applying: util/grub-editenv: add fs_envblk write helper
Applying: util/grub-editenv: wire set_variables to optional fs_envblk
Applying: util/grub-editenv: wire unset_variables to optional fs_envblk
Applying: util/grub-editenv: wire list_variables to optional fs_envblk
Applying: util/grub-editenv: add probe call for external envblk
Applying: btrfs: add environment block to reserved header area
Applying: 00_header.in: wire grub.cfg to use env_block when present
Applying: docs: add Btrfs env block and special env vars
Patch failed at 0011 docs: add Btrfs env block and special env vars
error: patch failed: docs/grub.texi:3271
error: docs/grub.texi: patch does not apply
hint: Use 'git am --show-current-patch=3Ddiff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am
--abort".
hint: Disable this message with "git config set advice.mergeConflict false"



On Fri, Oct 17, 2025 at 3:04=E2=80=AFAM Michael Chang via Grub-devel <
grub-devel@gnu.org> wrote:

> Update grub.texi to describe the external environment block in the
> reserved area of Btrfs header used for grub-reboot and savedefault, and
> add a section documenting the saved_entry, next_entry, and env_block
> variables.
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> Reviewed-by: Neal Gompa <ngompa13@gmail.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  docs/grub.texi | 60 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 60 insertions(+)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 34b3484dc..6ffb3a370 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3271,6 +3271,7 @@ GRUB.  Others may be used freely in GRUB
> configuration files.
>  @menu
>  * Special environment variables::
>  * Environment block::
> +* Special environment block variables::
>  @end menu
>
>
> @@ -3868,9 +3869,68 @@ For safety reasons, this storage is only available
> when installed on a plain
>  disk (no LVM or RAID), using a non-checksumming filesystem (no ZFS), and
>  using BIOS or EFI functions (no ATA, USB or IEEE1275).
>
> +On Btrfs filesystems, a reserved area in the filesystem header may be
> used to
> +store the environment block. This static block avoids the problems of
> updating
> +a normal file on a copy-on-write filesystem, where writing raw block is
> not
> +stable and requires metadata update. The reserved area provides a fixed
> +location that GRUB can update directly, allowing commands such as
> +@command{grub-reboot} and @samp{GRUB_SAVEDEFAULT} to function correctly =
on
> +Btrfs volumes.
> +
>  @command{grub-mkconfig} uses this facility to implement
>  @samp{GRUB_SAVEDEFAULT} (@pxref{Simple configuration}).
>
> +
> +@node Special environment block variables
> +@section Special environment block variables
> +
> +These special variables are usually written to the environment block
> +(@pxref{Environment block}) to customize the behavior of @file{grub.cfg}
> +generated by @command{grub-mkconfig}.
> +
> +@menu
> +* saved_entry::
> +* next_entry::
> +* env_block::
> +@end menu
> +
> +
> +@node saved_entry
> +@subsection saved_entry
> +
> +The @var{saved_entry} variable sets the default boot entry in
> @file{grub.cfg}
> +created by @command{grub-mkconfig}. It can be set with
> +@command{grub-set-default} to choose a default entry, or at runtime with
> the
> +@code{savedefault} function in grub.cfg to save the current entry as the
> new
> +default. This may require write access by GRUB.
> +
> +
> +@node next_entry
> +@subsection next_entry
> +
> +The @var{next_entry} variable sets the boot entry for the next boot only=
.
> After
> +it is used, GRUB clears the value so it is not reused. This requires wri=
te
> +access to the environment block (@pxref{Environment block}) at runtime.
> The
> +@command{grub-reboot} command is usually used instead of changing this
> variable
> +directly.
> +
> +
> +@node env_block
> +@subsection env_block
> +
> +If the filesystem is Btrfs and the disk is not an abstracted device such
> as
> +LVM, RAID, or encryption, the reserved space in the Btrfs header can be
> used as
> +the environment block (@pxref{Environment block}). This provides a fixed
> raw
> +block that GRUB can reliably write to. The @var{env_block} records this
> +location in GRUB blocklist syntax (@pxref{Block list syntax}) so that
> +@command{grub-editenv} and @file{grub.cfg} know how to access and use th=
e
> +external raw block.
> +
> +This variable is initialized when @file{grubenv} is first created by
> +@command{grub-editenv} and is treated as read-only to avoid being
> overwritten
> +with an unpredictable value.
> +
> +
>  @node Modules
>  @chapter Modules
>
> --
> 2.51.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b304650641eb94e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">a minor merge conflict:<div><br></div><div>This=C2=A0patch=
 in particular needs to be rebased to latest master<div><br></div><div>othe=
rwise I am seeing this on my b4 command</div><div><br></div><div>$ b4 shaza=
m <a href=3D"https://lore.kernel.org/grub-devel/CAEg-Je8-yE=3DupFm3RG_4LuG1=
fRhHGDtco9tEuORE3N3CvqA2Kg@mail.gmail.com/T/#t">https://lore.kernel.org/gru=
b-devel/CAEg-Je8-yE=3DupFm3RG_4LuG1fRhHGDtco9tEuORE3N3CvqA2Kg@mail.gmail.co=
m/T/#t</a><br>Grabbing thread from <a href=3D"http://lore.kernel.org/all/CA=
Eg-Je8-yE%3DupFm3RG_4LuG1fRhHGDtco9tEuORE3N3CvqA2Kg@mail.gmail.com/t.mbox.g=
z">lore.kernel.org/all/CAEg-Je8-yE%3DupFm3RG_4LuG1fRhHGDtco9tEuORE3N3CvqA2K=
g@mail.gmail.com/t.mbox.gz</a><br>Checking for newer revisions<br>Grabbing =
search results from <a href=3D"http://lore.kernel.org">lore.kernel.org</a><=
br>Analyzing 19 messages in the thread<br>Analyzing 99 code-review messages=
<br>Checking attestation on all messages, may take a moment...<br>---<br>=
=C2=A0 =E2=9C=97 [PATCH v6 1/12] misc: add z length modifier support<br>=C2=
=A0 =E2=9C=97 [PATCH v6 2/12] tests: add z modifier printf tests<br>=C2=A0 =
=E2=9C=97 [PATCH v6 3/12] util/grub-editenv: add fs_envblk open helper<br>=
=C2=A0 =E2=9C=97 [PATCH v6 4/12] util/grub-editenv: add fs_envblk write hel=
per<br>=C2=A0 =E2=9C=97 [PATCH v6 5/12] util/grub-editenv: wire set_variabl=
es to optional fs_envblk<br>=C2=A0 =E2=9C=97 [PATCH v6 6/12] util/grub-edit=
env: wire unset_variables to optional fs_envblk<br>=C2=A0 =E2=9C=97 [PATCH =
v6 7/12] util/grub-editenv: wire list_variables to optional fs_envblk<br>=
=C2=A0 =E2=9C=97 [PATCH v6 8/12] util/grub-editenv: add probe call for exte=
rnal envblk<br>=C2=A0 =E2=9C=97 [PATCH v6 9/12] btrfs: add environment bloc=
k to reserved header area<br>=C2=A0 =E2=9C=97 [PATCH v6 10/12] <a href=3D"h=
ttp://00_header.in">00_header.in</a>: wire grub.cfg to use env_block when p=
resent<br>=C2=A0 =E2=9C=97 [PATCH v6 11/12] docs: add Btrfs env block and s=
pecial env vars<br>=C2=A0 =E2=9C=97 [PATCH v6 12/12] btrfs: update doc link=
 for bootloader support<br>=C2=A0 ---<br>=C2=A0 =E2=9C=97 BADSIG: DKIM/<a h=
ref=3D"http://suse.com">suse.com</a><br>---<br>Total patches: 12<br>---<br>=
Applying: misc: add z length modifier support<br>Applying: tests: add z mod=
ifier printf tests<br>Applying: util/grub-editenv: add fs_envblk open helpe=
r<br>Applying: util/grub-editenv: add fs_envblk write helper<br>Applying: u=
til/grub-editenv: wire set_variables to optional fs_envblk<br>Applying: uti=
l/grub-editenv: wire unset_variables to optional fs_envblk<br>Applying: uti=
l/grub-editenv: wire list_variables to optional fs_envblk<br>Applying: util=
/grub-editenv: add probe call for external envblk<br>Applying: btrfs: add e=
nvironment block to reserved header area<br>Applying: <a href=3D"http://00_=
header.in">00_header.in</a>: wire grub.cfg to use env_block when present<br=
>Applying: docs: add Btrfs env block and special env vars<br>Patch failed a=
t 0011 docs: add Btrfs env block and special env vars<br>error: patch faile=
d: docs/grub.texi:3271<br>error: docs/grub.texi: patch does not apply<br>hi=
nt: Use &#39;git am --show-current-patch=3Ddiff&#39; to see the failed patc=
h<br>hint: When you have resolved this problem, run &quot;git am --continue=
&quot;.<br>hint: If you prefer to skip this patch, run &quot;git am --skip&=
quot; instead.<br>hint: To restore the original branch and stop patching, r=
un &quot;git am --abort&quot;.<br>hint: Disable this message with &quot;git=
 config set advice.mergeConflict false&quot;<br></div><div><br></div><div><=
br></div></div></div><br><div class=3D"gmail_quote gmail_quote_container"><=
div dir=3D"ltr" class=3D"gmail_attr">On Fri, Oct 17, 2025 at 3:04=E2=80=AFA=
M Michael Chang via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">gr=
ub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">Update grub.texi to describe the external environment block=
 in the<br>
reserved area of Btrfs header used for grub-reboot and savedefault, and<br>
add a section documenting the saved_entry, next_entry, and env_block<br>
variables.<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank">mchang@suse.com</a>&gt;<br>
Reviewed-by: Neal Gompa &lt;<a href=3D"mailto:ngompa13@gmail.com" target=3D=
"_blank">ngompa13@gmail.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi | 60 +++++++++++++++++++++++++++++++++++++++++++++++++=
+<br>
=C2=A01 file changed, 60 insertions(+)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 34b3484dc..6ffb3a370 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -3271,6 +3271,7 @@ GRUB.=C2=A0 Others may be used freely in GRUB configu=
ration files.<br>
=C2=A0@menu<br>
=C2=A0* Special environment variables::<br>
=C2=A0* Environment block::<br>
+* Special environment block variables::<br>
=C2=A0@end menu<br>
<br>
<br>
@@ -3868,9 +3869,68 @@ For safety reasons, this storage is only available w=
hen installed on a plain<br>
=C2=A0disk (no LVM or RAID), using a non-checksumming filesystem (no ZFS), =
and<br>
=C2=A0using BIOS or EFI functions (no ATA, USB or IEEE1275).<br>
<br>
+On Btrfs filesystems, a reserved area in the filesystem header may be used=
 to<br>
+store the environment block. This static block avoids the problems of upda=
ting<br>
+a normal file on a copy-on-write filesystem, where writing raw block is no=
t<br>
+stable and requires metadata update. The reserved area provides a fixed<br=
>
+location that GRUB can update directly, allowing commands such as<br>
+@command{grub-reboot} and @samp{GRUB_SAVEDEFAULT} to function correctly on=
<br>
+Btrfs volumes.<br>
+<br>
=C2=A0@command{grub-mkconfig} uses this facility to implement<br>
=C2=A0@samp{GRUB_SAVEDEFAULT} (@pxref{Simple configuration}).<br>
<br>
+<br>
+@node Special environment block variables<br>
+@section Special environment block variables<br>
+<br>
+These special variables are usually written to the environment block<br>
+(@pxref{Environment block}) to customize the behavior of @file{grub.cfg}<b=
r>
+generated by @command{grub-mkconfig}.<br>
+<br>
+@menu<br>
+* saved_entry::<br>
+* next_entry::<br>
+* env_block::<br>
+@end menu<br>
+<br>
+<br>
+@node saved_entry<br>
+@subsection saved_entry<br>
+<br>
+The @var{saved_entry} variable sets the default boot entry in @file{grub.c=
fg}<br>
+created by @command{grub-mkconfig}. It can be set with<br>
+@command{grub-set-default} to choose a default entry, or at runtime with t=
he<br>
+@code{savedefault} function in grub.cfg to save the current entry as the n=
ew<br>
+default. This may require write access by GRUB.<br>
+<br>
+<br>
+@node next_entry<br>
+@subsection next_entry<br>
+<br>
+The @var{next_entry} variable sets the boot entry for the next boot only. =
After<br>
+it is used, GRUB clears the value so it is not reused. This requires write=
<br>
+access to the environment block (@pxref{Environment block}) at runtime. Th=
e<br>
+@command{grub-reboot} command is usually used instead of changing this var=
iable<br>
+directly.<br>
+<br>
+<br>
+@node env_block<br>
+@subsection env_block<br>
+<br>
+If the filesystem is Btrfs and the disk is not an abstracted device such a=
s<br>
+LVM, RAID, or encryption, the reserved space in the Btrfs header can be us=
ed as<br>
+the environment block (@pxref{Environment block}). This provides a fixed r=
aw<br>
+block that GRUB can reliably write to. The @var{env_block} records this<br=
>
+location in GRUB blocklist syntax (@pxref{Block list syntax}) so that<br>
+@command{grub-editenv} and @file{grub.cfg} know how to access and use the<=
br>
+external raw block.<br>
+<br>
+This variable is initialized when @file{grubenv} is first created by<br>
+@command{grub-editenv} and is treated as read-only to avoid being overwrit=
ten<br>
+with an unpredictable value.<br>
+<br>
+<br>
=C2=A0@node Modules<br>
=C2=A0@chapter Modules<br>
<br>
-- <br>
2.51.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000b304650641eb94e8--



--===============4227475897020400434==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4227475897020400434==--


