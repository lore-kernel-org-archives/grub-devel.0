Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F699C4345F
	for <grub-devel@archiver.kernel.org>; Wed,  1 May 2024 13:22:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s29un-0002Xy-KP; Wed, 01 May 2024 09:22:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s29uk-0002XI-Ca
 for grub-devel@gnu.org; Wed, 01 May 2024 09:22:26 -0400
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1s29ug-0001oz-8D
 for grub-devel@gnu.org; Wed, 01 May 2024 09:22:24 -0400
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-1e4bf0b3e06so67314095ad.1
 for <grub-devel@gnu.org>; Wed, 01 May 2024 06:22:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1714569740; x=1715174540; darn=gnu.org;
 h=references:to:cc:in-reply-to:date:subject:mime-version:message-id
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=PfgCLeWc7idG2R/Ck3VZKblbKDeZHn0fVsCbYK25CrA=;
 b=XpNVIxZ5mYPvwQDBAjKNftMZGs6ZX4iUpq0hj/qAY/oGbAE8LCh4PPZiE5FC8lwk7h
 2M+GEOtuHmMVKEJxNBqwOSDarPUSz2E8mhVmWxZ2AeFY88gehQdo3RTV6dpaqgzcgRuf
 4vky1QM+Nq0N+n6Ft9LQLdKygYsPVIyO6qL+U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714569740; x=1715174540;
 h=references:to:cc:in-reply-to:date:subject:mime-version:message-id
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=PfgCLeWc7idG2R/Ck3VZKblbKDeZHn0fVsCbYK25CrA=;
 b=AMIJoa5WYyVLC3nTakHsWyXOctstuZwrOJ+Z42ldcqM5r+JBXVWHdD1Sha0qIHzebj
 MkLwupGsqhdMPHIhmGxZeI5rvJ4uZfhvmO52HepOYwY3Yev/YlAW7rdJv7eVrK3eawz7
 k0ndSkQbfBcsIheJSU/N8dTu+OBm/Lj3XVQF7QcQ3bcVIWKjP+7t+yR+hQNdSAJ5/Gos
 bqNSuHZcU3Dzpvct9nE8CaVw7nLZKnx7JOw6YHWKGRXcwEHPyKxL17pTfU1n0wcigr5V
 A9ShZppun64bf5Eqk60eYzciazuZuARy0CaGHRyX6aS6go02/p+roefts1/N9EaI5ebx
 Z/RQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCXQpDo4HaiAtblnRnoyOOwPwKcvFeLaOsTwoMMgsrXbnl88/kzhDfGezclHYTFZW7mv61Mi/U5M0FvTkUAWXHzvP3g=
X-Gm-Message-State: AOJu0Yzr4bQqCCQhnUDWecVrfJBdE1TX3GYm1bcXwARWvazqQYorA7Rc
 7UqwxifIjSY1QX9DnK/9pllU1HeUH8lLtW2SbtFjhHo9t1bRSBbzZejp2+r9dHI=
X-Google-Smtp-Source: AGHT+IE2Kakdc7wA8S+XhFB2zxTOYqMlUeXSfGbkxE0JVVzpNsRdRrb6v+oT6WYVyqg/wCgdukwnYg==
X-Received: by 2002:a17:902:d506:b0:1eb:2fa0:c56f with SMTP id
 b6-20020a170902d50600b001eb2fa0c56fmr2780041plg.35.1714569739838; 
 Wed, 01 May 2024 06:22:19 -0700 (PDT)
Received: from smtpclient.apple ([2001:4479:e303:6901:3891:8554:30ab:4595])
 by smtp.gmail.com with ESMTPSA id
 w12-20020a170902c78c00b001eb0b5e3bdasm9881092pla.301.2024.05.01.06.22.16
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 01 May 2024 06:22:19 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
Message-Id: <95E37BF5-643F-40C8-9E21-09C995D3E9B6@axtens.net>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3774.200.91.1.1\))
Subject: Re: [PATCH v8 0/2] Introduce EROFS support
Date: Wed, 1 May 2024 23:22:04 +1000
In-Reply-To: <56689f82-be73-43cb-b1bb-68fea1b54715@linux.alibaba.com>
Cc: development@efficientek.com, Daniel Kiper <dkiper@net-space.pl>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
To: Gao Xiang <hsiangkao@linux.alibaba.com>
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <56689f82-be73-43cb-b1bb-68fea1b54715@linux.alibaba.com>
X-Mailer: Apple Mail (2.3774.200.91.1.1)
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=dja@axtens.net; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============8669524347792875251=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--===============8669524347792875251==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_5A518C8B-79EC-4576-947D-5386ECD46277"


--Apple-Mail=_5A518C8B-79EC-4576-947D-5386ECD46277
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi,

>=20
> Could you help have another look at this latest version?
> Is it ready for merging (Yifan has been working on for almost one year
> in his leisure time) so that kernel/initrd can be loaded then..
> Any comment would be much helpful.
>=20

I am doing this in my leisure time too - I appreciate your patience and =
sorry it=E2=80=99s taking a while!

Thanks for the new version. I can confirm that I no longer see the ASAN =
issues I identified on v9.

I had one other =E2=80=9Cmaybe=E2=80=9D finding. There=E2=80=99s a =
potentially very large allocation in the symlink code:

+  if (grub_add (erofs_inode_file_size (node), 1, &sz))
+    {
+      grub_error (GRUB_ERR_OUT_OF_RANGE, N_ ("overflow is detected"));
+      return NULL;
+    }
+
+  symlink =3D grub_malloc (sz);
+  if (!symlink)
+    return NULL;

I don=E2=80=99t know if this is actually wrong or if the filesystem spec =
permits the size here to be very large. At any rate if the memory =
allocation cannot be satisfied the grub allocator will return NULL which =
you catch correctly. I=E2=80=99m not sure if this needs any change, but =
I wanted to bring it to your attention anyway just in case.

I found no crash issues in the fuzzers not running ASAN. In total, there =
were over 14 billion executions of a basic fuzz harness over about 7 =
days. I=E2=80=99m rerunning the fuzzers with the new build but I don=E2=80=
=99t expect anything will pop up.

Congratulations, as far as I can tell, your filesystem implementation is =
one of the most safe against arbitrary input in all of grub.

For this series:
Tested-by: Daniel Axtens <dja@axtens.net <mailto:dja@axtens.net>> # fuzz =
testing only

Kind regards,
Daniel

> Thanks,
> Gao Xiang
>=20
>> Yifan Zhao (2):
>>   fs/erofs: Add support for EROFS
>>   fs/erofs: Add tests for EROFS in grub-fs-tester
>>  .gitignore                   |   1 +
>>  INSTALL                      |   8 +-
>>  Makefile.util.def            |   7 +
>>  docs/grub.texi               |   3 +-
>>  grub-core/Makefile.core.def  |   5 +
>>  grub-core/fs/erofs.c         | 984 =
+++++++++++++++++++++++++++++++++++
>>  grub-core/kern/misc.c        |  14 +
>>  include/grub/misc.h          |   1 +
>>  tests/erofs_test.in          |  20 +
>>  tests/util/grub-fs-tester.in |  32 +-
>>  10 files changed, 1063 insertions(+), 12 deletions(-)
>>  create mode 100644 grub-core/fs/erofs.c
>>  create mode 100644 tests/erofs_test.in
>> Interdiff against v7:
>> diff --git a/grub-core/fs/erofs.c b/grub-core/fs/erofs.c
>> index 5b89b7924..13f92e71a 100644
>> --- a/grub-core/fs/erofs.c
>> +++ b/grub-core/fs/erofs.c
>> @@ -101,6 +101,7 @@ struct grub_erofs_inode_chunk_info
>>    #define EROFS_NULL_ADDR			1
>>  #define EROFS_NAME_LEN			255
>> +#define EROFS_MIN_LOG2_BLOCK_SIZE	9
>>  #define EROFS_MAX_LOG2_BLOCK_SIZE	16
>>    struct grub_erofs_inode_chunk_index
>> @@ -558,7 +559,7 @@ erofs_iterate_dir (grub_fshelp_node_t dir, =
grub_fshelp_iterate_dir_hook_t hook,
>>  	goto not_found;
>>          nameoff =3D grub_le_to_cpu16 (de->nameoff);
>> -      if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff > =
maxsize)
>> +      if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >=3D =
maxsize)
>>  	{
>>  	  grub_error (GRUB_ERR_BAD_FS,
>>  		      "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,
>> @@ -587,11 +588,12 @@ erofs_iterate_dir (grub_fshelp_node_t dir, =
grub_fshelp_iterate_dir_hook_t hook,
>>  	  fdiro->inode_loaded =3D false;
>>    	  nameoff =3D grub_le_to_cpu16 (de->nameoff);
>> -	  if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff > =
maxsize)
>> +	  if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >=3D =
maxsize)
>>  	    {
>>  	      grub_error (GRUB_ERR_BAD_FS,
>>  			  "invalid nameoff %u @ inode %" =
PRIuGRUB_UINT64_T,
>>  			  nameoff, dir->ino);
>> +	      grub_free (fdiro);
>>  	      goto not_found;
>>  	    }
>>  @@ -607,6 +609,7 @@ erofs_iterate_dir (grub_fshelp_node_t dir, =
grub_fshelp_iterate_dir_hook_t hook,
>>  			  "invalid de_namelen %" PRIuGRUB_SIZE
>>  			  " @ inode %" PRIuGRUB_UINT64_T,
>>  			  de_namelen, dir->ino);
>> +	      grub_free (fdiro);
>>  	      goto not_found;
>>  	    }
>>  @@ -700,6 +703,7 @@ erofs_mount (grub_disk_t disk, bool read_root)
>>    if (err !=3D GRUB_ERR_NONE)
>>      return NULL;
>>    if (sb.magic !=3D grub_cpu_to_le32_compile_time (EROFS_MAGIC) ||
>> +      grub_le_to_cpu32 (sb.log2_blksz) < EROFS_MIN_LOG2_BLOCK_SIZE =
||
>>        grub_le_to_cpu32 (sb.log2_blksz) > EROFS_MAX_LOG2_BLOCK_SIZE)
>>      {
>>        grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
>> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>> index ecb27fa5a..67240d64d 100644
>> --- a/grub-core/kern/misc.c
>> +++ b/grub-core/kern/misc.c
>> @@ -602,7 +602,7 @@ grub_strnlen (const char *s, grub_size_t n)
>>    if (n =3D=3D 0)
>>      return 0;
>>  -  while (*p && n--)
>> +  while (n-- && *p)
>>      p++;
>>      return p - s;


--Apple-Mail=_5A518C8B-79EC-4576-947D-5386ECD46277
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: =
after-white-space;">Hi,<div><br></div><div><div><blockquote =
type=3D"cite"><div><div><br>Could you help have another look at this =
latest version?<br>Is it ready for merging (Yifan has been working on =
for almost one year<br>in his leisure time) so that kernel/initrd can be =
loaded then..<br>Any comment would be much =
helpful.<br><br></div></div></blockquote><div><br></div><div>I am doing =
this in my leisure time too - I appreciate your patience and sorry =
it=E2=80=99s taking a while!</div><div><br></div><div>Thanks for the new =
version. I can confirm that I no longer see the ASAN issues I identified =
on v9.</div><div><br></div><div>I had one other =E2=80=9Cmaybe=E2=80=9D =
finding. There=E2=80=99s a potentially very large allocation in the =
symlink code:</div><div><br></div><div><div>+ &nbsp;if (grub_add =
(erofs_inode_file_size (node), 1, &amp;sz))</div><div>+ &nbsp; =
&nbsp;{</div><div>+ &nbsp; &nbsp; &nbsp;grub_error =
(GRUB_ERR_OUT_OF_RANGE, N_ ("overflow is detected"));</div><div>+ &nbsp; =
&nbsp; &nbsp;return NULL;</div><div>+ &nbsp; =
&nbsp;}</div><div>+</div><div>+ &nbsp;symlink =3D grub_malloc =
(sz);</div><div>+ &nbsp;if (!symlink)</div><div>+ &nbsp; &nbsp;return =
NULL;</div></div><div><br></div><div>I don=E2=80=99t know if this is =
actually wrong or if the filesystem spec permits the size here to be =
very large. At any rate if the memory allocation cannot be satisfied the =
grub allocator will return NULL which you catch correctly. I=E2=80=99m =
not sure if this needs any change, but I wanted to bring it to your =
attention anyway just in case.</div><div><br></div><div>I found no crash =
issues in the fuzzers not running ASAN. In total, there were over 14 =
billion executions of a basic fuzz harness over about 7 days. I=E2=80=99m =
rerunning the fuzzers with the new build but I don=E2=80=99t expect =
anything will pop up.</div><div><br></div><div>Congratulations, as far =
as I can tell, your filesystem implementation is one of the most safe =
against arbitrary input in all of grub.</div><div><br></div><div>For =
this series:</div><div>Tested-by: Daniel Axtens &lt;<a =
href=3D"mailto:dja@axtens.net">dja@axtens.net</a>&gt; # fuzz testing =
only</div><div><br></div><div>Kind =
regards,</div><div>Daniel</div><br><blockquote =
type=3D"cite"><div><div>Thanks,<br>Gao Xiang<br><br><blockquote =
type=3D"cite">Yifan Zhao (2):<br> &nbsp;&nbsp;fs/erofs: Add support for =
EROFS<br> &nbsp;&nbsp;fs/erofs: Add tests for EROFS in =
grub-fs-tester<br> &nbsp;.gitignore =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;&nbsp;1 +<br> &nbsp;INSTALL =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;&nbsp;8 =
+-<br> &nbsp;Makefile.util.def =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| =
&nbsp;&nbsp;7 +<br> &nbsp;docs/grub.texi =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;| &nbsp;&nbsp;3 +-<br> &nbsp;grub-core/Makefile.core.def =
&nbsp;| &nbsp;&nbsp;5 +<br> &nbsp;grub-core/fs/erofs.c =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| 984 =
+++++++++++++++++++++++++++++++++++<br> &nbsp;grub-core/kern/misc.c =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;14 +<br> =
&nbsp;include/grub/misc.h =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;&nbsp;1 =
+<br> &nbsp;tests/erofs_test.in =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;| &nbsp;20 +<br> =
&nbsp;tests/util/grub-fs-tester.in | &nbsp;32 +-<br> &nbsp;10 files =
changed, 1063 insertions(+), 12 deletions(-)<br> &nbsp;create mode =
100644 grub-core/fs/erofs.c<br> &nbsp;create mode 100644 =
tests/erofs_test.in<br>Interdiff against v7:<br>diff --git =
a/grub-core/fs/erofs.c b/grub-core/fs/erofs.c<br>index =
5b89b7924..13f92e71a 100644<br>--- a/grub-core/fs/erofs.c<br>+++ =
b/grub-core/fs/erofs.c<br>@@ -101,6 +101,7 @@ struct =
grub_erofs_inode_chunk_info<br> &nbsp;&nbsp;&nbsp;#define =
EROFS_NULL_ADDR<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>1<br> &nbsp;#define EROFS_NAME_LEN<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>255<br>+#define =
EROFS_MIN_LOG2_BLOCK_SIZE<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>9<br> &nbsp;#define =
EROFS_MAX_LOG2_BLOCK_SIZE<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span>16<br> &nbsp;&nbsp;&nbsp;struct =
grub_erofs_inode_chunk_index<br>@@ -558,7 +559,7 @@ erofs_iterate_dir =
(grub_fshelp_node_t dir, grub_fshelp_iterate_dir_hook_t hook,<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span>goto not_found;<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;nameoff =3D =
grub_le_to_cpu16 (de-&gt;nameoff);<br>- &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if =
(nameoff &lt; sizeof (struct grub_erofs_dirent) || nameoff &gt; =
maxsize)<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if (nameoff &lt; sizeof =
(struct grub_erofs_dirent) || nameoff &gt;=3D maxsize)<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>{<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;grub_error (GRUB_ERR_BAD_FS,<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"invalid nameoff %u @ inode %" =
PRIuGRUB_UINT64_T,<br>@@ -587,11 +588,12 @@ erofs_iterate_dir =
(grub_fshelp_node_t dir, grub_fshelp_iterate_dir_hook_t hook,<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;fdiro-&gt;inode_loaded =3D false;<br> &nbsp;&nbsp;&nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;nameoff =3D grub_le_to_cpu16 (de-&gt;nameoff);<br>-<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> &nbsp;if =
(nameoff &lt; sizeof (struct grub_erofs_dirent) || nameoff &gt; =
maxsize)<br>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span> &nbsp;if (nameoff &lt; sizeof (struct grub_erofs_dirent) || =
nameoff &gt;=3D maxsize)<br> &nbsp;<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;&nbsp;&nbsp;{<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_error (GRUB_ERR_BAD_FS,<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span> &nbsp;"invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span> &nbsp;nameoff, dir-&gt;ino);<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_free (fdiro);<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;goto not_found;<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;}<br> &nbsp;@@ -607,6 +609,7 @@ erofs_iterate_dir =
(grub_fshelp_node_t dir, grub_fshelp_iterate_dir_hook_t hook,<br> =
&nbsp;<span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space:pre">	=
</span> &nbsp;"invalid de_namelen %" PRIuGRUB_SIZE<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> &nbsp;" =
@ inode %" PRIuGRUB_UINT64_T,<br> &nbsp;<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> &nbsp;de_namelen, =
dir-&gt;ino);<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_free (fdiro);<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;goto not_found;<br> &nbsp;<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span> =
&nbsp;&nbsp;&nbsp;}<br> &nbsp;@@ -700,6 +703,7 @@ erofs_mount =
(grub_disk_t disk, bool read_root)<br> &nbsp;&nbsp;&nbsp;if (err !=3D =
GRUB_ERR_NONE)<br> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return NULL;<br> =
&nbsp;&nbsp;&nbsp;if (sb.magic !=3D grub_cpu_to_le32_compile_time =
(EROFS_MAGIC) ||<br>+ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_le_to_cpu32 =
(sb.log2_blksz) &lt; EROFS_MIN_LOG2_BLOCK_SIZE ||<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_le_to_cpu32 =
(sb.log2_blksz) &gt; EROFS_MAX_LOG2_BLOCK_SIZE)<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;{<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_error (GRUB_ERR_BAD_FS, =
"not a valid erofs filesystem");<br>diff --git a/grub-core/kern/misc.c =
b/grub-core/kern/misc.c<br>index ecb27fa5a..67240d64d 100644<br>--- =
a/grub-core/kern/misc.c<br>+++ b/grub-core/kern/misc.c<br>@@ -602,7 =
+602,7 @@ grub_strnlen (const char *s, grub_size_t n)<br> =
&nbsp;&nbsp;&nbsp;if (n =3D=3D 0)<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return 0;<br> &nbsp;- &nbsp;while (*p =
&amp;&amp; n--)<br>+ &nbsp;while (n-- &amp;&amp; *p)<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;p++;<br> =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;return p - =
s;<br></blockquote></div></div></blockquote></div><br></div></body></html>=

--Apple-Mail=_5A518C8B-79EC-4576-947D-5386ECD46277--


--===============8669524347792875251==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8669524347792875251==--

