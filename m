Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1drutI-0003R1-W1
	for mharc-grub-devel@gnu.org; Tue, 12 Sep 2017 19:46:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1drutH-0003QJ-A1
	for grub-devel@gnu.org; Tue, 12 Sep 2017 19:46:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1drutG-0003Jk-43
	for grub-devel@gnu.org; Tue, 12 Sep 2017 19:46:51 -0400
Received: from mail-oi0-x243.google.com ([2607:f8b0:4003:c06::243]:32907)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1drutF-0003Ip-Ua
	for grub-devel@gnu.org; Tue, 12 Sep 2017 19:46:50 -0400
Received: by mail-oi0-x243.google.com with SMTP id z73so4970024oia.0
	for <grub-devel@gnu.org>; Tue, 12 Sep 2017 16:46:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=meOefjkO+aCJz3v020faANew4AOK/69OS8fgc2LK/nw=;
	b=mI/M2pDoBAyFSOmS8YMnEUWx+VE09NE13y4xG2kaiJqzWn+ExGyjt2urcmaFYK+jSn
	CrDe2esNhe8F6OsTKivAvLFW7LwLK4ocObIjqFFJaYoc2aMf0vazsb8DBRoT1mnBK1jS
	Eq01Mf1GDCvvaqDoqvsx8UAtiwDsrEyU6XhQs4pg7h/x95DA7hueJUlRqRm2R0e7q0/A
	yKyenE0BkBI2gUxkw6/hNgeY4XjQfYmxi17KRcvTTi2vWFI/sdu8XkLwbpFbkRxW62N9
	1+PaqxO0APGEJnX/ToA8ezqVPtm+gTi9VCpMr0y2RvNXoEMl+iJez6ZHIkcN+vSp2SmD
	WJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=meOefjkO+aCJz3v020faANew4AOK/69OS8fgc2LK/nw=;
	b=F0BHLe37WKitHBF7Q6Bd3xoVPzMA+t8kBDGS6erA2FQaY/R3clk6FgIteIlXIzdq+c
	ghyGY8WtVNoOZj+3vjX9PQfhkt7tjb1j4Ri1JIaqXV8fEESC3VIAB+jkYkQtcqIbacCg
	eL9/O2vSD0OE7uFsc2ewaCbVRex3LPuXjaCl3yRL8zSRkAraOgOEW5+VJ8YPVJln8cuS
	1QyOoKvbw8D2VOM0cLIAXFScwbn4FOcDT/pffk4MXrKJ5i+nvsIioxVdw6LLHyZx4T2c
	MJnFXw0fM8KOy7EENZuhxLJ+vNIL2SVfkA8M1UpwisaWRNXEng12r6KzTH30RqEx3WEa
	Oyag==
X-Gm-Message-State: AHPjjUj1kyGUq/OZql9dBtL7fiT5/9YtsxfrqOkwTyRU3Pfk23Q22akJ
	+nGsyhKcWYQE6RsTAI0PI3nqxv0KZ0e9
X-Google-Smtp-Source: AOwi7QDG19DDRJkXzl95+JsJGUsA1sEs1wAhcidhxqVa2I1k/2vEeeQhghn0PEtWkmv5nRBoBgkUvHK0okkrs2sgPa0=
X-Received: by 10.202.187.194 with SMTP id l185mr17040903oif.207.1505260007661;
	Tue, 12 Sep 2017 16:46:47 -0700 (PDT)
MIME-Version: 1.0
References: <20170906202054.2214-1-david.e.box@linux.intel.com>
In-Reply-To: <20170906202054.2214-1-david.e.box@linux.intel.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 12 Sep 2017 23:46:36 +0000
Message-ID: <CAEaD8JMpyRsZQ6JA+ZYe94_cWyFJkhSghtnfej67D7+7CVoXaw@mail.gmail.com>
Subject: Re: [PATCH] tsc: Change default tsc calibration method to EFI on EFI
	systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a113cf1f60d263e055906a8f6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::243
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
X-List-Received-Date: Tue, 12 Sep 2017 23:46:52 -0000

--001a113cf1f60d263e055906a8f6
Content-Type: text/plain; charset="UTF-8"

On Wed, Sep 6, 2017, 22:21 David E. Box <david.e.box@linux.intel.com> wrote:

> On efi systems, make efi based tsc calibration the default, followed by
> the pmtimer before using the pit. This prevents Grub boot failure on
> newer x86 systems that power gate the pit.
>
Why does put code fail? I think it was changed to detect gated pit.
Also I'd prefer to use pmtimer first as we had problems with event and time
routines on some Macs. Any reason not to use pmtimer first?

>
> Signed-off-by: David E. Box <david.e.box@linux.intel.com>
> ---
>  grub-core/kern/i386/tsc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c
> index 2e85289d8..de4057ddb 100644
> --- a/grub-core/kern/i386/tsc.c
> +++ b/grub-core/kern/i386/tsc.c
> @@ -68,7 +68,7 @@ grub_tsc_init (void)
>  #ifdef GRUB_MACHINE_XEN
>    (void) (grub_tsc_calibrate_from_xen () || calibrate_tsc_hardcode());
>  #elif defined (GRUB_MACHINE_EFI)
> -  (void) (grub_tsc_calibrate_from_pit () ||
> grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_efi() ||
> calibrate_tsc_hardcode());
> +  (void) (grub_tsc_calibrate_from_efi () ||
> grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_pit () ||
> calibrate_tsc_hardcode());
>  #elif defined (GRUB_MACHINE_COREBOOT)
>    (void) (grub_tsc_calibrate_from_pmtimer () ||
> grub_tsc_calibrate_from_pit () || calibrate_tsc_hardcode());
>  #else
> --
> 2.13.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113cf1f60d263e055906a8f6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Sep 6, 2017, 22=
:21 David E. Box &lt;<a href=3D"mailto:david.e.box@linux.intel.com">david.e=
.box@linux.intel.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>On efi systems, make efi based tsc calibration the default, followed by<br=
>
the pmtimer before using the pit. This prevents Grub boot failure on<br>
newer x86 systems that power gate the pit.<br></blockquote></div><div>Why d=
oes put code fail? I think it was changed to detect gated pit.=C2=A0</div><=
div>Also I&#39;d prefer to use pmtimer first as we had problems with event =
and time routines on some Macs. Any reason not to use pmtimer first?</div><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Signed-off-by: David E. Box &lt;<a href=3D"mailto:david.e.box@linux.intel.c=
om" target=3D"_blank">david.e.box@linux.intel.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/i386/tsc.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c<br>
index 2e85289d8..de4057ddb 100644<br>
--- a/grub-core/kern/i386/tsc.c<br>
+++ b/grub-core/kern/i386/tsc.c<br>
@@ -68,7 +68,7 @@ grub_tsc_init (void)<br>
=C2=A0#ifdef GRUB_MACHINE_XEN<br>
=C2=A0 =C2=A0(void) (grub_tsc_calibrate_from_xen () || calibrate_tsc_hardco=
de());<br>
=C2=A0#elif defined (GRUB_MACHINE_EFI)<br>
-=C2=A0 (void) (grub_tsc_calibrate_from_pit () || grub_tsc_calibrate_from_p=
mtimer () || grub_tsc_calibrate_from_efi() || calibrate_tsc_hardcode());<br=
>
+=C2=A0 (void) (grub_tsc_calibrate_from_efi () || grub_tsc_calibrate_from_p=
mtimer () || grub_tsc_calibrate_from_pit () || calibrate_tsc_hardcode());<b=
r>
=C2=A0#elif defined (GRUB_MACHINE_COREBOOT)<br>
=C2=A0 =C2=A0(void) (grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibra=
te_from_pit () || calibrate_tsc_hardcode());<br>
=C2=A0#else<br>
--<br>
2.13.5<br>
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

--001a113cf1f60d263e055906a8f6--

