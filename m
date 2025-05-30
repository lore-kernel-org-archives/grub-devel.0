Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B226C5AD49
	for <grub-devel@archiver.kernel.org>; Fri, 30 May 2025 23:21:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uL91j-0001wk-NC; Fri, 30 May 2025 19:20:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <volticks@gmail.com>)
 id 1uL91i-0001wb-DE
 for grub-devel@gnu.org; Fri, 30 May 2025 19:20:38 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <volticks@gmail.com>)
 id 1uL91g-0004nX-4j
 for grub-devel@gnu.org; Fri, 30 May 2025 19:20:38 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-604f5691bceso4431119a12.0
 for <grub-devel@gnu.org>; Fri, 30 May 2025 16:20:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748647232; x=1749252032; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=7HGpn3Xj3mJOf6Hc1wMMfIPKXjHxEzgombUV/RpRaG0=;
 b=g4GtPgJDBW+H5HBqedkbQaA5OxWZZpMSUlgLRk8DPIhGiIU2xD2AQuuGG7Xs+pcJwm
 tg/xd3oZfLuy5j+WbJQlvOER9n6dIx/Uj/3rdeoqk37SYVntalra0kvQTkxiFvarb8j+
 D5x31bqrPvDh/mkfcdL15sVfQBv+XDnAeiu8ihn4z9d2sAQy5jenWpbFrRIcoJtUqHJR
 qbVPjLlrGkL4zLwCq+kZqNuq1+/76evUkmloFGDOZ/drDG1saQGkqqw3u3O7Q6w1u3F0
 gu4PKWHJR7ISj41VKVZxuAVq96XXCnoY6h0lKpV8x24Kp5Txv3uOY5jvZ51/tHlY6c3I
 v0hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748647232; x=1749252032;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7HGpn3Xj3mJOf6Hc1wMMfIPKXjHxEzgombUV/RpRaG0=;
 b=gtES+98ALJ/kGaW/Va+2BSXc/Zx8PhEng6z9LcGTHQi9wdYEjeVhq8s7gT+/BM3Ti/
 7NeIceqWf2tyNk5eer8Tw2rDVlUdrh9tyTEMGuY4hI///YEkaerFghRvWFF140yxZOWa
 xmFzVtH189vjLaUJdebvzPOPgAtLbFzzF9LXEPbXjPMY7hfPH5czpKDBIWiDtXc//Qxh
 2JCbMk5EhxQ2KfSFUkF7GkbCvX5PBPvUvJ6JA5XWuKsJ5I6UtP+6orihB89/eHuuir97
 6eoAyF+pUmd3+Bd9VrWYBtMp4JF25oQKAC4b1Mz0b2DM4kvWWxAQylMKvtdSnnNOZOCr
 JW0A==
X-Gm-Message-State: AOJu0YwEAtDtDV/pjLR+NALaFk5uI8dMfsHZXbVAUyuJ4yFobxa6Isge
 ESObHIpiXvBaGZe+X1Gj0NqtEeL62VvNUPGWql1qxSAcaF75WnTnvfnOKtMaOvoUyNfwSmCXPvh
 uN6S+Hl8iM0u8iZ6/p5zfpISu0msyTlFhZ9Dp
X-Gm-Gg: ASbGncsqeAJWZORKY8k/iWPkVL03L0BLL5BDXZXowZm2zKEJyGs3UQlXUQP4DnYp8uD
 mb2QSdzfoTO9jObGq7bIhbCaEGwNQHiTseEgAJPbwLM1TJSnvxM1+4Rh0zhGQ+w5b69HyPBcICW
 xQe5huKmB8v96BzB0/A7xjHQR6u5aaRWoH9L7ys6lZ4ZxH3ds9y3LQZMKiddrnf2ZWag==
X-Google-Smtp-Source: AGHT+IFj41WWR2OtCr7RZowVHHxeUbfaOp/Fczpb8yUm62WwC42vebaM1bmCW8hNAiRRS+lZ5Nw9sDL4Wf/tfMrWeLw=
X-Received: by 2002:a05:6402:1d53:b0:602:2d06:6b2d with SMTP id
 4fb4d7f45d1cf-6056db3d818mr4737779a12.4.1748647232507; Fri, 30 May 2025
 16:20:32 -0700 (PDT)
MIME-Version: 1.0
From: cyber <volticks@gmail.com>
Date: Sat, 31 May 2025 00:20:20 +0100
X-Gm-Features: AX0GCFt-aNXuf6nVwCYPGroAXdfgAcy5hnAt_wnM47OXMASSlunA1oy0c-e25a4
Message-ID: <CAJcW-dg8Bk3uRuQkbCare-q9cgy1=G9M=2p8ZPm3b2BA8Xt7eg@mail.gmail.com>
Subject: Regarding bug in affs filesystem parser
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="00000000000021ea9b063662a9ee"
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=volticks@gmail.com; helo=mail-ed1-x52b.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000021ea9b063662a9ee
Content-Type: multipart/alternative; boundary="00000000000021ea9a063662a9ec"

--00000000000021ea9a063662a9ec
Content-Type: text/plain; charset="UTF-8"

Hey there,

I spoke with Daniel in April about a bug in the affs file system parser, so
I'm trying to post a patch for it here along with the details. Sorry for
the delay.

in affs.c, line 412:
```c
  /* Create the directory entries for `.' and `..'.  */
  node = orig_node = grub_zalloc (sizeof (*node));
  if (!node)
    return 1;

  *node = *dir;
  if (hook (".", GRUB_FSHELP_DIR, node, hook_data))
    return 1;
  if (dir->parent)
    {
      *node = *dir->parent;
      if (hook ("..", GRUB_FSHELP_DIR, node, hook_data))
return 1;
    }
```

Inside `grub_affs_iterate_dir`, `node` will be freed inside `hook` if the
path does not match ".". If the hook returns 0, then when returning  to
`grub_affs_iterate_dir` we eventually reach line 472, where `node` will be
freed again -- at this point `node` and `orig_node` have the same value.
Another potential path for this is entering the function and after
returning from `grub_affs_create_node` it will also be free'd on line 462.
Both of these stem from the fact that both node and orig_node still have
the same value assigned on line 413 which can be freed when going into the
hook logic.

I've attached a reproducer affs filesystem file and a simple grub script to
be run inside grub-emu which demonstrates the bug, all that's needed is to:
```
grub-emu -d <path to grub.cfg dir>
```
You may also have to change the path inside grub.cfg to point to the affs
filesystem file. When done correctly you should observe a double free error.

To mitigate this the attached patch should work but might not be the
optimal solution. Instead of using `node` for the hook logic, we allocate a
separate node which is used. This is very similar to the code in the
`grub_hfsplus_iterate_dir` function:

hfsplus.c, line 851
```c
  {
    struct grub_fshelp_node *fsnode;
    fsnode = grub_malloc (sizeof (*fsnode));
    if (!fsnode)
      return 1;
    *fsnode = *dir;
    if (hook (".", GRUB_FSHELP_DIR, fsnode, hook_data))
      return 1;
  }

```

This area from what I can tell doesnt have this issue.

Please let me know if there are any problems, thanks.
Here's the patch:

diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
index 520a001c7..9e3564b33 100644
--- a/grub-core/fs/affs.c
+++ b/grub-core/fs/affs.c
@@ -414,15 +414,19 @@ grub_affs_iterate_dir (grub_fshelp_node_t dir,
   if (!node)
     return 1;

-  *node = *dir;
-  if (hook (".", GRUB_FSHELP_DIR, node, hook_data))
-    return 1;
-  if (dir->parent)
-    {
-      *node = *dir->parent;
-      if (hook ("..", GRUB_FSHELP_DIR, node, hook_data))
- return 1;
+  {
+    struct grub_fshelp_node *temp_node = grub_zalloc(sizeof(*node));
+    if (!temp_node)
+      return 1;
+    *temp_node = *dir;
+    if (hook(".", GRUB_FSHELP_DIR, temp_node, hook_data))
+      return 1;
+    if (dir->parent) {
+      *temp_node = *dir->parent;
+      if (hook("..", GRUB_FSHELP_DIR, temp_node, hook_data))
+        return 1;
+    }
+  }

--00000000000021ea9a063662a9ec
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hey there,</div><div><br></div><div>I spoke with Dani=
el in April about a bug in the affs file system parser, so I&#39;m trying t=
o post a patch for it here along with the details. Sorry for the delay. <br=
></div><div><br></div><div>in affs.c, line 412:<br>```c<br>=C2=A0 /* Create=
 the directory entries for `.&#39; and `..&#39;. =C2=A0*/<br>=C2=A0 node =
=3D orig_node =3D grub_zalloc (sizeof (*node));<br>=C2=A0 if (!node)<br>=C2=
=A0 =C2=A0 return 1;<br><br>=C2=A0 *node =3D *dir;<br>=C2=A0 if (hook (&quo=
t;.&quot;, GRUB_FSHELP_DIR, node, hook_data))<br>=C2=A0 =C2=A0 return 1;<br=
>=C2=A0 if (dir-&gt;parent)<br>=C2=A0 =C2=A0 {<br>=C2=A0 =C2=A0 =C2=A0 *nod=
e =3D *dir-&gt;parent;<br>=C2=A0 =C2=A0 =C2=A0 if (hook (&quot;..&quot;, GR=
UB_FSHELP_DIR, node, hook_data))<br>	return 1;<br>=C2=A0 =C2=A0 }<br>```<br=
><br>Inside `grub_affs_iterate_dir`, `node` will be freed inside `hook` if =
the path does not match &quot;.&quot;. If the hook returns 0, then when ret=
urning =C2=A0to `grub_affs_iterate_dir` we eventually reach line 472, where=
 `node` will be freed again -- at this point `node` and `orig_node` have th=
e same value. Another potential path for this is entering the function and =
after returning from `grub_affs_create_node` it will also be free&#39;d on =
line 462. Both of these stem from the fact that both node and orig_node sti=
ll have the same value assigned on line 413 which can be freed when going i=
nto the hook logic.<br><br>I&#39;ve attached a reproducer affs filesystem f=
ile and a simple grub script to be run inside grub-emu which demonstrates t=
he bug, all that&#39;s needed is to:<br>```<br>grub-emu -d &lt;path to grub=
.cfg dir&gt;<br>```<br>You may also have to change the path inside grub.cfg=
 to point to the affs filesystem file. When done correctly you should obser=
ve a double free error.<br><br>To mitigate this the attached patch should w=
ork but might not be the optimal solution. Instead of using `node` for the =
hook logic, we allocate a separate node which is used. This is very similar=
 to the code in the `grub_hfsplus_iterate_dir` function:<br><br>hfsplus.c, =
line 851<br>```c<br>=C2=A0 {<br>=C2=A0 =C2=A0 struct grub_fshelp_node *fsno=
de;<br>=C2=A0 =C2=A0 fsnode =3D grub_malloc (sizeof (*fsnode));<br>=C2=A0 =
=C2=A0 if (!fsnode)<br>=C2=A0 =C2=A0 =C2=A0 return 1;<br>=C2=A0 =C2=A0 *fsn=
ode =3D *dir;<br>=C2=A0 =C2=A0 if (hook (&quot;.&quot;, GRUB_FSHELP_DIR, fs=
node, hook_data))<br>=C2=A0 =C2=A0 =C2=A0 return 1;<br>=C2=A0 }<br><br>```<=
br><br>This area from what I can tell doesnt have this issue.</div><div><br=
></div><div>Please let me know if there are any problems, thanks.</div><div=
>Here&#39;s the patch:</div><div><br></div><div>diff --git a/grub-core/fs/a=
ffs.c b/grub-core/fs/affs.c<br>index 520a001c7..9e3564b33 100644<br>--- a/g=
rub-core/fs/affs.c<br>+++ b/grub-core/fs/affs.c<br>@@ -414,15 +414,19 @@ gr=
ub_affs_iterate_dir (grub_fshelp_node_t dir,<br>=C2=A0 =C2=A0if (!node)<br>=
=C2=A0 =C2=A0 =C2=A0return 1;<br>=C2=A0<br>- =C2=A0*node =3D *dir;<br>- =C2=
=A0if (hook (&quot;.&quot;, GRUB_FSHELP_DIR, node, hook_data))<br>- =C2=A0 =
=C2=A0return 1;<br>- =C2=A0if (dir-&gt;parent)<br>- =C2=A0 =C2=A0{<br>- =C2=
=A0 =C2=A0 =C2=A0*node =3D *dir-&gt;parent;<br>- =C2=A0 =C2=A0 =C2=A0if (ho=
ok (&quot;..&quot;, GRUB_FSHELP_DIR, node, hook_data))<br>-	return 1;<br>+ =
=C2=A0{<br>+ =C2=A0 =C2=A0struct grub_fshelp_node *temp_node =3D grub_zallo=
c(sizeof(*node));<br>+ =C2=A0 =C2=A0if (!temp_node)<br>+ =C2=A0 =C2=A0 =C2=
=A0return 1;<br>+ =C2=A0 =C2=A0*temp_node =3D *dir;<br>+ =C2=A0 =C2=A0if (h=
ook(&quot;.&quot;, GRUB_FSHELP_DIR, temp_node, hook_data))<br>+ =C2=A0 =C2=
=A0 =C2=A0return 1;<br>+ =C2=A0 =C2=A0if (dir-&gt;parent) {<br>+ =C2=A0 =C2=
=A0 =C2=A0*temp_node =3D *dir-&gt;parent;<br>+ =C2=A0 =C2=A0 =C2=A0if (hook=
(&quot;..&quot;, GRUB_FSHELP_DIR, temp_node, hook_data))<br>+ =C2=A0 =C2=A0=
 =C2=A0 =C2=A0return 1;</div><div><a class=3D"gmail_plusreply" id=3D"plusRe=
plyChip-0">+</a>=C2=A0=C2=A0=C2=A0 }<br>+ =C2=A0}</div><div><br></div></div=
>

--00000000000021ea9a063662a9ec--

--00000000000021ea9b063662a9ee
Content-Type: application/octet-stream; name="tst.affs"
Content-Disposition: attachment; filename="tst.affs"
Content-Transfer-Encoding: base64
Content-ID: <f_mbbdzn8c0>
X-Attachment-Id: f_mbbdzn8c0

RE9TQf////4AAAABQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFB
QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUEA
AAAC/////v////4AAAABzMzMzEFBQUEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADx8fHzAAAAAQ==
--00000000000021ea9b063662a9ee
Content-Type: application/octet-stream; name="grub.cfg"
Content-Disposition: attachment; filename="grub.cfg"
Content-Transfer-Encoding: base64
Content-ID: <f_mbbdzn9a1>
X-Attachment-Id: f_mbbdzn9a1

bG9vcGJhY2sgLWQgbG9vcDA7IGxvb3BiYWNrIGxvb3AwIC4uL2dydWJfdGVzdHMvdHN0LmFmZnM7
IGxzIChsb29wMCkvdXNyL2FhYTsgbHMgKGxvb3AwKQo=
--00000000000021ea9b063662a9ee
Content-Type: text/x-patch; charset="US-ASCII"; name="affs_patch.patch"
Content-Disposition: attachment; filename="affs_patch.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mbbdzn9u2>
X-Attachment-Id: f_mbbdzn9u2

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9hZmZzLmMgYi9ncnViLWNvcmUvZnMvYWZmcy5jCmlu
ZGV4IDUyMGEwMDFjNy4uOWUzNTY0YjMzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYWZmcy5j
CisrKyBiL2dydWItY29yZS9mcy9hZmZzLmMKQEAgLTQxNCwxNSArNDE0LDE5IEBAIGdydWJfYWZm
c19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKICAgaWYgKCFub2RlKQogICAg
IHJldHVybiAxOwogCi0gICpub2RlID0gKmRpcjsKLSAgaWYgKGhvb2sgKCIuIiwgR1JVQl9GU0hF
TFBfRElSLCBub2RlLCBob29rX2RhdGEpKQotICAgIHJldHVybiAxOwotICBpZiAoZGlyLT5wYXJl
bnQpCi0gICAgewotICAgICAgKm5vZGUgPSAqZGlyLT5wYXJlbnQ7Ci0gICAgICBpZiAoaG9vayAo
Ii4uIiwgR1JVQl9GU0hFTFBfRElSLCBub2RlLCBob29rX2RhdGEpKQotCXJldHVybiAxOworICB7
CisgICAgc3RydWN0IGdydWJfZnNoZWxwX25vZGUgKnRlbXBfbm9kZSA9IGdydWJfemFsbG9jKHNp
emVvZigqbm9kZSkpOworICAgIGlmICghdGVtcF9ub2RlKQorICAgICAgcmV0dXJuIDE7CisgICAg
KnRlbXBfbm9kZSA9ICpkaXI7CisgICAgaWYgKGhvb2soIi4iLCBHUlVCX0ZTSEVMUF9ESVIsIHRl
bXBfbm9kZSwgaG9va19kYXRhKSkKKyAgICAgIHJldHVybiAxOworICAgIGlmIChkaXItPnBhcmVu
dCkgeworICAgICAgKnRlbXBfbm9kZSA9ICpkaXItPnBhcmVudDsKKyAgICAgIGlmIChob29rKCIu
LiIsIEdSVUJfRlNIRUxQX0RJUiwgdGVtcF9ub2RlLCBob29rX2RhdGEpKQorICAgICAgICByZXR1
cm4gMTsKICAgICB9CisgIH0KIAogICBoYXNodGFibGUgPSBncnViX2NhbGxvYyAoZGF0YS0+aHRz
aXplLCBzaXplb2YgKCpoYXNodGFibGUpKTsKICAgaWYgKCFoYXNodGFibGUpCg==
--00000000000021ea9b063662a9ee
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000021ea9b063662a9ee--

