Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4rGl-0007aW-9B
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2017 12:32:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e4rGj-0007ZL-82
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:32:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e4rGi-00084l-9S
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:32:33 -0400
Received: from mail-ua0-x244.google.com ([2607:f8b0:400c:c08::244]:47991)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1e4rGi-00083f-4i
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:32:32 -0400
Received: by mail-ua0-x244.google.com with SMTP id e46so3993903uaa.4
	for <grub-devel@gnu.org>; Wed, 18 Oct 2017 09:32:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=f74Sr2x1PKrdRB9UbbwvSJe2aJBwcb5SQjW/2Wn83TE=;
	b=caz+NI7nlEgliW6O1j22aQ+8s5oAwSpKpBC6eoXYSHlHbRPd29QHb36kjjsNXSBr1c
	0Dk6OB8hVKdIv9tzBCu+6NfLV4rka0ARPDOq32WSt8nPZLeTj1zOd+1Mt7B92hd+aAqd
	KJCsFYqeyYOMeQE/dlR1ytPpB0QnacNjxMETCTfChBAaoL2F5zqDJYEYf0FXlTGGFeKX
	3Q8EB1jLUGgsZK7MMh97O0SIUD0eEK3W2t00LM/2MA9gtFSWfdOOgUFeprriFmfP/wXZ
	IfpPFWvXroXUB4MnFTDRN1j4As/zEnLvigf81VIbOAd15ajwQRGU79fTDXXoTXef9fC6
	WViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=f74Sr2x1PKrdRB9UbbwvSJe2aJBwcb5SQjW/2Wn83TE=;
	b=GZkYZz/xxEaDbnujASiHepB6LTRsDBOz13CtVO1JWoEtVYRingwZWrCQyLGRPdn8ub
	aC+/3lVoyaCt65zecTt3/UxqfF+7pKhCpkgVebCK4FcfSugEr2IpkAZ3ZlnKruah15fo
	VlnnC0iLAIEqZ1KOaC48dDtyeBzZg9HPFpzlwnb+U88y3OsL+jFDnUuT99DEnaZVQdY2
	/7KHzLE4V2jiRKD8PYINnCAmMWqv52sjJM0ir3HDkULuBPArbhRWd/Gm3hOGciyMTB75
	XDQ9JQVGG4ObaE7D5d0nNW4pv5X+1+AvMRj5ZJMz7mNxaOTch6GRNVzi6XiQMoftCeYw
	+4DQ==
X-Gm-Message-State: AMCzsaU1Gm8YnB90rOYNiVUGlnpI8rf7NfAz+7Twux6bst2SqDM8l0C+
	8qDa5uvwF27ac/RcycmebWuor+mIIoWLn1l/UQk=
X-Google-Smtp-Source: AOwi7QDVvKQTYQ2qtsrytjsR5i/yRkpOUd3GtjdXVzrBpDgGsZOEADnqYI3o5O+OfskpliGYRlfPdces4FONLEBp594=
X-Received: by 10.176.4.71 with SMTP id 65mr13131920uav.82.1508344350283; Wed,
	18 Oct 2017 09:32:30 -0700 (PDT)
MIME-Version: 1.0
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
In-Reply-To: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 18 Oct 2017 16:32:19 +0000
Message-ID: <CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
Subject: Re: [PATCH] ls: prevent double open
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: daniel.kiper@oracle.com, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a114d7dde329a51055bd4c9f5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::244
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
X-List-Received-Date: Wed, 18 Oct 2017 16:32:34 -0000

--001a114d7dde329a51055bd4c9f5
Content-Type: text/plain; charset="UTF-8"

On Mon, Oct 16, 2017, 22:11 Eric Snowberg <eric.snowberg@oracle.com> wrote:

> Prevent a double open.  This can cause problems with some ieee1275
> devices, causing the system to hang.  The double open can occur
> as follows:
>
Why does it? Underlying firmware device should not be aware of how many
times grub device is open. If it is and it causes bugs, then it's a bug in
device driver

>
> grub_ls_list_files (char *dirname, int longlist, int all, int human)
>        dev = grub_device_open (device_name);
>        dev remains open while:
>        grub_normal_print_device_info (device_name);
>                 dev = grub_device_open (name);
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/commands/ls.c |    2 ++
>  1 files changed, 2 insertions(+), 0 deletions(-)
>
> diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
> index 0eaf836..a7318ab 100644
> --- a/grub-core/commands/ls.c
> +++ b/grub-core/commands/ls.c
> @@ -201,6 +201,8 @@ grub_ls_list_files (char *dirname, int longlist, int
> all, int human)
>        if (grub_errno == GRUB_ERR_UNKNOWN_FS)
>         grub_errno = GRUB_ERR_NONE;
>
> +      grub_device_close (dev);
> +      dev = NULL;
>        grub_normal_print_device_info (device_name);
>      }
>    else if (fs)
> --
> 1.7.1
>
>

--001a114d7dde329a51055bd4c9f5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, Oct 16, 2017, 2=
2:11 Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com">eric.sno=
wberg@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Pre=
vent a double open.=C2=A0 This can cause problems with some ieee1275<br>
devices, causing the system to hang.=C2=A0 The double open can occur<br>
as follows:<br></blockquote></div><div>Why does it? Underlying firmware dev=
ice should not be aware of how many times grub device is open. If it is and=
 it causes bugs, then it&#39;s a bug in device driver</div><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">
<br>
grub_ls_list_files (char *dirname, int longlist, int all, int human)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0dev =3D grub_device_open (device_name);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0dev remains open while:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_normal_print_device_info (device_name);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev =3D grub_device=
_open (name);<br>
<br>
Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com=
" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/ls.c |=C2=A0 =C2=A0 2 ++<br>
=C2=A01 files changed, 2 insertions(+), 0 deletions(-)<br>
<br>
diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c<br>
index 0eaf836..a7318ab 100644<br>
--- a/grub-core/commands/ls.c<br>
+++ b/grub-core/commands/ls.c<br>
@@ -201,6 +201,8 @@ grub_ls_list_files (char *dirname, int longlist, int al=
l, int human)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_errno =3D=3D GRUB_ERR_UNKNOWN_FS)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
+=C2=A0 =C2=A0 =C2=A0 dev =3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_normal_print_device_info (device_name);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else if (fs)<br>
--<br>
1.7.1<br>
<br>
</blockquote></div>

--001a114d7dde329a51055bd4c9f5--

