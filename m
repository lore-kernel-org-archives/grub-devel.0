Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZteRY-00067S-PH
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 11:28:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54854)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZteRT-000671-5P
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:28:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZteRR-0000Zl-Qy
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:28:15 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:35167)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZteRR-0000ZS-KB
	for grub-devel@gnu.org; Tue, 03 Nov 2015 11:28:13 -0500
Received: by wmll128 with SMTP id l128so91861175wml.0
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 08:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=s8GWzZru8JHQJR+sKfcuFWMUaIIBRGoJfd8gDeS0n4M=;
	b=KojZtEsMMx4v31695ynjsL1kKwTggy4buJ2qPslj2tOa5AIxUrLcDZ6BFBxTVtGE7E
	/MybGEVw+Mdhz9CWs7r2aFovWZr+ikq/SEwXpX7sM3yuNEJzGHyEP1dmOyT3xYN3Q2h5
	s/OlKp3PQfP9sPMDGGJg0INE27pjQSKGltUwW8SNIU0k4kJyYTkeGWi4SY7FZJblreAh
	x/8Y6VNk2btpwyiOlkfHqqsxxNd1KFsAYgK10gb1O3TClY0qNXKnr/cqGZR1JZfZnl8B
	3jV8N4y0O6agasXOk7QVmKuRXYeIMc4G3yXrqYpyETQ13q0TR7cOkX/wV7julrxiVt/k
	PcbQ==
MIME-Version: 1.0
X-Received: by 10.28.211.143 with SMTP id k137mr21432212wmg.49.1446568092806; 
	Tue, 03 Nov 2015 08:28:12 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 08:28:12 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Tue, 3 Nov 2015 08:28:12 -0800 (PST)
In-Reply-To: <56362757.3070801@gmail.com>
References: <56362757.3070801@gmail.com>
Date: Tue, 3 Nov 2015 17:28:12 +0100
Message-ID: <CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
Subject: Re: Dell Dimension 8300 reboots when grub2 cbfs module is loaded
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114683d450b3d90523a56133
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::232
Cc: coreboot <coreboot@coreboot.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Nov 2015 16:28:19 -0000

--001a114683d450b3d90523a56133
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The code itself looks good but I'd like more details. Reading 0xffffffff
shouldn't cause reboot. Why does it?
Le 1 nov. 2015 3:53 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :

> I was debugging problem reported by user on Dell Dimension 8300 - it
> rebooted when doing "ls -l". It turned out, the problem was triggered by
> loading cbfs which probed for header. System has 2GB memory, and attempt =
to
> read from address 0xffffffff caused instant reboot. 0xffffffff was return=
ed
> by read from non-existing address 0xfffffffc.
>
> The proof of concept patch below avoids it, but I wonder what the proper
> fix is.
>
> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
> index a34eb88..a5a2fde 100644
> --- a/grub-core/fs/cbfs.c
> +++ b/grub-core/fs/cbfs.c
> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
>
>    ptr =3D *(grub_uint32_t *) 0xfffffffc;
>    head =3D (struct cbfs_header *) (grub_addr_t) ptr;
> +  grub_dprintf ("cbfs", "head=3D%p\n", head);
>
> -  if (!validate_head (head))
> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
>      return;
>
>    cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head->romsize),
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114683d450b3d90523a56133
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">The code itself looks good but I&#39;d like more details. Re=
ading 0xffffffff shouldn&#39;t cause reboot. Why does it?</p>
<div class=3D"gmail_quote">Le=C2=A01 nov. 2015 3:53 PM, &quot;Andrei Borzen=
kov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">I was debugging problem reported by user on Dell Dimension 8300 - it =
rebooted when doing &quot;ls -l&quot;. It turned out, the problem was trigg=
ered by loading cbfs which probed for header. System has 2GB memory, and at=
tempt to read from address 0xffffffff caused instant reboot. 0xffffffff was=
 returned by read from non-existing address 0xfffffffc.<br>
<br>
The proof of concept patch below avoids it, but I wonder what the proper fi=
x is.<br>
<br>
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c<br>
index a34eb88..a5a2fde 100644<br>
--- a/grub-core/fs/cbfs.c<br>
+++ b/grub-core/fs/cbfs.c<br>
@@ -344,8 +344,9 @@ init_cbfsdisk (void)<br>
<br>
=C2=A0 =C2=A0ptr =3D *(grub_uint32_t *) 0xfffffffc;<br>
=C2=A0 =C2=A0head =3D (struct cbfs_header *) (grub_addr_t) ptr;<br>
+=C2=A0 grub_dprintf (&quot;cbfs&quot;, &quot;head=3D%p\n&quot;, head);<br>
<br>
-=C2=A0 if (!validate_head (head))<br>
+=C2=A0 if (0xffffffff - ptr &lt; sizeof (*head) || !validate_head (head))<=
br>
=C2=A0 =C2=A0 =C2=A0return;<br>
<br>
=C2=A0 =C2=A0cbfsdisk_size =3D ALIGN_UP (grub_be_to_cpu32 (head-&gt;romsize=
),<br>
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

--001a114683d450b3d90523a56133--

