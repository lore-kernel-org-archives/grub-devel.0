Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg4pm-0004lU-GZ
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 07:11:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg4pj-0004lE-HF
 for grub-devel@gnu.org; Tue, 02 Jun 2020 07:11:52 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:34042)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jg4pi-0000ZR-2W
 for grub-devel@gnu.org; Tue, 02 Jun 2020 07:11:51 -0400
Received: by mail-ed1-x543.google.com with SMTP id w7so6068219edt.1
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 04:11:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=05lIVAeU7RQv213zefxIanO+QPBqxiAropxGPkbPrWI=;
 b=NHZTE/kJP2SO6d6lr3J0gGqqs9f0qzavbs/nJZ6Hve4ivlw+cpAU+iyvuaWCybeV85
 Aikw00NSgOwTcEFTqd/axCWLDhAWxBjLkss7M19xMFoxzPdC7TC5K2n83ELHY+3lpymd
 xQ+yolBay8x6K7wxwuohLy5zG/xdyHDyG658+dCQtNXT6gSfGSuVX4xInAZ/KL1fIAgB
 7d7S41dhLSr01nYH9OaCCmxhlqxyroYYH/GLYTU/WDQo2LaofUDz1ICj0oGhbrXJUCXJ
 84+wo8kjHk0DBokxYc9JJ9yRnX3yMMo4jwysLX1BwYzB/sOmezKZYzbuzcEAwbZpf5nJ
 ufqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=05lIVAeU7RQv213zefxIanO+QPBqxiAropxGPkbPrWI=;
 b=LD3rLHXFxQBUgHo6dGg4sjZOHje7g7luXJ/C6EQZmUmDH3pSUHFq8DhqgVdZRxexyR
 gRm/CLqWs0b+cAXv+mdJEXEPCYhGh+2kxJszwYbxJVaNow8SfXoXhDgKXYsxYS/XI0Ar
 Rt4sAm1PGA67bKoY5tRpvFYlYfacAoC/MWY1PIhkX6sSzt/rY2oS4FiT1maoLDT30IX8
 XrifV2udi/IYZk0z7DV8L2bTxr0z7kAauEHaU5+okElDze7ifB7o2M6fMIQoz3gxL8Cr
 cCp4F4mPuXTexKC6iUZJ0pRmuzfo3fx3YhIzJo+mor1Ol45RhTCbNzWRuM0kSTi81cuS
 WPPg==
X-Gm-Message-State: AOAM53200gzGdWV5rj6sb9E54g20ey7wJFTsi7qtOO+ab1MdW1X5JjD1
 Z8J2HO3rpe+cPeGTUO1Mhbf2zf68lMq6tlnYUUlMFlaL
X-Google-Smtp-Source: ABdhPJz/pqOZ1qBgmSpdp9RQxXohz010K2b6yT2DOHHfvUP3U45zGwEbanhEL90xf5JPm2TBLEouLTtLHFUKvvgrCJE=
X-Received: by 2002:a50:b0a1:: with SMTP id j30mr1691123edd.387.1591096307251; 
 Tue, 02 Jun 2020 04:11:47 -0700 (PDT)
MIME-Version: 1.0
References: <20200601130336.298101-1-chris.coulson@canonical.com>
In-Reply-To: <20200601130336.298101-1-chris.coulson@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 2 Jun 2020 13:11:34 +0200
Message-ID: <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000327e3005a717fa23"
Received-SPF: pass client-ip=2a00:1450:4864:20::543;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x543.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 02 Jun 2020 11:11:52 -0000

--000000000000327e3005a717fa23
Content-Type: text/plain; charset="UTF-8"

On Mon, Jun 1, 2020, 15:21 Chris Coulson <chris.coulson@canonical.com>
wrote:

> When a file is verified, the entire contents of the verified file are
> loaded in to memory and retained until the file handle is closed. A
> consequence of this is that opening a loopback image can incur a
> significant memory cost.
>
> As loopback devices are just another disk implementation, don't treat
> loopback images any differently to physical disk images, and skip
> verification of them. Files opened from the filesystem within a loopback
> image will still be passed to verifier modules where required.
>
> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
> ---
>  grub-core/disk/loopback.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
> index cdf9123fa..01267e577 100644
> --- a/grub-core/disk/loopback.c
> +++ b/grub-core/disk/loopback.c
> @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int argc,
> char **args)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>
>    file = grub_file_open (args[1], GRUB_FILE_TYPE_LOOPBACK
> -                        | GRUB_FILE_TYPE_NO_DECOMPRESS);
> +                        | GRUB_FILE_TYPE_NO_DECOMPRESS |
> +                        GRUB_FILE_TYPE_SKIP_SIGNATURE);
>
Maybe the verifier should rather decide to skip verification if fuller type
is loopback?

>    if (! file)
>      return grub_errno;
>
> --
> 2.25.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000327e3005a717fa23
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Mon, Jun 1, 2020, 15:21 Chris Coulson &lt;<a href=
=3D"mailto:chris.coulson@canonical.com">chris.coulson@canonical.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">When a file is verified, th=
e entire contents of the verified file are<br>
loaded in to memory and retained until the file handle is closed. A<br>
consequence of this is that opening a loopback image can incur a<br>
significant memory cost.<br>
<br>
As loopback devices are just another disk implementation, don&#39;t treat<b=
r>
loopback images any differently to physical disk images, and skip<br>
verification of them. Files opened from the filesystem within a loopback<br=
>
image will still be passed to verifier modules where required.<br>
<br>
Signed-off-by: Chris Coulson &lt;<a href=3D"mailto:chris.coulson@canonical.=
com" target=3D"_blank" rel=3D"noreferrer">chris.coulson@canonical.com</a>&g=
t;<br>
---<br>
=C2=A0grub-core/disk/loopback.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c<br>
index cdf9123fa..01267e577 100644<br>
--- a/grub-core/disk/loopback.c<br>
+++ b/grub-core/disk/loopback.c<br>
@@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int argc, =
char **args)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;file=
name expected&quot;));<br>
<br>
=C2=A0 =C2=A0file =3D grub_file_open (args[1], GRUB_FILE_TYPE_LOOPBACK<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS |<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 GRUB_FILE_TYPE_SKIP_SIGNATURE);<br></blockquote></div></div><div=
 dir=3D"auto">Maybe the verifier should rather decide to skip verification =
if fuller type is loopback?</div><div dir=3D"auto"><div class=3D"gmail_quot=
e"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0if (! file)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-- <br>
2.25.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000327e3005a717fa23--

